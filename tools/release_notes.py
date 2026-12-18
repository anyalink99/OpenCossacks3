#!/usr/bin/env python3
"""Produce the GitHub release text for a version tag.

Uses docs/RELEASE_<tag>.md when it exists (read from --ref, default: the tag
itself). Otherwise falls back to the list of commit subjects since the
previous vX.Y.Z tag plus a "Full Changelog" compare link.

    python tools/release_notes.py --tag v0.4.5 --out notes.md
    python tools/release_notes.py --tag v0.4.5 --ref origin/main --out notes.md
"""

from __future__ import annotations

import argparse
import os
import re
import subprocess
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
TAG_RE = re.compile(r"^v(\d+)\.(\d+)\.(\d+)$")


def git(*args: str, check: bool = True) -> subprocess.CompletedProcess:
    proc = subprocess.run(
        ["git", *args], cwd=REPO_ROOT, capture_output=True, text=True,
        encoding="utf-8", errors="replace",
    )
    if check and proc.returncode != 0:
        raise SystemExit(f"git {' '.join(args)} failed:\n{proc.stderr.strip()}")
    return proc


def notes_path(tag: str) -> str:
    return f"docs/RELEASE_{tag}.md"


def notes_from_file(tag: str, ref: str) -> str | None:
    proc = git("show", f"{ref}:{notes_path(tag)}", check=False)
    if proc.returncode != 0:
        return None
    text = proc.stdout.strip()
    return text or None


def previous_tag(tag: str) -> str | None:
    current = tuple(int(x) for x in TAG_RE.match(tag).groups())
    best: tuple[tuple[int, int, int], str] | None = None
    for name in git("tag", "--list", "v*").stdout.split():
        m = TAG_RE.match(name)
        if not m:
            continue
        ver = tuple(int(x) for x in m.groups())
        if ver < current and (best is None or ver > best[0]):
            best = (ver, name)
    return best[1] if best else None


def notes_from_commits(tag: str, repo: str | None) -> str:
    prev = previous_tag(tag)
    rng = f"{prev}..{tag}" if prev else tag
    subjects = git("log", "--no-merges", "--format=%s", rng).stdout.splitlines()
    lines = [f"## Changes in {tag}", ""]
    lines += [f"- {s}" for s in subjects if s.strip()] or ["- (no commits)"]
    if prev and repo:
        lines += ["", f"**Full Changelog**: https://github.com/{repo}/compare/{prev}...{tag}"]
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--tag", required=True, help="version tag vX.Y.Z")
    parser.add_argument("--ref", default=None, help="git ref to read docs/RELEASE_<tag>.md from (default: the tag)")
    parser.add_argument("--repo", default=os.environ.get("GITHUB_REPOSITORY"), help="owner/name for the compare link")
    parser.add_argument("--out", type=Path, required=True, help="output Markdown file")
    args = parser.parse_args()

    if not TAG_RE.match(args.tag):
        print(f"[ERROR] '{args.tag}' is not a vX.Y.Z tag", file=sys.stderr)
        return 1
    ref = args.ref or args.tag
    text = notes_from_file(args.tag, ref)
    if text is not None:
        print(f"Release notes: {notes_path(args.tag)} at {ref}")
    else:
        print(f"Release notes: {notes_path(args.tag)} not found at {ref}; using the commit list")
        text = notes_from_commits(args.tag, args.repo)
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(text + "\n", encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(main())
