#!/usr/bin/env python3
"""Refresh a cask (version + url + sha256) from a GitHub release.

    scripts/bump-cask.py <repo> [tag] [--dry-run]

`tag` defaults to the repo's latest release. Checksums come from the release's
SHA256SUMS.txt when the repo publishes one, otherwise the dmg itself is
downloaded and hashed. Only repos listed in SPECS are handled; add an entry when
a repo starts publishing a dmg, so the release -> cask chain stays uniform.
"""

from __future__ import annotations

import argparse
import hashlib
import re
import subprocess
import sys
import tempfile
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

# repo -> (cask name, {arch: url template}); arch "default" is a single dmg for
# every platform, otherwise one entry per `on_arm` / `on_intel` block.
SPECS = {
    "beck": ("beck", {"default": "https://github.com/abcdlsj/beck/releases/download/v{version}/Beck-v{version}-aarch64.dmg"}),
    "zoet": ("zoet", {"default": "https://github.com/abcdlsj/zoet/releases/download/v{version}/Zoet_{version}_aarch64.dmg"}),
    "quiet": ("quiet", {
        "arm": "https://github.com/abcdlsj/quiet/releases/download/v{version}/Quiet_v{version}_macos_arm64.dmg",
        "intel": "https://github.com/abcdlsj/quiet/releases/download/v{version}/Quiet_v{version}_macos_x64.dmg",
    }),
    "lull": ("lull", {"default": "https://github.com/abcdlsj/lull/releases/download/v{version}/Lull-v{version}-aarch64.dmg"}),
    "gauge": ("gauge", {"default": "https://github.com/abcdlsj/gauge/releases/download/v{version}/Gauge-{version}-macos-universal.dmg"}),
    "eave": ("eave", {"default": "https://github.com/abcdlsj/eave/releases/download/v{version}/eave_{version}_darwin_universal.dmg"}),
    "hark": ("hark", {"default": "https://github.com/abcdlsj/hark/releases/download/v{version}/hark_{version}_darwin_universal.dmg"}),
    "waystone": ("waystone", {"default": "https://github.com/abcdlsj/Waystone/releases/download/v{version}/Waystone-{version}-aarch64.dmg"}),
    "gaze": ("gaze", {"default": "https://github.com/abcdlsj/gaze/releases/download/v{version}/gaze_{version}_darwin_universal.dmg"}),
    "kip": ("kip", {
        "arm": "https://github.com/abcdlsj/kip/releases/download/v{version}/stable-macos-arm64-Kip.dmg",
        "intel": "https://github.com/abcdlsj/kip/releases/download/v{version}/stable-macos-x64-Kip.dmg",
    }),
}


def run(*args: str) -> str:
    return subprocess.run(args, check=True, capture_output=True, text=True).stdout


def latest_tag(repo: str) -> str:
    return run("gh", "release", "view", "--repo", f"abcdlsj/{repo}", "--json", "tagName", "-q", ".tagName").strip()


def sha_from_sums(repo: str, tag: str, asset: str, tmp: Path) -> str | None:
    target = tmp / "SHA256SUMS.txt"
    if not target.exists():
        try:
            run("gh", "release", "download", tag, "--repo", f"abcdlsj/{repo}", "--pattern", "SHA256SUMS.txt", "--dir", str(tmp), "--clobber")
        except subprocess.CalledProcessError:
            return None
    for line in target.read_text(errors="replace").splitlines():
        parts = line.split()
        if len(parts) == 2 and parts[1] == asset:
            return parts[0]
    return None


def sha_from_asset(repo: str, tag: str, asset: str, tmp: Path) -> str:
    target = tmp / asset
    if not target.exists():
        run("gh", "release", "download", tag, "--repo", f"abcdlsj/{repo}", "--pattern", asset, "--dir", str(tmp), "--clobber")
    digest = hashlib.sha256()
    with target.open("rb") as fh:
        for chunk in iter(lambda: fh.read(1 << 20), b""):
            digest.update(chunk)
    return digest.hexdigest()


def checksum(repo: str, tag: str, url: str, tmp: Path) -> str:
    asset = url.rsplit("/", 1)[-1]
    return sha_from_sums(repo, tag, asset, tmp) or sha_from_asset(repo, tag, asset, tmp)


def patch_block(block: str, url: str, sha: str) -> str:
    block = re.sub(r'(?m)^(\s+)sha256 "[^"]*"$', lambda m: f'{m.group(1)}sha256 "{sha}"', block, count=1)
    block = re.sub(r'(?m)^(\s+)url "[^"]*"$', lambda m: f'{m.group(1)}url "{url}"', block, count=1)
    return block


def patch_cask(text: str, layout: dict[str, str], shas: dict[str, str]) -> str:
    if "default" in layout:
        return patch_block(text, layout["default"], shas["default"])
    # Per-architecture casks: locate `on_arm do ... end` / `on_intel do ... end`.
    for arch in ("arm", "intel"):
        pattern = re.compile(rf"(?ms)^  on_{arch} do\n.*?^  end\n")
        match = pattern.search(text)
        if not match:
            raise SystemExit(f"cask has no on_{arch} block")
        text = text[: match.start()] + patch_block(match.group(0), layout[arch], shas[arch]) + text[match.end():]
    return text


def refresh_readme_table() -> None:
    """Re-run scripts/readme-table.sh so the README version column cannot drift
    from Casks/*.rb (it used to be hand-maintained and went stale on every bump)."""
    script = ROOT / "scripts" / "readme-table.sh"
    if not script.exists():
        print(f"warning: {script} missing, README table not refreshed", file=sys.stderr)
        return
    proc = subprocess.run(["bash", str(script)], capture_output=True, text=True)
    if proc.returncode != 0:
        print(f"warning: readme-table.sh failed\n{proc.stdout}{proc.stderr}", file=sys.stderr)
        return
    print("refreshed README.md install table")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("repo")
    parser.add_argument("tag", nargs="?")
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()

    if args.repo not in SPECS:
        print(f"unsupported repo: {args.repo} (known: {', '.join(sorted(SPECS))})", file=sys.stderr)
        return 2
    cask_name, layout = SPECS[args.repo]
    tag = args.tag or latest_tag(args.repo)
    version = tag.lstrip("v")
    path = ROOT / "Casks" / f"{cask_name}.rb"
    if not path.exists():
        print(f"missing {path}", file=sys.stderr)
        return 2

    with tempfile.TemporaryDirectory() as tmpdir:
        tmp = Path(tmpdir)
        urls = {arch: tpl.format(version=version) for arch, tpl in layout.items()}
        shas = {arch: checksum(args.repo, tag, url, tmp) for arch, url in urls.items()}
        # Keep Ruby interpolation in the cask so the url stays version-driven.
        ruby_urls = {arch: tpl.replace("{version}", "#{version}") for arch, tpl in layout.items()}

    text = path.read_text()
    text = re.sub(r'(?m)^  version "[^"]*"$', f'  version "{version}"', text, count=1)
    text = patch_cask(text, ruby_urls, shas)
    if args.dry_run:
        print(f"would set {cask_name} to {version}")
        for arch, sha in shas.items():
            print(f"  {arch}: {sha}  {ruby_urls[arch]}")
        return 0
    path.write_text(text)
    print(f"updated Casks/{cask_name}.rb -> {version}")
    refresh_readme_table()
    return 0


if __name__ == "__main__":
    sys.exit(main())
