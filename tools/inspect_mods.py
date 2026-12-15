#!/usr/bin/env python3
"""Read-only Mod Inspector & Cross-Mod Conflict Matrix CLI for Cossacks 3 (Act 2).

Strictly read-only when inspecting a mods directory (e.g., ``mods/`` or Steam
Workshop ``steamapps/workshop/content/333420/``). Never creates, edits, or
deletes files inside an inspected mods tree.

Features
--------
- Discovers modern Act 2 ``mod.ini`` manifests (INI sections), legacy Cossacks 3
  ``mod.ini`` files (``section.begin`` / ``struct.begin`` ``TOSWParserEx`` format),
  and legacy manifest-less mod folders containing ``data/``, ``scripts/``,
  ``.script``, or ``.pak`` payloads.
- Respects ``mods.ini`` load order and disabled flags when present, falling back
  to manifest ``priority`` / ``load_order`` and deterministic folder ordering.
- Inspects ``.script`` / ``.inc`` / ``dmscript.global`` / ``dmscript.source``
  files, ``data/...`` VFS overrides, native C-ABI ``.dll`` plugins, and
  read-only ``OSWPak`` (``PACK`` / ``PACZ``, plain or XOR-encrypted) ``.pak``
  archive tables.
- Computes a cross-mod file conflict matrix (case-insensitive normalized VFS
  paths, matching ``TOSWModLibrary.FileExists``) with severity ratings and
  winning-mod resolution.
- Supports ``--mods-dir``, ``--recursive``, ``--json``, ``--check-conflicts``,
  and ``--self-test`` (isolated temporary fixture in ``.local/tmp_a38``).
"""

from __future__ import annotations

import argparse
import configparser
import contextlib
import hashlib
import io
import json
import os
import re
import shutil
import struct
import sys
from collections import defaultdict
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any

# Exit codes
EXIT_OK = 0
EXIT_ERROR = 1
EXIT_CONFLICTS = 2

# OSWPak XOR table from src/framework/OSWPak.pas (PakKey)
OSW_PAK_XOR_KEY = bytes(
    [
        0x98, 0x83, 0x84, 0x8E, 0x82, 0x9F, 0x83, 0x92,
        0x9E, 0x83, 0x82, 0x9A, 0x8F, 0x84, 0x9F, 0x89,
    ]
)
OSW_PAK_HEADER_FMT = "<4siqq"  # Signature[4], Encrypted:i32, TableOffset:i64, EntryCount:i64
OSW_PAK_HEADER_SIZE = struct.calcsize(OSW_PAK_HEADER_FMT)  # 24 bytes
OSW_PAK_ENTRY_FMT = "<qqii"  # Offset:i64, Size:i64, NameLength:i32, Flags:i32
OSW_PAK_ENTRY_SIZE = struct.calcsize(OSW_PAK_ENTRY_FMT)  # 24 bytes
OSW_PAK_MAX_ENTRIES = 500_000
OSW_PAK_MAX_NAME_LEN = 4096

SCRIPT_EXTENSIONS = {".script", ".inc"}
SCRIPT_SPECIAL_NAMES = {"dmscript.global", "dmscript.source"}
HIGH_RISK_DATA_EXTENSIONS = {".cfg", ".lib", ".aix"}
IGNORED_DIR_NAMES = {".git", ".hg", ".svn", "__pycache__", ".vscode", ".idea"}
IGNORED_FILE_NAMES = {".ds_store", "thumbs.db", "desktop.ini"}
METADATA_ROOT_FILES = {"mod.ini", "mods.ini", "load_order.ini", "preview.jpg", "preview.png"}
MOD_PAYLOAD_DIRS = {"data", "scripts", "plugins", "bin"}
MOD_PAYLOAD_EXTS = {".script", ".inc", ".pak", ".dll"}


@dataclass
class PakInfo:
    rel_path: str
    size_bytes: int
    signature: str = ""
    encrypted: bool = False
    entry_count: int = 0
    entries: list[str] = field(default_factory=list)
    parse_error: str | None = None


@dataclass
class ModEntry:
    mod_id: str
    name: str
    folder_name: str
    path: str
    manifest_format: str  # "modern_ini", "legacy_osw", "legacy_folder"
    enabled: bool = True
    load_order: int = 0
    priority: int | None = None
    version: str = ""
    author: str = ""
    description: str = ""
    published_file_id: int = 0
    is_workshop: bool = False
    tags: list[str] = field(default_factory=list)
    min_engine_version: str = ""
    dependencies: list[str] = field(default_factory=list)
    load_after: list[str] = field(default_factory=list)
    declared_conflicts: list[str] = field(default_factory=list)
    declared_dlls: list[str] = field(default_factory=list)
    scripts: list[str] = field(default_factory=list)
    data_overrides: list[str] = field(default_factory=list)
    paks: list[PakInfo] = field(default_factory=list)
    native_dlls: list[str] = field(default_factory=list)
    other_files: list[str] = field(default_factory=list)
    total_files: int = 0
    total_bytes: int = 0
    # canonical_vfs_path -> (display_rel_path, source_kind)
    vfs_files: dict[str, tuple[str, str]] = field(default_factory=dict)
    warnings: list[str] = field(default_factory=list)


@dataclass
class ConflictProvider:
    mod_id: str
    mod_name: str
    folder_name: str
    load_order: int
    enabled: bool
    original_path: str
    source: str  # "loose" or "pak:<rel_path>"


@dataclass
class FileConflict:
    canonical_path: str
    category: str  # "script", "data", "pak", "pak_entry", "dll", "other"
    severity: str  # "HIGH", "MEDIUM", "LOW"
    active: bool
    winner_mod_id: str | None
    winner_mod_name: str | None
    providers: list[ConflictProvider] = field(default_factory=list)


@dataclass
class PairConflictSummary:
    mod_a_id: str
    mod_a_name: str
    mod_b_id: str
    mod_b_name: str
    active: bool
    total_conflicts: int
    script_conflicts: int
    data_conflicts: int
    pak_conflicts: int
    other_conflicts: int
    sample_paths: list[str] = field(default_factory=list)


def _read_text_ro(path: Path) -> str:
    """Read a text file strictly read-only with UTF-8 / CP1251 / Latin-1 fallback."""
    raw = path.read_bytes()
    for enc in ("utf-8-sig", "utf-8", "cp1251", "latin-1"):
        try:
            return raw.decode(enc)
        except UnicodeDecodeError:
            continue
    return raw.decode("latin-1", errors="replace")


def normalize_vfs_path(path_str: str) -> str:
    """Normalize a VFS relative path the way OSWMod/OSWPak compares it (case-insensitive)."""
    cleaned = path_str.replace("\\", "/").strip()
    while cleaned.startswith("./"):
        cleaned = cleaned[2:]
    cleaned = re.sub(r"/+", "/", cleaned).lstrip("/")
    return cleaned.lower()


def display_rel_path(path_str: str) -> str:
    """Display-friendly forward-slash relative path preserving original case."""
    cleaned = path_str.replace("\\", "/").strip()
    while cleaned.startswith("./"):
        cleaned = cleaned[2:]
    return re.sub(r"/+", "/", cleaned).lstrip("/")


def _xor_oswpak_bytes(data: bytes, start_offset: int) -> bytes:
    """Decrypt/encrypt OSWPak table bytes using the 16-byte rotating XOR key."""
    key = OSW_PAK_XOR_KEY
    out = bytearray(len(data))
    off = start_offset
    for i, b in enumerate(data):
        out[i] = b ^ key[off & 15]
        off += 1
    return bytes(out)


def inspect_osw_pak_readonly(pak_path: Path, rel_path: str) -> PakInfo:
    """Read-only parser for Cossacks 3 OSWPak (PACK/PACZ) archive entry tables."""
    size_bytes = pak_path.stat().st_size
    info = PakInfo(rel_path=rel_path, size_bytes=size_bytes)
    if size_bytes < OSW_PAK_HEADER_SIZE:
        info.parse_error = f"file too small for OSWPak header ({size_bytes} bytes)"
        return info

    try:
        with pak_path.open("rb") as fh:
            hdr_bytes = fh.read(OSW_PAK_HEADER_SIZE)
            sig_raw, encrypted_flag, table_offset, entry_count = struct.unpack(
                OSW_PAK_HEADER_FMT, hdr_bytes
            )
            try:
                sig = sig_raw.decode("ascii")
            except UnicodeDecodeError:
                sig = repr(sig_raw)
            info.signature = sig
            info.encrypted = encrypted_flag > 0

            if sig not in ("PACK", "PACZ"):
                info.parse_error = f"unrecognized .pak signature {sig!r} (expected 'PACK' or 'PACZ')"
                return info
            if entry_count < 0 or entry_count > OSW_PAK_MAX_ENTRIES:
                info.parse_error = f"implausible .pak entry_count={entry_count}"
                return info
            if table_offset < OSW_PAK_HEADER_SIZE or table_offset > size_bytes:
                info.parse_error = f"table_offset={table_offset} out of file bounds ({size_bytes})"
                return info

            info.entry_count = int(entry_count)
            fh.seek(table_offset)
            table_pos = 0
            entries: list[str] = []
            for idx in range(info.entry_count):
                entry_raw = fh.read(OSW_PAK_ENTRY_SIZE)
                if len(entry_raw) < OSW_PAK_ENTRY_SIZE:
                    info.parse_error = f"truncated entry header at index {idx}"
                    break
                if info.encrypted:
                    entry_raw = _xor_oswpak_bytes(entry_raw, table_pos)
                table_pos += OSW_PAK_ENTRY_SIZE
                _off, _sz, name_len, _flags = struct.unpack(OSW_PAK_ENTRY_FMT, entry_raw)
                if name_len < 0 or name_len > OSW_PAK_MAX_NAME_LEN:
                    info.parse_error = f"invalid entry name length {name_len} at index {idx}"
                    break
                name_raw = fh.read(name_len) if name_len > 0 else b""
                if len(name_raw) < name_len:
                    info.parse_error = f"truncated entry name at index {idx}"
                    break
                if info.encrypted and name_len > 0:
                    name_raw = _xor_oswpak_bytes(name_raw, table_pos)
                table_pos += name_len
                entry_name = name_raw.decode("utf-8", errors="replace").strip("\x00")
                if entry_name:
                    entries.append(display_rel_path(entry_name))
            info.entries = entries
    except OSError as exc:
        info.parse_error = f"I/O error reading .pak: {exc}"
    return info


def _parse_bool(value: str, default: bool = True) -> bool:
    low = value.strip().lower()
    if low in ("1", "true", "yes", "on", "enabled"):
        return True
    if low in ("0", "false", "no", "off", "disabled"):
        return False
    return default


def _split_list(value: str) -> list[str]:
    if not value.strip():
        return []
    return [item.strip() for item in re.split(r"[,;]+", value) if item.strip()]


def parse_legacy_osw_mod_ini(text: str) -> dict[str, Any]:
    """Parse legacy Cossacks 3 TOSWParserEx mod.ini (section.begin / struct.begin)."""
    result: dict[str, Any] = {}
    in_desc = False
    desc_lines: list[str] = []

    for raw_line in text.splitlines():
        line = raw_line.strip()
        if not line or line.startswith("//"):
            continue
        low = line.lower()
        if low in ("section.begin", "section.end"):
            continue
        if low.startswith("description") and "struct.begin" in low:
            in_desc = True
            continue
        if low == "struct.end":
            in_desc = False
            continue
        if in_desc:
            if "=" in line:
                _, val = line.split("=", 1)
                cleaned = val.strip().lstrip(";").strip()
                if cleaned:
                    desc_lines.append(cleaned)
            continue
        if "=" in line:
            key, val = line.split("=", 1)
            k = key.strip().lower().rstrip(":")
            v = val.strip()
            result[k] = v

    if desc_lines:
        result["description"] = "\n".join(desc_lines)
    return result


def parse_modern_mod_ini(text: str) -> dict[str, Any]:
    """Parse modern Act 2 INI mod.ini ([mod] / [manifest] / [native] / flat key=value)."""
    cp = configparser.ConfigParser(interpolation=None, strict=False)
    # Support flat key=value manifests without a [section] header by prepending [mod]
    has_section = any(
        line.strip().startswith("[") and line.strip().endswith("]")
        for line in text.splitlines()
        if line.strip() and not line.strip().startswith(("#", ";"))
    )
    parse_text = text if has_section else f"[mod]\n{text}"
    cp.read_string(parse_text)

    merged: dict[str, str] = {}
    # Order sections so [mod] / [manifest] take precedence on shared keys
    section_order = list(cp.sections())
    preferred = [s for s in section_order if s.lower() in ("mod", "manifest", "metadata")]
    others = [s for s in section_order if s not in preferred]
    for sec in others + preferred:
        for k, v in cp.items(sec):
            merged[k.strip().lower()] = v.strip()
    return merged


def parse_mod_ini(mod_ini_path: Path) -> tuple[str, dict[str, Any]]:
    """Detect and parse either legacy OSW mod.ini or modern Act 2 INI mod.ini."""
    text = _read_text_ro(mod_ini_path)
    if re.search(r"^\s*section\.begin\b", text, re.IGNORECASE | re.MULTILINE):
        return "legacy_osw", parse_legacy_osw_mod_ini(text)
    return "modern_ini", parse_modern_mod_ini(text)


def parse_mods_ini(mods_dir: Path) -> dict[str, tuple[int, bool]]:
    """Parse mods.ini load order & disabled flags (legacy OSW or modern INI).

    Returns mapping: normalized_dir_or_name -> (order_index, enabled_bool).
    """
    candidates = [mods_dir / "mods.ini", mods_dir / "load_order.ini"]
    ini_path = next((p for p in candidates if p.is_file()), None)
    if ini_path is None:
        return {}

    text = _read_text_ro(ini_path)
    order_map: dict[str, tuple[int, bool]] = {}

    if re.search(r"^\s*section\.begin\b", text, re.IGNORECASE | re.MULTILINE):
        # Legacy TOSWModLibrary.SaveToFile format:
        #   [*] : struct.begin
        #      dir = mods\MyMod
        #      dis = false
        #   struct.end
        blocks = re.findall(
            r"\[\*\]\s*:\s*struct\.begin(.*?)struct\.end",
            text,
            re.IGNORECASE | re.DOTALL,
        )
        for idx, block in enumerate(blocks):
            dir_val = ""
            dis_val = False
            for line in block.splitlines():
                if "=" not in line:
                    continue
                k, v = line.split("=", 1)
                kl = k.strip().lower()
                if kl == "dir":
                    dir_val = v.strip()
                elif kl == "dis":
                    dis_val = _parse_bool(v, default=False)
            if dir_val:
                leaf = Path(dir_val.replace("\\", "/")).name.lower()
                order_map[leaf] = (idx, not dis_val)
        return order_map

    # Modern Act 2 mods.ini / load_order.ini format:
    # [load_order]
    # mod_a = enabled
    # mod_b = disabled
    try:
        cp = configparser.ConfigParser(interpolation=None, strict=False)
        has_sec = any(
            line.strip().startswith("[") and line.strip().endswith("]")
            for line in text.splitlines()
            if line.strip() and not line.strip().startswith(("#", ";"))
        )
        cp.read_string(text if has_sec else f"[load_order]\n{text}")
        idx = 0
        for sec in cp.sections():
            for key, val in cp.items(sec):
                k = key.strip().lower()
                enabled = _parse_bool(val, default=True)
                order_map[k] = (idx, enabled)
                idx += 1
    except configparser.Error:
        pass
    return order_map


def is_mod_directory(candidate: Path) -> bool:
    """Return True if candidate looks like a Cossacks 3 mod directory."""
    if not candidate.is_dir():
        return False
    if candidate.name.lower() in IGNORED_DIR_NAMES:
        return False
    if (candidate / "mod.ini").is_file():
        return True
    try:
        for child in candidate.iterdir():
            low = child.name.lower()
            if child.is_dir() and low in MOD_PAYLOAD_DIRS:
                return True
            if child.is_file() and child.suffix.lower() in MOD_PAYLOAD_EXTS:
                return True
            if child.is_file() and low in SCRIPT_SPECIAL_NAMES:
                return True
    except OSError:
        return False
    return False


def discover_mod_directories(mods_dir: Path, recursive: bool = False) -> list[Path]:
    """Discover mod directories read-only under mods_dir."""
    if not mods_dir.exists() or not mods_dir.is_dir():
        return []

    # Single-mod directory passed directly
    if (mods_dir / "mod.ini").is_file():
        return [mods_dir]

    found: list[Path] = []
    if not recursive:
        for child in sorted(mods_dir.iterdir(), key=lambda p: p.name.lower()):
            if is_mod_directory(child):
                found.append(child)
        return found

    # Recursive walk: stop descending once a mod root is found
    for root, dirs, files in os.walk(mods_dir):
        root_path = Path(root)
        dirs[:] = sorted(
            d for d in dirs if d.lower() not in IGNORED_DIR_NAMES
        )
        if root_path == mods_dir:
            continue
        if is_mod_directory(root_path):
            found.append(root_path)
            dirs[:] = []  # Do not descend inside a discovered mod
    return sorted(found, key=lambda p: str(p).lower())


def classify_vfs_path(canonical_path: str, source: str) -> tuple[str, str]:
    """Classify a canonical relative path into (category, conflict_severity)."""
    base_name = canonical_path.rsplit("/", 1)[-1]
    ext = Path(base_name).suffix.lower()

    if source.startswith("pak:"):
        if ext in SCRIPT_EXTENSIONS or base_name in SCRIPT_SPECIAL_NAMES:
            return "script", "HIGH"
        return "pak_entry", "MEDIUM"

    if ext == ".pak":
        return "pak", "MEDIUM"
    if ext in SCRIPT_EXTENSIONS or base_name in SCRIPT_SPECIAL_NAMES:
        return "script", "HIGH"
    if ext == ".dll":
        return "dll", "HIGH"
    if canonical_path.startswith("data/") or canonical_path.startswith("scripts/"):
        if ext in HIGH_RISK_DATA_EXTENSIONS:
            return "data", "HIGH"
        return "data", "MEDIUM"
    return "other", "LOW"


def inspect_single_mod(
    mod_dir: Path,
    mods_ini_order: dict[str, tuple[int, bool]],
) -> ModEntry:
    """Inspect a single mod directory strictly read-only."""
    folder_name = mod_dir.name
    mod_ini_path = mod_dir / "mod.ini"

    manifest_format = "legacy_folder"
    manifest: dict[str, Any] = {}
    warnings: list[str] = []

    if mod_ini_path.is_file():
        try:
            manifest_format, manifest = parse_mod_ini(mod_ini_path)
        except Exception as exc:
            warnings.append(f"Failed to parse mod.ini: {exc}")

    mod_id = str(manifest.get("id") or folder_name).strip()
    name = str(manifest.get("name") or manifest.get("title") or folder_name).strip()
    version = str(manifest.get("version") or "").strip()
    author = str(manifest.get("author") or "").strip()
    description = str(manifest.get("description") or "").strip()

    pub_id = 0
    raw_pub = str(manifest.get("publishedfileid") or "").strip()
    if raw_pub.isdigit():
        pub_id = int(raw_pub)
    elif folder_name.isdigit() and len(folder_name) >= 7:
        pub_id = int(folder_name)

    is_workshop = pub_id > 0 or (folder_name.isdigit() and len(folder_name) >= 7)

    priority: int | None = None
    for prio_key in ("priority", "load_order", "loadorder", "order"):
        if prio_key in manifest:
            try:
                priority = int(str(manifest[prio_key]).strip())
                break
            except ValueError:
                warnings.append(f"Non-integer {prio_key}={manifest[prio_key]!r} in mod.ini")

    enabled = True
    if "enabled" in manifest:
        enabled = _parse_bool(str(manifest["enabled"]), default=True)
    elif "disabled" in manifest:
        enabled = not _parse_bool(str(manifest["disabled"]), default=False)
    elif "dis" in manifest:
        enabled = not _parse_bool(str(manifest["dis"]), default=False)

    # mods.ini overrides enabled/disabled when matched by folder name or mod_id
    for lookup in (folder_name.lower(), mod_id.lower()):
        if lookup in mods_ini_order:
            _, ini_enabled = mods_ini_order[lookup]
            enabled = ini_enabled
            break

    tags = _split_list(str(manifest.get("tags") or ""))
    min_engine_version = str(manifest.get("minengineversion") or manifest.get("min_engine_version") or "").strip()
    dependencies = _split_list(
        str(manifest.get("requires") or manifest.get("dependencies") or manifest.get("depends") or "")
    )
    load_after = _split_list(
        str(manifest.get("loadafter") or manifest.get("load_after") or "")
    )
    declared_conflicts = _split_list(
        str(manifest.get("conflicts") or manifest.get("incompatible") or "")
    )
    declared_dlls = _split_list(
        str(manifest.get("native_dll") or manifest.get("dll") or manifest.get("plugin_dll") or "")
    )

    entry = ModEntry(
        mod_id=mod_id,
        name=name,
        folder_name=folder_name,
        path=str(mod_dir),
        manifest_format=manifest_format,
        enabled=enabled,
        priority=priority,
        version=version,
        author=author,
        description=description,
        published_file_id=pub_id,
        is_workshop=is_workshop,
        tags=tags,
        min_engine_version=min_engine_version,
        dependencies=dependencies,
        load_after=load_after,
        declared_conflicts=declared_conflicts,
        declared_dlls=declared_dlls,
        warnings=warnings,
    )

    # Walk files strictly read-only
    for root, dirs, files in os.walk(mod_dir):
        dirs[:] = sorted(d for d in dirs if d.lower() not in IGNORED_DIR_NAMES)
        for fname in sorted(files, key=str.lower):
            if fname.lower() in IGNORED_FILE_NAMES:
                continue
            fpath = Path(root) / fname
            rel_posix = display_rel_path(str(fpath.relative_to(mod_dir)))
            canon = normalize_vfs_path(rel_posix)

            # Skip root-level mod metadata files from VFS override map
            if "/" not in canon and canon in METADATA_ROOT_FILES:
                continue

            try:
                fsize = fpath.stat().st_size
            except OSError:
                fsize = 0

            entry.total_files += 1
            entry.total_bytes += fsize

            ext = fpath.suffix.lower()
            base_low = fname.lower()

            if ext == ".pak":
                pak_info = inspect_osw_pak_readonly(fpath, rel_posix)
                entry.paks.append(pak_info)
                entry.vfs_files[canon] = (rel_posix, "loose")
                if pak_info.parse_error:
                    entry.warnings.append(f"PAK {rel_posix}: {pak_info.parse_error}")
                for pak_entry in pak_info.entries:
                    pak_canon = normalize_vfs_path(pak_entry)
                    # Loose files in the same mod take precedence over internal .pak entries
                    if pak_canon not in entry.vfs_files:
                        entry.vfs_files[pak_canon] = (pak_entry, f"pak:{rel_posix}")
            elif ext in SCRIPT_EXTENSIONS or base_low in SCRIPT_SPECIAL_NAMES:
                entry.scripts.append(rel_posix)
                entry.vfs_files[canon] = (rel_posix, "loose")
            elif ext == ".dll":
                entry.native_dlls.append(rel_posix)
                entry.vfs_files[canon] = (rel_posix, "loose")
            elif canon.startswith("data/") or canon.startswith("scripts/"):
                entry.data_overrides.append(rel_posix)
                entry.vfs_files[canon] = (rel_posix, "loose")
            else:
                entry.other_files.append(rel_posix)
                entry.vfs_files[canon] = (rel_posix, "loose")

    # Verify declared native DLLs exist inside the mod folder
    for dll_rel in entry.declared_dlls:
        dll_canon = normalize_vfs_path(dll_rel)
        if dll_canon not in entry.vfs_files and not (mod_dir / dll_rel).is_file():
            entry.warnings.append(f"Declared native DLL not found: {dll_rel}")

    return entry


def resolve_load_order(
    mods: list[ModEntry],
    mods_ini_order: dict[str, tuple[int, bool]],
) -> list[ModEntry]:
    """Sort mods into deterministic load order (later index wins VFS override)."""

    def sort_key(m: ModEntry) -> tuple[int, int, str]:
        for lookup in (m.folder_name.lower(), m.mod_id.lower()):
            if lookup in mods_ini_order:
                return (0, mods_ini_order[lookup][0], m.folder_name.lower())
        if m.priority is not None:
            return (1, m.priority, m.folder_name.lower())
        return (2, 0, m.folder_name.lower())

    ordered = sorted(mods, key=sort_key)
    for idx, mod in enumerate(ordered):
        mod.load_order = idx
    return ordered


def compute_conflicts(
    mods: list[ModEntry],
) -> tuple[list[FileConflict], list[PairConflictSummary], list[str]]:
    """Compute cross-mod file conflicts, pairwise matrix, and manifest warnings."""
    path_providers: dict[str, list[ConflictProvider]] = defaultdict(list)

    for mod in mods:
        for canon_path, (orig_path, source) in mod.vfs_files.items():
            path_providers[canon_path].append(
                ConflictProvider(
                    mod_id=mod.mod_id,
                    mod_name=mod.name,
                    folder_name=mod.folder_name,
                    load_order=mod.load_order,
                    enabled=mod.enabled,
                    original_path=orig_path,
                    source=source,
                )
            )

    file_conflicts: list[FileConflict] = []
    pair_buckets: dict[tuple[str, str], dict[str, Any]] = {}
    mod_by_id = {m.mod_id: m for m in mods}

    for canon_path in sorted(path_providers.keys()):
        providers = path_providers[canon_path]
        if len(providers) < 2:
            continue

        providers_sorted = sorted(providers, key=lambda p: p.load_order)
        enabled_providers = [p for p in providers_sorted if p.enabled]
        active = len(enabled_providers) >= 2

        # In Cossacks 3 (OSWMod.pas TOSWModLibrary.FileExists iterates Count-1 downto 0),
        # the highest load_order enabled mod wins the VFS lookup.
        winner = enabled_providers[-1] if enabled_providers else None

        # Determine highest severity across provider sources
        severities = {"HIGH": 3, "MEDIUM": 2, "LOW": 1}
        best_cat = "other"
        best_sev = "LOW"
        for prov in providers_sorted:
            cat, sev = classify_vfs_path(canon_path, prov.source)
            if severities[sev] > severities[best_sev] or (
                severities[sev] == severities[best_sev] and best_cat == "other"
            ):
                best_cat, best_sev = cat, sev

        file_conflicts.append(
            FileConflict(
                canonical_path=canon_path,
                category=best_cat,
                severity=best_sev,
                active=active,
                winner_mod_id=winner.mod_id if winner else None,
                winner_mod_name=winner.mod_name if winner else None,
                providers=providers_sorted,
            )
        )

        # Update pairwise mod-vs-mod conflict matrix
        for i in range(len(providers_sorted)):
            for j in range(i + 1, len(providers_sorted)):
                pa = providers_sorted[i]
                pb = providers_sorted[j]
                key = (pa.mod_id, pb.mod_id)
                bucket = pair_buckets.get(key)
                if bucket is None:
                    bucket = {
                        "mod_a_id": pa.mod_id,
                        "mod_a_name": pa.mod_name,
                        "mod_b_id": pb.mod_id,
                        "mod_b_name": pb.mod_name,
                        "active": pa.enabled and pb.enabled,
                        "total": 0,
                        "scripts": 0,
                        "data": 0,
                        "paks": 0,
                        "other": 0,
                        "samples": [],
                    }
                    pair_buckets[key] = bucket
                bucket["total"] += 1
                if best_cat == "script":
                    bucket["scripts"] += 1
                elif best_cat == "data":
                    bucket["data"] += 1
                elif best_cat in ("pak", "pak_entry"):
                    bucket["paks"] += 1
                else:
                    bucket["other"] += 1
                if len(bucket["samples"]) < 8:
                    bucket["samples"].append(canon_path)

    pair_summaries = [
        PairConflictSummary(
            mod_a_id=b["mod_a_id"],
            mod_a_name=b["mod_a_name"],
            mod_b_id=b["mod_b_id"],
            mod_b_name=b["mod_b_name"],
            active=b["active"],
            total_conflicts=b["total"],
            script_conflicts=b["scripts"],
            data_conflicts=b["data"],
            pak_conflicts=b["paks"],
            other_conflicts=b["other"],
            sample_paths=b["samples"],
        )
        for b in sorted(
            pair_buckets.values(),
            key=lambda x: (-x["total"], x["mod_a_id"].lower(), x["mod_b_id"].lower()),
        )
    ]

    # Global manifest diagnostics (duplicate IDs, missing dependencies, declared conflicts)
    global_warnings: list[str] = []
    seen_ids: dict[str, list[str]] = defaultdict(list)
    enabled_id_set = {m.mod_id.lower() for m in mods if m.enabled}
    enabled_folder_set = {m.folder_name.lower() for m in mods if m.enabled}

    for mod in mods:
        seen_ids[mod.mod_id.lower()].append(mod.folder_name)
        if not mod.enabled:
            continue
        for dep in mod.dependencies:
            # Support XModManager SemVer specs like "base_patch >= 1.2.0"
            dep_id = re.split(r"(?:>=|<=|==|[><=])", dep, maxsplit=1)[0].strip()
            dep_low = dep_id.lower()
            if dep_low not in enabled_id_set and dep_low not in enabled_folder_set:
                global_warnings.append(
                    f"Mod '{mod.mod_id}' requires missing/disabled dependency '{dep}'"
                )
            else:
                # Check load order: dependency should load BEFORE dependent mod
                dep_mod = next(
                    (
                        x
                        for x in mods
                        if x.enabled
                        and (x.mod_id.lower() == dep_low or x.folder_name.lower() == dep_low)
                    ),
                    None,
                )
                if dep_mod is not None and dep_mod.load_order > mod.load_order:
                    global_warnings.append(
                        f"Load-order warning: '{mod.mod_id}' (order {mod.load_order}) "
                        f"depends on '{dep_mod.mod_id}' (order {dep_mod.load_order})"
                    )
        for after_id in mod.load_after:
            after_low = after_id.lower()
            after_mod = next(
                (
                    x
                    for x in mods
                    if x.enabled
                    and (x.mod_id.lower() == after_low or x.folder_name.lower() == after_low)
                ),
                None,
            )
            if after_mod is not None and after_mod.load_order > mod.load_order:
                global_warnings.append(
                    f"Load-order warning: '{mod.mod_id}' (order {mod.load_order}) "
                    f"declares LoadAfter '{after_mod.mod_id}' (order {after_mod.load_order})"
                )
        for bad in mod.declared_conflicts:
            bad_low = bad.lower()
            if bad_low in enabled_id_set or bad_low in enabled_folder_set:
                global_warnings.append(
                    f"Declared incompatibility: '{mod.mod_id}' conflicts with active mod '{bad}'"
                )

    for dup_id, folders in seen_ids.items():
        if len(folders) > 1:
            global_warnings.append(
                f"Duplicate mod id '{dup_id}' across folders: {', '.join(folders)}"
            )

    # Sort conflicts: active first, HIGH -> MEDIUM -> LOW, then path
    sev_rank = {"HIGH": 0, "MEDIUM": 1, "LOW": 2}
    file_conflicts.sort(key=lambda c: (0 if c.active else 1, sev_rank[c.severity], c.canonical_path))

    # Avoid unused variable lint
    _ = mod_by_id
    return file_conflicts, pair_summaries, global_warnings


def inspect_mods_directory(mods_dir: Path, recursive: bool = False) -> dict[str, Any]:
    """Run full read-only inspection on mods_dir and return structured report dict."""
    resolved_dir = mods_dir.resolve()
    mods_ini_order = parse_mods_ini(resolved_dir)
    mod_dirs = discover_mod_directories(resolved_dir, recursive=recursive)

    mods = [inspect_single_mod(md, mods_ini_order) for md in mod_dirs]
    mods = resolve_load_order(mods, mods_ini_order)
    file_conflicts, pair_summaries, global_warnings = compute_conflicts(mods)

    active_conflicts = [c for c in file_conflicts if c.active]
    high_conflicts = [c for c in active_conflicts if c.severity == "HIGH"]

    return {
        "schema_version": 1,
        "mods_dir": str(resolved_dir),
        "read_only": True,
        "mods_ini_detected": bool(mods_ini_order),
        "summary": {
            "mods_total": len(mods),
            "mods_enabled": sum(1 for m in mods if m.enabled),
            "mods_disabled": sum(1 for m in mods if not m.enabled),
            "total_scripts": sum(len(m.scripts) for m in mods),
            "total_paks": sum(len(m.paks) for m in mods),
            "total_data_overrides": sum(len(m.data_overrides) for m in mods),
            "total_native_dlls": sum(len(m.native_dlls) for m in mods),
            "conflicts_total": len(file_conflicts),
            "conflicts_active": len(active_conflicts),
            "conflicts_high_severity": len(high_conflicts),
            "conflicting_mod_pairs": len(pair_summaries),
            "warnings_count": len(global_warnings) + sum(len(m.warnings) for m in mods),
        },
        "mods": [
            {
                "mod_id": m.mod_id,
                "name": m.name,
                "folder_name": m.folder_name,
                "path": m.path,
                "manifest_format": m.manifest_format,
                "enabled": m.enabled,
                "load_order": m.load_order,
                "priority": m.priority,
                "version": m.version,
                "author": m.author,
                "published_file_id": m.published_file_id,
                "is_workshop": m.is_workshop,
                "tags": m.tags,
                "min_engine_version": m.min_engine_version,
                "dependencies": m.dependencies,
                "load_after": m.load_after,
                "declared_conflicts": m.declared_conflicts,
                "declared_dlls": m.declared_dlls,
                "counts": {
                    "scripts": len(m.scripts),
                    "data_overrides": len(m.data_overrides),
                    "paks": len(m.paks),
                    "pak_entries": sum(len(p.entries) for p in m.paks),
                    "native_dlls": len(m.native_dlls),
                    "other_files": len(m.other_files),
                    "total_files": m.total_files,
                    "total_bytes": m.total_bytes,
                },
                "scripts": m.scripts,
                "paks": [
                    {
                        "rel_path": p.rel_path,
                        "size_bytes": p.size_bytes,
                        "signature": p.signature,
                        "encrypted": p.encrypted,
                        "entry_count": p.entry_count,
                        "entries_indexed": len(p.entries),
                        "parse_error": p.parse_error,
                    }
                    for p in m.paks
                ],
                "native_dlls": m.native_dlls,
                "warnings": m.warnings,
            }
            for m in mods
        ],
        "conflict_matrix": [
            {
                "mod_a_id": p.mod_a_id,
                "mod_a_name": p.mod_a_name,
                "mod_b_id": p.mod_b_id,
                "mod_b_name": p.mod_b_name,
                "active": p.active,
                "total_conflicts": p.total_conflicts,
                "script_conflicts": p.script_conflicts,
                "data_conflicts": p.data_conflicts,
                "pak_conflicts": p.pak_conflicts,
                "other_conflicts": p.other_conflicts,
                "sample_paths": p.sample_paths,
            }
            for p in pair_summaries
        ],
        "conflicts": [
            {
                "path": c.canonical_path,
                "category": c.category,
                "severity": c.severity,
                "active": c.active,
                "winner_mod_id": c.winner_mod_id,
                "winner_mod_name": c.winner_mod_name,
                "providers": [
                    {
                        "mod_id": pr.mod_id,
                        "mod_name": pr.mod_name,
                        "load_order": pr.load_order,
                        "enabled": pr.enabled,
                        "original_path": pr.original_path,
                        "source": pr.source,
                    }
                    for pr in c.providers
                ],
            }
            for c in file_conflicts
        ],
        "warnings": global_warnings,
    }


def _fmt_size(num_bytes: int) -> str:
    if num_bytes < 1024:
        return f"{num_bytes} B"
    if num_bytes < 1024 * 1024:
        return f"{num_bytes / 1024:.1f} KiB"
    return f"{num_bytes / (1024 * 1024):.2f} MiB"


def format_human_report(report: dict[str, Any], max_details: int = 50) -> str:
    """Format a readable terminal report."""
    lines: list[str] = []
    s = report["summary"]
    lines.append("Cossacks 3 Mod Inspector (Read-Only)")
    lines.append("=" * 72)
    lines.append(f"Mods Directory : {report['mods_dir']}")
    lines.append(f"mods.ini Found : {'yes' if report['mods_ini_detected'] else 'no'}")
    lines.append(
        f"Detected Mods  : {s['mods_total']} "
        f"(enabled: {s['mods_enabled']}, disabled: {s['mods_disabled']})"
    )
    lines.append(
        f"Payloads       : {s['total_scripts']} scripts, "
        f"{s['total_data_overrides']} data overrides, "
        f"{s['total_paks']} .pak archives, "
        f"{s['total_native_dlls']} native DLLs"
    )
    lines.append(
        f"Conflicts      : {s['conflicts_active']} active "
        f"({s['conflicts_high_severity']} HIGH) / {s['conflicts_total']} total "
        f"across {s['conflicting_mod_pairs']} mod pair(s)"
    )
    lines.append("")

    mods = report["mods"]
    if not mods:
        lines.append("No Cossacks 3 mods detected in this directory.")
        lines.append("Tip: pass --recursive if mods are nested (e.g. mods/<proj>/build/<mod>).")
        return "\n".join(lines)

    lines.append("Detected Mods (in effective load order; later enabled mod wins VFS overrides):")
    lines.append("-" * 72)
    for m in mods:
        state = "ON " if m["enabled"] else "OFF"
        cnt = m["counts"]
        ver_str = f" v{m['version']}" if m["version"] else ""
        ws_str = f" [Workshop:{m['published_file_id']}]" if m["is_workshop"] else ""
        lines.append(
            f"  [{m['load_order']:02d}] [{state}] {m['name']}{ver_str} "
            f"(id={m['mod_id']}, fmt={m['manifest_format']}){ws_str}"
        )
        lines.append(
            f"       scripts={cnt['scripts']} data={cnt['data_overrides']} "
            f"paks={cnt['paks']} (entries={cnt['pak_entries']}) "
            f"dlls={cnt['native_dlls']} files={cnt['total_files']} "
            f"size={_fmt_size(cnt['total_bytes'])}"
        )
        for w in m["warnings"]:
            lines.append(f"       WARNING: {w}")
    lines.append("")

    if report["warnings"]:
        lines.append("Manifest & Load-Order Warnings:")
        lines.append("-" * 72)
        for w in report["warnings"]:
            lines.append(f"  ! {w}")
        lines.append("")

    matrix = report["conflict_matrix"]
    if matrix:
        lines.append("Cross-Mod Conflict Matrix (Mod Pair Overlaps):")
        lines.append("-" * 72)
        for pair in matrix:
            tag = "ACTIVE" if pair["active"] else "INACTIVE"
            lines.append(
                f"  [{tag}] {pair['mod_a_id']} <-> {pair['mod_b_id']}: "
                f"{pair['total_conflicts']} file(s) "
                f"(scripts={pair['script_conflicts']}, data={pair['data_conflicts']}, "
                f"paks={pair['pak_conflicts']}, other={pair['other_conflicts']})"
            )
            for sample in pair["sample_paths"][:4]:
                lines.append(f"           - {sample}")
        lines.append("")

    conflicts = report["conflicts"]
    if conflicts:
        lines.append("Conflicting Files:")
        lines.append("-" * 72)
        limit = len(conflicts) if max_details <= 0 else min(len(conflicts), max_details)
        for c in conflicts[:limit]:
            status = "ACTIVE" if c["active"] else "INACTIVE"
            prov_str = ", ".join(
                f"{p['mod_id']}({'pak' if p['source'].startswith('pak:') else 'loose'}"
                f"{'' if p['enabled'] else ',off'})"
                for p in c["providers"]
            )
            winner = c["winner_mod_id"] or "none"
            lines.append(
                f"  [{c['severity']:6s}] [{status:8s}] {c['path']} "
                f"-> winner: {winner} | mods: {prov_str}"
            )
        if len(conflicts) > limit:
            lines.append(f"  ... ({len(conflicts) - limit} more conflicts omitted; use --max-details 0)")
    else:
        lines.append("Cross-Mod Conflicts: NONE (all VFS paths are disjoint).")

    return "\n".join(lines)


# ---------------------------------------------------------------------------
# Isolated Self-Test Suite (only writes inside <repo_root>/.local/tmp_a38)
# ---------------------------------------------------------------------------

def _build_test_osw_pak(
    pak_path: Path,
    files: dict[str, bytes],
    encrypted: bool = False,
) -> None:
    """Create a valid OSWPak ('PACK') file for self-test verification."""
    sig = b"PACK"
    enc_flag = 1 if encrypted else 0
    payload_chunks: list[bytes] = []
    offsets: list[tuple[str, int, int]] = []

    cursor = OSW_PAK_HEADER_SIZE
    for name, content in files.items():
        offsets.append((name, cursor, len(content)))
        payload_chunks.append(content)
        cursor += len(content)

    table_offset = cursor
    header = struct.pack(OSW_PAK_HEADER_FMT, sig, enc_flag, table_offset, len(offsets))

    table_bytes = bytearray()
    table_pos = 0
    for name, off, sz in offsets:
        name_bytes = name.encode("utf-8")
        entry_hdr = struct.pack(OSW_PAK_ENTRY_FMT, off, sz, len(name_bytes), 0)
        if encrypted:
            entry_hdr = _xor_oswpak_bytes(entry_hdr, table_pos)
        table_pos += OSW_PAK_ENTRY_SIZE
        table_bytes.extend(entry_hdr)

        enc_name = _xor_oswpak_bytes(name_bytes, table_pos) if encrypted else name_bytes
        table_pos += len(name_bytes)
        table_bytes.extend(enc_name)

    pak_path.parent.mkdir(parents=True, exist_ok=True)
    with pak_path.open("wb") as fh:
        fh.write(header)
        for chunk in payload_chunks:
            fh.write(chunk)
        fh.write(table_bytes)


def _snapshot_tree_hashes(root: Path) -> dict[str, tuple[int, str]]:
    """Hash every file under root to prove inspection is strictly read-only."""
    snap: dict[str, tuple[int, str]] = {}
    for dirpath, dirnames, filenames in os.walk(root):
        dirnames.sort()
        for fn in sorted(filenames):
            p = Path(dirpath) / fn
            rel = str(p.relative_to(root)).replace("\\", "/")
            st = p.stat()
            digest = hashlib.sha256(p.read_bytes()).hexdigest()
            snap[rel] = (st.st_mtime_ns, digest)
    return snap


def run_self_test() -> int:
    """Create a temporary fixture in .local/tmp_a38, verify inspector, and clean up."""
    repo_root = Path(__file__).resolve().parent.parent
    tmp_root = repo_root / ".local" / "tmp_a38"

    if tmp_root.exists():
        shutil.rmtree(tmp_root)

    try:
        mods_dir = tmp_root / "mods_conflict_case"
        clean_dir = tmp_root / "mods_clean_case"
        mods_dir.mkdir(parents=True, exist_ok=True)
        clean_dir.mkdir(parents=True, exist_ok=True)

        # Mod 1: Modern INI manifest with script + data override + native DLL
        m1 = mods_dir / "alpha_balance"
        (m1 / "data" / "scripts" / "lib").mkdir(parents=True)
        (m1 / "data" / "game" / "var").mkdir(parents=True)
        (m1 / "bin").mkdir(parents=True)
        (m1 / "mod.ini").write_text(
            "[mod]\n"
            "id = alpha_balance\n"
            "name = Alpha Balance Overhaul\n"
            "version = 1.4.0\n"
            "author = Tester\n"
            "priority = 10\n"
            "enabled = true\n"
            "native_dll = bin/alpha_hook.dll\n",
            encoding="utf-8",
        )
        (m1 / "data" / "scripts" / "lib" / "unit.script").write_text("// alpha unit\n", encoding="utf-8")
        (m1 / "data" / "game" / "var" / "objcustom.cfg").write_text("hp = 100\n", encoding="utf-8")
        (m1 / "bin" / "alpha_hook.dll").write_bytes(b"MZ\x90\x00")

        # Mod 2: Legacy OSW mod.ini (section.begin) conflicting on unit.script (different case!)
        # plus an encrypted OSWPak archive containing a conflicting data/ file
        m2 = mods_dir / "beta_nations"
        (m2 / "Data" / "Scripts" / "Lib").mkdir(parents=True)
        (m2 / "mod.ini").write_text(
            "section.begin\n"
            "   publishedfileid = 2841901234\n"
            "   contentfolder = mods\\beta_nations\n"
            "   title = Beta Nations Pack\n"
            "   description : struct.begin\n"
            "      [*] = ;Adds new nations\n"
            "   struct.end\n"
            "   tags = Nation,Balance\n"
            "section.end\n",
            encoding="utf-8",
        )
        (m2 / "Data" / "Scripts" / "Lib" / "Unit.script").write_text("// beta unit\n", encoding="utf-8")
        _build_test_osw_pak(
            m2 / "beta_assets.pak",
            {
                r"data\game\var\objcustom.cfg": b"hp = 150\n",
                r"data\actors\beta.lib": b"actor_data",
            },
            encrypted=True,
        )

        # Mod 3: Legacy folder without mod.ini (manifest-less) conflicting on data/actors/beta.lib
        m3 = mods_dir / "gamma_legacy_folder"
        (m3 / "data" / "actors").mkdir(parents=True)
        (m3 / "data" / "actors" / "beta.lib").write_text("override_actor", encoding="utf-8")

        # Mod 4: Disabled mod touching unit.script (must NOT win override or trigger active pair)
        m4 = mods_dir / "delta_disabled"
        (m4 / "data" / "scripts" / "lib").mkdir(parents=True)
        (m4 / "data" / "scripts" / "lib" / "unit.script").write_text("// disabled\n", encoding="utf-8")

        # Legacy mods.ini setting explicit load order:
        # alpha_balance (0, on), beta_nations (1, on), gamma_legacy_folder (2, on), delta_disabled (3, off)
        (mods_dir / "mods.ini").write_text(
            "section.begin\n"
            "   mods : struct.begin\n"
            "      [*] : struct.begin\n"
            "         dir = mods\\alpha_balance\n"
            "         dis = false\n"
            "      struct.end\n"
            "      [*] : struct.begin\n"
            "         dir = mods\\beta_nations\n"
            "         dis = false\n"
            "      struct.end\n"
            "      [*] : struct.begin\n"
            "         dir = mods\\gamma_legacy_folder\n"
            "         dis = false\n"
            "      struct.end\n"
            "      [*] : struct.begin\n"
            "         dir = mods\\delta_disabled\n"
            "         dis = true\n"
            "      struct.end\n"
            "   struct.end\n"
            "section.end\n",
            encoding="utf-8",
        )

        # Clean case: two completely disjoint mods
        c1 = clean_dir / "clean_a"
        (c1 / "data" / "scripts" / "lib").mkdir(parents=True)
        (c1 / "data" / "scripts" / "lib" / "a_only.script").write_text("// a\n", encoding="utf-8")
        c2 = clean_dir / "clean_b"
        (c2 / "data" / "scripts" / "lib").mkdir(parents=True)
        (c2 / "data" / "scripts" / "lib" / "b_only.script").write_text("// b\n", encoding="utf-8")

        # Snapshot fixture before inspection to verify strict read-only behavior
        before_snap = _snapshot_tree_hashes(mods_dir)

        report = inspect_mods_directory(mods_dir)

        after_snap = _snapshot_tree_hashes(mods_dir)
        assert before_snap == after_snap, "Read-only violation: inspected mods_dir changed!"

        # Validate summary & mod discovery
        assert report["mods_ini_detected"] is True
        assert report["summary"]["mods_total"] == 4
        assert report["summary"]["mods_enabled"] == 3
        assert report["summary"]["mods_disabled"] == 1
        assert report["summary"]["total_paks"] == 1
        assert report["summary"]["total_native_dlls"] == 1

        by_id = {m["mod_id"]: m for m in report["mods"]}
        assert by_id["alpha_balance"]["manifest_format"] == "modern_ini"
        assert by_id["alpha_balance"]["load_order"] == 0
        assert by_id["beta_nations"]["manifest_format"] == "legacy_osw"
        assert by_id["beta_nations"]["is_workshop"] is True
        assert by_id["beta_nations"]["published_file_id"] == 2841901234
        assert by_id["beta_nations"]["paks"][0]["encrypted"] is True
        assert by_id["beta_nations"]["paks"][0]["entries_indexed"] == 2
        assert by_id["gamma_legacy_folder"]["manifest_format"] == "legacy_folder"
        assert by_id["gamma_legacy_folder"]["load_order"] == 2
        assert by_id["delta_disabled"]["enabled"] is False

        # Validate expected 3 conflicts:
        # 1. data/scripts/lib/unit.script (alpha_balance + beta_nations + delta_disabled[off] -> winner: beta_nations)
        # 2. data/game/var/objcustom.cfg (alpha_balance loose vs beta_nations encrypted pak -> winner: beta_nations)
        # 3. data/actors/beta.lib (beta_nations encrypted pak vs gamma_legacy_folder loose -> winner: gamma_legacy_folder)
        conflicts_by_path = {c["path"]: c for c in report["conflicts"]}
        assert len(conflicts_by_path) == 3, f"Expected 3 conflicts, got {list(conflicts_by_path.keys())}"

        c_unit = conflicts_by_path["data/scripts/lib/unit.script"]
        assert c_unit["severity"] == "HIGH"
        assert c_unit["active"] is True
        assert c_unit["winner_mod_id"] == "beta_nations"

        c_cfg = conflicts_by_path["data/game/var/objcustom.cfg"]
        assert c_cfg["severity"] == "HIGH"
        assert c_cfg["winner_mod_id"] == "beta_nations"
        assert any(p["source"].startswith("pak:") for p in c_cfg["providers"])

        c_actor = conflicts_by_path["data/actors/beta.lib"]
        assert c_actor["winner_mod_id"] == "gamma_legacy_folder"

        # Verify CLI --json and --check-conflicts end-to-end return codes
        buf_conflict = io.StringIO()
        with contextlib.redirect_stdout(buf_conflict):
            rc_conflict = main(["--mods-dir", str(mods_dir), "--json", "--check-conflicts"])
        assert rc_conflict == EXIT_CONFLICTS, f"Expected exit {EXIT_CONFLICTS}, got {rc_conflict}"
        parsed = json.loads(buf_conflict.getvalue())
        assert parsed["summary"]["conflicts_active"] == 3

        buf_clean = io.StringIO()
        with contextlib.redirect_stdout(buf_clean):
            rc_clean = main(["--mods-dir", str(clean_dir), "--check-conflicts"])
        assert rc_clean == EXIT_OK, f"Expected exit {EXIT_OK} for clean dir, got {rc_clean}"
        assert "Cross-Mod Conflicts: NONE" in buf_clean.getvalue()

        human_text = format_human_report(report)
        assert "data/scripts/lib/unit.script" in human_text
        assert "Cross-Mod Conflict Matrix" in human_text

        print("SELF-TEST PASS: verified modern/legacy mod.ini, encrypted OSWPak, case-insensitive")
        print("                VFS conflict matrix, winner resolution, CLI flags, and read-only safety.")
        return EXIT_OK
    except AssertionError as exc:
        print(f"SELF-TEST FAIL: {exc}", file=sys.stderr)
        return EXIT_ERROR
    finally:
        if tmp_root.exists():
            shutil.rmtree(tmp_root, ignore_errors=False)


def build_arg_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="inspect_mods.py",
        description="Read-only Cossacks 3 mod inspector and cross-mod conflict matrix CLI.",
    )
    parser.add_argument(
        "--mods-dir",
        type=Path,
        default=Path("mods"),
        help="Path to a mods directory or Steam Workshop folder (default: ./mods).",
    )
    parser.add_argument(
        "--recursive",
        action="store_true",
        help="Recursively search for nested mod directories containing mod.ini or mod payloads.",
    )
    parser.add_argument(
        "--json",
        action="store_true",
        dest="json_output",
        help="Emit structured JSON report to stdout.",
    )
    parser.add_argument(
        "--check-conflicts",
        action="store_true",
        help="Exit with code 2 if any active cross-mod file conflicts are detected.",
    )
    parser.add_argument(
        "--max-details",
        type=int,
        default=50,
        help="Maximum individual conflict rows to print in text mode (0 = unlimited, default: 50).",
    )
    parser.add_argument(
        "--self-test",
        action="store_true",
        help="Run isolated self-test in .local/tmp_a38, verify conflict detection, and clean up.",
    )
    return parser


def main(argv: list[str] | None = None) -> int:
    parser = build_arg_parser()
    args = parser.parse_args(argv)

    if args.self_test:
        return run_self_test()

    if not args.mods_dir.exists():
        print(f"ERROR: mods directory does not exist: {args.mods_dir}", file=sys.stderr)
        return EXIT_ERROR
    if not args.mods_dir.is_dir():
        print(f"ERROR: path is not a directory: {args.mods_dir}", file=sys.stderr)
        return EXIT_ERROR

    report = inspect_mods_directory(args.mods_dir, recursive=args.recursive)

    if args.json_output:
        print(json.dumps(report, indent=2, ensure_ascii=False))
    else:
        print(format_human_report(report, max_details=args.max_details))

    if args.check_conflicts and report["summary"]["conflicts_active"] > 0:
        return EXIT_CONFLICTS
    return EXIT_OK


if __name__ == "__main__":
    sys.exit(main())
