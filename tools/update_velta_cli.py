#!/usr/bin/env python3
import json
import os
import re
import sys
import urllib.request
from pathlib import Path

REPO = "pbuzdin/velta"
UA = "homebrew-velta-velta-cli-updater"
TAG_RE = re.compile(r"cli-v(\d+)\.(\d+)\.(\d+)")
SHA_RE = re.compile(r"[0-9a-f]{64}")


def headers(extra=None):
    h = {"User-Agent": UA}
    if os.environ.get("GITHUB_TOKEN"):
        h["Authorization"] = f"Bearer {os.environ['GITHUB_TOKEN']}"
    if extra:
        h.update(extra)
    return h


def get_json(url):
    with urllib.request.urlopen(urllib.request.Request(url, headers=headers()), timeout=30) as r:
        return json.load(r)


def get_text(url):
    with urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": UA}), timeout=60) as r:
        return r.read().decode("utf-8")


def latest_stable():
    releases = get_json(f"https://api.github.com/repos/{REPO}/releases?per_page=30")
    best = None
    for rel in releases:
        if rel.get("draft"):
            continue
        m = TAG_RE.fullmatch(rel.get("tag_name", ""))
        if not m:
            continue
        key = tuple(int(g) for g in m.groups())
        if best is None or key > best[0]:
            best = (key, rel)
    return best[1] if best else None


rel = latest_stable()
if not rel:
    sys.exit("no stable cli-vX.Y.Z release found")

tag = rel["tag_name"]
ver = tag[len("cli-v"):]
sums_url = next(
    (a["browser_download_url"] for a in rel["assets"] if a["name"] == "SHA256SUMS-packages.txt"),
    None,
)
if not sums_url:
    print(f"{tag} has no SHA256SUMS-packages.txt yet; skipping")
    sys.exit(0)

sums = {}
for line in get_text(sums_url).splitlines():
    parts = line.split()
    if len(parts) == 2:
        sums[parts[1].lstrip("*")] = parts[0]

mac_name = f"velta-{ver}-macos-arm64.tar.gz"
lin_name = f"velta-{ver}-linux-x86_64.tar.gz"
mac_sha, lin_sha = sums.get(mac_name, ""), sums.get(lin_name, "")
if not (SHA_RE.fullmatch(mac_sha) and SHA_RE.fullmatch(lin_sha)):
    sys.exit(f"missing archive hashes for {ver} in SHA256SUMS-packages.txt")

formula = f'''class VeltaCli < Formula
  desc "Minimal, secure CLI and TUI for Velta"
  homepage "https://github.com/pbuzdin/velta"
  version "{ver}"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pbuzdin/velta/releases/download/{tag}/{mac_name}"
      sha256 "{mac_sha}"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/pbuzdin/velta/releases/download/{tag}/{lin_name}"
      sha256 "{lin_sha}"
    end
  end

  def install
    bin.install "velta"
  end

  test do
    assert_match version.to_s, shell_output("#{{bin}}/velta --version")
  end
end
'''

out = Path("Formula/velta-cli.rb")
out.parent.mkdir(parents=True, exist_ok=True)
changed = (not out.exists()) or out.read_bytes() != formula.encode("utf-8")
if changed:
    out.write_bytes(formula.encode("utf-8"))
    print(f"wrote {out} for {ver}")
else:
    print(f"formula already at {ver}")
