#!/usr/bin/env python3
"""Cossacks 3 Act 2 Engine Preset Configurator CLI.

Zero-dependency Python 3 utility for safely tuning ``cossacks.ini`` across any
hardware tier or playstyle in a single command while preserving existing vanilla
``[Main]``, ``[Graphics]``, comments, and user-defined sections untouched.

Default target path is ``.local/sandbox_win64/cossacks.ini`` inside this
repository. Installed Steam game directories are NEVER discovered or modified
unless you explicitly pass ``--ini <path>``.

Examples
--------
    python tools/configure_engine.py --list-presets
    python tools/configure_engine.py --preset balanced
    python tools/configure_engine.py --preset ultra --diff
    python tools/configure_engine.py --preset esports --ini D:/Sandbox/cossacks.ini
    python tools/configure_engine.py --show --json
    python tools/configure_engine.py --self-test
"""

from __future__ import annotations

import argparse
import difflib
import io
import json
import os
import re
import sys
import tempfile
from collections import OrderedDict
from contextlib import redirect_stderr, redirect_stdout
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any

# Exit codes
EXIT_OK = 0
EXIT_ERROR = 1

TOOL_VERSION = "1.0.0"

REPO_ROOT = Path(__file__).resolve().parent.parent
DEFAULT_INI_REL = Path(".local") / "sandbox_win64" / "cossacks.ini"
DEFAULT_INI_PATH = REPO_ROOT / DEFAULT_INI_REL

MOD_BRIDGE_DEFAULT_PIPE = r"\\.\pipe\cossacks3_ai_bridge"
DEFAULT_AUTOPIN_PATTERNS = r"data\gui\*,data\cursors\*,data\fonts\*,*.cur,*.fnt"

# Canonical Act 2 engine sections managed by presets (in deterministic output order)
MANAGED_SECTIONS: tuple[str, ...] = (
    "FastBoot",
    "ModernCamera",
    "ModernDisplay",
    "ModernAudio",
    "Performance",
    "AssetCache",
    "HardwareScaler",
    "Replay",
    "Hotkeys",
    "ModBridge",
    "CrashGuard",
)

# Vanilla sections that presets MUST NEVER overwrite or mutate
PRESERVED_VANILLA_SECTIONS: tuple[str, ...] = (
    "Main",
    "Graphics",
)

SECTION_HEADER_RE = re.compile(r"^\s*\[([^\[\]\r\n]+)\]\s*(?:[;#].*)?$")
KEY_VALUE_RE = re.compile(r"^(\s*)([^=;#\r\n][^=\r\n]*?)(\s*=\s*)(.*)$")


@dataclass(frozen=True)
class PresetDefinition:
    """Declarative hardware/playstyle preset specification."""

    name: str
    title: str
    target_hardware: str
    summary: str
    highlights: tuple[str, ...]
    sections: dict[str, dict[str, str]]


def _build_preset_sections(
    *,
    # Camera
    cam_max_height: str,
    cam_default_height: str,
    cam_zoom_step: str,
    cam_smooth: str,
    cam_depth_of_view: str,
    # Display
    target_fps: str,
    vsync: str,
    borderless: str = "1",
    # Audio
    audio_voices: str,
    audio_stereo_reserve: str,
    audio_hrtf: str,
    audio_mute_unfocused: str,
    # Performance / Diagnostics
    pathfind_threads: str = "0",
    pathfind_algo: str = "JPS",
    profiler_enabled: str = "0",
    desync_enabled: str = "0",
    desync_interval: str = "0",
    # Asset cache
    cache_mb: str,
    cache_entry_mb: str,
    cache_buckets: str,
    # Hardware scaler
    profile_name: str,
    shadow_size: str,
    shadow_quality: str,
    msaa_samples: str,
    particle_density: str,
    lod_bias: str,
    bloom_enabled: str,
    post_effects: str,
    anisotropy: str,
    # Replay
    replay_scrubber: str = "0",
    replay_bidirectional: str = "0",
    replay_keyframe_sec: str = "30",
    replay_budget_mb: str = "256",
    replay_observer_hud: str = "0",
    # Hotkeys
    hotkey_preset: str = "Classic",
    hotkey_double_tap_ms: str = "350",
    steal_control_groups: str = "0",
    smart_combat_box: str = "0",
    # ModBridge
    modbridge_enabled: str = "false",
    modbridge_plugins: str = "false",
    # CrashGuard
    crash_minidump: str = "1",
    crash_minidump_type: str = "Normal",
    crash_soft_mb: str = "4096",
    crash_crit_mb: str = "8192",
) -> dict[str, dict[str, str]]:
    """Construct all 11 Act 2 sections using exact engine-compatible keys."""
    return {
        "FastBoot": {
            "SkipHelloScreen": "1",
            "SkipIntroVideos": "1",
            "SkipUpdateCheck": "1",
            "SkipHardwareWizard": "1",
        },
        "ModernCamera": {
            "Enabled": "1",
            "MinHeight": "60.0",
            "MaxHeight": cam_max_height,
            "DefaultHeight": cam_default_height,
            "ZoomStep": cam_zoom_step,
            "ProportionalZoom": "1",
            "SmoothFactor": cam_smooth,
            "AutoPitchCurve": "1",
            "EdgeScrollEnabled": "1",
            "WasdPanEnabled": "1",
            "MiddleDragPanEnabled": "1",
            "UltrawideFOVCompensation": "1",
            "BaseDepthOfView": cam_depth_of_view,
        },
        "ModernDisplay": {
            "Enabled": "1",
            "BorderlessFullscreen": borderless,
            "DpiAware": "1",
            "TargetFps": target_fps,
            "SpinTailMs": "2.0",
            "VSync": vsync,
            "MonitorIndex": "-1",
            "HudScale": "1.0",
        },
        "ModernAudio": {
            "Enabled": "1",
            "MaxVoices": audio_voices,
            "StereoVoiceReserve": audio_stereo_reserve,
            "AllowSamePriorityStealing": "1",
            "CullBeyondMaxDistance": "1",
            "DistanceModel": "Inverse",
            "MuteWhenUnfocused": audio_mute_unfocused,
            "AutoDuckOnVoice": "1",
            "HrtfMode": audio_hrtf,
            "EnableOutputLimiter": "1",
            "AllowDeviceHotSwap": "1",
            "OpenALDllPath": "openal32.dll",
        },
        "Performance": {
            "PathfindThreads": pathfind_threads,
            "PathfindAlgorithm": pathfind_algo,
            "PathfindMaxNodes": "0",
            "ProfilerEnabled": profiler_enabled,
            "ProfilerExportPath": "logs/perf_trace.json",
            "DesyncInspectorEnabled": desync_enabled,
            "DesyncCheckInterval": desync_interval,
        },
        "AssetCache": {
            "Enabled": "1",
            "MaxCacheMB": cache_mb,
            "MaxEntryMB": cache_entry_mb,
            "MaxPinnedPercent": "100",
            "InitialBuckets": cache_buckets,
            "CachePakReads": "1",
            "CacheLooseFiles": "1",
            "LockMode": "RWLock",
            "AutoPinPatterns": DEFAULT_AUTOPIN_PATTERNS,
        },
        "HardwareScaler": {
            "Enabled": "1",
            "Profile": profile_name,
            "ShadowMapSize": shadow_size,
            "ShadowQuality": shadow_quality,
            "MsaaSamples": msaa_samples,
            "ParticleDensity": particle_density,
            "LodBias": lod_bias,
            "BloomEnabled": bloom_enabled,
            "PostEffectsQuality": post_effects,
            "TextureAnisotropy": anisotropy,
        },
        "Replay": {
            "ScrubberEnabled": replay_scrubber,
            "BidirectionalSeek": replay_bidirectional,
            "KeyframeIntervalSec": replay_keyframe_sec,
            "KeyframeBudgetMB": replay_budget_mb,
            "ObserverHudEnabled": replay_observer_hud,
        },
        "Hotkeys": {
            "Preset": hotkey_preset,
            "DoubleTapWindowMs": hotkey_double_tap_ms,
            "StealControlGroups": steal_control_groups,
            "SmartCombatBoxSelect": smart_combat_box,
        },
        "ModBridge": {
            "Enabled": modbridge_enabled,
            "PipeName": MOD_BRIDGE_DEFAULT_PIPE,
            "AllowNativePlugins": modbridge_plugins,
            "DeterministicGuard": "true",
            "SnapshotRateHz": "60",
        },
        "CrashGuard": {
            "Enabled": "1",
            "LogDirectory": "logs",
            "WriteMiniDump": crash_minidump,
            "MiniDumpType": crash_minidump_type,
            "MaxStackFrames": "48",
            "SoftMemoryWarningMB": crash_soft_mb,
            "CriticalMemoryWarningMB": crash_crit_mb,
        },
    }


PRESETS: dict[str, PresetDefinition] = OrderedDict(
    [
        (
            "potato",
            PresetDefinition(
                name="potato",
                title="Potato / Low-Spec Laptop",
                target_hardware="Integrated GPU (Intel UHD/Iris, Vega iGPU) or older PC (4-8 GiB RAM)",
                summary="Maximum frame-rate stability with minimal shadows/particles, 60 FPS cap, and 256 MiB asset cache.",
                highlights=(
                    "FastBoot ON",
                    "Minimal 512px shadows, 0x MSAA, low particle/LOD bias",
                    "60 FPS cap + Borderless Fullscreen",
                    "256 MiB AssetCache, 128 audio voices (HRTF off)",
                ),
                sections=_build_preset_sections(
                    cam_max_height="1200.0",
                    cam_default_height="420.0",
                    cam_zoom_step="85.0",
                    cam_smooth="10.0",
                    cam_depth_of_view="1800.0",
                    target_fps="60",
                    vsync="1",
                    audio_voices="128",
                    audio_stereo_reserve="16",
                    audio_hrtf="Disabled",
                    audio_mute_unfocused="1",
                    cache_mb="256",
                    cache_entry_mb="64",
                    cache_buckets="4096",
                    profile_name="potato",
                    shadow_size="512",
                    shadow_quality="Minimal",
                    msaa_samples="0",
                    particle_density="0.25",
                    lod_bias="1.5",
                    bloom_enabled="0",
                    post_effects="Minimal",
                    anisotropy="2",
                    replay_budget_mb="128",
                    crash_soft_mb="2048",
                    crash_crit_mb="3584",
                ),
            ),
        ),
        (
            "balanced",
            PresetDefinition(
                name="balanced",
                title="Balanced / Mid-Range PC",
                target_hardware="Mid-range desktop/laptop GPU (GTX 1060 / RTX 3060 / RX 6600, 16 GiB RAM)",
                summary="Great visuals and buttery responsiveness with 2048px shadows, 1 GiB asset cache, smooth modern camera, and auto MT pathfinding.",
                highlights=(
                    "FastBoot ON",
                    "2048px shadows, 2x MSAA, 120 FPS borderless pacer",
                    "1 GiB AssetCache, 128 OpenAL Soft voices",
                    "Smooth ModernCamera (MaxHeight 1600) + Auto MT JPS pathfinding",
                ),
                sections=_build_preset_sections(
                    cam_max_height="1600.0",
                    cam_default_height="420.0",
                    cam_zoom_step="85.0",
                    cam_smooth="12.0",
                    cam_depth_of_view="2400.0",
                    target_fps="120",
                    vsync="0",
                    audio_voices="128",
                    audio_stereo_reserve="24",
                    audio_hrtf="Auto",
                    audio_mute_unfocused="1",
                    cache_mb="1024",
                    cache_entry_mb="128",
                    cache_buckets="16384",
                    profile_name="balanced",
                    shadow_size="2048",
                    shadow_quality="Medium",
                    msaa_samples="2",
                    particle_density="0.75",
                    lod_bias="0.0",
                    bloom_enabled="1",
                    post_effects="Medium",
                    anisotropy="8",
                ),
            ),
        ),
        (
            "ultra",
            PresetDefinition(
                name="ultra",
                title="Ultra / 4K High-End Rig",
                target_hardware="High-end 1440p/4K GPU (RTX 4070+/5080, RX 7900+, 32+ GiB RAM)",
                summary="Uncompromised fidelity with 4096px shadows, MSAA 4x, 4 GiB asset cache, 256 HRTF voices, 2400 camera altitude, and 240 FPS pacer.",
                highlights=(
                    "FastBoot ON",
                    "4096px Ultra shadows, 4x MSAA, 16x anisotropy, 240 FPS pacer",
                    "4 GiB AssetCache (zero battle-load stutter)",
                    "256 OpenAL Soft HRTF voices + Unlocked camera height 2400",
                ),
                sections=_build_preset_sections(
                    cam_max_height="2400.0",
                    cam_default_height="460.0",
                    cam_zoom_step="95.0",
                    cam_smooth="14.0",
                    cam_depth_of_view="3600.0",
                    target_fps="240",
                    vsync="0",
                    audio_voices="256",
                    audio_stereo_reserve="48",
                    audio_hrtf="Enabled",
                    audio_mute_unfocused="1",
                    cache_mb="4096",
                    cache_entry_mb="256",
                    cache_buckets="32768",
                    profile_name="ultra",
                    shadow_size="4096",
                    shadow_quality="Ultra",
                    msaa_samples="4",
                    particle_density="1.0",
                    lod_bias="-0.5",
                    bloom_enabled="1",
                    post_effects="Ultra",
                    anisotropy="16",
                    replay_budget_mb="512",
                    crash_soft_mb="8192",
                    crash_crit_mb="16384",
                ),
            ),
        ),
        (
            "esports",
            PresetDefinition(
                name="esports",
                title="Esports / Competitive Multiplayer",
                target_hardware="Competitive 144Hz+ RTS play (ranked 1v1 / team games)",
                summary="Maximum visual clarity and micro precision with QWER Grid hotkeys, SC2 steal-control groups, 144 FPS cap, and Desync Inspector ON.",
                highlights=(
                    "FastBoot ON + Borderless instant Alt-Tab + 144 FPS cap",
                    "ModernGrid (QWER) hotkeys + SC2 steal-control groups",
                    "Desync Inspector ON (per-tick checksums)",
                    "Crisp battlefield readability: Bloom OFF, minimal clutter",
                ),
                sections=_build_preset_sections(
                    cam_max_height="1800.0",
                    cam_default_height="440.0",
                    cam_zoom_step="90.0",
                    cam_smooth="22.0",
                    cam_depth_of_view="2800.0",
                    target_fps="144",
                    vsync="0",
                    audio_voices="160",
                    audio_stereo_reserve="32",
                    audio_hrtf="Auto",
                    audio_mute_unfocused="1",
                    desync_enabled="1",
                    desync_interval="1",
                    cache_mb="2048",
                    cache_entry_mb="256",
                    cache_buckets="32768",
                    profile_name="esports",
                    shadow_size="1024",
                    shadow_quality="Medium",
                    msaa_samples="2",
                    particle_density="0.35",
                    lod_bias="0.5",
                    bloom_enabled="0",
                    post_effects="Minimal",
                    anisotropy="8",
                    hotkey_preset="ModernGrid",
                    hotkey_double_tap_ms="250",
                    steal_control_groups="1",
                    smart_combat_box="1",
                ),
            ),
        ),
        (
            "replay",
            PresetDefinition(
                name="replay",
                title="Replay Analysis & Casting",
                target_hardware="Tournament casting, VOD review, and performance profiling",
                summary="Bi-Directional Replay Scrubber with 15s keyframes, 1 GiB keyframe budget, Observer HUD ON, high camera ceiling, and Perfetto profiler ready.",
                highlights=(
                    "FastBoot ON + Unlocked casting camera height 2400",
                    "Bi-Directional Replay Scrubber ON (15s keyframes, 1 GiB budget)",
                    "Observer HUD ON + Desync Inspector ON",
                    "Perfetto / Chrome Trace profiler enabled (logs/perf_trace.json)",
                ),
                sections=_build_preset_sections(
                    cam_max_height="2400.0",
                    cam_default_height="520.0",
                    cam_zoom_step="95.0",
                    cam_smooth="10.0",
                    cam_depth_of_view="3600.0",
                    target_fps="60",
                    vsync="1",
                    audio_voices="192",
                    audio_stereo_reserve="32",
                    audio_hrtf="Auto",
                    audio_mute_unfocused="0",
                    profiler_enabled="1",
                    desync_enabled="1",
                    desync_interval="4",
                    cache_mb="2048",
                    cache_entry_mb="256",
                    cache_buckets="32768",
                    profile_name="replay",
                    shadow_size="2048",
                    shadow_quality="High",
                    msaa_samples="2",
                    particle_density="0.85",
                    lod_bias="0.0",
                    bloom_enabled="1",
                    post_effects="High",
                    anisotropy="16",
                    replay_scrubber="1",
                    replay_bidirectional="1",
                    replay_keyframe_sec="15",
                    replay_budget_mb="1024",
                    replay_observer_hud="1",
                ),
            ),
        ),
        (
            "c3ai",
            PresetDefinition(
                name="c3ai",
                title="c3ai Bot & Modding Dev",
                target_hardware="AI agent development, RL training, and native C-ABI mod testing",
                summary="Enables [ModBridge] Named Pipe (\\\\.\\pipe\\cossacks3_ai_bridge), CrashGuard MiniDump (WithDataSegs), Desync Inspector, and low GPU overhead.",
                highlights=(
                    "FastBoot ON + low GPU overhead for multi-run bot evaluation",
                    "[ModBridge] Enabled=true on \\\\.\\pipe\\cossacks3_ai_bridge",
                    "CrashGuard MiniDump ON (WithDataSegs) + Perfetto profiler ON",
                    "Desync Inspector ON (per-tick deterministic verification)",
                ),
                sections=_build_preset_sections(
                    cam_max_height="1600.0",
                    cam_default_height="420.0",
                    cam_zoom_step="85.0",
                    cam_smooth="16.0",
                    cam_depth_of_view="2400.0",
                    target_fps="60",
                    vsync="0",
                    audio_voices="128",
                    audio_stereo_reserve="16",
                    audio_hrtf="Auto",
                    audio_mute_unfocused="0",
                    profiler_enabled="1",
                    desync_enabled="1",
                    desync_interval="1",
                    cache_mb="1024",
                    cache_entry_mb="128",
                    cache_buckets="16384",
                    profile_name="c3ai",
                    shadow_size="512",
                    shadow_quality="Minimal",
                    msaa_samples="0",
                    particle_density="0.25",
                    lod_bias="1.0",
                    bloom_enabled="0",
                    post_effects="Minimal",
                    anisotropy="2",
                    modbridge_enabled="true",
                    modbridge_plugins="true",
                    crash_minidump="1",
                    crash_minidump_type="WithDataSegs",
                ),
            ),
        ),
    ]
)


# ---------------------------------------------------------------------------
# Comment- & Format-Preserving Safe INI Document Model
# ---------------------------------------------------------------------------


@dataclass
class IniSectionBlock:
    """Raw representation of a single INI section, preserving comments and layout."""

    name: str
    header_line: str
    lines: list[str] = field(default_factory=list)


@dataclass
class IniDocument:
    """Lossless representation of an INI file (including TOSWParserEx preambles)."""

    has_bom: bool = False
    newline: str = "\r\n" if os.name == "nt" else "\n"
    preamble: list[str] = field(default_factory=list)
    sections: list[IniSectionBlock] = field(default_factory=list)

    def find_section(self, name: str) -> IniSectionBlock | None:
        target = name.lower()
        for sec in self.sections:
            if sec.name.lower() == target:
                return sec
        return None

    def to_dict(self) -> dict[str, dict[str, str]]:
        """Extract effective Section -> {Key: Value} mapping (case-preserving)."""
        result: dict[str, dict[str, str]] = OrderedDict()
        for sec in self.sections:
            entries: dict[str, str] = OrderedDict()
            for raw in sec.lines:
                m = KEY_VALUE_RE.match(raw)
                if m:
                    key = m.group(2).strip()
                    val = m.group(4).strip()
                    entries[key] = val
            result[sec.name] = entries
        return result

    def render(self) -> str:
        """Serialize back to exact text using the document's newline style."""
        out_lines: list[str] = []
        if self.preamble:
            out_lines.extend(self.preamble)
        for sec in self.sections:
            out_lines.append(sec.header_line)
            out_lines.extend(sec.lines)
        text = self.newline.join(out_lines)
        if out_lines:
            text += self.newline
        if self.has_bom:
            text = "\ufeff" + text
        return text


def parse_ini_text(raw_text: str) -> IniDocument:
    """Parse INI text losslessly without stripping comments, spacing, or preambles."""
    has_bom = raw_text.startswith("\ufeff")
    if has_bom:
        raw_text = raw_text[1:]

    if "\r\n" in raw_text:
        newline = "\r\n"
    elif "\n" in raw_text:
        newline = "\n"
    else:
        newline = "\r\n" if os.name == "nt" else "\n"

    doc = IniDocument(has_bom=has_bom, newline=newline)
    if not raw_text:
        return doc

    lines = raw_text.splitlines()
    current: IniSectionBlock | None = None

    for line in lines:
        m = SECTION_HEADER_RE.match(line)
        if m:
            sec_name = m.group(1).strip()
            current = IniSectionBlock(name=sec_name, header_line=line)
            doc.sections.append(current)
        elif current is None:
            doc.preamble.append(line)
        else:
            current.lines.append(line)

    return doc


def read_text_exact(path: Path) -> str:
    """Read UTF-8 text without newline translation so CRLF/LF is preserved."""
    with path.open("r", encoding="utf-8", newline="") as fh:
        return fh.read()


def load_ini_document(path: Path) -> tuple[IniDocument, str]:
    """Read an existing INI file, or return a fresh document if it doesn't exist."""
    if not path.exists():
        return IniDocument(), ""
    raw = read_text_exact(path)
    return parse_ini_text(raw), raw


@dataclass
class KeyChange:
    section: str
    key: str
    action: str  # "added" | "changed" | "unchanged"
    old_value: str | None
    new_value: str


@dataclass
class MergeResult:
    new_text: str
    changes: list[KeyChange]
    preserved_sections: list[str]
    touched_sections: list[str]
    unified_diff: str

    @property
    def added_count(self) -> int:
        return sum(1 for c in self.changes if c.action == "added")

    @property
    def changed_count(self) -> int:
        return sum(1 for c in self.changes if c.action == "changed")

    @property
    def unchanged_count(self) -> int:
        return sum(1 for c in self.changes if c.action == "unchanged")


def _ensure_section_separation(doc: IniDocument) -> None:
    """Ensure a single blank line separates the last block before appending a new section."""
    if doc.sections:
        last_lines = doc.sections[-1].lines
        if not last_lines or last_lines[-1].strip() != "":
            last_lines.append("")
    elif doc.preamble:
        if doc.preamble[-1].strip() != "":
            doc.preamble.append("")


def merge_sections_into_document(
    doc: IniDocument,
    updates: dict[str, dict[str, str]],
    *,
    existing_text: str,
    ini_label: str,
    banner_comment: str | None = None,
) -> MergeResult:
    """Safely merge managed sections into ``doc`` while leaving all other sections untouched."""
    # Deep-copy document structure so input doc is never mutated in place
    merged = IniDocument(
        has_bom=doc.has_bom,
        newline=doc.newline,
        preamble=list(doc.preamble),
        sections=[
            IniSectionBlock(name=s.name, header_line=s.header_line, lines=list(s.lines))
            for s in doc.sections
        ],
    )

    if not existing_text and not merged.preamble and banner_comment:
        merged.preamble.append(banner_comment)
        merged.preamble.append("")

    update_sec_lower = {sec.lower() for sec in updates}
    preserved_sections = [
        sec.name for sec in merged.sections if sec.name.lower() not in update_sec_lower
    ]
    touched_sections: list[str] = []
    changes: list[KeyChange] = []

    for sec_name, kv_map in updates.items():
        touched_sections.append(sec_name)
        existing_sec = merged.find_section(sec_name)

        if existing_sec is None:
            _ensure_section_separation(merged)
            new_lines = [f"{k}={v}" for k, v in kv_map.items()]
            merged.sections.append(
                IniSectionBlock(
                    name=sec_name,
                    header_line=f"[{sec_name}]",
                    lines=new_lines,
                )
            )
            for k, v in kv_map.items():
                changes.append(KeyChange(sec_name, k, "added", None, v))
            continue

        # Update existing section in-place while preserving comments and custom keys
        updated_keys_lower: set[str] = set()
        new_sec_lines: list[str] = []
        kv_by_lower = {k.lower(): (k, v) for k, v in kv_map.items()}

        for raw_line in existing_sec.lines:
            m = KEY_VALUE_RE.match(raw_line)
            if not m:
                new_sec_lines.append(raw_line)
                continue

            orig_key = m.group(2).strip()
            orig_val = m.group(4).strip()
            low_key = orig_key.lower()

            if low_key not in kv_by_lower:
                # Preserve user's custom key verbatim
                new_sec_lines.append(raw_line)
                continue

            if low_key in updated_keys_lower:
                # Drop duplicate copies of a managed key inside the same section
                continue

            canon_key, target_val = kv_by_lower[low_key]
            updated_keys_lower.add(low_key)

            if orig_val == target_val and orig_key == canon_key:
                new_sec_lines.append(raw_line)
                changes.append(KeyChange(sec_name, canon_key, "unchanged", orig_val, target_val))
            else:
                indent = m.group(1)
                new_sec_lines.append(f"{indent}{canon_key}={target_val}")
                action = "unchanged" if orig_val == target_val else "changed"
                changes.append(KeyChange(sec_name, canon_key, action, orig_val, target_val))

        # Insert missing keys before trailing blank lines so inter-section spacing stays tidy
        missing_entries = [
            (k, v) for k, v in kv_map.items() if k.lower() not in updated_keys_lower
        ]
        if missing_entries:
            trailing_blanks: list[str] = []
            while new_sec_lines and new_sec_lines[-1].strip() == "":
                trailing_blanks.append(new_sec_lines.pop())
            for k, v in missing_entries:
                new_sec_lines.append(f"{k}={v}")
                changes.append(KeyChange(sec_name, k, "added", None, v))
            new_sec_lines.extend(reversed(trailing_blanks))

        existing_sec.lines = new_sec_lines

    new_text = merged.render()

    old_lines = existing_text.splitlines()
    new_lines = new_text.splitlines()
    diff_lines = list(
        difflib.unified_diff(
            old_lines,
            new_lines,
            fromfile=f"a/{ini_label}",
            tofile=f"b/{ini_label}",
            n=2,
            lineterm="",
        )
    )
    unified_diff = "\n".join(diff_lines) + ("\n" if diff_lines else "")

    return MergeResult(
        new_text=new_text,
        changes=changes,
        preserved_sections=preserved_sections,
        touched_sections=touched_sections,
        unified_diff=unified_diff,
    )


def atomic_write_text(path: Path, text: str) -> None:
    """Safely write text to ``path`` via same-directory temp file + ``os.replace``."""
    path.parent.mkdir(parents=True, exist_ok=True)
    fd, tmp_name = tempfile.mkstemp(prefix=f".{path.name}.", suffix=".tmp", dir=str(path.parent))
    tmp_path = Path(tmp_name)
    try:
        with os.fdopen(fd, "w", encoding="utf-8", newline="") as fh:
            fh.write(text)
        os.replace(tmp_path, path)
    except Exception:
        try:
            if tmp_path.exists():
                tmp_path.unlink()
        except OSError:
            pass
        raise


def parse_set_override(spec: str) -> tuple[str, str, str]:
    """Parse ``Section.Key=Value`` override syntax."""
    if "=" not in spec:
        raise ValueError(f"Invalid --set expression {spec!r}: expected Section.Key=Value")
    lhs, val = spec.split("=", 1)
    if "." not in lhs:
        raise ValueError(f"Invalid --set target {lhs!r}: expected Section.Key=Value")
    sec, key = lhs.split(".", 1)
    sec = sec.strip()
    key = key.strip()
    if not sec or not key:
        raise ValueError(f"Empty section or key in --set {spec!r}")
    if sec.lower() in {v.lower() for v in PRESERVED_VANILLA_SECTIONS}:
        raise ValueError(
            f"Refusing to overwrite protected vanilla section [{sec}] via --set"
        )
    return sec, key, val.strip()


def resolve_preset(name: str) -> PresetDefinition:
    key = name.strip().lower()
    if key not in PRESETS:
        valid = ", ".join(PRESETS.keys())
        raise ValueError(f"Unknown preset {name!r}. Valid presets: {valid}")
    return PRESETS[key]


# ---------------------------------------------------------------------------
# Output Formatting (Human-Friendly + JSON)
# ---------------------------------------------------------------------------


def format_preset_list_text() -> str:
    lines = [
        f"Cossacks 3 Act 2 Engine Presets (v{TOOL_VERSION})",
        "=" * 72,
    ]
    for p in PRESETS.values():
        lines.append(f"  {p.name:<10}  {p.title}")
        lines.append(f"              Hardware : {p.target_hardware}")
        lines.append(f"              Summary  : {p.summary}")
        for h in p.highlights:
            lines.append(f"                - {h}")
        lines.append("")
    lines.append(f"Default INI target: {DEFAULT_INI_REL.as_posix()} (sandboxed; never touches Steam installs)")
    return "\n".join(lines)


def format_preset_list_json() -> dict[str, Any]:
    return {
        "tool": "configure_engine",
        "version": TOOL_VERSION,
        "default_ini": str(DEFAULT_INI_PATH),
        "managed_sections": list(MANAGED_SECTIONS),
        "preserved_vanilla_sections": list(PRESERVED_VANILLA_SECTIONS),
        "presets": [
            {
                "name": p.name,
                "title": p.title,
                "target_hardware": p.target_hardware,
                "summary": p.summary,
                "highlights": list(p.highlights),
                "sections": p.sections,
            }
            for p in PRESETS.values()
        ],
    }


def format_show_text(ini_path: Path, doc: IniDocument, exists: bool) -> str:
    if not exists:
        return (
            f"INI file does not exist yet: {ini_path}\n"
            f"Run with --preset <name> (e.g. --preset balanced) to create it."
        )
    mapping = doc.to_dict()
    managed_lower = {s.lower() for s in MANAGED_SECTIONS}
    lines = [f"Current configuration: {ini_path}", "=" * 72]
    if doc.preamble:
        non_empty = [ln for ln in doc.preamble if ln.strip() and not ln.strip().startswith((";", "#"))]
        if non_empty:
            lines.append(f"Preamble entries ({len(non_empty)} preserved lines):")
            for ln in non_empty:
                lines.append(f"  {ln}")
            lines.append("")
    if not mapping:
        lines.append("(No INI sections found)")
        return "\n".join(lines)
    for sec_name, kv in mapping.items():
        tag = "Act 2" if sec_name.lower() in managed_lower else "Vanilla/Custom (preserved)"
        lines.append(f"[{sec_name}]  <{tag}>")
        for k, v in kv.items():
            lines.append(f"  {k}={v}")
        lines.append("")
    return "\n".join(lines).rstrip()


def format_merge_summary_text(
    *,
    preset_name: str | None,
    ini_path: Path,
    merge: MergeResult,
    written: bool,
    show_diff: bool,
) -> str:
    mode = "APPLIED" if written else "PREVIEW (dry-run, file not modified)"
    header = f"Preset '{preset_name}'" if preset_name else "Custom overrides"
    lines = [
        f"{header} -> {ini_path} [{mode}]",
        f"  Keys: +{merge.added_count} added, ~{merge.changed_count} changed, ={merge.unchanged_count} unchanged",
        f"  Managed sections updated : {', '.join(merge.touched_sections)}",
        f"  Preserved sections       : {', '.join(merge.preserved_sections) if merge.preserved_sections else '(none present)'}",
    ]
    if show_diff:
        lines.append("")
        if merge.unified_diff:
            lines.append(merge.unified_diff.rstrip("\r\n"))
        else:
            lines.append("(No differences — INI already matches target configuration)")
    return "\n".join(lines)


# ---------------------------------------------------------------------------
# Comprehensive Self-Test Suite (--self-test)
# ---------------------------------------------------------------------------


def run_self_test(as_json: bool = False) -> int:
    """Run isolated verification covering presets, safe merging, idempotency, and CLI flags."""
    results: list[dict[str, Any]] = []

    def check(name: str, condition: bool, detail: str = "") -> None:
        results.append({"test": name, "passed": bool(condition), "detail": detail})
        if not condition:
            raise AssertionError(f"Self-test failed [{name}]: {detail}")

    tmp_dir_path: Path | None = None
    try:
        # 1. Default path safety (must target .local/sandbox_win64/cossacks.ini, never Steam)
        norm_default = DEFAULT_INI_PATH.as_posix().lower()
        check(
            "default_path_sandboxed",
            norm_default.endswith("/.local/sandbox_win64/cossacks.ini")
            and "steamapps" not in norm_default,
            f"default={DEFAULT_INI_PATH}",
        )

        # 2. All 6 required presets exist and cover all 11 managed sections with valid values
        expected_presets = ("potato", "balanced", "ultra", "esports", "replay", "c3ai")
        check(
            "all_six_presets_defined",
            tuple(PRESETS.keys()) == expected_presets,
            f"presets={list(PRESETS.keys())}",
        )

        for pname, pdef in PRESETS.items():
            missing_secs = [s for s in MANAGED_SECTIONS if s not in pdef.sections]
            check(
                f"preset_{pname}_has_all_11_sections",
                len(missing_secs) == 0,
                f"missing={missing_secs}",
            )
            # Validate numeric engine constraints
            voices = int(pdef.sections["ModernAudio"]["MaxVoices"])
            buckets = int(pdef.sections["AssetCache"]["InitialBuckets"])
            min_h = float(pdef.sections["ModernCamera"]["MinHeight"])
            max_h = float(pdef.sections["ModernCamera"]["MaxHeight"])
            check(
                f"preset_{pname}_engine_bounds",
                (128 <= voices <= 256)
                and (buckets >= 16 and (buckets & (buckets - 1)) == 0)
                and (max_h > min_h)
                and pdef.sections["FastBoot"]["SkipHelloScreen"] == "1",
                f"voices={voices}, buckets={buckets}, height={min_h}..{max_h}",
            )

        # Spot-check signature preset properties
        check(
            "preset_potato_signature",
            PRESETS["potato"].sections["AssetCache"]["MaxCacheMB"] == "256"
            and PRESETS["potato"].sections["ModernDisplay"]["TargetFps"] == "60"
            and PRESETS["potato"].sections["HardwareScaler"]["ShadowQuality"] == "Minimal"
            and PRESETS["potato"].sections["ModernDisplay"]["BorderlessFullscreen"] == "1",
            "potato cache=256MB, fps=60, shadows=Minimal, borderless=1",
        )
        check(
            "preset_balanced_signature",
            PRESETS["balanced"].sections["AssetCache"]["MaxCacheMB"] == "1024"
            and PRESETS["balanced"].sections["ModernAudio"]["MaxVoices"] == "128"
            and PRESETS["balanced"].sections["Performance"]["PathfindThreads"] == "0"
            and PRESETS["balanced"].sections["HardwareScaler"]["ShadowMapSize"] in ("1024", "2048"),
            "balanced cache=1024MB, voices=128, pathfind=0, shadows=2048",
        )
        check(
            "preset_ultra_signature",
            PRESETS["ultra"].sections["HardwareScaler"]["ShadowMapSize"] == "4096"
            and PRESETS["ultra"].sections["HardwareScaler"]["MsaaSamples"] == "4"
            and PRESETS["ultra"].sections["AssetCache"]["MaxCacheMB"] == "4096"
            and PRESETS["ultra"].sections["ModernAudio"]["MaxVoices"] == "256"
            and PRESETS["ultra"].sections["ModernAudio"]["HrtfMode"] == "Enabled"
            and PRESETS["ultra"].sections["ModernCamera"]["MaxHeight"] == "2400.0"
            and PRESETS["ultra"].sections["ModernDisplay"]["TargetFps"] in ("144", "240"),
            "ultra shadows=4096, msaa=4, cache=4096MB, voices=256 HRTF, height=2400",
        )
        check(
            "preset_esports_signature",
            PRESETS["esports"].sections["Hotkeys"]["Preset"] == "ModernGrid"
            and PRESETS["esports"].sections["Hotkeys"]["StealControlGroups"] == "1"
            and PRESETS["esports"].sections["ModernDisplay"]["TargetFps"] == "144"
            and PRESETS["esports"].sections["Performance"]["DesyncInspectorEnabled"] == "1"
            and PRESETS["esports"].sections["HardwareScaler"]["BloomEnabled"] == "0",
            "esports QWER grid, steal groups, 144 FPS, desync ON, bloom OFF",
        )
        check(
            "preset_replay_signature",
            PRESETS["replay"].sections["Replay"]["ScrubberEnabled"] == "1"
            and PRESETS["replay"].sections["Replay"]["BidirectionalSeek"] == "1"
            and PRESETS["replay"].sections["Replay"]["KeyframeIntervalSec"] == "15"
            and PRESETS["replay"].sections["Replay"]["KeyframeBudgetMB"] == "1024"
            and PRESETS["replay"].sections["Replay"]["ObserverHudEnabled"] == "1"
            and PRESETS["replay"].sections["Performance"]["ProfilerEnabled"] == "1",
            "replay scrubber ON, 15s keyframes, 1024MB budget, observer HUD ON, profiler ON",
        )
        check(
            "preset_c3ai_signature",
            PRESETS["c3ai"].sections["ModBridge"]["Enabled"] == "true"
            and PRESETS["c3ai"].sections["ModBridge"]["PipeName"] == MOD_BRIDGE_DEFAULT_PIPE
            and PRESETS["c3ai"].sections["CrashGuard"]["WriteMiniDump"] == "1"
            and PRESETS["c3ai"].sections["Performance"]["DesyncInspectorEnabled"] == "1",
            "c3ai ModBridge Enabled=true + named pipe + CrashGuard MiniDump + Desync ON",
        )

        # 3. Safe INI merging on realistic vanilla cossacks.ini in temp dir
        vanilla_fixture = (
            "; Legacy TOSWParserEx preamble\r\n"
            "LogFileEnabled = true\r\n"
            "LogFileName = engine.log\r\n"
            "\r\n"
            "[Main]\r\n"
            "; Keep my vanilla language & network settings\r\n"
            "Language = English\r\n"
            "PlayerName = Hetman_1648\r\n"
            "AutoSaveInterval = 300\r\n"
            "\r\n"
            "[Graphics]\r\n"
            "; Vanilla graphics block must remain byte-for-byte untouched\r\n"
            "Width = 1920\r\n"
            "Height = 1080\r\n"
            "Fullscreen = 0\r\n"
            "TextureQuality = High\r\n"
            "\r\n"
            "[ModernCamera]\r\n"
            "; User comment inside managed section\r\n"
            "MaxHeight=900.0\r\n"
            "UserCustomCameraNote=KeepMeIntact\r\n"
            "\r\n"
            "[CustomUserMod]\r\n"
            "MyModFlag=enabled\r\n"
        )

        with tempfile.TemporaryDirectory(prefix="c3_cfg_selftest_") as tmp_dir:
            tmp_dir_path = Path(tmp_dir)
            ini_file = tmp_dir_path / "nested" / "cossacks.ini"
            ini_file.parent.mkdir(parents=True, exist_ok=True)
            ini_file.write_text(vanilla_fixture, encoding="utf-8", newline="")

            # 3a. Dry-run --diff must NOT touch the file on disk
            rc_diff, out_diff = _invoke_cli_capture(
                ["--preset", "ultra", "--diff", "--ini", str(ini_file)]
            )
            check(
                "cli_diff_dry_run_preserves_disk",
                rc_diff == EXIT_OK
                and read_text_exact(ini_file) == vanilla_fixture
                and "PREVIEW (dry-run" in out_diff
                and "+[FastBoot]" in out_diff,
                f"rc={rc_diff}",
            )

            # 3b. Apply every preset sequentially and confirm vanilla & custom data survive
            for pname in expected_presets:
                rc, _ = _invoke_cli_capture(["--preset", pname, "--ini", str(ini_file)])
                check(f"cli_apply_{pname}_exit_ok", rc == EXIT_OK, f"rc={rc}")

                content = read_text_exact(ini_file)
                doc = parse_ini_text(content)
                data = doc.to_dict()

                # Exact vanilla sections + preamble + comments + CRLF preserved
                check(
                    f"preserve_vanilla_after_{pname}",
                    "\r\n" in content
                    and "LogFileEnabled = true\r\n" in content
                    and "; Keep my vanilla language & network settings\r\n" in content
                    and "Language = English\r\n" in content
                    and "PlayerName = Hetman_1648\r\n" in content
                    and "; Vanilla graphics block must remain byte-for-byte untouched\r\n" in content
                    and "Width = 1920\r\n" in content
                    and "Height = 1080\r\n" in content
                    and "TextureQuality = High\r\n" in content
                    and "; User comment inside managed section\r\n" in content
                    and data["ModernCamera"].get("UserCustomCameraNote") == "KeepMeIntact"
                    and data["CustomUserMod"].get("MyModFlag") == "enabled",
                    f"preserved vanilla, CRLF & custom keys after {pname}",
                )

                # Confirm every managed key matches target preset
                expected_sections = PRESETS[pname].sections
                all_match = all(
                    data.get(sec, {}).get(k) == v
                    for sec, kv in expected_sections.items()
                    for k, v in kv.items()
                )
                check(f"managed_values_exact_{pname}", all_match, f"preset={pname}")

            # 3c. Idempotency: re-applying c3ai produces zero diff & identical bytes
            before_idem = read_text_exact(ini_file)
            rc_idem_diff, out_idem_diff = _invoke_cli_capture(
                ["--preset", "c3ai", "--diff", "--json", "--ini", str(ini_file)]
            )
            idem_payload = json.loads(out_idem_diff)
            rc_idem_apply, _ = _invoke_cli_capture(
                ["--preset", "c3ai", "--ini", str(ini_file)]
            )
            after_idem = read_text_exact(ini_file)
            check(
                "idempotent_reapply",
                rc_idem_diff == EXIT_OK
                and rc_idem_apply == EXIT_OK
                and idem_payload["summary"]["added"] == 0
                and idem_payload["summary"]["changed"] == 0
                and before_idem == after_idem,
                f"added={idem_payload['summary']['added']}, changed={idem_payload['summary']['changed']}",
            )

            # 3d. LF line-ending preservation on LF-formatted INI
            lf_ini = tmp_dir_path / "lf_only.ini"
            lf_ini.write_text("[Main]\nLanguage=Ukrainian\n", encoding="utf-8", newline="")
            rc_lf, _ = _invoke_cli_capture(["--preset", "balanced", "--ini", str(lf_ini)])
            lf_content = read_text_exact(lf_ini)
            check(
                "preserve_lf_line_endings",
                rc_lf == EXIT_OK
                and "\r\n" not in lf_content
                and "[Main]\nLanguage=Ukrainian\n" in lf_content,
                "LF-only file preserved LF endings",
            )

            # 3d. --show --json and --list-presets --json
            rc_show, out_show = _invoke_cli_capture(
                ["--show", "--json", "--ini", str(ini_file)]
            )
            show_payload = json.loads(out_show)
            check(
                "cli_show_json",
                rc_show == EXIT_OK
                and show_payload["exists"] is True
                and show_payload["sections"]["Main"]["PlayerName"] == "Hetman_1648"
                and show_payload["sections"]["ModBridge"]["Enabled"] == "true",
                f"sections={len(show_payload['sections'])}",
            )

            rc_list, out_list = _invoke_cli_capture(["--list-presets", "--json"])
            list_payload = json.loads(out_list)
            check(
                "cli_list_presets_json",
                rc_list == EXIT_OK and len(list_payload["presets"]) == 6,
                f"count={len(list_payload['presets'])}",
            )

            # 3e. Creating a brand-new INI from scratch in a non-existent subdir
            fresh_ini = tmp_dir_path / "brand_new" / "cossacks.ini"
            rc_fresh, _ = _invoke_cli_capture(
                [
                    "--preset",
                    "ultra",
                    "--set",
                    "ModernDisplay.TargetFps=144",
                    "--ini",
                    str(fresh_ini),
                ]
            )
            fresh_doc = parse_ini_text(fresh_ini.read_text(encoding="utf-8")).to_dict()
            check(
                "cli_create_fresh_with_override",
                rc_fresh == EXIT_OK
                and fresh_doc["ModernDisplay"]["TargetFps"] == "144"
                and fresh_doc["HardwareScaler"]["ShadowMapSize"] == "4096",
                "created fresh INI with --set override",
            )

            # 3f. Error handling: unknown preset and protected vanilla --set must fail cleanly
            rc_bad_preset, _ = _invoke_cli_capture(
                ["--preset", "nonexistent_preset", "--ini", str(ini_file)]
            )
            rc_bad_set, _ = _invoke_cli_capture(
                ["--set", "Graphics.Width=640", "--ini", str(ini_file)]
            )
            check(
                "cli_error_handling",
                rc_bad_preset != EXIT_OK and rc_bad_set != EXIT_OK,
                f"rc_bad_preset={rc_bad_preset}, rc_bad_set={rc_bad_set}",
            )

        # 4. Verify temp directory was fully cleaned up
        check(
            "temp_files_cleaned_up",
            tmp_dir_path is not None and not tmp_dir_path.exists(),
            f"tmp_exists={tmp_dir_path.exists() if tmp_dir_path else None}",
        )

    except AssertionError as exc:
        if as_json:
            print(json.dumps({"ok": False, "error": str(exc), "tests": results}, indent=2))
        else:
            print(f"[FAIL] {exc}", file=sys.stderr)
        return EXIT_ERROR

    if as_json:
        print(
            json.dumps(
                {
                    "ok": True,
                    "passed": len(results),
                    "total": len(results),
                    "tests": results,
                },
                indent=2,
            )
        )
    else:
        print(f"[PASS] configure_engine self-test: {len(results)}/{len(results)} checks passed (temp files cleaned).")
    return EXIT_OK


def _invoke_cli_capture(argv: list[str]) -> tuple[int, str]:
    buf_out = io.StringIO()
    buf_err = io.StringIO()
    with redirect_stdout(buf_out), redirect_stderr(buf_err):
        rc = main(argv)
    return rc, buf_out.getvalue()


# ---------------------------------------------------------------------------
# CLI Entry Point
# ---------------------------------------------------------------------------


def build_arg_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="configure_engine.py",
        description=(
            "Cossacks 3 Act 2 Engine Preset Configurator CLI. "
            "Safely tunes cossacks.ini with hardware/playstyle presets while "
            "preserving existing vanilla [Main] and [Graphics] sections untouched."
        ),
        epilog=(
            "Safety: defaults to .local/sandbox_win64/cossacks.ini inside this repo. "
            "Installed Steam folders are never modified unless passed explicitly via --ini."
        ),
    )
    parser.add_argument(
        "--preset",
        metavar="NAME",
        help=f"Apply a built-in engine preset ({', '.join(PRESETS.keys())}).",
    )
    parser.add_argument(
        "--list-presets",
        action="store_true",
        help="List all built-in hardware & playstyle presets and exit.",
    )
    parser.add_argument(
        "--ini",
        metavar="PATH",
        default=None,
        help=(
            "Target cossacks.ini path "
            f"(default: {DEFAULT_INI_REL.as_posix()})."
        ),
    )
    parser.add_argument(
        "--show",
        action="store_true",
        help="Display current effective INI sections (or resulting config after --preset).",
    )
    parser.add_argument(
        "--diff",
        action="store_true",
        help="Preview unified diff and key changes for --preset/--set without modifying disk.",
    )
    parser.add_argument(
        "--set",
        dest="overrides",
        action="append",
        default=[],
        metavar="SECTION.KEY=VALUE",
        help="Optional per-key override applied on top of --preset (repeatable).",
    )
    parser.add_argument(
        "--json",
        action="store_true",
        help="Emit machine-readable JSON output.",
    )
    parser.add_argument(
        "--self-test",
        action="store_true",
        help="Run built-in isolated verification suite and exit.",
    )
    return parser


def main(argv: list[str] | None = None) -> int:
    parser = build_arg_parser()
    args = parser.parse_args(argv)

    if args.self_test:
        return run_self_test(as_json=args.json)

    if args.list_presets:
        if args.json:
            print(json.dumps(format_preset_list_json(), indent=2))
        else:
            print(format_preset_list_text())
        return EXIT_OK

    ini_path = Path(args.ini).expanduser() if args.ini else DEFAULT_INI_PATH

    # No action flags -> print friendly preset list & usage hint
    if not args.preset and not args.overrides and not args.show and not args.diff:
        if args.json:
            print(json.dumps(format_preset_list_json(), indent=2))
        else:
            print(format_preset_list_text())
            print("\nTip: pass --preset <name> to apply, --diff to preview, or --show to inspect.")
        return EXIT_OK

    if args.diff and not args.preset and not args.overrides:
        msg = "--diff requires --preset <name> (or --set SECTION.KEY=VALUE) to preview changes."
        if args.json:
            print(json.dumps({"ok": False, "error": msg}, indent=2))
        else:
            print(f"Error: {msg}", file=sys.stderr)
        return EXIT_ERROR

    # Pure --show (read-only inspection)
    if args.show and not args.preset and not args.overrides:
        exists = ini_path.exists()
        doc, _ = load_ini_document(ini_path)
        if args.json:
            payload = {
                "ok": True,
                "ini": str(ini_path),
                "exists": exists,
                "sections": doc.to_dict() if exists else {},
            }
            print(json.dumps(payload, indent=2))
        else:
            print(format_show_text(ini_path, doc, exists))
        return EXIT_OK

    # Build target updates from --preset and optional --set overrides
    updates: dict[str, dict[str, str]] = OrderedDict()
    preset_def: PresetDefinition | None = None
    try:
        if args.preset:
            preset_def = resolve_preset(args.preset)
            for sec, kv in preset_def.sections.items():
                updates[sec] = OrderedDict(kv)
        for spec in args.overrides:
            sec, key, val = parse_set_override(spec)
            updates.setdefault(sec, OrderedDict())[key] = val
    except ValueError as exc:
        if args.json:
            print(json.dumps({"ok": False, "error": str(exc)}, indent=2))
        else:
            print(f"Error: {exc}", file=sys.stderr)
        return EXIT_ERROR

    doc, existing_text = load_ini_document(ini_path)
    banner = (
        f"; Cossacks 3 Act 2 Engine Configuration "
        f"(generated by tools/configure_engine.py"
        + (f", preset={preset_def.name}" if preset_def else "")
        + ")"
    )
    merge = merge_sections_into_document(
        doc,
        updates,
        existing_text=existing_text,
        ini_label=ini_path.name,
        banner_comment=banner,
    )

    written = False
    if not args.diff:
        try:
            atomic_write_text(ini_path, merge.new_text)
            written = True
        except OSError as exc:
            if args.json:
                print(json.dumps({"ok": False, "error": str(exc)}, indent=2))
            else:
                print(f"Error writing {ini_path}: {exc}", file=sys.stderr)
            return EXIT_ERROR

    if args.json:
        payload: dict[str, Any] = {
            "ok": True,
            "ini": str(ini_path),
            "preset": preset_def.name if preset_def else None,
            "written": written,
            "dry_run": bool(args.diff),
            "summary": {
                "added": merge.added_count,
                "changed": merge.changed_count,
                "unchanged": merge.unchanged_count,
            },
            "touched_sections": merge.touched_sections,
            "preserved_sections": merge.preserved_sections,
            "changes": [
                {
                    "section": c.section,
                    "key": c.key,
                    "action": c.action,
                    "old": c.old_value,
                    "new": c.new_value,
                }
                for c in merge.changes
                if c.action != "unchanged"
            ],
        }
        if args.diff:
            payload["diff"] = merge.unified_diff
        if args.show:
            payload["sections"] = parse_ini_text(merge.new_text).to_dict()
        print(json.dumps(payload, indent=2))
    else:
        print(
            format_merge_summary_text(
                preset_name=preset_def.name if preset_def else None,
                ini_path=ini_path,
                merge=merge,
                written=written,
                show_diff=bool(args.diff),
            )
        )
        if args.show:
            print()
            print(format_show_text(ini_path, parse_ini_text(merge.new_text), True))

    return EXIT_OK


if __name__ == "__main__":
    raise SystemExit(main())
