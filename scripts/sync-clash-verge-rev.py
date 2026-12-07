import json
import re
import sys
from pathlib import Path

from github_release import asset_checksum


CASK = Path("Casks/clash-verge-rev.rb")
UPSTREAM = "https://github.com/clash-verge-rev/clash-verge-rev"
VERSION = r"[0-9]+\.[0-9]+\.[0-9]+"
CASK_RELEASE = re.compile(
    rf'^  version "({VERSION})"\n'
    r'  sha256 arm:   "[a-f0-9]{64}",\n         intel: "[a-f0-9]{64}"$',
    re.MULTILINE,
)


def checksum_for(release, version, architecture):
    name = f"Clash.Verge_{version}_{architecture}.dmg"
    assets = [asset for asset in release["assets"] if asset["name"] == name]
    if len(assets) != 1:
        raise SystemExit(f"上游 {version} 的附件 {name} 缺失或不唯一")
    return asset_checksum(assets[0], f"{UPSTREAM}/releases/download/v{version}/{name}")


def main():
    release = json.load(sys.stdin)
    tag = re.fullmatch(rf"v({VERSION})", release["tag_name"])
    if release["draft"] or release["prerelease"] or tag is None:
        raise SystemExit("上游 Release 不是可同步的正式版本")

    contents = CASK.read_text(encoding="utf-8")
    current = CASK_RELEASE.search(contents)
    if current is None:
        raise SystemExit(f"无法读取 {CASK} 的版本和 SHA-256")

    version = tag[1]
    if tuple(map(int, version.split("."))) < tuple(map(int, current[1].split("."))):
        print(f"上游版本 {version} 早于当前版本 {current[1]}，保留当前版本")
        return

    arm = checksum_for(release, version, "aarch64")
    intel = checksum_for(release, version, "x64")
    updated = f'  version "{version}"\n  sha256 arm:   "{arm}",\n         intel: "{intel}"'
    if updated != current[0]:
        CASK.write_text(contents[: current.start()] + updated + contents[current.end() :], encoding="utf-8")
    print(f"Clash Verge Rev 已核对上游正式版 {version}")


if __name__ == "__main__":
    main()
