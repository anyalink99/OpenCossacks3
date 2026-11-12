# Recovery productivity supervisor

The previous batch spent substantial wall time between recorded commands and
repeatedly investigated almost-matching source. The existing phase gate limited
discovery failures but did not count successful commands yielding nonmatches per
function. This maintenance increment adds `decomp/experiments/recovery-productivity-89/session.py` without
changing a historical checker, accepted source, installed project or validator.

Use the candidate session workflow in [RECOVERY_WORKFLOW.md](../../../RECOVERY_WORKFLOW.md#candidate-session-workflow).
It records ABI facts before draft compilation, bounds variants by VA/ABI epoch,
keeps deferrals, and accounts for declared focus/command/unobserved wall time.
Compatible candidates share a compile; the tool does not add a per-function full
build. An ABI checklist and a reported match are not native proof or source credit.
Only the unchanged acceptance protocol can accept source. No game launch is
needed for these supervisor tests.

The regression verifier exercises actual journal replay, contract canonicalizing,
interval overlap rejection, retry/time budgets, interrupted/failed commands,
complete report partitions, inherited pilot gates, CLI deferral/reopening and a
real two-process kernel lock including release after owner death. Fixtures are
private temporary directories. Only the verifier's own child process is killed.
On Windows, kernel lock cleanup may trail process termination briefly; the test
allows a bounded two-second release interval, never parallel writers.

Run under the normal claimed guarded workflow:

```powershell
python decomp/experiments/recovery-productivity-89/verify.py
```

`proof.json` records zero source credit and the regression count. The input
manifest pins the supervisor, its regression verifier and this experiment guide.
Mutable task guidance and the installed project can evolve without invalidating
this regression. The final maintenance validation separately checks preservation of all
old source/proofs/acceptance, a fresh full EXE build and every new verifier.
There is no measured recovery-throughput gain yet; the next source batch must
report actual accepted bytes per hour. This supervisor adds operational discipline,
not a way to make difficult compiler matching intrinsically cheap.
