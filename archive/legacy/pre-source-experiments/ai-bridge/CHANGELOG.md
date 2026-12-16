# C3AI Changelog

## 0.25.0 — 2026-08-16

- protocol v25 adds an immutable full-registry snapshot and `snapshot_generation`; MCP and the external microcontroller no longer stitch pages from different moments of a match without an explicit error;
- macro telemetry separates functional buildings, houses, walls, gates, and fields; losing palisade segments no longer triggers a false strategic asset-loss alert;
- alarm IDs 1/2 are separated from IDs 3/4: combat/capture contact remains actionable without being reported as an attack on own assets.

## 0.20.0 — 2026-08-16

- IPC/controller generation bumped to protocol v20 to hot-load updated construction invariants into an already running game;
- `start_skirmish` accepts exact standard `peace_time_minutes`, including the non-standard internal ID `11` for 15 minutes of peace;
- normal `c3agent.exe` startup opens two duplicate-guarded live trace consoles by default: MCP/microcontroller and observation requests/responses;
- JSONL tracing records raw MCP requests, atomic commands from the external microcontroller, and fog-safe game responses in `%TEMP%\\c3agent-runtime`;
- the mandatory planning contract is enforced across all layers: goal, blocker, alternatives, fastest-profitable resolution, action, and observed verification;
- mine construction now strictly requires five peasants, and general construction assist preserves the separate mine builder cap instead of the usual 25;
- localized CP1251 game strings are normalized to UTF-8 before JSON serialization so localized upgrade names and UI events no longer break stdio MCP;
- the threat scanner traverses all object pages and separately collects player buildings and visible enemy combat units, avoiding loss of the Town Center after 192 peasants;
- a sharp drop in peasants, buildings, or mines raises an independent `asset_loss_or_capture` alert even if the standard attack alarm stayed silent;
- background telemetry explicitly sets `background_progress_stalled` if the game clock has not advanced for two seconds: an active cadencer is no longer reported as success;
- added the report for playtest game 6, ending in resignation.

## 0.18.0 — 2026-08-15

- `poll_events` gained a synthetic early warning `enemy_army_approaching`: it uses only fog-revealed enemy combat units, their current orders, and heading toward our Town Center; returns visible group size, nearest position, distance, and whether a direct attack order is present;
- actions no longer execute after match end, and input handles are checked against the current player object list before dereferencing; `assist_construction` additionally filters for peasants only;
- the standard opening now funds the third Town Center by immediately selling all starting coal and nearly all iron;
- added the report for playtest game 5 (Prussia vs Russia).

## 0.16.0 — 2026-08-15

- the background controller wakes the standard window loop via `WM_NULL`; the game cadencer is still called only by the game itself on its proper thread.

## 0.15.0 — 2026-08-15

- background progress now distinguishes defocus from minimization: a minimized borderless window is restored without activation (`SW_SHOWNOACTIVATE`), otherwise the main loop never invokes the cadencer;
- disabling restores the window's original minimized state;
- telemetry exposes `window_minimized`.

## 0.14.0 — 2026-08-15

- simulation telemetry reports `cadencer_active` and internal progress depth to distinguish a focus-stop from a corrupted game tick.

## 0.13.0 — 2026-08-15

- `simulation.paused` separates engine pause from a stopped cadencer;
- `set_game_paused` explicitly pauses or resumes a single-player match via injection;
- the benchmark clears any remaining engine pause before measuring without using window focus or keyboard input.

## 0.12.0 — 2026-08-15

- added `start_skirmish`: configures two players and starts a random map through the native `GUIExecuteState('DoNewGame')` without screen, keyboard, or mouse;
- the main-menu background project is no longer mistaken for a ready match: readiness requires game mode and actually spawned starting units;
- the pipe and window message names include the protocol version so a new controller can be hot-loaded alongside an older DLL without restarting the game;
- the benchmark gained stall protection; the first injection-only run on a live tiny map reached 12.84x when requesting 20x.

## 0.9.0 — 2026-08-15

- AI subsystem moved out of `native_mods/agent` into top-level `c3ai/` (now archived under `ai-bridge/`);
- added unified project layout, architecture, protocol, and training docs;
- protocol v9 adds explicit single-player simulation control (0.1–20x), background progress, and actually achieved speed;
- original speed and cadencer state are restored on disable, match end, network guard, disconnect, and shutdown;
- added reproducible `c3env_benchmark.py` with JSON reports and wall/game time, CPU, and working-set metrics;
- shared `build_all.bat` builds sources from `c3agent` and outputs a single `c3agent.exe`.

## 0.8.0 — 2026-08-12

- strategy-free deterministic executor moved from the DLL into the external EXE;
- added exact dependency plans (`build`, `research`, `produce`, `set_rally`), references to created buildings, and parallel root steps;
- worker mode split into explicit `economic` and `free`;
- added notifications, peace border, mines, queues, and safe handling of large groups;
- recorded match verifications in `c3agent/playtests/`.

Earlier history is recoverable from git history and playtest reports. Separate versioning for C3AI started with this file.
