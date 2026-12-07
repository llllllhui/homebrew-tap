import re
from pathlib import Path
from urllib.request import Request, urlopen


CASK = Path("Casks/ego-lite.rb")
CDN = "https://cdn.ego.app/setup/macos"
ARCHITECTURES = {"arm": "arm64", "intel": "x64"}
VERSION = r"[0-9]+(?:\.[0-9]+){3}"
CHECKSUM = r"[a-f0-9]{64}"


def release_metadata(architecture):
    url = f"{CDN}/{architecture}/egolite.dmg"
    request = Request(url, headers={"Cache-Control": "no-cache"}, method="HEAD")
    with urlopen(request, timeout=30) as response:
        version = response.headers.get("x-amz-meta-omaha-version", "")
        checksum = response.headers.get("x-amz-meta-sha256", "")
    if not re.fullmatch(VERSION, version) or not re.fullmatch(CHECKSUM, checksum):
        raise SystemExit(f"官方 CDN 缺少有效的 {architecture} 版本或 SHA-256")
    return version, checksum


def main():
    original = CASK.read_text(encoding="utf-8")
    updated = original
    for cask_arch, cdn_arch in ARCHITECTURES.items():
        stanza = re.compile(
            rf'^  on_{cask_arch} do\n    version "({VERSION})"\n'
            rf'    sha256 "({CHECKSUM})"\n  end$',
            re.MULTILINE,
        )
        current = stanza.search(updated)
        if current is None:
            raise SystemExit(f"无法读取 {CASK} 的 {cask_arch} 版本信息")

        version, checksum = release_metadata(cdn_arch)
        if tuple(map(int, version.split("."))) < tuple(map(int, current[1].split("."))):
            print(f"{cdn_arch} CDN 版本 {version} 早于当前版本 {current[1]}，保留当前版本")
            continue

        replacement = f'  on_{cask_arch} do\n    version "{version}"\n    sha256 "{checksum}"\n  end'
        updated = updated[: current.start()] + replacement + updated[current.end() :]
        print(f"{cdn_arch} 已核对官方 CDN 版本 {version}")

    if updated != original:
        CASK.write_text(updated, encoding="utf-8")


if __name__ == "__main__":
    main()
