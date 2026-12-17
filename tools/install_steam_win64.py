#!/usr/bin/env python3
"""Safe, 100% reversible installer to launch Win64 Cossacks 3 directly from Steam.

How it works without colliding with Steam's 32-bit DLLs or touching data/dlcs/mods:
  1. Creates a permanent verified backup of original Steam `cossacks.exe` ->
     `cossacks.exe.steam_backup` (never overwritten once created).
  2. Stages 64-bit runtime DLLs (`OpenAL32.dll`, `ogg.dll`, `vorbis.dll`,
     `vorbisfile.dll`, `alsoft.ini`, optional Valve `steam_api64.dll` if
     found in Steam's local library, and bundled native script mods from
     `oc3_mods/` into `win64/oc3_mods/` when present) into `<SteamGameDir>/win64/`
     so original 32-bit `OpenAL32.dll`, `ogg.dll`, `vorbis.dll`, `steam_api.dll`,
     `editor.exe`, `config.exe`, `modman.exe`, `data/`, `dlcs/`, and `mods/`
     remain 100% untouched.
  3. Installs `.local/build_win64/exe/cossacks64.exe` as `<SteamGameDir>/cossacks.exe`.
  4. `--restore` reverts `<SteamGameDir>/cossacks.exe` from the backup and
     removes `<SteamGameDir>/win64/` cleanly.
"""

from __future__ import annotations

import argparse
import hashlib
import os
import shutil
import struct
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_EXE = ROOT / ".local" / "build_win64" / "exe" / "cossacks64.exe"
DEFAULT_RUNTIME_DIR = ROOT / ".local" / "runtime_win64"
DEFAULT_OC3_MODS_DIR = ROOT / "oc3_mods"
DEFAULT_STEAM_DIRS = [
    Path(r"C:\Program Files (x86)\Steam\steamapps\common\Cossacks 3"),
    Path(r"C:\Program Files\Steam\steamapps\common\Cossacks 3"),
]
BACKUP_NAME = "cossacks.exe.steam_backup"
RUNTIME_FILES = ("OpenAL32.dll", "ogg.dll", "vorbis.dll", "vorbisfile.dll", "alsoft.ini")
OC3_MODS_SUBDIR = "oc3_mods"
HOOK_FILE_EXTS = {".script", ".inc", ".hook", ".oc3hook", ".patch", ".pas", ".ini"}
NON_HOOK_NAMES = {"readme", "readme.txt", "readme.md", "license", "license.txt"}
SKIP_DIR_NAMES = {".git", "__pycache__"}


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def pe_machine(path: Path) -> int | None:
    if not path.is_file():
        return None
    try:
        with path.open("rb") as f:
            dos = f.read(64)
            if len(dos) < 64 or dos[:2] != b"MZ":
                return None
            pe_off = struct.unpack_from("<I", dos, 0x3C)[0]
            f.seek(pe_off)
            hdr = f.read(6)
            if len(hdr) < 6 or hdr[:4] != b"PE\x00\x00":
                return None
            return struct.unpack_from("<H", hdr, 4)[0]
    except OSError:
        return None


def pe_arch_label(machine: int | None) -> str:
    if machine == 0x8664:
        return "PE32+ (Win64 x86_64)"
    if machine == 0x014C:
        return "PE32 (Win32 x86)"
    if machine is None:
        return "missing/non-PE"
    return f"PE(0x{machine:04X})"


def find_steam_game_dir(override: Path | None) -> Path:
    if override is not None:
        if not override.is_dir():
            raise FileNotFoundError(f"Steam game dir not found: {override}")
        return override
    for cand in DEFAULT_STEAM_DIRS:
        if cand.is_dir() and (cand / "data").is_dir():
            return cand
    raise FileNotFoundError(
        "Could not auto-detect Steam Cossacks 3 install. Pass --game-dir."
    )


def find_local_steam_api64(steam_game_dir: Path) -> Path | None:
    """Locate an existing Valve 64-bit steam_api64.dll on the local Steam install."""
    # Check runtime_win64 first
    local_rt = DEFAULT_RUNTIME_DIR / "steam_api64.dll"
    if pe_machine(local_rt) == 0x8664:
        return local_rt

    # Check other locally owned Steam games in the same steamapps\common
    common_dir = steam_game_dir.parent
    if common_dir.is_dir():
        candidates: list[Path] = []
        for pattern in ("*/steam_api64.dll", "*/*/steam_api64.dll"):
            for p in common_dir.glob(pattern):
                if p.parent.parent == steam_game_dir or p.parent == steam_game_dir:
                    continue
                if pe_machine(p) == 0x8664:
                    candidates.append(p)
        # Prefer newest / largest standard Valve SDK DLL (~240-350 KB)
        candidates.sort(key=lambda p: (p.stat().st_mtime, p.stat().st_size), reverse=True)
        if candidates:
            return candidates[0]
    return None


def copy_if_changed(src: Path, dst: Path) -> str:
    dst.parent.mkdir(parents=True, exist_ok=True)
    if dst.is_file() and dst.stat().st_size == src.stat().st_size:
        if sha256_file(src) == sha256_file(dst):
            return "up-to-date"
    try:
        shutil.copy2(src, dst)
    except PermissionError as exc:
        raise PermissionError(
            f"Cannot update {dst} (file locked). Close Cossacks 3 first and retry."
        ) from exc
    return "copied"


def count_oc3_mod_files(mods_dir: Path) -> tuple[int, int]:
    """Return (hook_file_count, total_file_count) inside an oc3_mods directory."""
    if not mods_dir.is_dir():
        return 0, 0
    all_files = [p for p in mods_dir.rglob("*") if p.is_file()]
    hook_files = [p for p in all_files if p.suffix.lower() in HOOK_FILE_EXTS]
    if not hook_files and all_files:
        hook_files = [p for p in all_files if p.name.lower() not in NON_HOOK_NAMES]
    return len(hook_files), len(all_files)


def mirror_oc3_mods(src_dir: Path, win64_dir: Path) -> dict[str, int]:
    """Mirror bundled oc3_mods/ into <win64_dir>/oc3_mods/ without touching anything outside win64/."""
    dst_dir = win64_dir / OC3_MODS_SUBDIR
    win64_abs = win64_dir.resolve()
    dst_abs = dst_dir.resolve(strict=False)
    if dst_abs.parent != win64_abs or dst_abs.name != OC3_MODS_SUBDIR:
        raise RuntimeError(f"Safety abort: refusing to mirror oc3_mods outside win64/: {dst_dir}")
    if dst_dir.is_symlink():
        raise RuntimeError(f"Safety abort: refusing to mirror into symlinked path: {dst_dir}")

    dst_dir.mkdir(parents=True, exist_ok=True)

    expected_dirs: set[str] = set()
    expected_files: set[str] = set()
    copied = 0
    up_to_date = 0
    total_files = 0

    for dirpath, dirnames, filenames in os.walk(src_dir, topdown=True, followlinks=False):
        dirnames[:] = [d for d in sorted(dirnames) if d not in SKIP_DIR_NAMES]
        rel_dir = Path(dirpath).relative_to(src_dir)
        if rel_dir != Path("."):
            expected_dirs.add(rel_dir.as_posix().lower())
            (dst_dir / rel_dir).mkdir(parents=True, exist_ok=True)
        for fname in sorted(filenames):
            src_file = Path(dirpath) / fname
            if not src_file.is_file() or src_file.is_symlink():
                continue
            rel_file = src_file.relative_to(src_dir)
            expected_files.add(rel_file.as_posix().lower())
            act = copy_if_changed(src_file, dst_dir / rel_file)
            total_files += 1
            if act == "copied":
                copied += 1
            else:
                up_to_date += 1

    removed_files = 0
    removed_dirs = 0
    for dirpath, dirnames, filenames in os.walk(dst_dir, topdown=False, followlinks=False):
        cur_dir = Path(dirpath)
        for fname in filenames:
            dst_file = cur_dir / fname
            rel_key = dst_file.relative_to(dst_dir).as_posix().lower()
            if rel_key not in expected_files:
                try:
                    os.unlink(dst_file)
                except PermissionError:
                    os.chmod(dst_file, 0o666)
                    os.unlink(dst_file)
                removed_files += 1
        for dname in dirnames:
            sub_dir = cur_dir / dname
            if sub_dir.is_symlink():
                continue
            rel_key = sub_dir.relative_to(dst_dir).as_posix().lower()
            if rel_key not in expected_dirs:
                try:
                    os.rmdir(sub_dir)
                    removed_dirs += 1
                except OSError:
                    pass

    return {
        "copied": copied,
        "up_to_date": up_to_date,
        "removed_files": removed_files,
        "removed_dirs": removed_dirs,
        "total_files": total_files,
    }


def cmd_status(game_dir: Path) -> int:
    exe = game_dir / "cossacks.exe"
    backup = game_dir / BACKUP_NAME
    win64_dir = game_dir / "win64"
    oc3_mods_dir = win64_dir / OC3_MODS_SUBDIR
    print("=== Steam Cossacks 3 Win64 Status ===")
    print(f"  Steam dir : {game_dir}")
    print(f"  cossacks.exe : {pe_arch_label(pe_machine(exe))} ({exe.stat().st_size if exe.is_file() else 0:,} bytes)")
    if exe.is_file():
        print(f"    SHA-256 : {sha256_file(exe)[:16]}...")
    print(f"  Backup    : {backup.name} -> {'PRESENT (' + pe_arch_label(pe_machine(backup)) + ')' if backup.is_file() else 'NONE'}")
    print(f"  win64/    : {'PRESENT' if win64_dir.is_dir() else 'ABSENT'}")
    if win64_dir.is_dir():
        for f in sorted(win64_dir.iterdir(), key=lambda p: p.name.lower()):
            if f.is_dir():
                child_count = sum(1 for p in f.rglob("*") if p.is_file())
                print(f"    - {f.name}/ ({child_count} file(s))")
            else:
                arch = f" [{pe_arch_label(pe_machine(f))}]" if f.suffix.lower() == ".dll" else ""
                print(f"    - {f.name} ({f.stat().st_size:,} bytes){arch}")
    if oc3_mods_dir.is_dir():
        hook_count, total_count = count_oc3_mod_files(oc3_mods_dir)
        extra = f", {total_count} total file(s)" if total_count != hook_count else ""
        print(f"  win64/oc3_mods/ : PRESENT ({hook_count} hook file(s){extra})")
    else:
        print("  win64/oc3_mods/ : ABSENT (0 hook files)")
    return 0


def cmd_install(
    game_dir: Path,
    src_exe: Path,
    runtime_dir: Path,
    with_steam_api64: bool,
    oc3_mods_dir: Path = DEFAULT_OC3_MODS_DIR,
) -> int:
    if not src_exe.is_file():
        raise FileNotFoundError(f"Win64 executable not found: {src_exe}. Build it first with tools/build_win64.py.")
    if pe_machine(src_exe) != 0x8664:
        raise RuntimeError(f"Expected 64-bit PE32+ executable at {src_exe}, got {pe_arch_label(pe_machine(src_exe))}.")

    dst_exe = game_dir / "cossacks.exe"
    backup = game_dir / BACKUP_NAME
    win64_dir = game_dir / "win64"

    # 1. Backup original Steam Win32 cossacks.exe once (NEVER overwrite backup!)
    if not backup.is_file():
        if not dst_exe.is_file():
            raise FileNotFoundError(f"Original Steam cossacks.exe not found at {dst_exe}")
        orig_arch = pe_machine(dst_exe)
        if orig_arch != 0x014C:
            print(f"[WARN] Existing cossacks.exe is {pe_arch_label(orig_arch)}, backing it up anyway.")
        shutil.copy2(dst_exe, backup)
        print(f"[OK] Backed up original Steam cossacks.exe -> {backup.name} ({pe_arch_label(orig_arch)})")
    else:
        print(f"[OK] Preserved existing original backup -> {backup.name} ({pe_arch_label(pe_machine(backup))})")

    # 2. Stage 64-bit audio & config runtime into win64/ (zero collision with 32-bit Steam DLLs)
    win64_dir.mkdir(parents=True, exist_ok=True)
    for name in RUNTIME_FILES:
        src = runtime_dir / name
        if not src.is_file():
            raise FileNotFoundError(f"Missing Win64 runtime file: {src}")
        if src.suffix.lower() == ".dll" and pe_machine(src) != 0x8664:
            raise RuntimeError(f"Refusing to stage non-64-bit DLL: {src}")
        act = copy_if_changed(src, win64_dir / name)
        print(f"[OK] win64/{name}: {act}")

    # 3. Optional Valve 64-bit steam_api64.dll for Steamworks overlay / lobby bridge
    if with_steam_api64:
        api64 = find_local_steam_api64(game_dir)
        if api64 is not None:
            act = copy_if_changed(api64, win64_dir / "steam_api64.dll")
            print(f"[OK] win64/steam_api64.dll: {act} (from {api64})")
        else:
            print("[INFO] No local steam_api64.dll found; Steam bridge will run in offline fallback mode.")

    # 3b. Mirror bundled native script mods (oc3_mods/) into win64/oc3_mods/
    if oc3_mods_dir.is_dir():
        stats = mirror_oc3_mods(oc3_mods_dir, win64_dir)
        hook_count, _ = count_oc3_mod_files(win64_dir / OC3_MODS_SUBDIR)
        print(
            f"[OK] win64/oc3_mods/: {stats['total_files']} file(s) "
            f"({hook_count} hook(s); {stats['copied']} copied, "
            f"{stats['up_to_date']} up-to-date, {stats['removed_files']} stale removed)"
        )
    else:
        print(f"[INFO] No bundled oc3_mods/ folder at {oc3_mods_dir}; skipping win64/oc3_mods/ staging.")

    # 4. Install cossacks64.exe as Steam's cossacks.exe
    act = copy_if_changed(src_exe, dst_exe)
    print(f"[OK] Installed Win64 cossacks.exe: {act} ({dst_exe.stat().st_size:,} bytes, SHA-256 {sha256_file(dst_exe)[:16]}...)")
    print("\nSteam is now configured to launch our Win64 Cossacks 3 build directly!")
    print("Original 32-bit DLLs, editor.exe, modman.exe, data/, dlcs/, and mods/ were NOT touched.")
    print("Run RESTORE_STEAM_ORIGINAL.bat at any time to restore original Steam cossacks.exe.")
    return 0


def cmd_restore(game_dir: Path) -> int:
    dst_exe = game_dir / "cossacks.exe"
    backup = game_dir / BACKUP_NAME
    win64_dir = game_dir / "win64"

    if not backup.is_file():
        print(f"[WARN] No backup found at {backup}. Nothing to restore (or already original).")
        return 1

    copy_if_changed(backup, dst_exe)
    print(f"[OK] Restored original Steam cossacks.exe from {backup.name} ({pe_arch_label(pe_machine(dst_exe))})")

    if win64_dir.is_dir():
        shutil.rmtree(win64_dir)
        print(f"[OK] Removed side-by-side directory {win64_dir}")
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description="Install/restore Win64 Cossacks 3 for Steam launch.")
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--install", action="store_true", help="Install Win64 cossacks64.exe into Steam.")
    group.add_argument("--restore", action="store_true", help="Restore original Steam Win32 cossacks.exe.")
    group.add_argument("--status", action="store_true", help="Show current Steam installation status.")
    parser.add_argument("--game-dir", type=Path, default=None, help="Path to Steam Cossacks 3 folder.")
    parser.add_argument("--exe", type=Path, default=DEFAULT_EXE, help="Path to compiled Win64 cossacks64.exe.")
    parser.add_argument("--runtime-dir", type=Path, default=DEFAULT_RUNTIME_DIR, help="Path to Win64 runtime DLLs.")
    parser.add_argument("--oc3-mods-dir", type=Path, default=DEFAULT_OC3_MODS_DIR, help="Path to bundled oc3_mods/ script hooks.")
    parser.add_argument("--no-steam-api64", action="store_true", help="Do not copy steam_api64.dll into win64/.")
    args = parser.parse_args()

    game_dir = find_steam_game_dir(args.game_dir)
    if args.status:
        return cmd_status(game_dir)
    if args.install:
        return cmd_install(game_dir, args.exe, args.runtime_dir, not args.no_steam_api64, args.oc3_mods_dir)
    if args.restore:
        return cmd_restore(game_dir)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except Exception as exc:
        print(f"[ERROR] {type(exc).__name__}: {exc}", file=sys.stderr)
        sys.exit(2)
