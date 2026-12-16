# Building and Verifying the Final EXE

For admitted Delphi and NASM recipes, the artifact key captures the actual runtime environment of the native tool. For those processes, `PATH` consists of the pinned tool directory, `System32`, and the Windows directory. Code-listed Codex transport and browser variables, Git command settings, and pager variables are stripped from the environment. Python and Git continue running in the original environment. Non-admitted recipes use the full legacy key.

[Admitted list supplement](admitted-compiler-recipes.json) contains 25 Delphi recipes. For each, three independent successful compilations with identical project inputs and distinct authenticated keys were verified. Executable section machine code and normalized MAP matched. `enroll_compiler.py --cache CACHE --output OUTPUT SNAPSHOT_A SNAPSHOT_B SNAPSHOT_C` reproduces this comparison from saved snapshots and receipts. A fresh build with the updated list re-verifies the entire EXE and recompiles changed recipes.

NASM inventory re-reads and hashes current files on every pass, while directive parsing is reused by SHA-256. Delphi inventory reuses only name parsing for already known paths. Input membership and bytes are checked as before.

Within a checkpoint, the expanded manifest is reused when Git objects of all its parts match. During role resolution, each declared path is checked once, including shared Delphi libraries. Two audits independently check working files, the materialized manifest, and pinned inputs. Tests with independent fixtures run in parallel with the build. All results are required for the receipt.

The daily CSV uses snapshots from the accepted-base table with matching calculation version and index. Snapshots for new commits are computed from Git, and the latest row is reconciled against the map. For an independent full recalculation, run `docs/recovery-progress-history/collect.py --rebuild`.

The standard `recovery.py validate` command verifies a single full EXE. Stage durations are recorded in `timings.json`; cache lookups and recompilation volume are in `artifact-timings.json`.
