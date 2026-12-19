#!/usr/bin/env python3
"""Build the OpenCossacks3 installer (OpenCossacks3Updater.exe).

A small native Win64 GUI from tools/installer/ (WinAPI + GDI+, no .NET or
other runtime). Uses the same FPC 3.2.2 x86_64-win64 compiler as
build_win64.py; the version comes from cOpenCossacks3Version.

    python tools/build_installer.py [--fpc-root <Lazarus or FPC root>]

Without --fpc-root the local .local/fpc64 (or .local/lazarus64) is used, as in build_win64.py.
"""

from __future__ import annotations

import argparse
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "tools" / "installer"
DEFAULT_OUT = ROOT / ".local" / "build_installer" / "OpenCossacks3Updater.exe"
VERSION_RE = re.compile(r"cOpenCossacks3Version\s*=\s*'([^']+)'")

RC_TEMPLATE = """MAINICON ICON "installer.ico"
1 24 "installer.manifest"
HEADERART RCDATA "header_art.jpg"
LOGOART RCDATA "logo_wordmark.png"

1 VERSIONINFO
FILEVERSION {n0},{n1},{n2},0
PRODUCTVERSION {n0},{n1},{n2},0
FILEOS 0x40004
FILETYPE 0x1
BEGIN
  BLOCK "StringFileInfo"
  BEGIN
    BLOCK "040904B0"
    BEGIN
      VALUE "CompanyName", "OpenCossacks3 contributors"
      VALUE "FileDescription", "OpenCossacks3 Updater"
      VALUE "FileVersion", "{ver}"
      VALUE "InternalName", "OpenCossacks3Updater"
      VALUE "LegalCopyright", "MIT License, OpenCossacks3 contributors"
      VALUE "OriginalFilename", "OpenCossacks3Updater.exe"
      VALUE "ProductName", "OpenCossacks3"
      VALUE "ProductVersion", "{ver}"
    END
  END
  BLOCK "VarFileInfo"
  BEGIN
    VALUE "Translation", 0x409, 1200
  END
END
"""


def find_ppcx64(root: Path) -> Path:
    for rel in ("fpc/3.2.2/bin/x86_64-win64/ppcx64.exe", "bin/x86_64-win64/ppcx64.exe"):
        p = root / rel
        if p.is_file():
            return p
    raise SystemExit(f"[ERROR] ppcx64.exe not found under {root}")


def read_version() -> str:
    text = (ROOT / "src" / "engine_ext" / "XDiagnostics.pas").read_text(encoding="latin-1")
    m = VERSION_RE.search(text)
    if not m:
        raise SystemExit("[ERROR] cOpenCossacks3Version not found in XDiagnostics.pas")
    return m.group(1)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--fpc-root", type=Path, default=None,
                        help="Lazarus/FPC root with the x86_64-win64 compiler (default: .local/fpc64 or .local/lazarus64)")
    parser.add_argument("--output", type=Path, default=DEFAULT_OUT, help="output .exe path")
    parser.add_argument("--version", default=None,
                        help="override the version (testing the update check, e.g. 0.0.1)")
    args = parser.parse_args()

    if args.fpc_root is None:
        candidates = [ROOT / ".local" / "fpc64", ROOT / ".local" / "lazarus64"]
        args.fpc_root = next((c for c in candidates if c.is_dir()), candidates[0])
    ppcx64 = find_ppcx64(args.fpc_root.resolve())
    version = args.version or read_version()
    nums = (re.findall(r"\d+", version) + ["0", "0", "0"])[:3]

    out = args.output.resolve()
    work = out.parent / "src"
    obj = out.parent / "obj"
    if work.exists():
        shutil.rmtree(work)
    work.mkdir(parents=True)
    obj.mkdir(parents=True, exist_ok=True)
    for name in ("OC3Installer.lpr", "strings.inc", "installer.ico", "installer.manifest", "header_art.jpg", "logo_wordmark.png"):
        shutil.copy2(SRC / name, work / name)
    (work / "version.inc").write_text(f"const cVersion = '{version}';\n", encoding="ascii")
    (work / "installer.rc").write_text(
        RC_TEMPLATE.format(ver=version, n0=nums[0], n1=nums[1], n2=nums[2]), encoding="ascii")

    cmd = [
        str(ppcx64), "-Twin64", "-Px86_64", "-O2", "-WG", "-Xs", "-XX", "-CX", "-vewnq",
        f"-FU{obj}", f"-FE{work}", f"-o{work / 'OpenCossacks3Updater.exe'}",
        str(work / "OC3Installer.lpr"),
    ]
    print("Building OpenCossacks3Updater.exe v" + version)
    proc = subprocess.run(cmd, cwd=work, env={**__import__("os").environ,
                          "PATH": str(ppcx64.parent) + ";" + __import__("os").environ.get("PATH", "")})
    built = work / "OpenCossacks3Updater.exe"
    if proc.returncode != 0 or not built.is_file():
        print("[ERROR] installer build failed", file=sys.stderr)
        return proc.returncode or 1
    shutil.copy2(built, out)
    print(f"[OK] {out} ({out.stat().st_size:,} bytes)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
