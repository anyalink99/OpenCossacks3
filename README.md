# cossacks-deep

Private deep-RE notes for Cossacks 3 engine internals.

## DO NOT publish

This repo contains decompilations of `cossacks.exe` and derived analyses.
Cossacks 3 is closed-source proprietary software owned by GSC Game World.
Publishing decompiled code can trigger DMCA. Keep this local.

The public companion repo (`c:/projects/other/cossacks`) only contains
observable behavior, formulas, and analyses of the open scripts in
`data/scripts/`. Anything that requires reading the binary lives here.

## Layout

```
decompiled/           Raw Ghidra decompilations grouped by subsystem.
                      Format: <name>.c with Pascal-style signature in
                      header comment and the decompiler output below.
                      Source of truth — re-export from Ghidra when stale.

findings/             Hand-written analyses synthesized from
                      decompilations. Each .md focuses on one mechanism
                      (rng_implementation.md, server_sync_internals.md, ...).
                      Cross-links to decompiled/ for evidence.

tooling/              Ghidra scripts and headless launchers used to
                      produce the decompilations. Single source of truth
                      — copies that live in C:\Users\stasi\ghidra_scripts\
                      and C:\re\ghidra\Ghidra\Features\Base\ghidra_scripts\
                      are mirrors of these.
```

## Ghidra projects

- **Live** `C:\re\projects\cossacks` — the user's interactive copy
  (open via `C:\re\ghidra\ghidraRun.bat`).
- **Read-only mirror** `C:\re\projects_ro\cossacks` — for headless
  scripts triggered by Claude when the live project is GUI-locked.
  Re-sync after any naming/struct edits in the live project:

  ```
  rm -rf C:/re/projects_ro/*
  cp -r C:/re/projects/* C:/re/projects_ro/
  rm -f C:/re/projects_ro/*.lock C:/re/projects_ro/*.lock~
  ```

## Workflow

1. Claude identifies a target (function or subsystem worth understanding).
2. `tooling/run_decompile.bat` (or direct headless invocation) writes
   `decompiled/<area>/<func>.c`.
3. Claude reads the decompilations, writes/updates `findings/<topic>.md`,
   commits.
4. Behavioral conclusions that are safe to share get distilled into the
   public companion repo's `internals/engine/<topic>.md` — no raw
   decompiled code, just the formulas/state-machines/sequences.
