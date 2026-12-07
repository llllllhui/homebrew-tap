import hashlib
import re
from urllib.request import urlopen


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
