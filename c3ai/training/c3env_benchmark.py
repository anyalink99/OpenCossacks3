#!/usr/bin/env python3
"""Measure Cossacks 3 live-simulation throughput through c3agent MCP.

The benchmark intentionally uses only Python's standard library. A match may
be started manually or through c3agent.start_skirmish before running it.
"""

from __future__ import annotations

import argparse
import ctypes
import datetime as dt
import json
import os
import pathlib
import platform
import statistics
import subprocess
import sys
import time
from ctypes import wintypes
from typing import Any


ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT_AGENT = ROOT / "c3ai" / "c3agent" / "server" / "c3agent.exe"
DEFAULT_ARTIFACTS = ROOT / "c3ai" / "training" / "artifacts"


class McpError(RuntimeError):
    pass


class McpClient:
    def __init__(self, executable: pathlib.Path) -> None:
        self.process = subprocess.Popen(
            [str(executable)],
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
            stderr=subprocess.DEVNULL,
            text=True,
            encoding="utf-8",
            bufsize=1,
        )
        self.next_id = 1

    def request(self, method: str, params: dict[str, Any] | None = None) -> dict[str, Any]:
        if not self.process.stdin or not self.process.stdout:
            raise McpError("c3agent stdio is unavailable")
        request_id = self.next_id
        self.next_id += 1
        message: dict[str, Any] = {
            "jsonrpc": "2.0",
            "id": request_id,
            "method": method,
        }
        if params is not None:
            message["params"] = params
        self.process.stdin.write(json.dumps(message, separators=(",", ":")) + "\n")
        self.process.stdin.flush()
        line = self.process.stdout.readline()
        if not line:
            raise McpError(f"c3agent exited unexpectedly ({self.process.poll()})")
        response = json.loads(line)
        if response.get("id") != request_id:
            raise McpError(f"unexpected JSON-RPC response id: {response!r}")
        if "error" in response:
            raise McpError(str(response["error"]))
        return response["result"]

    def call_tool(self, name: str, arguments: dict[str, Any] | None = None) -> dict[str, Any]:
        result = self.request(
            "tools/call",
            {"name": name, "arguments": arguments or {}},
        )
        content = result.get("content", [])
        if not content or content[0].get("type") != "text":
            raise McpError(f"tool {name} returned no JSON text")
        payload = json.loads(content[0]["text"])
        if result.get("isError") or not payload.get("ok", False):
            raise McpError(payload.get("message", f"tool {name} failed"))
        return payload

    def close(self) -> None:
        if self.process.poll() is None:
            self.process.terminate()
            try:
                self.process.wait(timeout=3)
            except subprocess.TimeoutExpired:
                self.process.kill()
                self.process.wait(timeout=3)


if os.name == "nt":
    kernel32 = ctypes.WinDLL("kernel32", use_last_error=True)
    psapi = ctypes.WinDLL("psapi", use_last_error=True)
    PROCESS_QUERY_LIMITED_INFORMATION = 0x1000
    PROCESS_VM_READ = 0x0010

    class FILETIME(ctypes.Structure):
        _fields_ = [("low", wintypes.DWORD), ("high", wintypes.DWORD)]

    class PROCESS_MEMORY_COUNTERS(ctypes.Structure):
        _fields_ = [
            ("cb", wintypes.DWORD),
            ("PageFaultCount", wintypes.DWORD),
            ("PeakWorkingSetSize", ctypes.c_size_t),
            ("WorkingSetSize", ctypes.c_size_t),
            ("QuotaPeakPagedPoolUsage", ctypes.c_size_t),
            ("QuotaPagedPoolUsage", ctypes.c_size_t),
            ("QuotaPeakNonPagedPoolUsage", ctypes.c_size_t),
            ("QuotaNonPagedPoolUsage", ctypes.c_size_t),
            ("PagefileUsage", ctypes.c_size_t),
            ("PeakPagefileUsage", ctypes.c_size_t),
        ]

    kernel32.OpenProcess.restype = wintypes.HANDLE
    kernel32.GetProcessTimes.argtypes = [
        wintypes.HANDLE,
        ctypes.POINTER(FILETIME),
        ctypes.POINTER(FILETIME),
        ctypes.POINTER(FILETIME),
        ctypes.POINTER(FILETIME),
    ]
    kernel32.CloseHandle.argtypes = [wintypes.HANDLE]
    psapi.GetProcessMemoryInfo.argtypes = [
        wintypes.HANDLE,
        ctypes.POINTER(PROCESS_MEMORY_COUNTERS),
        wintypes.DWORD,
    ]


def _filetime_seconds(value: "FILETIME") -> float:
    ticks = (value.high << 32) | value.low
    return ticks / 10_000_000.0


def process_sample(pid: int) -> dict[str, float] | None:
    if os.name != "nt" or pid <= 0:
        return None
    handle = kernel32.OpenProcess(
        PROCESS_QUERY_LIMITED_INFORMATION | PROCESS_VM_READ, False, pid
    )
    if not handle:
        return None
    try:
        created, exited, kernel, user = FILETIME(), FILETIME(), FILETIME(), FILETIME()
        memory = PROCESS_MEMORY_COUNTERS()
        memory.cb = ctypes.sizeof(memory)
        if not kernel32.GetProcessTimes(
            handle,
            ctypes.byref(created),
            ctypes.byref(exited),
            ctypes.byref(kernel),
            ctypes.byref(user),
        ):
            return None
        if not psapi.GetProcessMemoryInfo(handle, ctypes.byref(memory), memory.cb):
            return None
        return {
            "cpu_seconds": _filetime_seconds(kernel) + _filetime_seconds(user),
            "working_set_mb": memory.WorkingSetSize / (1024.0 * 1024.0),
        }
    finally:
        kernel32.CloseHandle(handle)


def gpu_name() -> str | None:
    try:
        completed = subprocess.run(
            ["nvidia-smi", "--query-gpu=name", "--format=csv,noheader"],
            check=True,
            capture_output=True,
            text=True,
            timeout=3,
        )
        return completed.stdout.strip().splitlines()[0]
    except (OSError, subprocess.SubprocessError, IndexError):
        return None


def wait_for_match(client: McpClient, timeout: float) -> dict[str, Any]:
    deadline = time.monotonic() + timeout
    last_message = ""
    while time.monotonic() < deadline:
        try:
            status = client.call_tool("session_state")
            forces = status.get("forces", {})
            if (
                status.get("in_live_match")
                and status.get("game_mode") == 1
                and int(forces.get("own_units", 0)) > 0
            ):
                return status
            last_message = (
                "map generation is still in progress"
                if status.get("game_mode") == 1
                else status.get("message", "not in a live match")
            )
        except McpError as error:
            last_message = str(error)
        remaining = max(0, int(deadline - time.monotonic()))
        print(f"Waiting for a single-player match ({remaining}s): {last_message}", end="\r")
        time.sleep(1)
    print()
    raise McpError("timed out waiting for a live single-player match")


def phase(
    client: McpClient,
    factor: float,
    target_game_seconds: float,
    poll_seconds: float,
    background: bool,
) -> dict[str, Any]:
    initial = client.call_tool(
        "set_simulation_control",
        {
            "enabled": True,
            "speed_multiplier": factor,
            "background_progress": background,
        },
    )
    start_wall = time.monotonic()
    start_game = float(initial["game_time"])
    game_pid = int(initial["process_id"])
    process_start = {
        "cossacks": process_sample(game_pid),
        "c3agent": process_sample(client.process.pid),
    }
    achieved_samples: list[float] = []
    efficiency_samples: list[float] = []
    final = initial
    deadline = start_wall + max(120.0, target_game_seconds * 4.0)
    while float(final["game_time"]) - start_game < target_game_seconds:
        if time.monotonic() >= deadline:
            raise McpError(
                f"simulation stalled at requested {factor:g}x for "
                f"{time.monotonic() - start_wall:.1f}s"
            )
        time.sleep(poll_seconds)
        final = client.call_tool("simulation_status")
        if not final.get("in_live_match"):
            raise McpError("match ended during benchmark")
        simulation = final["simulation"]
        achieved = float(simulation.get("achieved_speed_multiplier", 0.0))
        if achieved > 0:
            achieved_samples.append(achieved)
            efficiency_samples.append(achieved / factor)
    end_wall = time.monotonic()
    wall_seconds = end_wall - start_wall
    game_seconds = float(final["game_time"]) - start_game
    process_end = {
        "cossacks": process_sample(game_pid),
        "c3agent": process_sample(client.process.pid),
    }
    processes: dict[str, Any] = {}
    for name in ("cossacks", "c3agent"):
        before, after = process_start[name], process_end[name]
        if before and after:
            processes[name] = {
                "cpu_core_equivalents": round(
                    max(0.0, after["cpu_seconds"] - before["cpu_seconds"]) / wall_seconds,
                    4,
                ),
                "working_set_mb": round(after["working_set_mb"], 2),
            }
    observed = game_seconds / wall_seconds
    return {
        "requested_multiplier": factor,
        "observed_multiplier": round(observed, 4),
        "observed_efficiency": round(observed / factor, 4),
        "controller_median_multiplier": round(statistics.median(achieved_samples), 4)
        if achieved_samples
        else None,
        "controller_median_efficiency": round(statistics.median(efficiency_samples), 4)
        if efficiency_samples
        else None,
        "game_seconds": round(game_seconds, 3),
        "wall_seconds": round(wall_seconds, 3),
        "samples": len(achieved_samples),
        "processes": processes,
    }


def parse_factors(value: str) -> list[float]:
    factors = [float(item.strip()) for item in value.split(",") if item.strip()]
    if not factors or any(factor < 0.1 or factor > 20.0 for factor in factors):
        raise argparse.ArgumentTypeError("factors must be within 0.1..20")
    return factors


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--agent", type=pathlib.Path, default=DEFAULT_AGENT)
    parser.add_argument("--factors", type=parse_factors, default=parse_factors("1,2,5,10,20"))
    parser.add_argument("--phase-game-seconds", type=float, default=30.0)
    parser.add_argument("--poll-seconds", type=float, default=0.25)
    parser.add_argument("--wait-seconds", type=float, default=300.0)
    parser.add_argument("--no-background", action="store_true")
    parser.add_argument("--output", type=pathlib.Path)
    args = parser.parse_args()
    if args.phase_game_seconds <= 0 or args.poll_seconds <= 0 or args.wait_seconds <= 0:
        parser.error("durations must be positive")
    agent = args.agent.resolve()
    if not agent.is_file():
        parser.error(f"c3agent executable not found: {agent}; build c3ai/c3agent first")
    stamp = dt.datetime.now().astimezone().strftime("%Y%m%d-%H%M%S%z")
    output = args.output or (DEFAULT_ARTIFACTS / f"c3env-benchmark-{stamp}.json")
    output = output.resolve()
    report: dict[str, Any] = {
        "schema_version": 1,
        "started_at": dt.datetime.now().astimezone().isoformat(),
        "host": {
            "platform": platform.platform(),
            "processor": platform.processor(),
            "logical_cpus": os.cpu_count(),
            "gpu": gpu_name(),
        },
        "configuration": {
            "agent": str(agent),
            "factors": args.factors,
            "phase_game_seconds": args.phase_game_seconds,
            "poll_seconds": args.poll_seconds,
            "background_progress": not args.no_background,
        },
        "phases": [],
    }
    client = McpClient(agent)
    try:
        initialize = client.request(
            "initialize",
            {
                "protocolVersion": "2025-03-26",
                "capabilities": {},
                "clientInfo": {"name": "c3env-benchmark", "version": "0.1.0"},
            },
        )
        report["server"] = initialize.get("serverInfo")
        status = wait_for_match(client, args.wait_seconds)
        print(f"Connected to cossacks.exe PID {status['process_id']} at game t={status['game_time']:.1f}")
        client.call_tool("set_game_paused", {"paused": False})
        for factor in args.factors:
            print(f"Benchmarking {factor:g}x ...", flush=True)
            result = phase(
                client,
                factor,
                args.phase_game_seconds,
                args.poll_seconds,
                not args.no_background,
            )
            report["phases"].append(result)
            print(
                f"  observed {result['observed_multiplier']:.2f}x "
                f"({result['observed_efficiency'] * 100:.1f}% efficiency), "
                f"{result['wall_seconds']:.2f}s wall"
            )
        report["completed_at"] = dt.datetime.now().astimezone().isoformat()
        output.parent.mkdir(parents=True, exist_ok=True)
        output.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        print(f"Report: {output}")
        return 0
    except (McpError, OSError, ValueError, KeyError) as error:
        report["completed_at"] = dt.datetime.now().astimezone().isoformat()
        report["error"] = str(error)
        try:
            output.parent.mkdir(parents=True, exist_ok=True)
            output.write_text(
                json.dumps(report, ensure_ascii=False, indent=2) + "\n",
                encoding="utf-8",
            )
            print(f"Partial report: {output}", file=sys.stderr)
        except OSError:
            pass
        print(f"ERROR: {error}", file=sys.stderr)
        return 1
    finally:
        try:
            client.call_tool("set_simulation_control", {"enabled": False})
        except Exception:
            pass
        client.close()


if __name__ == "__main__":
    raise SystemExit(main())
