# Threading Model in `cossacks.exe`

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Status: analyzed on 2026-05-18 while closing 3 topics.

## Summary

`cossacks.exe` has **exactly 1 `CreateThread` call** (via Delphi RTL `_System_BeginThread` at `0x004053b4`). Every thread is created through it. **Seven `TThread` descendant constructors** were found in `.text` — these are the seven thread classes that can exist in a single process.

Each class can spawn **multiple** instances (especially `PathDataWorker`, a pool of N workers). Physically, a typical session runs **~10–15 threads**, while **active CPU load is concentrated on 3–4 of them**.

## Delphi Thread Architecture

```
WinAPI CreateThread
  ↑ (1 call site)
_System_BeginThread (FUN_004053b4)
  ↑ (1 call site)
_TThread_Create (FUN_0042de98)
  ↑ (7 call sites = 7 descendant constructors)
  ├─ _TPathDataWorkerThread_Create        (pool, N instances)
  ├─ _TPathDataThreadPool_Create          (1 instance, owns pool above)
  ├─ _TDWSScriptEvalThread_Create         (on demand, FreeOnTerminate)
  ├─ _TGUIWorkerThread_Create             (lazy, per owner)
  ├─ _TPlayerWorkerThread_Create          (lazy, per player)
  ├─ _TConnectionWorkerThread_Create      (per network connection)
  ├─ _THeartbeatThread_Create             (timer + callback)
  └─ _TServerWorkerThread_Create          (base/abstract; instantiated by net code)
```

All 7 classes call `_TThread_Create(self, suspended)`, which internally calls `_System_BeginThread(_TThread_ThreadProc, self)`, allocating an 8-byte `{thread_proc, instance}` record and passing it to `CreateThread` via the universal `_System_ThreadWrapper`.

`_TThread_ThreadProc` (`FUN_0042ddf0`) is the universal entry function: it invokes `instance.Execute` through **vtable[+4]** (= second slot, Delphi VMT convention). Upon returning from `Execute`, `_TThread_ThreadProc` sets `+0x10 = 1` (terminated flag) and optionally calls `_TObject_Free(self)` (if `FreeOnTerminate == 1`).

## The Seven Thread Classes in Detail

### 1. `_TPathDataWorkerThread` (`FUN_005bb228`, class @ `LAB_005b4c94`)

| Parameter | Value |
|---|---|
| Priority | 1 (LOWEST) |
| Sleep when idle | 10 ms |
| FreeOnTerminate | 0 (managed by pool) |
| State | `self.+0x40 = TQueue` (work items) |
| Purpose | Async A* pathfinding |

Pool worker threads. Pop a path task from the queue, compute it, store the result, and sleep. The pool creates multiple workers (defaults configurable via `PathDataThreadStaticPriority` / `PathDataThreadSleepLength` from DWS).

**On a modern PC they consume ~5–15% of one core** (depending on unit count and combat activity). **During 1000+ unit battles they can saturate 100% of a core.**

### 2. `_TPathDataThreadPool` (`FUN_005b4fdc`, owner object)

Not a thread itself, but the **pool owner**. Has no thread of its own; creates workers and shares the task queue among them.

Created via `FUN_00736a88` (`PathfindingManager init`) once at session startup.

### 3. `_TDWSScriptEvalThread` (`FUN_007058d0`, class @ `LAB_007058a0`)

| Parameter | Value |
|---|---|
| Priority | default (normal) |
| FreeOnTerminate | 1 |
| Purpose | Async evaluation of DWS expressions |

Created via DWS native `EvaluateCodeThread(expression: String): Integer`. Scripts call it when something slow needs to be evaluated in the background. Returns a handle for polling status. **Rarely used** in the main game — mostly for debugging/tooling.

### 4. `_TGUIWorkerThread` (`FUN_00771524`, class @ `PTR_FUN_0076b6f0`)

| Parameter | Value |
|---|---|
| Priority | 4 (HIGHEST) |
| FreeOnTerminate | 0 |
| Storage | `owner.+0x3a8` (lazy init) |

Created **lazily** on first access via `FUN_0076b884`. The `0x0076...` address bucket corresponds to GUI code. **Suspected purpose**: likely asynchronous loading of GUI assets (icons, production-queue unit textures) or async input/Steam-API callbacks.

### 5. `_TPlayerWorkerThread` (`FUN_007910c0`, class @ `PTR_FUN_00789b38`)

| Parameter | Value |
|---|---|
| Priority | 4 (HIGHEST) |
| FreeOnTerminate | 0 |
| Storage | `owner.+0xa8` (lazy init) |

Lazily created per `TPlayer`. **Purpose**: likely handling input from network players or background AI processing (for CPU players).

### 6. `_TConnectionWorkerThread` (`FUN_005acc04`, class @ `PTR_FUN_005aa4b4`)

| Parameter | Value |
|---|---|
| Priority | default |
| FreeOnTerminate | varies |
| Created when | `owner.+0x58 == 1` (server-side connection) |
| Storage | `owner.+0x6c` |

Indy10 (or a similar network library) spawns **one thread per incoming connection**, only when the process is the match host. For clients in an MP match: 0 instances.

### 7. `_THeartbeatThread` (`FUN_005b2240`)

| Parameter | Value |
|---|---|
| Poll interval | 1000 ms (configured at `+0x6c`) |
| Callback | `+0x70` (`PTR_LAB_00422d48` wrapper) |

Ticks once per second and invokes a callback. **Purpose**: server keep-alive / connection liveness check / Steam presence update.

### 8. `_TServerWorkerThread` (`FUN_005acc64`) — Base Class

Abstract base for server-side workers. Has no direct callers; inherited and instantiated polymorphically. Contains a critical section (`+0x4c`) to protect queue access; priority HIGHEST.

## Real-World Load Summary

| Thread | Typical Load | Peak Conditions |
|---|---|---|
| **Main thread** (cadencer + render + scripts + GUI) | 60–90% of one core | Always — "one large single-threaded loop" |
| **PathDataWorkers** (1–4 threads) | 5–30% total | Large battles, many new path requests |
| **DWS Script Eval** | 0–5% | Only when script calls `EvaluateCodeThread` |
| **GUI Worker** | <5% | Opening menus, redrawing portraits |
| **Player Workers** (1 per player) | 1–10% each | AI players making decisions |
| **Connection Workers** (host) | ~1% × client count | MP host processing incoming packets |
| **Heartbeat** | <0.1% | — |

**Main conclusion**: on a modern **4-core CPU**, the game uses:
- 1 core at ~80% (main thread)
- 1 core at ~30% (path pool + GUI workers combined)
- Remaining cores mostly idle (~5%)

This is an **architectural limitation** of a 2005–2010 era Delphi + DirectX stack, where "multi-core scaling" simply meant "offload I/O to a separate thread." Modern engines (Unity DOTS, Unreal Niagara) use **job-system parallelism** — massively parallel processing of thousands of entities via a work-stealing pool. C3 does not do this: every unit is processed sequentially on the main thread inside a DWS script `ProcessAll` loop.

## Why a Weak PC Slows Down Like This

On a weak CPU:
- The main thread cannot keep up with tick rate -> cadencer cap (`+0x60`) drops time -> world slow-mo.
- PathDataWorkers fall behind on the queue -> units "think" longer -> growing queue -> further lag.
- Connection threads (on host) may fail to process packets on time -> clients receive out-of-sync data -> desync.

On a strong CPU:
- Main thread ticks at full speed.
- Path pool clears instantaneously.
- Spare cores do not help — there is nothing left to parallelize.

**Therefore upgrading from 4 -> 12 cores does not yield a proportional boost.** Only **single-core clock + IPC upgrades** (Zen 4, Raptor Lake, etc.) help, because the main thread is the bottleneck.

## What Would Be Possible With Source Code

1. **Unit job system**: partition ticks by spatial regions and process each region on a worker.
2. **Render thread**: move D3D9/GL calls to a dedicated thread (currently all on main).
3. **Audio thread**: same for sound.
4. **Parallel pathfinding**: partially exists (`PathDataWorkers`), can be expanded.

These are standard optimizations adopted across engines after ~2012. In the original C3 codebase they require rewriting the tick loop and the entire renderer.

## Cross-References

- `findings/systems/pathfinding.md` — high-level details of `PathDataWorkers`.
- `findings/systems/collision_and_cadencer.md` — main-thread cadencer.
- Public `internals/engine/native_api.md` — DWS API for controlling the pathfind pool (`PathDataThread*`).
