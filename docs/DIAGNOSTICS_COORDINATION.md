# Error Diagnostics Development Coordination

To transfer all work to another computer, see the
[continuation guide](../decomp/diagnostics/CONTINUE.md): `handoff --tasks A B C`
releases unfinished tasks owned by the coordinator and opens a role transfer;
`adopt --actor FG-coordinator` accepts the role with new local capabilities.
Handoff requires a Git checkpoint; owner tokens are never published.
Under a separate directive on 16 November, the diagnostics branch is published to
`origin` for this transfer; earlier references below to fetch/bundle describe the
previous mode.

The workflow from the [roadmap](SCRIPT_ERROR_DIAGNOSTICS_ROADMAP.md) uses a
dedicated shared task board. The `tools/diagnostics_workflow.py` command stores
it in `claims.json` on the service remote branch `recovery-coordination`, under
the `diagnostics_script_errors_v1` field. Other recovery claims remain untouched.
Updates go through existing atomic Git transactions and a regular push to the
service branch; this tool never publishes working branches or production `main`.

One session acts as both integrator and implementer. A second works in its own
clone. Both read the same board, so owners, locks, and handoffs no longer need to
be relayed manually through the user. Sessions do not receive automatic
notifications: each agent reads the board at the start of work and at the
boundary of each work package. Frequent polling is unnecessary.

## Connecting a Second Agent

In the second clone, `origin` must point to the same GitHub repository. Cloning
the first working directory as `origin` does not provide shared remote
coordination. Neither the game installation nor the first agent's working
directory is used as a write directory for the second agent.

While the implementation lives only on the integrator's local working branch,
fetch it from a second clone on the same machine as follows:

```powershell
git fetch <path-to-integrator-clone> work/FG/script-error-diagnostics-roadmap
git switch -c work/FG/diagnostics-source FETCH_HEAD
python tools/recovery.py setup
python tools/recovery.py doctor
```

If the short `python` command is unavailable, use the configured interpreter for
your clone. The examples below explicitly use that path:

```powershell
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py status
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py next
```

Across different machines, transfer an agreed Git bundle containing the tooling
code and, later, the results. The shared board stores references and SHAs, but
does not make local Git objects available via GitHub. This constraint is separate
from board availability. Working branches must still not be pushed to GitHub.

## Initialization and Roles

Only the first integrator runs this once after committing the tooling:

```powershell
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py init --actor FG-coordinator
```

A repeated `init` refuses to overwrite the board. The board records the bootstrap
commit, branch, clone path, task set, and coordinator claim. The local owner
capability is stored via the existing mechanism in `.local/recovery/` and never
enters Git. The coordinator capability is not copied to the second agent. The
`--actor` name acts as a signature, while ownership is verified by capability
rather than name matching.

The coordinator may claim regular tasks and accept its own results when acting as
an implementer. That records integrator verification rather than an independent
review. A new session in the same clone can continue this role using the saved
capability. There is no automatic role takeover from another clone and no
automatic claim expiration.

The board's current scope is `static-only`: no launching the game, DLLs, or
runtime fixtures. The `run` command has no technical way to inspect an arbitrary
shell command or script to guarantee the game is not launched; that is a policy
boundary of the assignment rather than a sandbox. Transitioning to runtime does
not happen automatically after static integration.

## Tasks and Dependencies

| ID | Deliverable | Must Be Accepted First | Owner |
| --- | --- | --- | --- |
| G0 | Formats, ABI, memory ownership, and shared contract | — | Coordinator |
| A0 | Static research of loader, includes, and mods | — | Second agent |
| B0 | Static research of code addresses and lifetime | — | Coordinator as implementer, or free agent |
| A | Implementation of file provenance map | G0, A0 | Source-track owner |
| B | Final instruction map and generation registry | G0, B0 | Code-track owner |
| C | Exception capture and event persistence | G0 | Free agent |
| D | Offline resolver and mixed stack | G0 | Free agent |
| E | Recovered Pascal line numbers | G0 | After priority script work |
| I | Overall static integration of script diagnostics | A, B, C, D | Coordinator |

`next` lists available tasks without reserving them. For example, the second
agent takes `A0` while the coordinator prepares `G0`. Once `G0`/`A0` are
accepted, the second agent moves to `A` and the coordinator moves to `B0`/`B`.
Afterward, roles divide `C`/`D`. If this dependency graph must change, first bump
the definition version and coordinate a board migration; older clients will
refuse to operate against a different hash.

Each task reserves its own resource `diagnostics:script-errors:v1:<area>`. `G0`
uses `contracts`, `A0`/`A` use `source`, `B0`/`B` use `code`, and the remaining
tasks use their respective areas. Claims are also visible through regular
`tools/recovery.py status`. Arbitrary file writes outside the workflow are not
blocked by this mechanism.

## Implementer Lifecycle

```powershell
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py take A0 --actor FG-source
# Receive the issued claim and inspect dependency_commits.
# Before expensive work, take additional standard VA claims if new native bodies are needed.
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py run A0 -- python PATH_TO_VERIFIER
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py renew A0 --note "Research continuing"
```

`take` atomically reserves both the task and its resource. If two agents race for
the same package, only one receives ownership; the other re-reads the board and
selects a free task. Local creation of a token file alone does not confirm a
claim. On an uncertain network result, read `status` first instead of blindly
retrying a mutation. Independent tasks can update concurrently.

Dependencies must have status `accepted`, and their submitted commits must be
ancestors of local `HEAD`. If the code has not been fetched yet, `take`/`run`
refuse and name the missing dependency. You must fetch and integrate the
corresponding commit rather than merely reading its report. `run` also keeps the
standard upstream `main` freshness check.

If work hits a dependency blocker, the owner records the concrete reason:

```powershell
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py block A0 --note "Need to verify file selection when mods share identical paths"
# Once the blocker is resolved:
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py resume A0 --note "Selection contract established, resuming"
```

`blocked` preserves the owner and lock so another agent does not start the same
scope. To give up a task, use `release`, which returns the task to `planned` and
preserves its history. Do not release workflow claims through generic
`recovery.py release`, as it does not update task state. External tampering with
a claim is visible in `claim_status`; on a mismatch, mutations refuse and require
an auditable state fix rather than an ad-hoc takeover.

## Submission and Acceptance

The implementer saves a report in the repository covering: what was done,
verification commands and results, native boundaries, untested scenarios, related
VA claims, and needs of the next package. Then they commit the result and submit:

```powershell
git add -- PATHS_TO_RESULT
git commit -m "diagnostics: source loading research"
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py submit A0 --report PATH_TO_TRACKED_REPORT --note "Static research complete; runtime not executed"
```

`submit` requires a clean working tree and the report file present in the current
commit. The shared board records the SHA, clone path, branch, report path, and
summary. Status becomes `ready`; the resource remains held until acceptance or
return. Ignored local artifacts do not substitute for a committed report and must
have a reproducible path.

The integrator reads `status`, fetches the listed commit, verifies the report and
code, merges it into their working branch, and accepts it:

```powershell
git fetch <path-to-agent-clone> work/FG/diagnostics-source
# Verify FETCH_HEAD matches submission.commit from the board.
git merge --no-edit SUBMITTED_COMMIT_SHA
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py accept A0 --note "Commit integrated, evidence verified"
```

`accept` is restricted to the holder of the coordinator capability and requires a
clean tree plus the submitted SHA in the history of current `HEAD`. Therefore,
this protocol uses merge/fast-forward rather than cherry-pick (which changes the
SHA). If the implementer's branch has moved ahead, you may fetch the updated
branch, but you must accept the exact `submission.commit`. Report existence and
commit ancestry are checked automatically; correctness of conclusions is verified
by the integrator.

To request revisions, the coordinator runs:

```powershell
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py return A0 --note "Need evidence for nested include ordering"
```

This returns the task to the same owner in `active` state. The next submission
records a new SHA while the previous one remains in the event history. `accepted`
means the integrator accepted the package into local history — **not publication
to `main`**, not source credit, and not runtime verification. Its workflow
resource is released; separate VA claims stay active until accepted through the
standard recovery protocol.

## Boundaries with Standard Recovery

- The board coordinates error diagnostics only; unrelated claims, the ledger,
  proofs, and source files are not modified by its commands. The shared transport
  remains unchanged.
- Workflow resource claims do not establish ownership of native bytes. New bodies
  require `catalog`, regular `--va`/`--range` claims, and strict proofs.
- Previously accepted bodies do not receive duplicate source credit. Changes to
  such bodies are coordinated by resource, contract, and affected checks.
- A single task's history does not replace the proof log. Planning/research,
  implementation, static verification, and verified behavior remain distinct
  stages.
- Final checkpointing and publication, if commissioned, are performed by a single
  integrator via `main-publication-window` and the existing guard. This board's
  coordinator claim grants no such authority. A modified diagnostic build
  requires its own verifiable route, not a weakened baseline checker.
- Coordination code is transferred via local fetch/bundle for now. Only the
  permitted remote branch `recovery-coordination` is modified; no new remote
  branches are created.

## Verifying the Coordination Mechanism Itself

```powershell
& .local/recovery-venv/Scripts/python.exe -m unittest discover -s tools -p test_diagnostics_workflow.py -v
```

The test suite creates a temporary bare remote and two separate clones. It tests
single-task and multi-task races, overlap with standard resource claims, owner
permissions, dependencies and commit ancestry, handoff/merge, return/release,
preservation of unrelated claims, refusal for dirty trees or missing reports,
stale upstream detection, and incompatible board definitions. It never contacts
live GitHub and never launches the game. For actual expensive verification runs,
use an active bootstrap claim or the corresponding task with guarded `run`.
