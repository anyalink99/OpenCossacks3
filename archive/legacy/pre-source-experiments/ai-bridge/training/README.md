# C3AI Training

This directory held the prototype for data collection, training, and reproducible evaluation. Only M0 was implemented: measuring how fast the live game advances simulation time under different requested multipliers.

## Live Simulation Benchmark

1. Build `c3agent`.
2. Start Cossacks 3. Enter a single-player match manually or call `start_skirmish` via MCP and wait for starting units to spawn.
3. Run from the repository root:

```bat
python archive\legacy\pre-source-experiments\ai-bridge\training\c3env_benchmark.py
```

By default it tests 1, 2, 5, 10, and 20x for 30 game seconds per phase.
Useful options:

```text
--factors 1,5,10,20
--phase-game-seconds 60
--poll-seconds 0.25
--wait-seconds 300
--no-background
--output <path>\c3ai.json
```

The report includes requested/observed multiplier, efficiency, duration, CPU-core equivalents, and working set for `cossacks.exe` and `c3agent.exe`. Local reports default to `artifacts/`.

The benchmark issues no game orders and makes no AI decisions. In `finally` it disables simulation control; the controller also restores the original speed on disconnect. Testing should still be run on a dedicated throwaway match.

The Cossacks 3 main menu keeps a background project mode active, so `project_mode=2` alone is insufficient. The benchmark treats a map as ready only when `game_mode=1` and the player has a non-zero number of own units.

This is not yet a Gymnasium environment. The planned next stage was defining versioned observation/action schemas and a recorder before choosing a PPO library: a bad data contract is costlier than swapping algorithms.

A future dataset must represent the core decision chain: `goal`, `blocker`, valid resolutions, chosen fastest-profitable resolution, action, and observed verification condition. Without these fields, behavior cloning copies isolated commands instead of planning toward goals.
