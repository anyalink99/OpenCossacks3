# Steam-Free Launch: November 17, 2026

The user authorized launching the EXE/DLL in a testbed copied from the vanilla game
`C:\cos-united\rengame`, and then required excluding Steam. This supersedes the earlier
static-only restriction for these trials. The installed game was not modified.

Current testbed: `.local/diagnostics-runtime-20261117/vanilla/cossacks.exe` and the
adjacent `c3diagnostics.dll`. This is a full standalone copy of 18,229 files with no
links to installed assets and with a separate save profile. The harness validates the
inventory before launch, never attaches to a foreign process, and terminates only the
spawned PID. No user Steam processes are terminated.

## What Is Disabled

The normal entry point of the pinned EXE is RVA `0056C310` in `.bind`. Without Steam
DLLs, both the baseline and the first diagnostic candidate exited with code 53.
Diagnostic bootstrap now transfers control directly to Delphi entry RVA `004F1A08`
(VA `008F1A08`). The address is additionally corroborated by the provided
`cossacks_mod.exe`; its second-instance check edits were not borrowed. Original sections
of the baseline EXE, including CODE, remain byte-for-byte unchanged.

`local/steamwrap.dll` and `local/steam_api.dll` are excluded from the owned snapshot
and moved outside the game tree into `excluded-steam-libraries`. This is part of the
testbed configuration: the EXE build itself does not delete libraries from an arbitrary
directory. Steam APIs exported to scripts were not rewritten; absence of Steam here is
guaranteed by combining direct engine startup with the absence of those DLLs. Do not
copy Steam DLLs back into this testbed.

`build.py` builds this variant by default into `.local/diagnostics-native/no-steam/`.
`--with-steam-startup` is retained solely for explicit historical comparison. The EXE
requires the adjacent diagnostic DLL.

## Observations and Verification Boundaries

Three bounded launches with the direct entry passed without the previous exit 53. In
all runs `c3diagnostics.dll` loaded, engine windows were created, and real compilation
started; no Steam modules appeared in process snapshots. The second run lasted 50
seconds and was stopped by the harness rather than by a game crash. Its exit code 1
after forced termination is not a self-termination result.

Redundant `FILE_FLAG_WRITE_THROUGH` was removed from the observation journal while
keeping the separate flush thread. Journal of the second run: 229,817,978 bytes,
1,241,937 complete records with verified CRCs, 0 partial observations, 0 recorded
hardware faults. The incomplete trailing record matches stopping a running process. The
decoder handles a truncated tail conservatively rather than reporting a reliable line
for an incomplete archive.

The user suspected the laptop needed more time. **The third run was extended to 300
seconds: a visible TMainForm appeared at 142.05 seconds** and remained open until
scheduled shutdown. 42 compiler entries, 42 exits, and 42 relocation snapshots were
saved. Full journal: 645,253,587 bytes / 4,732,971 records; CRCs verified,
partial/dropped/journal_failed/hardware faults = 0, no truncated tail. The 1 GiB limit
was not reached.

The short timeout was indeed insufficient. The share of delay attributable to the laptop
versus diagnostics has not yet been measured by a comparative test. **Menu contents were
not visually confirmed**: no screenshot was captured (Pillow missing, and a subsequent
Win32 window-ownership check failed, cancelling capture). Gameplay scenario, controlled
script error, and exact line of a real exception remain pending. Next step: parse the
full journal and test a controlled script fault, then reduce hook overhead and report
size without losing provenance. There were no infinite modal error loops.

Summary observations: `runtime-evidence/no-steam-initial.json`,
`runtime-evidence/no-steam-buffered.json`, and `runtime-evidence/no-steam-300s.json`.
Full journals and window details remain in `.local/diagnostics-runtime-20261117/`; their
hashes and the EXE/DLL hashes are saved in evidence. This is local trial evidence, not a
portable native proof. All 13 host/static tests of `verify.py` passed; the compiled
callback audit also passed. Historical frozen static reports alongside were not
rewritten.

## Reproduction

After acquiring claim C and configuring the toolchain, from the repository root:

```powershell
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py run C -- python decomp/diagnostics/native/build.py
& .local/recovery-venv/Scripts/python.exe decomp/diagnostics/native/audit.py
& .local/recovery-venv/Scripts/python.exe decomp/diagnostics/native/verify.py
```

For a fresh testbed (`prepare`/`profile`/`no-steam` once; do not wipe an existing testbed):

```powershell
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py run C -- python decomp/diagnostics/native/runtime_test.py prepare
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py run C -- python decomp/diagnostics/native/runtime_test.py profile
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py run C -- python decomp/diagnostics/native/runtime_test.py no-steam
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py run C -- python decomp/diagnostics/native/runtime_test.py startup --seconds 300
```

After rebuilding on an existing testbed, run `runtime_test.py diagnostic-no-steam`
before `startup`. `profile` copies only `hardware.info` into a fresh profile; the
existing game profile is untouched. Testbed output names/paths are pinned in this
experiment. On another PC, the source can be specified via `prepare --source PATH`; the
source EXE SHA-256 is verified. The Pascal map from the previous static checkpoint is
not automatically included in the new build report; using it requires an explicit linked
map hash in that report.
