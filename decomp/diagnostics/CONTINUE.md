# Continuation on Another Computer

## Handoff After Steam-Free Runtime Tests

On November 17, the user decided to continue on a faster PC. The next stage is
developing and runtime-verifying the diagnostic utility. **Ghidra/RPC, repeated
decompilation, and a full recovery checkpoint are not needed for the next step.**
Address research and adapter code are already in Git. Targeted reverse engineering
will only be needed if observations reveal a gap in provenance/ABI.

The Steam-free variant is built by default. In the 300-second test, the window
appeared after 142.05 seconds; 42 compilations completed, Steam DLLs did not load,
and no hardware faults were recorded. The resulting journal is 645 MB / 4.73M records
with no lost tail. The menu was not visually confirmed; the line of a real exception
has not yet been verified. Evidence and commands — [native/RUNTIME.md](native/RUNTIME.md).

On the new PC you need Windows, x86 MSVC Build Tools with Windows SDK, the Python/repo
environment, and a full vanilla game with the pinned EXE hash. Ghidra is optional.
Delphi 7 from the repository is needed to re-verify the Pascal map, not to build
the C++ DLL itself. Do not copy `.local`, tokens, the 9 GB testbed, or large journals:
the testbed and a fresh journal are reproduced locally. Archives of old runs stay on
the original laptop; summary evidence is published on the branch.

Order of immediate work after `adopt` and `take`:

1. Build the Steam-free variant and create a full owned snapshot. You can pass
   `--source C:\path\to\vanilla\game` to `prepare`; the source EXE is verified by
   SHA-256. Do not modify the installed game.
2. Compare loading time and overhead of the diagnostic build against a control run
   without compiler observers on the same PC and same assets. Do not attribute the
   entire delay to a weak laptop without that comparison. Allow up to 300 seconds
   for the first diagnostic launch, not the earlier 40–50.
3. Capture a full journal and test Replay on real data. The current `read_records`
   materializes all records in Python: on millions of events RAM usage may be high;
   if needed, implement streaming parsing while preserving CRC, sequence, and integrity
   checks.
4. Inject a controlled error into a separate raw script include in the owned snapshot
   only; verify fault → native PC → generation → file/line/text. Do not promote a
   statement anchor to exact expression without proof.
5. Reduce observation overhead and report size. A full research journal of every
   command transfer is not the final player-facing format. Embedding into `d3d9.dll`
   is a subsequent stage, not a prerequisite for these tests.

Handoff is opened via `handoff --tasks A B C E`; in the new clone run `status` first,
then `adopt --actor FG-coordinator`, and then take the required packages. Do not
transfer owner tokens or bypass active claims.

## Previous Checkpoint and Fetching the Branch

November 17 update: the coordinator continued work here. There is now a
[static EXE/DLL candidate](native/README.md) with real hook points, a journal decoder,
and a line map of 26 recovered Pascal functions. The user then authorized runtime
tests and required running without Steam. Initial runs were completed: see
[native/RUNTIME.md](native/RUNTIME.md). Next: finish loading, test a controlled error,
and verify line mapping. Do not repeat A0/B0 research and do not present compile-only
results as game verification. There may not be an open handoff: check the board first;
`adopt` is allowed only after an explicit handoff by the current coordinator.

Branch: `work/FG/script-error-diagnostics-roadmap` on `origin`.
On November 16, 2026, the user explicitly instructed publishing this branch to transfer
work. This is an exception for this branch from the previous rule about local branches;
publishing `main` is not authorized by this. A separate subsequent user authorization
permits runtime testing in an owned snapshot from `C:\cos-united\rengame`, without Steam DLLs.

All needed sources, checks, research evidence, and instructions are in Git. `.local`,
venv, owner tokens, Git bundles, generated DLLs, local MAP/logs, and the installed game
do not need to be copied. Rebuilding the native buffer is described in
[capture/README.md](capture/README.md). Do not confuse the DLL produced by the old
capture prototype with the current `c3diagnostics.dll` from `native/`.

## Fetch the Code

In an existing clean clone:

```powershell
git fetch origin
git switch work/FG/script-error-diagnostics-roadmap
git merge --ff-only origin/work/FG/script-error-diagnostics-roadmap
```

If the local branch does not exist yet, instead of `git switch` above:

```powershell
git switch --track origin/work/FG/script-error-diagnostics-roadmap
```

For a fresh clone:

```powershell
git clone --branch work/FG/script-error-diagnostics-roadmap https://github.com/anyalink99/cossacks-deep.git
cd cossacks-deep
```

If there are uncommitted changes or diverged history, preserve and inspect them first;
do not use reset/stash/force-push for these commands.

## Prepare the Environment and Adopt the Role

Requires Git with write access to this private repository and Python >=3.10.
Windows is required for the native build; pinned Delphi and libraries are already in Git.
From the checkout root:

```powershell
python tools/recovery.py setup
& .local/recovery-venv/Scripts/python.exe tools/recovery.py doctor
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py status
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py adopt --actor FG-coordinator
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py take A --actor FG-coordinator
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py take B --actor FG-coordinator
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py take C --actor FG-coordinator
```

`setup` materializes local `project.json` and the reference EXE from pinned repository
inputs. It does not launch the game. Ghidra/RPC are configured separately per
`CONTRIBUTING.md` if needed for further analysis; doctor shows actual unmet
requirements. Do not treat missing tools as a passing doctor check.

Before handoff, the previous coordinator runs `handoff --tasks A B C` after publishing
a checkpoint. This releases only the listed owned diagnostic tasks and the coordinator
role. A/B/C return to `planned`, while their code, results, and history are preserved.
G0/A0/B0/D remain `accepted`. `adopt` requires the published checkpoint to be in the
ancestry of the new HEAD and creates fresh local capabilities. Old secret `.owner.json`
files are not transferred via Git.

`adopt` is run **once**. If the role is already adopted in this clone, continue with
`status` and existing claims. If another clone adopted it, do not hijack it: the owner
must explicitly run a new handoff first. Actor names alone do not grant ownership.
Concurrent adopts allow exactly one winner.

If remote main has advanced, integrate `origin/main` into the working branch via a
normal merge with a clean working tree before guarded runs; resolve normal conflicts
and re-verify only the affected scope. New native intervals require separate VA/range
claims; task claims A/B/C do not substitute for byte ownership.

## What to Continue

Read [README.md](README.md), the A/B/C/D documents, and the
[roadmap](../../docs/SCRIPT_ERROR_DIAGNOSTICS_ROADMAP.md).
The end-to-end model is already verified: A -> B -> C -> D through saving/reading a
report. There is no finished user release yet. Native adapters are already implemented;
below are their obligations still requiring verification:

1. A: actual stream selection, `007089B8` insertions, and binding to compiler input;
   do not guess physical origins of inline code.
2. B: Token +04 at the 24 proved callsites, origin propagation through commands/flatten,
   final encoder offsets, post-relocation bytes, generation lifetime, and C snapshot.
3. C: guarded CONTEXT/stack capture, VEH and game-report correlation, full G0 DLL API,
   and snapshot delivery to helper. CoreCapture requires valid memory and is not a
   finished safe VEH handler.
4. Take I after A/B/C are completed and accepted; Pascal lines E remain a separate
   extension. Do not substitute synthetic fixture passes for stage completion.

Guarded verification commands are listed in the package guides. Results of the current
checkpoint: G0 10, A 10, B 7, C 10, D 18 host checks; native buffer compiled,
PE/layout verified. That is the historical static checkpoint; subsequent runtime
observations are in `native/RUNTIME.md`. Repeating the entire historical recovery for
transfer is not required. Board transport tests:

```powershell
& .local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim COORDINATOR_CLAIM -- python -m unittest discover -s tools -p test_diagnostics_workflow.py -v
```

The original A0 snapshot pins Capstone 5.0.7, whereas the current core requirements
pin 5.0.9. To reproduce the old A0 collector byte-for-byte, use a separate environment
with `capstone==5.0.7` and `pefile==2024.8.26`, without downgrading the main toolchain
or rewriting frozen evidence. `reviews/a0_verify.py` explicitly documents allowed
LF/CRLF differences in five reference files. Do not attribute changes in native evidence
to line endings.

## Short Brief for the Next Agent

> Continue error diagnostics from decomp/diagnostics/CONTINUE.md on branch
> work/FG/script-error-diagnostics-roadmap. You are the sole coordinator and
> implementer of A/B/C/D/I. Accept the open handoff via the shared board if it has not
> been adopted here yet, and continue verifying the native integration. Runtime is
> authorized on a separate full testbed without Steam DLLs; do not publish main. Verify
> owned PID, assets, and profile. Next priority: full journal of real compilation and a
> controlled script fault verifying file/line resolution. Compare diagnostic overhead
> against a control launch. Ghidra is not needed to start. Do not ask to transfer
> bundles or tokens. Save results on the diagnostics branch.
