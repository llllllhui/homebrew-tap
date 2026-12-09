import json
import re
import sys
from pathlib import Path

from github_release import asset_checksum


DMG_ASSETS = {
    "arcmd": ("arcmd-{version}-{arch}.dmg", "arm64", "amd64"),
    "clash-verge-rev": ("Clash.Verge_{version}_{arch}.dmg", "aarch64", "x64"),
}
VERSION = r"[0-9]+\.[0-9]+\.[0-9]+"
CASK_RELEASE = re.compile(
    rf'^  version "({VERSION})"\n'
    r'  sha256 arm:   "[a-f0-9]{64}",\n         intel: "[a-f0-9]{64}"$',
    re.MULTILINE,
)


def checksum_for(release, release_url, name):
    assets = [asset for asset in release["assets"] if asset["name"] == name]
    if len(assets) != 1:
        raise SystemExit(f"上游 {release['tag_name']} 的附件 {name} 缺失或不唯一")
    return asset_checksum(assets[0], f"{release_url}/{name}")


def main():
    token, upstream = sys.argv[1:]
    template, arm_arch, intel_arch = DMG_ASSETS[token]
    cask = Path("Casks") / f"{token}.rb"
    release = json.load(sys.stdin)
    tag = re.fullmatch(rf"v({VERSION})", release["tag_name"])
    if release["draft"] or release["prerelease"] or tag is None:
        raise SystemExit("上游 Release 不是可同步的正式版本")

    contents = cask.read_text(encoding="utf-8")
    current = CASK_RELEASE.search(contents)
    if current is None:
        raise SystemExit(f"无法读取 {cask} 的版本和 SHA-256")

    version = tag[1]
    if tuple(map(int, version.split("."))) < tuple(map(int, current[1].split("."))):
        print(f"上游版本 {version} 早于当前版本 {current[1]}，保留当前版本")
        return

    release_url = f"https://github.com/{upstream}/releases/download/v{version}"
    arm = checksum_for(release, release_url, template.format(version=version, arch=arm_arch))
    intel = checksum_for(release, release_url, template.format(version=version, arch=intel_arch))
    updated = f'  version "{version}"\n  sha256 arm:   "{arm}",\n         intel: "{intel}"'
    if updated != current[0]:
        cask.write_text(contents[: current.start()] + updated + contents[current.end() :], encoding="utf-8")
    print(f"{token} 已核对上游正式版 {version}")


if __name__ == "__main__":
    main()
