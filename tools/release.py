#!/usr/bin/env python3
"""Start an OpenCossacks3 Win64 release from this checkout.

Checks the branch, the working tree and the version tag, then pushes the tag
vX.Y.Z to origin. Pushing the tag starts .github/workflows/release.yml, which
builds the distribution on GitHub, creates the release and uploads the ZIP.

Usage (or double-click RELEASE.bat in the repository root):
    python tools/release.py            # interactive
    python tools/release.py --dry-run  # only checks, changes nothing
"""

from __future__ import annotations

import argparse
import re
import subprocess
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
VERSION_FILE = REPO_ROOT / "src" / "engine_ext" / "XDiagnostics.pas"
VERSION_RE = re.compile(r"cOpenCossacks3Version\s*=\s*'([^']+)'")
TAG_RE = re.compile(r"^v\d+\.\d+\.\d+$")
MAIN_BRANCH = "main"
REMOTE = "origin"


class Abort(Exception):
    pass


def git(*args: str, check: bool = True) -> str:
    proc = subprocess.run(
        ["git", *args], cwd=REPO_ROOT, capture_output=True, text=True,
        encoding="utf-8", errors="replace",
    )
    if check and proc.returncode != 0:
        raise Abort(f"git {' '.join(args)} failed:\n{proc.stderr.strip()}")
    return proc.stdout.rstrip()


def git_ok(*args: str) -> bool:
    return subprocess.run(["git", *args], cwd=REPO_ROOT, capture_output=True).returncode == 0


def ask(question: str, default: bool = False) -> bool:
    hint = "[Y/n]" if default else "[y/N]"
    while True:
        try:
            answer = input(f"{question} {hint}: ").strip().lower()
        except EOFError:
            return default
        if not answer:
            return default
        if answer in ("y", "yes"):
            return True
        if answer in ("n", "no"):
            return False
        print("  Please answer y or n.")


def warn(text: str) -> None:
    print(f"\n[!] {text}")


def info(text: str) -> None:
    print(f"    {text}")


def read_version() -> str:
    match = VERSION_RE.search(VERSION_FILE.read_text(encoding="utf-8", errors="replace"))
    if not match:
        raise Abort(f"cOpenCossacks3Version not found in {VERSION_FILE.relative_to(REPO_ROOT)}")
    return match.group(1)


def github_slug() -> str | None:
    url = git("remote", "get-url", REMOTE, check=False)
    match = re.search(r"[:/]([^/:]+/[^/]+?)(?:\.git)?$", url)
    return match.group(1) if match else None


def remote_tag_commit(tag: str) -> str | None:
    out = git("ls-remote", "--tags", REMOTE, f"refs/tags/{tag}", f"refs/tags/{tag}^{{}}")
    plain = peeled = None
    for line in out.splitlines():
        sha, ref = line.split("\t", 1)
        if ref.endswith("^{}"):
            peeled = sha
        else:
            plain = sha
    return peeled or plain


def local_tag_commit(tag: str) -> str | None:
    if not git_ok("rev-parse", "-q", "--verify", f"refs/tags/{tag}"):
        return None
    return git("rev-list", "-n", "1", tag)


def run(dry_run: bool) -> int:
    print("=== OpenCossacks3 Win64 release ===\n")
    if dry_run:
        print("(--dry-run: checks only, nothing is created or pushed)\n")

    print(f"Fetching {REMOTE}...")
    git("fetch", REMOTE, "--tags", "--prune")

    # 1. Branch
    branch = git("rev-parse", "--abbrev-ref", "HEAD")
    head = git("rev-parse", "HEAD")
    subject = git("log", "-1", "--format=%s")
    print(f"Branch: {branch}")
    print(f"Commit: {head[:9]} {subject}")
    if branch != MAIN_BRANCH:
        warn(f"You are on '{branch}', not on {MAIN_BRANCH}. The release will be built from the current commit.")
        if not ask("Continue?"):
            raise Abort("Cancelled.")

    # 2. Uncommitted changes are not part of the release
    dirty = [l for l in git("status", "--porcelain", "--untracked-files=no").splitlines() if l.strip()]
    if dirty:
        warn("There are uncommitted changes; they will NOT be part of the release:")
        for line in dirty[:15]:
            info(line)
        if len(dirty) > 15:
            info(f"... and {len(dirty) - 15} more")
        if not ask("Continue without them?"):
            raise Abort("Cancelled.")

    # 3. Version in the Pascal source
    version = read_version()
    version_tag = f"v{version}"
    print(f"\nVersion in XDiagnostics.pas: {version} -> tag {version_tag}")
    if not TAG_RE.match(version_tag):
        raise Abort(f"Version '{version}' is not of the form X.Y.Z.")

    # 3b. Release text (docs/RELEASE_<tag>.md, used by tools/release_notes.py on GitHub)
    notes_rel = f"docs/RELEASE_{version_tag}.md"
    if git_ok("cat-file", "-e", f"HEAD:{notes_rel}"):
        print(f"Release text: {notes_rel}")
        for line in git("show", f"HEAD:{notes_rel}").splitlines()[:8]:
            info(line)
    else:
        if (REPO_ROOT / notes_rel).is_file():
            warn(f"{notes_rel} exists but is not committed, so the release will not use it.")
        else:
            warn(f"There is no {notes_rel}.")
        info("The release text will be the list of commits since the previous tag.")
        info(f"It can be replaced later: commit {notes_rel} to main and run the Release")
        info("workflow manually with update_notes enabled and rebuild disabled.")
        if not ask("Continue with the commit list as the release text?"):
            raise Abort(f"Cancelled. Write and commit {notes_rel}, then run again.")

    # 4. Tag on the current commit
    head_tags = [t for t in git("tag", "--points-at", "HEAD").splitlines() if TAG_RE.match(t)]
    created_tag: str | None = None
    if version_tag in head_tags:
        tag = version_tag
        print(f"The commit already has tag {tag}.")
    else:
        if head_tags:
            warn(f"The commit has tag(s) {', '.join(head_tags)}, but XDiagnostics.pas says {version}.")
            info("The GitHub build checks that the tag matches the source version")
            info("and fails without publishing anything if it does not.")
            if not ask(f"Continue anyway and create tag {version_tag} on this commit?"):
                raise Abort("Cancelled. Bump cOpenCossacks3Version or fix the tag.")
        else:
            print("The current commit has no version tag.")
        elsewhere = local_tag_commit(version_tag)
        if elsewhere and elsewhere != head:
            raise Abort(
                f"Tag {version_tag} already points to another commit ({elsewhere[:9]}). "
                f"Bump cOpenCossacks3Version in XDiagnostics.pas, commit and run again."
            )
        if not ask(f"Create tag {version_tag} on commit {head[:9]}?", default=True):
            raise Abort("Cancelled.")
        tag = version_tag
        if dry_run:
            info(f"(dry-run) git tag -a {tag}")
        else:
            git("tag", "-a", tag, "-m", f"OpenCossacks3 {tag}")
            created_tag = tag
            info(f"Created local tag {tag}.")

    try:
        # 5. The commit should be on GitHub as a branch, not only via the tag
        if not git("branch", "-r", "--contains", "HEAD"):
            warn(f"Commit {head[:9]} is not on any {REMOTE} branch yet.")
            if branch != "HEAD" and ask(f"Push branch {branch} to {REMOTE} now?", default=True):
                if dry_run:
                    info(f"(dry-run) git push {REMOTE} {branch}")
                else:
                    git("push", REMOTE, branch)
                    info(f"Pushed branch {branch}.")
            elif not ask("Continue and push only the tag?"):
                raise Abort("Cancelled.")

        # 6. Tag already on GitHub?
        remote_sha = remote_tag_commit(tag)
        slug = github_slug()
        if remote_sha:
            if remote_sha != head:
                raise Abort(f"Tag {tag} on GitHub points to another commit ({remote_sha[:9]}).")
            print(f"\nTag {tag} is already on GitHub; its build has already been triggered.")
            if slug:
                info(f"Release: https://github.com/{slug}/releases/tag/{tag}")
                info(f"Rebuild: https://github.com/{slug}/actions/workflows/release.yml -> Run workflow, tag = {tag}")
            return 0

        # 7. Push the tag -> GitHub Actions builds and publishes
        print(f"\nReady: tag {tag} -> commit {head[:9]} {subject}")
        if not ask(f"Push tag {tag} and start the build and release on GitHub?"):
            raise Abort("Cancelled.")
        if dry_run:
            info(f"(dry-run) git push {REMOTE} refs/tags/{tag}")
        else:
            git("push", REMOTE, f"refs/tags/{tag}")
            created_tag = None
        print(f"\n[OK] Pushed tag {tag}. GitHub is building the release (usually 5-10 minutes).")
        if slug:
            info(f"Build  : https://github.com/{slug}/actions/workflows/release.yml")
            info(f"Release: https://github.com/{slug}/releases/tag/{tag}")
        return 0
    except Abort:
        if created_tag:
            git("tag", "-d", created_tag, check=False)
            info(f"Deleted local tag {created_tag}.")
        raise


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--dry-run", action="store_true", help="only run the checks; create and push nothing")
    args = parser.parse_args()
    try:
        return run(args.dry_run)
    except Abort as exc:
        print(f"\n[X] {exc}")
        return 1
    except KeyboardInterrupt:
        print("\n[X] Interrupted.")
        return 1


if __name__ == "__main__":
    sys.exit(main())
