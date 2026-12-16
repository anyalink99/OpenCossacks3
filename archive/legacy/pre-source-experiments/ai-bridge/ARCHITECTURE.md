# C3AI Architecture

## Core Principle

Strategy must not live inside `cossacks.exe`. Injected code only performs short, verifiable state reads or a single atomic game command. Any decision-making component runs as a separate process and communicates with the game over a versioned protocol.

Every strategic component must build decisions using the same chain:
`immediate goal -> blocker -> alternatives -> fastest profitable resolution ->`
`action -> observed verification`. This chain is part of the policy contract:
the executor carries it out, but does not choose goals, evaluate alternatives, or silently substitute waiting with trading or gathering on its own.

```text
LLM / scripted teacher ── MCP ──┐
                                ├─ c3agent action/observation contract
policy model / self-play ───────┘                │
                                                 ▼
                                   external deterministic executor
                                                 │ named pipe
                                                 ▼
                                   injected atomic controller DLL
                                                 │ native game paths
                                                 ▼
                                             Cossacks 3
```

## Layers and Responsibilities

### 1. In-Game Controller

`c3agent/controller` knows the addresses of the researched build, validates state, captures bounded snapshots, and calls standard command paths. Only the following belong here:

- version, ownership, fog-of-war, and network-mode checks;
- atomic move/build/produce/research/trade commands and observations;
- safe single-player simulation speed control;
- command delivery onto the game thread and state restoration on disconnect.

Build orders, upgrade selection, economy logic, attack timers, reward functions, and models do not belong here.

### 2. `c3agent.exe`

The server translates MCP JSON into the fixed binary protocol, embeds the DLL into a single distributable EXE, and hosts the deterministic executor. The executor does not invent strategy: it only stores an explicitly submitted step graph and mechanically maintains the selected worker mode.

This provides a convenient interface for an LLM agent, manual testing, and a scripted teacher. For large-scale training, the same contract was intended to receive a more compact local transport so JSON and text parsing would not become a bottleneck.

### 3. `C3Env`

A training environment requires stable spaces:

- observation: resources, population, worker allocation, buildings and queues, research, visible enemies, resource deposit map, alerts, and peace time;
- actions: semantic commands (construct a building type near base, fill a mine, set production, attack a cluster) rather than ephemeral native handles;
- action mask: availability based on resources, prerequisites, placement, fog of war, and peace time;
- reward: economy, idle penalty, tech progress, military value, map control, and match outcome with anti-reward-hacking safeguards;
- episode boundary/reset: reproducible start, seed/scenario, terminal state.

The trajectory recorder should store not only the chosen action, but also structured `goal`, `blocker`, the set of valid resolutions, the chosen resolution, and the verification condition. This allows training sequential time-to-goal reduction rather than mimicking isolated clicks.

### 4. Policy and Training

A realistic sequence for local hardware:

1. a scripted teacher executes the playbook through the deterministic executor;
2. the recorder stores `(observation, mask, action, outcome)`;
3. behavior cloning trains an initial working macro-policy;
4. PPO or an equivalent refines the policy on accelerated episodes;
5. a self-play league mixes current, past, and scripted policies;
6. a fixed evaluation suite of maps/nations/seeds is held out from training.

The model should select infrequent macro-actions rather than micro-managing every unit on every frame. Detailed builder assignment and queue execution remain deterministic, substantially reducing action space and data cost.

## Simulation Speed

Protocol v19+ keeps an explicit `set_simulation_control` with a 0.1–20x range and `simulation_status`. Acceleration:

- is allowed only in a live single-player match;
- never hides real performance: `achieved_speed_multiplier` is reported;
- currently requires true window foreground for confirmed time progression;
- is automatically disabled on match end, disconnect, or server shutdown, restoring the original engine factor.

The prototype still renders the game and is limited to a single instance. The benchmark therefore acts as a gate before further investment: if 10–20x yields little gain, render suppression or headless reset is needed first rather than a more complex algorithm.

## Safety Invariants

- Runtime control uses injection/MCP only: screen, mouse, and keyboard are never used as a state source or command channel.
- No control of multiplayer matches.
- No information from behind fog of war.
- No arbitrary DWS execution from an external client.
- All inputs are bounded; SID, handle, ownership, and native availability are validated.
- Strategic automation is always explicit and toggleable.
- Every protocol change bumps the version and is covered by a smoke test.
- Failure or disconnect must leave the game controllable by a human player.

## Roadmap (Historical)

### M0 — Measurable simulator control (completed)

- top-level `c3ai` layout and documentation;
- protocol v19, injection-only reset/pause/resume, speed control, and telemetry for unsupported background progress;
- 1/2/5/10/20x benchmark and JSON report.

### M1 — Dataset contract

- normalized compact observation schema;
- stable semantic action schema and action masks;
- trajectory recorder with protocol/build/map/seed metadata;
- scripted opening from the playbook as the first demonstration.

### M2 — Reproducible environment

- controlled reset without manual UI interaction between episodes;
- disableable render/audio path for throughput;
- terminal detection and automatic episode report;
- parallel instances only after isolating profile, pipe, and temp state.

### M3 — Trainable baseline

- behavior cloning baseline;
- fixed sanity scenarios and regression evaluation;
- recurrent/attention macro-policy with action masking;
- local inference without Python in the critical game loop.

### M4 — Self-play

- PPO league, opponent snapshots, and rating-based sampling;
- curriculum from economy to full matches;
- Elo/TrueSkill-like rating plus separate economy/combat metrics;
- exporting a strong policy as another C3Env client.
