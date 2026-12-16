# c3agent — Native Bridge and MCP Server for Cossacks 3

`c3agent.exe` is a single-file local MCP server for an agent. It attaches to an already running `cossacks.exe`, extracts its embedded 32-bit controller DLL into a temporary directory, and injects it into the game on the first tool call.

The game is **not paused**. Observation takes a short snapshot of the current state, commands are fed into standard game order paths, and simulation and rendering continue normally.

This is the runtime component of the [`C3AI`](../README.md) prototype. Boundaries between the DLL, external executor, LLM agent, and planned trainable policy are described in [`../ARCHITECTURE.md`](../ARCHITECTURE.md). The versioned IPC and controller lifecycle are documented separately in [`PROTOCOL.md`](PROTOCOL.md).

Core agent rule over MCP: `goal -> blocker -> alternatives -> fastest profitable resolution -> action -> verification`. For example, if the immediate goal is an early Blacksmith, the blocker is 140 Iron, and Food is in surplus, the agent trades Food for Iron and builds the Blacksmith immediately rather than waiting for a new mine's income. `c3agent.exe` executes the chosen chain, but does not invent it for the agent.

## MVP Boundaries

- Single-player / skirmish only. Multiplayer match control is intentionally blocked.
- Targets the researched Steam build of `cossacks.exe`; the DLL checks a version signature before touching engine addresses.
- The agent sees its own objects and only those enemies and resources currently revealed through fog of war.
- Arbitrary DWS code cannot be executed over MCP. The EXE accepts only the fixed protocol and an allow-listed set of high-level commands.
- Game handles are ephemeral: destroyed objects must be re-acquired through observation.

## MCP Tools

| Tool | Purpose |
|---|---|
| `start_skirmish` | Configure and launch a single-player random map from the main menu, including peace time 0–240 minutes, via the native state machine without screen, keyboard, or mouse |
| `set_game_paused` | Explicitly pause or resume the single-player engine clock; visible as `simulation.paused` |
| `session_state` | Check match state, outcome, population, peasants, mines, players, and critical warnings |
| `simulation_status` | Lightweight telemetry for game clock, requested and actually achieved speed; `background_progress_stalled` accurately reports stalling without focus |
| `set_simulation_control` | Explicitly enable 0.1–20x speed and optional unfocused simulation progress; single-player only |
| `macro_status` | Compact macro panel; functional buildings, houses, walls, gates, and fields are counted separately |
| `poll_events` | Standard notifications, starvation, rebellion, separated combat-contact/own-asset alarms, income/upkeep, and `enemy_army_approaching` from a full fog-safe snapshot |
| `observe_units` | Own and visible enemy objects from a single immutable snapshot; pages are guarded by `snapshot_generation` |
| `observe_resources` | Find visible food/wood/stone/gold/iron/coal near a coordinate |
| `available_options` | Query the standard build/produce menu of a selected peasant or building, with availability, cost, and build time |
| `available_upgrades` | Query standard building research: localized name, SID, effect, state, cost, and time |
| `observe_queues` | Inspect real production/research queues, progress, and stall reason |
| `move_units` | Standard movement |
| `attack_move` | Attack-move |
| `attack_units` | Attack a visible target |
| `gather` | Gather a resource near a specified point |
| `produce` | Queue an allowed unit in finite or standard infinite production |
| `build` | Construct a non-mine building at an explicit point after the game's standard placement check |
| `build_near` | Find the nearest legal compact position to selected workers that is not threatened by visible enemies |
| `build_mine` | Build the matching gold/iron/coal mine on a visible deposit handle |
| `fill_mine` | Send at most as many peasants as there are free slots in the mine |
| `assist_construction` | Assign additional builders to an already started building, up to a maximum of 25 peasants |
| `set_peasant_mode` | Switch worker mechanics between `economic` and `free`; active plans keep running in both modes |
| `optimize_peasants` | Compatibility alias for `economic` mode: mines, started construction sites, food cap, and explicit primary resource |
| `economy_micro_status` | Check worker mode, dependency graph, active steps, cycle count, and last error |
| `stop_economy_micro` | Compatibility command switching workers to `free` without clearing the plan |
| `queue_building` | Append one or more buildings to a sequential compact-build plan using the 25 nearest peasants |
| `queue_plan` | Submit an exact graph of `build`, `research`, `produce`, `set_rally` steps with parallel branches and `id` dependencies |
| `clear_plan` | Clear unfinished plan steps without cancelling atomic orders already accepted by the game |
| `clear_build_queue` | Compatibility alias for `clear_plan` |
| `trade_resources` | Sell and buy resources through a completed owned Market at the current exchange rate |
| `set_rally_point` | Set rally points for Town Centers and production buildings; peasants rallied to a resource gather immediately |
| `research` | Start an available upgrade by SID in an appropriate building |
| `cancel_production` | Remove a finite or infinite unit queue entry from a production building |
| `stop_units` | Stop selected objects |

## Live Trace Consoles

Running `c3agent.exe` normally opens two separate console windows and avoids duplicating existing windows:

- **C3Agent - Commands and Microcontroller** displays incoming MCP commands, atomic orders from the external microcontroller, and whether the game accepted them;
- **C3Agent - Observations and Input** displays observation requests and full fog-safe JSON responses delivered to the agent and microcontroller.

Backing logs are `%TEMP%\c3agent-runtime\commands.jsonl` and `observations.jsonl`. For automated tests, trace windows are disabled via `C3AGENT_NO_TRACE_WINDOWS=1`; in normal use they are enabled by default.

`produce` and construction tools additionally validate the game's `fixedproduce` table, access-control prerequisites, and native placement geometry. Regular `build` intentionally rejects `eurgol` / `euriro` / `eurcoa`: mine type is derived strictly from an actual deposit via `build_mine`. It is not possible to make a Town Center produce cannons, a soldier build a house, or place a gold mine on coal by substituting a SID.

The economic microcontroller **does not run inside the game**. The injected DLL stores no strategy, building queue, or timers and does nothing autonomously. It only returns a snapshot or executes one validated atomic command on the game thread. The persistent loop lives in `c3agent.exe`, reads the same observations, and executes only the exact graph submitted by the agent. In `economic` mode it mechanically fills existing mines, assists already started construction sites, and distributes workers according to the explicitly configured policy; in `free` mode this mechanic is completely disabled. Construction, research, production, and rally points occur only as explicit plan steps. The executor itself never picks a deposit, building, upgrade, unit, or rally target. Actions and errors are logged to `%TEMP%\c3agent-runtime\c3micro.log`.

For example, a parallel opening with downstream dependencies is expressed without hidden strategy as:

```json
{"steps":[
  {"id":"tc","action":"build","building_sid":"huncen","builders":12,"after":[]},
  {"id":"mill","action":"build","building_sid":"eurmil","builders":6,"after":[]},
  {"id":"peasants","action":"produce","building_step_id":"tc","unit_sid":"peapol","infinite":true},
  {"id":"food_rally","action":"set_rally","building_step_id":"tc","resource":"food","near_step_id":"mill"},
  {"id":"mill_upgrade","action":"research","building_step_id":"mill","upgrade_sid":"<exact SID>","after":["tc","mill"]},
  {"id":"store","action":"build","building_sid":"eursto","after":["tc","mill"]},
  {"id":"market","action":"build","building_sid":"eurmar","after":["store"]}
]}
```

Steps `tc` and `mill` start independently; `peasants` waits only for its Town Center; the upgrade and Storehouse can begin in parallel after the two opening buildings; the Market waits for the Storehouse. The `building_step_id` reference ensures selection of the exact building created by that step rather than the first building sharing the same SID.

The strategic loop and rules for full playtests are recorded in [`PLAYBOOK.md`](PLAYBOOK.md). Each test match has an immutable report in `playtests/`; the template is in `playtests/TEMPLATE.md`.

## Build and Verification

Requires MSVC 2022 Community with the 32-bit C++ toolchain.

```bat
cd <repo>\archive\legacy\pre-source-experiments\ai-bridge\c3agent
build.bat
powershell -ExecutionPolicy Bypass -File tests\mcp_smoke.ps1
```

Output binary: `server\c3agent.exe`. The shared `build_all.bat` also copies it into `runtime-patches\dist\c3agent.exe`.

To benchmark live simulation throughput for training episode collection after starting a single-player match (manually or via injection):

```bat
python ..\training\c3env_benchmark.py
```

The benchmark and its output format are described in [`../training/README.md`](../training/README.md).

Quick diagnostics without an MCP client:

```bat
c3agent.exe --self-test
c3agent.exe --diagnose
c3agent.exe --probe
```

`--diagnose` neither launches the game nor manipulates UI: it only finds an already running process, attaches the controller, and prints status JSON. `--probe` additionally takes one read-only snapshot of the first 32 visible objects, useful for verifying the DWS bridge inside a manually started single-player match.

## Connecting to Codex / ChatGPT Desktop

In Settings -> MCP servers, add a STDIO server pointing to the absolute path of `c3agent.exe` and restart the app. Alternatively, add to `~/.codex/config.toml`:

```toml
[mcp_servers.c3agent]
command = "<path-to-repo>\\archive\\legacy\\pre-source-experiments\\runtime-patches\\dist\\c3agent.exe"
startup_timeout_sec = 10
tool_timeout_sec = 10
default_tools_approval_mode = "auto"
```

The configuration format follows the [official Codex MCP documentation](https://learn.chatgpt.com/docs/extend/mcp?surface=cli).

Example initial prompt for an agent: "If the main menu is open, call `start_skirmish`, wait for starting units via `session_state`, then observe the match and play continuously; use only injection/MCP and do not rely on information behind fog of war." The user only needs to launch the game itself.

## Disk Footprint

At runtime, the single EXE extracts a hash-named DLL into `%TEMP%\c3agent-runtime\`, where `c3agent.log` is also written. Short binary DWS responses are created under the `requests` subdirectory and deleted immediately after reading or timeout. This prototype does not write world saves, screenshots, or an unbounded snapshot database.

## Architecture

```text
MCP client
  ⇅ JSON-RPC / stdio, one JSON line per message
c3agent.exe (x86, single distributable file)
  ⇅ fixed structs over named pipe c3agent_v<version>_<pid>
agent_controller_<hash>.dll inside cossacks.exe
  ⇅ named pipe accepts only short allow-listed observations/commands
  ⇅ synchronous DWS call runs on the window/simulation thread between frame messages
native game player/unit command paths
```

The server processes requests sequentially. The game is not paused. Each short snapshot or order runs on the window thread so construction and other object mutations do not race with spatial scene traversal in `TDWSScriptEvalThread`. Request waiting happens on the controller's and MCP server's own threads, after which the frame and cadencer proceed normally.

The external deterministic executor in `c3agent.exe` runs on a separate thread inside the MCP process and serializes all atomic requests alongside agent commands over the single IPC client. Strategy stays in the agent; the executor only holds the explicitly submitted dependency graph and the chosen worker mechanic mode.

Speed control (introduced in protocol v9) is a separate opt-in feature and is never enabled by normal observations or game commands. The controller saves the original engine factor, blocks the feature in multiplayer, and restores speed and focus-derived cadencer state on disable, match end, or MCP disconnect.
