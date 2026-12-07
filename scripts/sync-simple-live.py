import hashlib
import json
import re
import sys
from pathlib import Path
from urllib.parse import quote
from urllib.request import urlopen


CASK = Path("Casks/dart-simple-live.rb")
UPSTREAM = "https://github.com/June6699/dart_simple_live"
VERSION = r"[0-9]+\.[0-9]+\.[0-9]+"
CASK_RELEASE = re.compile(
    rf'^  version "({VERSION})"\n  sha256 "[a-f0-9]{{64}}"\n\n  url "[^"\n]+"$',
    re.MULTILINE,
)


def asset_checksum(asset, url):
    digest = asset.get("digest")
    if digest is None:
        checksum = hashlib.sha256()
        with urlopen(url, timeout=60) as download:
            for chunk in iter(lambda: download.read(1024 * 1024), b""):
                checksum.update(chunk)
        return checksum.hexdigest()
    if not re.fullmatch(r"sha256:[a-f0-9]{64}", digest):
        raise SystemExit("上游返回了无效的 SHA-256")
    return digest.removeprefix("sha256:")


def main():
    release = json.load(sys.stdin)
    tag = re.fullmatch(rf"v({VERSION})", release["tag_name"])
    if release["draft"] or release["prerelease"] or tag is None:
        raise SystemExit("上游 Release 不是可同步的正式版本")

    contents = CASK.read_text(encoding="utf-8")
    current = CASK_RELEASE.search(contents)
    if current is None:
        raise SystemExit(f"无法读取 {CASK} 的版本、校验值和下载地址")

    version = tag[1]
    current_version = tuple(map(int, current[1].split(".")))
    if tuple(map(int, version.split("."))) <= current_version:
        print(f"当前版本 {current[1]} 已同步，无需更新")
        return

    filename = re.compile(rf"simple_live_app-{re.escape(version)}\+[0-9]+-macos\.dmg")
    assets = [asset for asset in release["assets"] if filename.fullmatch(asset["name"])]
    if len(assets) != 1:
        raise SystemExit(f"上游 {tag[0]} 的 macOS DMG 缺失或不唯一")

    asset = assets[0]
    url = f"{UPSTREAM}/releases/download/{tag[0]}/{quote(asset['name'])}"
    checksum = asset_checksum(asset, url)
    updated = f'  version "{version}"\n  sha256 "{checksum}"\n\n  url "{url}"'
    CASK.write_text(contents[: current.start()] + updated + contents[current.end() :], encoding="utf-8")
    print(f"Simple Live 已从 {current[1]} 更新到 {version}")


if __name__ == "__main__":
    main()
