# Replay Storage — RAM Buffer vs Disk Streaming (Feasibility)

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Status: feasibility study for a modification to "write replays straight to disk."
**Current implementation: replays live entirely in RAM**, dumped to disk only on an explicit `UserProfileSaveReplay` call from script.

## TL;DR

| Aspect | Current | Desired (Player Proposal) |
|---|---|---|
| Replay buffer during gameplay | RAM (`TMemoryStream`-like, grows via `_Stream_WriteBytes` -> `FUN_005b4334` resize) | `TFileStream`, incremental writes |
| RAM usage per 1 hour of play | ~50–200 MB | ~constant (only current tick buffer) |
| Saving to file | Only on `UserProfileSaveReplay()` from script (at game end) | Continuous (file already on disk) |
| Behavior on crash | Replay is **completely lost** | Preserved up to the last flush |

## Current Architecture

### RecordManager + Streams

(see `systems/record_sync.md`, `meta/global_state.md` §2)

```
DMScriptRoot.submanager (TGameSubManager)
  └─ +0x6c → record_manager (TRecordManager)
       ├─ +0x118 → write_stream  ← THE RAM buffer
       └─ +0x128 → read_stream
```

Every `RecordCustomWrite*` (Integer/Float/Boolean/String/PackedFloat/Buffer, etc.) writes via `_Stream_WriteBytes` (`0x005b4620`), which:

1. If current `position + length > buffer_size` — calls `FUN_005b4334` (resize), doubling capacity.
2. `memcpy`s data into `buffer + position`.
3. Increments `position`.

This is the **standard Delphi `TMemoryStream` pattern**: one allocated block of memory that **grows geometrically as writes arrive**.

### Save-to-File

DWS native `UserProfileSaveReplay(name, originalMap)` (`0x006c7c1c`) — called from script (likely from end-game/save hooks). It performs:

```c
// Decompilation pseudocode:
char *fullPath = ResolveProfilePath(name);                     // FUN_00738834
StopReplayRecording(submanager, /*save=*/1);                   // FUN_00712e88
fullPath = ResolveProfilePath(name);                           // duplicated — atomic write
WriteReplayToFile(submanager, fullPath, originalMap);          // FUN_007145d4 ← THE I/O
CleanupProfilePath(submanager.+0x190);                         // FUN_00738260
```

`FUN_007145d4` (`WriteReplayToFile`):

```c
SuspendUI(submanager);
_PathThread_Suspend(pathPool);              // pause workers (avoid data race)
fileHelper = CreateFileWriter(name, 0xffff, 0);    // FUN_004c32fc
WriteWholeReplay(submanager, fileHelper, originalMap);   // FUN_00714660 ← dump
_TObject_Free(fileHelper);
_PathThread_Resume(pathPool);
ResumeUI(submanager);
```

This is **single-shot**: the entire RAM buffer is written in one atomic act. No incremental flushing.

## Why This Is "Bad" (Player Perspective)

1. **RAM usage grows linearly with match length.** The buffer doubles as needed and is never freed. For a 2–3 hour 8-player match, that means hundreds of megabytes.
2. **Crash = total replay loss.** Driver freeze, OOM, Ctrl+Alt+Del — nothing was saved.
3. **Page-file / swap pressure on lower-end PCs.** The replay buffer competes for RAM with the rest of the game state.

## Can a Mod Fix This?

### Option A — Binary Patch (Complete Solution)

**What is needed:**
- At `write_stream` creation (`RecordManager` constructor / Init), replace `TMemoryStream.Create` with `TFileStream.Create(path, fmCreate)`.
- Remove (or stub out) the resize logic in `FUN_005b4334`.
- In `UserProfileSaveReplay` (= `FUN_007145d4`), replace `WriteWholeReplay` with `FlushAndClose` (since the file is already on disk).
- File naming: write initially to a temporary filename, then rename to the final name on `UserProfileSaveReplay`.

**Obstacles:**
- Requires patching `cossacks.exe`. A pure DWS mod cannot cover this.
- `TFileStream` != `TMemoryStream` across all `_Stream_*` primitives. It might work (Delphi `TStream` is the base class), but requires testing across all 30+ `RecordCustomWrite*` call sites.
- Must address `read_stream` (`+0x128`) as well — it is used for loading with the same RAM logic. Changing it too means more work.

**Achievable**, but this is an **engine patch**, not a mod project.

### Option B — Script-Side Rolling Autosave

**What:** invoke `UserProfileSaveReplay` from script every N seconds (e.g., in the `_misc_DoAlarm` tick or a similar callback).

```pascal
// DWS pseudocode:
if g_sec mod 30 == 0:
    UserProfileSaveReplay('autosave_' + matchid, originalMap);
```

**What this gives:**
- Every 30 seconds `WriteReplayToFile` dumps the ENTIRE accumulated buffer to disk. Gameplay pauses for fractions of a second (UI suspend + path-thread suspend).
- On crash, `autosave_<id>.rep` retains state up to the last flush.

**What this does NOT give:**
- **RAM is not freed.** The buffer keeps growing. Saving copies the buffer to disk without truncating RAM.
- **Geometric I/O amplification.** Writing every 30 seconds rewrites the ENTIRE growing buffer each time. After an hour of play, each autosave writes 100+ MB. Unpleasant SSD write amplification.
- **UI frame drop.** `SuspendUI` + `PathThread_Suspend` -> 100–500 ms pause. Players will notice.

**Achievable without a binary patch**, but **does not solve the RAM problem** — only crash recovery.

### Option C — Hybrid (Crash Recovery Only, No RAM Fix)

A small DWS timer that calls `UserProfileSaveReplay` **once** — when closing the lobby (at match start, via an `OnMatchStart` equivalent). This creates an empty `pending_<id>.rep` file that is periodically overwritten and renamed upon match completion.

**Achievable** with minimal changes, but **not a true fix** for RAM growth.

## Recommendation

**Short-term (mod level):** **Option B** with a reasonable interval (every 2–3 minutes, not 30 seconds). Solves crash recovery without heavy I/O overhead. Does not cure the RAM issue, but reduces crash loss to 2–3 minutes.

**Medium-term (binary patch):** **Option A** provides the true solution, but requires engine reverse-engineering effort plus regression testing on:
- Multiplayer: replacing `MemoryStream` -> `FileStream` means `read_stream` must also be aligned, or write/read semantics could desync.
- Save/Load games — may share the same `RecordManager`.

**Long-term:** **approach GSC** with a merge request / bug report — it is an obvious improvement and an order of magnitude easier to implement in Delphi source than in a compiled binary.

## Open Follow-Ups

1. **Confirm via runtime profiling** that `write_stream` is `TMemoryStream` (`WriteBuffer` -> `Resize`). Based on offsets and write patterns this is almost certain, but not yet verified.
2. **Locate the stream instantiation site** — where exactly `TMemoryStream` is instantiated at game start. Finding it provides a single binary-patch point rather than patching every `RecordCustom*` call site.
3. **`UserProfileSaveCustom*` / `SaveMap*`** — related functions that may use the same mechanism. If so, better to understand them before swapping the stream class.

## Cross-References

- `systems/record_sync.md` — `RecordManager` structure + sync-packet format
- `meta/global_state.md` §2 — chain `submanager.+0x6c.+0x118` = `write_stream`
- `meta/struct_layouts.md` §8 — `TStream` layout (buffer ptr, position, bit accumulator)
