# Replay Timeline Controller — Native Runtime Findings

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Status: implemented in `native_mods/replay/` as external `c3replay.exe` and injectable `replay_controller.dll`.

Verified target: Cossacks 3 Steam `2.0.0.1199`, x86, image base `0x00400000`, ASLR disabled. SHA-256 of the examined `cossacks.exe`: `1A88936E831966DFB926B4D954D7AB0DCF42522351685850554803A4213F5040`.

## Runtime Layout

```text
GetDMScriptRoot() @ 0x00705944
  +0x4c -> TGameSubManager
    +0x6c -> TRecordManager
      +0xf1  byte replay mode (1 while replay is playing)
      +0xfc  package collection -> +0x0c count
      +0x100 package cursor
      +0x108 Double current replay timestamp
      +0x110 Double total replay timestamp
    +0x70 -> TCadencer
      +0x40 active/focus flag
      +0x98 progressing pause flag
    +0xea byte load-needed flag
    +0xec Delphi AnsiString pending load filename
```

Timestamp unit is 0.1 displayed game-second (`seconds = raw / 10`). Live sample on a loaded replay: mode `1`, current `6.434 s`, total `1146.675 s`, cursor `62 / 30559`, paused `1`.

`TGameSubManager+0x7c` is **not** the replay filename after load. On the live sample it contained `game_v92k1402780683.map`; using it for rewind would call the replay loader with a map name. The real replay name must be captured while `UserProfileLoadReplay` runs, from its argument or transient `sub+0xec`.

## Relevant Functions

| Address | Meaning |
|---:|---|
| `0x00732040` | Updates replay clock according to real time/speed; skips while paused |
| `0x00732078` | Replay package consumer; Delphi `Self` in EAX |
| `0x006c7ba8` | DWS native `UserProfileLoadReplay(const aname: String)` |
| `0x006ac604` | DWS native `SetTimeSpeedFactor(Float)` |
| `0x006acc90` | DWS native `SetProgressingPauseMode(Boolean)` |

Replay consumer prologue is exactly `55 8b ec 83 c4 ec`; a JMP hook therefore needs a six-byte trampoline. It processes all packages whose timestamp is no greater than `RecordManager+0x108` and advances `+0x100`. Decrementing the cursor manually is invalid because already-applied simulation state is not rolled back.

`UserProfileLoadReplay` prologue is `55 8b ec 6a 00`; its Delphi AnsiString argument is at `[esp+4]`. It resolves the supplied profile replay name through the object at `sub+0x190`, assigns the resulting string to `sub+0xec`, then sets `sub+0xea=1`. Resolver `0x00738834` builds `<profile>\replays\<name>` and appends `.rep` only when the last four characters are not already `.rep`. Both `nick-niotid 3` and `nick-niotid 3.rep` are therefore valid inputs.

## Correct Seek Algorithms

Forward seek:

1. Temporarily unpause the progressing clock.
2. On the main-thread replay-consumer hook, advance `rm+0x108` by bounded chunks (MVP: 200 raw units / 20 game-seconds per consumer call).
3. Let the original consumer apply every due package.
4. At the target, stop the clock immediately and restore the user's play/pause intent.

Backward seek:

1. Preserve the loaded replay name and requested final pause state.
2. Call the stock `UserProfileLoadReplay` for the same replay.
3. Detect reset by mode transition, cursor decrease, or timestamp decrease.
4. Run the forward algorithm from the recreated state to the target.

This is not an arbitrary state snapshot: rewind cost grows with the target time. It is nevertheless semantically correct for the server-authoritative replay stream and avoids reconstructing simulation state in external code.

## External-Window Focus Gotcha

Cossacks sets `cadencer+0x40=0` when its window loses focus. Merely unpausing from an external GUI is insufficient: replay consumer calls stop, so a seek appears stuck. During external Play/seek the controller must keep this byte at `1`; when pausing or disconnecting it releases the override (and restores inactive state when the game is not foreground). This override is hard-gated to replay mode.

## Safety Boundaries

- Auto-injection can happen before Delphi FastMM initialization. Never call lazy `GetDMScriptRoot()` while singleton storage `0x00905134` is null: doing so constructs the root through the default memory manager and FastMM later aborts with "memory has already been allocated" / runtime error 217. Poll the singleton storage directly and touch engine objects only after non-null.
- Verify exact target prologues before either hook.
- Refuse mutation unless `RecordManager+0xf1 == 1`.
- Never mutate package cursor/count or package bodies.
- IPC worker only publishes seek intent; replay time is mutated inside the main-thread consumer hook.
- Backward reload uses the stock profile resolver and loader pipeline.
- IPC is a versioned, fixed-size local named pipe `\\.\pipe\c3replay_<pid>`; no network or replay-file writes.

## Verification Performed

- x86 release builds of GUI and DLL with MSVC 2022 `/MT /O2 /W4`.
- Protocol v2 in-process named-pipe roundtrip: `Command=552`, `Status=848`.
- Static PE/dependency check: GUI uses system DirectX/WinAPI DLLs; controller uses WinAPI only.
- Live injection on the target build: signatures matched, hook trampoline was installed, named pipe created, game remained responsive, menu mode `2` and replay mode `1` were distinguished correctly.

The background-cadencer fix and automatic filename hook require the final v2 live replay pass documented in the implementation task before release.
