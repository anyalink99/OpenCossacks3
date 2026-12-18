#!/usr/bin/env python3
"""Build Cossacks 3 (src/engine.dpr) for 64-bit Windows (x86_64-win64) using local FPC 3.2.2 + LCL.

Self-contained toolchain wrapper:
- Uses local FPC 3.2.2 + Lazarus LCL installed under .local/fpc64 (zero global PATH dependency).
- Outputs all build artifacts (.ppu, .o, .exe, logs, JSON diagnostics) to .local/build_win64/.
- Prints structured compiler diagnostics (error count, first failing unit, top error categories).
"""

from __future__ import annotations

import argparse
import collections
import json
import os
import re
import shutil
import subprocess
import sys
import time
from pathlib import Path
from typing import Any


ROOT = Path(__file__).resolve().parents[1]
DEFAULT_TARGET = ROOT / "src" / "engine.dpr"
DEFAULT_OUT_DIR = ROOT / ".local" / "build_win64"

# Priority order for source subdirectories under src/ (vendor/* precedes framework/game!)
PRIORITY_SRC_DIRS = [
    "resources",
    "compat",
    "win64",
    "fpc",
]
POST_VENDOR_SRC_DIRS = [
    "",
    "framework",
    "game",
]

# Prebuilt Lazarus 64-bit Windows LCL / LazUtils unit directories (relative to toolchain root)
LCL_UNIT_SUBDIRS = [
    Path("lcl/units/x86_64-win64"),
    Path("lcl/units/x86_64-win64/win32"),
    Path("components/lazutils/lib/x86_64-win64"),
    Path("components/freetype/lib/x86_64-win64"),
    Path("packager/units/x86_64-win64"),
    Path("components/lazcontrols/lib/x86_64-win64"),
]

# Regex for FPC diagnostic lines, e.g.:
#   C:\...\foo.pas(123,45) Error: (5000) Identifier not found "Bar"
#   foo.pas(12,3) Fatal: (10022) Can't find unit Foo used by Bar
#   Fatal: (1018) Compilation aborted
DIAG_LOC_RE = re.compile(
    r"^(?P<file>.+?)\((?P<line>\d+)(?:,(?P<col>\d+))?\)\s+"
    r"(?P<severity>Fatal|Error|Warning|Note|Hint):\s*"
    r"(?:\((?P<code>\d+)\)\s*)?(?P<message>.+)$"
)
DIAG_NOLOC_RE = re.compile(
    r"^(?P<severity>Fatal|Error|Warning|Note|Hint):\s*"
    r"(?:\((?P<code>\d+)\)\s*)?(?P<message>.+)$"
)
COMPILING_RE = re.compile(r"^(?:\(\d+\)\s+)?Compiling\s+(?P<file>.+)$")
COMPILED_SUMMARY_RE = re.compile(
    r"^(?:\(\d+\)\s+)?(?P<lines>\d+)\s+lines compiled,\s+(?P<secs>[0-9.]+)\s+sec"
)


def find_toolchain(override: Path | None) -> tuple[Path, Path]:
    """Locate local FPC/Lazarus root and ppcx64.exe."""
    candidates: list[Path] = []
    if override is not None:
        candidates.append(override.resolve())
    else:
        candidates.extend([
            ROOT / ".local" / "fpc64",
            ROOT / ".local" / "lazarus64",
        ])

    for root in candidates:
        for rel in (
            Path("fpc/3.2.2/bin/x86_64-win64/ppcx64.exe"),
            Path("bin/x86_64-win64/ppcx64.exe"),
        ):
            ppcx64 = root / rel
            if ppcx64.is_file():
                return root, ppcx64

    searched = ", ".join(str(c) for c in candidates)
    raise FileNotFoundError(
        f"Could not find local ppcx64.exe under [{searched}]. "
        "Install FPC 3.2.2 / Lazarus Win64 into .local/fpc64."
    )


def query_compiler_info(ppcx64: Path) -> dict[str, str]:
    """Query ppcx64.exe version, target CPU, and target OS."""
    proc = subprocess.run(
        [str(ppcx64), "-iV", "-iTP", "-iTO"],
        capture_output=True,
        text=True,
        check=False,
    )
    parts = proc.stdout.strip().split()
    return {
        "raw": proc.stdout.strip(),
        "version": parts[0] if len(parts) > 0 else "unknown",
        "target_cpu": parts[1] if len(parts) > 1 else "unknown",
        "target_os": parts[2] if len(parts) > 2 else "unknown",
    }


def discover_src_dirs(src_root: Path) -> list[Path]:
    """Collect src/ and all subdirectories in deterministic priority order (vendor/* before framework/game)."""
    ordered: list[Path] = []
    seen: set[Path] = set()

    for rel in PRIORITY_SRC_DIRS:
        p = (src_root / rel).resolve() if rel else src_root.resolve()
        if p.is_dir() and p not in seen:
            ordered.append(p)
            seen.add(p)

    post_paths = {
        ((src_root / rel).resolve() if rel else src_root.resolve())
        for rel in POST_VENDOR_SRC_DIRS
    }

    # Add vendor/** and other subdirectories ahead of framework/game
    extras: list[Path] = []
    for dirpath, dirnames, _ in os.walk(src_root):
        dirnames[:] = sorted(
            d for d in dirnames if not d.startswith(".") and d != "__pycache__"
        )
        p = Path(dirpath).resolve()
        if p not in seen and p not in post_paths:
            extras.append(p)
            seen.add(p)

    ordered.extend(sorted(extras, key=lambda x: str(x).lower()))

    for rel in POST_VENDOR_SRC_DIRS:
        p = (src_root / rel).resolve() if rel else src_root.resolve()
        if p.is_dir() and p not in seen:
            ordered.append(p)
            seen.add(p)

    return ordered


def discover_lcl_dirs(toolchain_root: Path, prefer_lcl_synedit: bool = False) -> list[Path]:
    """Collect existing prebuilt x86_64-win64 LCL / LazUtils directories."""
    dirs: list[Path] = []
    for rel in LCL_UNIT_SUBDIRS:
        p = (toolchain_root / rel).resolve()
        if p.is_dir():
            dirs.append(p)
    if prefer_lcl_synedit:
        syn = (toolchain_root / "components/synedit/units/x86_64-win64").resolve()
        if syn.is_dir():
            dirs.insert(0, syn)
    return dirs


def relpath_display(path_str: str, base_dir: Path | None = None) -> str:
    """Display path relative to repo root when possible."""
    try:
        raw = Path(path_str)
        if not raw.is_absolute() and base_dir is not None:
            p = (base_dir / raw).resolve()
        else:
            p = raw.resolve()
        return p.relative_to(ROOT).as_posix()
    except Exception:
        return path_str.replace("\\", "/")


def normalize_error_category(code: str | None, message: str) -> str:
    """Normalize a compiler error message into a groupable category."""
    norm = re.sub(r'"[^"]*"', '"<sym>"', message)
    norm = re.sub(r"'[^']*'", "'<sym>'", norm)
    norm = re.sub(r"\b0x[0-9A-Fa-f]+\b|\$[0-9A-Fa-f]+\b", "<hex>", norm)
    norm = re.sub(r"\b\d+\b", "<n>", norm)
    norm = re.sub(r"\s+", " ", norm).strip()
    if code:
        return f"({code}) {norm}"
    return norm


def parse_diagnostics(output: str, base_dir: Path | None = None) -> dict[str, Any]:
    """Parse FPC stdout/stderr into structured diagnostics."""
    diagnostics: list[dict[str, Any]] = []
    compiled_files: list[str] = []
    seen_compiled: set[str] = set()
    lines_compiled: int | None = None
    compiler_secs: float | None = None

    for raw_line in output.splitlines():
        line = raw_line.strip()
        if not line:
            continue

        m_comp = COMPILING_RE.match(line)
        if m_comp:
            cf = relpath_display(m_comp.group("file").strip(), base_dir=base_dir)
            if cf not in seen_compiled:
                compiled_files.append(cf)
                seen_compiled.add(cf)
            continue

        m_sum = COMPILED_SUMMARY_RE.match(line)
        if m_sum:
            lines_compiled = int(m_sum.group("lines"))
            compiler_secs = float(m_sum.group("secs"))
            continue

        m_loc = DIAG_LOC_RE.match(line)
        if m_loc:
            sev = m_loc.group("severity")
            code = m_loc.group("code")
            msg = m_loc.group("message").strip()
            file_disp = relpath_display(m_loc.group("file").strip(), base_dir=base_dir)
            diagnostics.append({
                "severity": sev,
                "file": file_disp,
                "line": int(m_loc.group("line")),
                "col": int(m_loc.group("col")) if m_loc.group("col") else None,
                "code": code,
                "message": msg,
                "category": normalize_error_category(code, msg),
            })
            continue

        m_noloc = DIAG_NOLOC_RE.match(line)
        if m_noloc:
            sev = m_noloc.group("severity")
            code = m_noloc.group("code")
            msg = m_noloc.group("message").strip()
            diagnostics.append({
                "severity": sev,
                "file": None,
                "line": None,
                "col": None,
                "code": code,
                "message": msg,
                "category": normalize_error_category(code, msg),
            })

    errors = [d for d in diagnostics if d["severity"] == "Error"]
    fatals = [d for d in diagnostics if d["severity"] == "Fatal"]
    warnings = [d for d in diagnostics if d["severity"] == "Warning"]
    notes = [d for d in diagnostics if d["severity"] == "Note"]
    hints = [d for d in diagnostics if d["severity"] == "Hint"]

    # Exclude generic trailing "Compilation aborted" / "There were N errors compiling module"
    actionable_failures = [
        d for d in diagnostics
        if d["severity"] in ("Error", "Fatal")
        and d["code"] not in ("1018", "10026")
        and not d["message"].startswith("Compilation aborted")
        and not d["message"].startswith("There were ")
    ]

    first_failure = actionable_failures[0] if actionable_failures else (
        fatals[0] if fatals else None
    )
    first_failing_unit = first_failure["file"] if first_failure else None

    cat_counts: collections.Counter[str] = collections.Counter()
    cat_examples: dict[str, dict[str, Any]] = {}
    unit_counts: collections.Counter[str] = collections.Counter()

    for d in actionable_failures:
        cat = d["category"]
        cat_counts[cat] += 1
        if cat not in cat_examples:
            cat_examples[cat] = d
        if d["file"]:
            unit_counts[d["file"]] += 1

    top_categories = [
        {
            "category": cat,
            "count": count,
            "example": cat_examples[cat],
        }
        for cat, count in cat_counts.most_common(15)
    ]

    failing_units = [
        {"unit": unit, "error_count": count}
        for unit, count in unit_counts.most_common(15)
    ]

    return {
        "counts": {
            "errors": len(errors),
            "fatals": len(fatals),
            "actionable_failures": len(actionable_failures),
            "warnings": len(warnings),
            "notes": len(notes),
            "hints": len(hints),
            "units_touched": len(compiled_files),
        },
        "lines_compiled": lines_compiled,
        "compiler_secs": compiler_secs,
        "first_failing_unit": first_failing_unit,
        "first_failure": first_failure,
        "failing_units": failing_units,
        "top_categories": top_categories,
        "compiled_files": compiled_files,
        "actionable_failures": actionable_failures,
    }


def format_location(d: dict[str, Any]) -> str:
    if not d.get("file"):
        return "<global>"
    if d.get("line") is not None and d.get("col") is not None:
        return f"{d['file']}({d['line']},{d['col']})"
    if d.get("line") is not None:
        return f"{d['file']}({d['line']})"
    return str(d["file"])


def write_build_info(unit_dir: Path, exe_dir: Path) -> str:
    """Write oc3_buildinfo.inc (included by XDiagnostics and XCrashGuard) and
    exe/buildid.txt. The id is the commit, '-dirty' for uncommitted changes,
    and the UTC build time, so every build gets its own."""
    def git(*a: str) -> str:
        try:
            r = subprocess.run(["git", *a], cwd=str(ROOT), capture_output=True,
                               text=True, check=False)
            return r.stdout.strip() if r.returncode == 0 else ""
        except OSError:
            return ""

    commit = git("rev-parse", "--short=10", "HEAD") or "nogit"
    if commit != "nogit" and git("status", "--porcelain", "--untracked-files=no"):
        commit += "-dirty"
    build_id = f"{commit} {time.strftime('%Y-%m-%d %H:%M:%S', time.gmtime())} UTC"
    (unit_dir / "oc3_buildinfo.inc").write_text(
        "{ Generated by tools/build_win64.py for every build. }\n"
        f"cOC3BuildId = '{build_id}';\n",
        encoding="ascii",
    )
    (exe_dir / "buildid.txt").write_text(build_id + "\n", encoding="ascii")
    return build_id


def build_command(
    ppcx64: Path,
    target: Path,
    exe_dir: Path,
    unit_dir: Path,
    src_dirs: list[Path],
    lcl_dirs: list[Path],
    args: argparse.Namespace,
) -> list[str]:
    opt_level = args.opt if args.opt is not None else ("1" if args.debug else "3")

    cmd: list[str] = [
        str(ppcx64),
        "-Px86_64",
        "-Twin64",
        "-Mdelphi",
        f"-O{opt_level}",
        f"-Cp{args.cpu}",
        f"-Op{args.opt_cpu}",
        "-CfSSE64",
        "-Si",
        "-dLCL",
        "-dLCLwin32",
        "-vbq",
        f"-Se{args.max_errors}",
        f"-FE{exe_dir}",
        f"-FU{unit_dir}",
    ]

    # Build id for error and crash logs (see write_build_info)
    cmd.append(f"-Fi{unit_dir}")
    cmd.append("-dOC3_BUILDINFO")

    if args.debug:
        # Debug profile: keep DWARF/lineinfo intact (override fpc.cfg's default -Xs).
        cmd.extend(["-g", "-gl", "-Xs-"])
    else:
        # Release profile (default): maximum safe runtime performance with zero
        # debug/runtime-check overhead; keep broadly compatible baseline x86-64 SSE2.
        cmd.extend([
            "-Cr-",
            "-Co-",
            "-Ci-",
            "-Ct-",
            "-Sa-",
            "-g-",
            "-Xs",
        ])
        if not args.no_smartlink:
            cmd.extend(["-CX", "-XX"])
        if args.symbols:
            # Same code, plus DWARF debug info moved by the linker into a
            # separate <exe>.dbg file (the exe only keeps a link to it), so
            # addresses in error logs and dumps can be turned into
            # function/file/line with tools/resolve_stack.py.
            cmd.extend(["-g", "-Xs-", "-Xg"])

    if not args.no_map:
        cmd.append("-Xm")

    if args.clean:
        cmd.append("-B")

    if args.output:
        cmd.append(f"-o{args.output.resolve()}")
    elif target.name.lower() == "engine.dpr":
        cmd.append(f"-o{(exe_dir / 'cossacks64.exe').resolve()}")

    for sym in args.define:
        cmd.append(f"-d{sym}")

    # Prefer LCL synedit if explicitly requested
    if args.prefer_lcl_synedit:
        syn = lcl_dirs[0] if lcl_dirs and "synedit" in str(lcl_dirs[0]).lower() else None
        if syn:
            cmd.append(f"-Fu{syn}")

    for d in src_dirs:
        cmd.append(f"-Fu{d}")
        cmd.append(f"-Fi{d}")

    for d in lcl_dirs:
        cmd.append(f"-Fu{d}")

    for extra in args.extra_flag:
        cmd.append(extra)

    cmd.append(str(target))
    return cmd


def print_summary(report: dict[str, Any], show_errors: int) -> None:
    tc = report["toolchain"]
    res = report["result"]
    diag = report["diagnostics"]
    counts = diag["counts"]

    status = "SUCCESS" if res["exit_code"] == 0 else "FAILED"
    print(f"=== Win64 FPC Build: {status} ===")
    print(
        f"Toolchain : ppcx64 {tc['version']} ({tc['target_cpu']}-{tc['target_os']}) "
        f"[{tc['ppcx64']}]"
    )
    print(f"Target    : {report['target']}")
    if res.get("profile"):
        print(f"Profile   : {res['profile']}")
    print(
        f"Timing    : {res['wall_secs']:.2f}s | exit={res['exit_code']} | "
        f"units_touched={counts['units_touched']}"
    )
    print(
        f"Counts    : errors={counts['errors']} fatals={counts['fatals']} "
        f"warnings={counts['warnings']} notes={counts['notes']}"
    )

    if res["exit_code"] == 0 and res.get("output_exe"):
        print(f"Output    : {res['output_exe']}")
    if res["exit_code"] == 0 and res.get("output_map"):
        print(f"Map       : {res['output_map']}")

    if diag["first_failing_unit"] or diag["first_failure"]:
        ff = diag["first_failure"]
        loc = format_location(ff)
        code = f"({ff['code']}) " if ff.get("code") else ""
        print(f"First fail: {diag['first_failing_unit'] or '<global>'}")
        print(f"  -> {loc} {ff['severity']}: {code}{ff['message']}")

    if diag["failing_units"]:
        print("\nFailing units:")
        for item in diag["failing_units"][:10]:
            print(f"  {item['error_count']:4d}  {item['unit']}")

    if diag["top_categories"]:
        print("\nTop error categories:")
        for item in diag["top_categories"][:10]:
            ex = item["example"]
            print(f"  {item['count']:4d}  {item['category']}")
            print(f"        e.g. {format_location(ex)}: {ex['message']}")

    if show_errors > 0 and diag["actionable_failures"]:
        shown = diag["actionable_failures"][:show_errors]
        total = len(diag["actionable_failures"])
        print(f"\nFirst {len(shown)} of {total} actionable errors/fatals:")
        for d in shown:
            code = f"({d['code']}) " if d.get("code") else ""
            print(f"  {format_location(d)} {d['severity']}: {code}{d['message']}")

    print(f"\nLog       : {report['log_file']}")
    print(f"JSON      : {report['json_file']}")


def parse_args(argv: list[str]) -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Build Cossacks 3 for x86_64-win64 with local FPC 3.2.2 + LCL."
    )
    parser.add_argument(
        "target",
        nargs="?",
        type=Path,
        default=DEFAULT_TARGET,
        help="Delphi/Pascal program or unit to compile (default: src/engine.dpr).",
    )
    parser.add_argument(
        "--fpc-root",
        type=Path,
        default=None,
        help="Override local FPC/Lazarus root (default: .local/fpc64).",
    )
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=DEFAULT_OUT_DIR,
        help="Build output directory (default: .local/build_win64).",
    )
    parser.add_argument(
        "--output",
        "-o",
        type=Path,
        default=None,
        help="Explicit output executable path.",
    )
    parser.add_argument(
        "--opt",
        choices=("0", "1", "2", "3"),
        default=None,
        help="FPC optimization level -O<N> (default: 3 in release, 1 with --debug).",
    )
    parser.add_argument(
        "--cpu",
        choices=("ATHLON64", "COREI", "COREAVX", "COREAVX2"),
        default="ATHLON64",
        help="Target x86-64 ISA -Cp<CPU> (default: ATHLON64 for universal x86-64 SSE2 compatibility).",
    )
    parser.add_argument(
        "--opt-cpu",
        choices=("ATHLON64", "COREI", "COREAVX", "COREAVX2"),
        default="COREAVX",
        help="Target CPU scheduling model -Op<CPU> (default: COREAVX; does not require AVX ISA).",
    )
    parser.add_argument(
        "--symbols",
        action="store_true",
        help="Release build that also writes the debug info to a separate <exe>.dbg "
             "(for tools/resolve_stack.py); the exe's code is the same.",
    )
    parser.add_argument(
        "--debug",
        action="store_true",
        help="Build debug binary (-O1 -g -gl -Xs-, disables release check-stripping/smartlinking).",
    )
    parser.add_argument(
        "--no-smartlink",
        action="store_true",
        help="Disable smartlinking (-CX -XX) in release builds.",
    )
    parser.add_argument(
        "--no-map",
        action="store_true",
        help="Disable linker .map file generation (-Xm).",
    )
    parser.add_argument(
        "--clean",
        action="store_true",
        help="Wipe unit cache (.ppu/.o) and pass -B to rebuild all units.",
    )
    parser.add_argument(
        "--max-errors",
        type=int,
        default=50,
        help="Stop after N errors in a unit (-Se<N>, default: 50).",
    )
    parser.add_argument(
        "--define",
        "-D",
        action="append",
        default=[],
        help="Additional conditional define (-dSYMBOL); repeatable.",
    )
    parser.add_argument(
        "--extra-flag",
        action="append",
        default=[],
        help="Additional raw flag passed directly to ppcx64; repeatable.",
    )
    parser.add_argument(
        "--prefer-lcl-synedit",
        action="store_true",
        help="Prefer Lazarus 64-bit SynEdit units ahead of src/vendor/synedit.",
    )
    parser.add_argument(
        "--show-errors",
        type=int,
        default=15,
        help="Number of individual errors to display in summary (default: 15).",
    )
    parser.add_argument(
        "--verbose",
        "-v",
        action="store_true",
        help="Stream/print full raw compiler output.",
    )
    parser.add_argument(
        "--json",
        action="store_true",
        help="Print structured JSON diagnostics to stdout instead of text summary.",
    )
    return parser.parse_args(argv)


def main(argv: list[str] | None = None) -> int:
    args = parse_args(sys.argv[1:] if argv is None else argv)

    target = args.target if args.target.is_absolute() else (ROOT / args.target)
    target = target.resolve()
    if not target.is_file():
        print(f"ERROR: Target file not found: {target}", file=sys.stderr)
        return 2

    toolchain_root, ppcx64 = find_toolchain(args.fpc_root)
    tc_info = query_compiler_info(ppcx64)

    out_dir = args.out_dir if args.out_dir.is_absolute() else (ROOT / args.out_dir)
    out_dir = out_dir.resolve()
    exe_dir = out_dir / "exe"
    unit_dir = out_dir / "units"
    log_file = out_dir / "build.log"
    json_file = out_dir / "diagnostics.json"

    if args.clean and unit_dir.exists():
        shutil.rmtree(unit_dir)
    exe_dir.mkdir(parents=True, exist_ok=True)
    unit_dir.mkdir(parents=True, exist_ok=True)

    src_root = ROOT / "src"
    src_dirs = discover_src_dirs(src_root)
    lcl_dirs = discover_lcl_dirs(toolchain_root, prefer_lcl_synedit=args.prefer_lcl_synedit)
    build_id = write_build_info(unit_dir, exe_dir)
    print(f"Build id  : {build_id}")

    cmd = build_command(
        ppcx64=ppcx64,
        target=target,
        exe_dir=exe_dir,
        unit_dir=unit_dir,
        src_dirs=src_dirs,
        lcl_dirs=lcl_dirs,
        args=args,
    )

    # Prepend toolchain bin dir to child process PATH only (no global mutation)
    env = os.environ.copy()
    env["PATH"] = str(ppcx64.parent) + os.pathsep + env.get("PATH", "")

    t0 = time.monotonic()
    proc = subprocess.run(
        cmd,
        cwd=str(src_root),
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
        encoding="utf-8",
        errors="replace",
        check=False,
    )
    elapsed = time.monotonic() - t0

    raw_output = proc.stdout or ""
    log_file.write_text(raw_output, encoding="utf-8")

    diag = parse_diagnostics(raw_output, base_dir=src_root)

    expected_exe: Path | None = None
    if args.output:
        expected_exe = args.output.resolve()
    elif target.name.lower() == "engine.dpr":
        expected_exe = exe_dir / "cossacks64.exe"
    elif target.suffix.lower() in (".dpr", ".lpr", ".pp"):
        expected_exe = exe_dir / f"{target.stem}.exe"

    output_exe_str = (
        relpath_display(str(expected_exe))
        if expected_exe and expected_exe.is_file() and proc.returncode == 0
        else None
    )
    expected_map = expected_exe.with_suffix(".map") if expected_exe else None
    output_map_str = (
        relpath_display(str(expected_map))
        if expected_map and expected_map.is_file() and proc.returncode == 0
        else None
    )

    eff_opt = args.opt if args.opt is not None else ("1" if args.debug else "3")
    profile_mode = "debug" if args.debug else "release"
    profile_desc = f"{profile_mode} (-O{eff_opt} -Cp{args.cpu} -Op{args.opt_cpu} -CfSSE64)"

    report = {
        "toolchain": {
            "root": relpath_display(str(toolchain_root)),
            "ppcx64": relpath_display(str(ppcx64)),
            "version": tc_info["version"],
            "target_cpu": tc_info["target_cpu"],
            "target_os": tc_info["target_os"],
            "lcl_unit_dirs": [relpath_display(str(p)) for p in lcl_dirs],
        },
        "target": relpath_display(str(target)),
        "command": cmd,
        "log_file": relpath_display(str(log_file)),
        "json_file": relpath_display(str(json_file)),
        "result": {
            "exit_code": proc.returncode,
            "wall_secs": round(elapsed, 3),
            "profile": profile_desc,
            "output_exe": output_exe_str,
            "output_map": output_map_str,
        },
        "diagnostics": diag,
    }
    json_file.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")

    if args.verbose:
        print(raw_output)

    if args.json:
        print(json.dumps(report, indent=2))
    else:
        print_summary(report, show_errors=args.show_errors)

    return proc.returncode


if __name__ == "__main__":
    raise SystemExit(main())
