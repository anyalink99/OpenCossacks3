# C3AI — Game Agent Platform for Cossacks 3 (Archived Prototype)

This was a separate experimental interface for interacting with the game, distinct from the source recovery effort. Active engine source development now lives in `src/`.

`c3ai` combined two compatible ways of playing Cossacks 3:

1. a high-level agent (LLM or regular program) observes a match and issues structured commands over MCP;
2. a trainable policy model receives structured state and selects actions without an LLM — including under accelerated simulation and self-play.

Both paths share a single safe set of game observations and actions. This allows transferring rules from a playbook to a scripted teacher, collecting agent demonstrations, training an imitation-learning model, and later refining it with reinforcement learning and self-play.

The core strategy contract is the same for an LLM, a scripted teacher, and a trainable policy: **goal → blocker → valid alternatives → fastest profitable resolution → action → observed verification**. A collection of unrelated helpful commands does not count as a plan; each action must reduce time to an explicitly chosen immediate goal.

Recorded runtime version: **c3agent 0.25.0 / protocol v25**. Version history: [`CHANGELOG.md`](CHANGELOG.md).

## Implemented Components

- [`c3agent/`](c3agent/README.md) — single-file MCP server, external deterministic plan executor, and minimal injected DLL;
- [`c3agent/PLAYBOOK.md`](c3agent/PLAYBOOK.md) — documented gameplay rules;
- [`c3agent/playtests/`](c3agent/playtests/) — immutable reports of test matches and issues;
- [`training/c3env_benchmark.py`](training/c3env_benchmark.py) — reproducible live-simulation speed benchmark at 1/2/5/10/20x;
- protocol v19+: launching a skirmish from the main menu purely via injection, explicit pause/resume and speed control, telemetry, early warning for approaching visible enemy armies, and hot-loading new controller versions.

## Layout

```text
ai-bridge/
  README.md                 entry point and recorded status
  ARCHITECTURE.md           component boundaries and training roadmap
  CHANGELOG.md              C3AI runtime and structure version history
  c3agent/
    README.md               MCP API, build, and operation
    PROTOCOL.md             IPC v25, lifecycle, and threading contract
    PLAYBOOK.md             strategic rules for teacher/agents
    c3agent_protocol.h      fixed EXE <-> DLL IPC protocol
    controller/             atomic adapter inside cossacks.exe
    server/                 MCP + external deterministic executor
    tests/                  contract smoke tests
    playtests/              log of recorded matches
  training/
    README.md               benchmark and planned training stage
    c3env_benchmark.py      simulation throughput measurement
```

The companion `../runtime-patches/` directory served as the shared technical layer (injector, researched build addresses, build scripts, and `dist/`). Source code, contracts, documentation, and experiments specific to the AI prototype live here.

## Quick Start (Historical)

Build and contract test:

```bat
cd <repo>\archive\legacy\pre-source-experiments\ai-bridge\c3agent
build.bat
powershell -ExecutionPolicy Bypass -File tests\mcp_smoke.ps1
```

A match could be started with `start_skirmish` without using screen capture, keyboard, or mouse. Once `session_state` returns `game_mode=1` and a non-zero count of own units, acceleration can be measured:

```bat
python archive\legacy\pre-source-experiments\ai-bridge\training\c3env_benchmark.py
```

The benchmark neither plays nor makes strategic decisions. It sequentially enables target speeds, measures real game seconds per wall second, CPU usage, and process memory, and always attempts to restore the original game speed. Output is written to `training/artifacts/`.

## Planned Next Step (Historical)

Before training a policy, a reproducible `C3Env` was planned: compact observations, legal-action masks, semantic actions without raw handles, reset from a checkpoint state, a trajectory recorder, and automatic episode metrics. Implementation order is recorded in [`ARCHITECTURE.md`](ARCHITECTURE.md).
