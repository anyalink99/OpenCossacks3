# Local check of roadmap item 15

The selection was frozen at `2764a53a` using the locally available main and
coordination refs recorded in [forecast.json](forecast.json). The VCL142 refusal
queue had two free candidates. Size and the original selector put the 342-byte
`Forms.TScreen.Create` first. Readiness and estimated byte rate put the 183-byte
`Controls.InitWndProc` first because its six target pairs were recorded. Those
predictions were written before compiling the test carriers.

Two fresh VCL142 DLL/MAP pairs came from isolated local builds of the existing
Delphi source. Both orders used each pair with the same starting evidence.
Execution order was reversed for the second pair. The end-to-end time charged
each policy the same carrier preparation and included witness discovery and
strict body checks. Reading Git and freezing the shared forecast took 7.89 s
and sits outside those medians. The screened variant includes 0.11 s for its
source eligibility check. [Timed trials](results.json)

| Mode | Strict body attempts per run | Median elapsed | Strictly accepted bytes | Accepted bytes/hour |
| --- | ---: | ---: | ---: | ---: |
| By size / original selector | 2 | 3.46 s | 0 | 0 |
| By readiness / predicted byte rate | 2 | 3.48 s | 0 | 0 |
| Source screening plus constructor route | 1 | 3.97 s | 0 | 0 |

The ordinary verifier refused `Controls.InitWndProc` at source admission. Its
Windows implementation contains inline assembly. The current dependency
ranking now reports `inline_asm` and excludes that body from the ordinary
readiness score before compiling. Its address pairs still appear in the report.

The ordinary CFG checker refused `Forms.TScreen.Create` at an unregistered
segment access. The existing Delphi constructor profile confirmed both 342-byte
extents and reached the relocation verifier, which stopped at the global
reference `004C5608 → 008FBE74`. No new body passed. Time to first acceptance is
undefined for all three modes. The source route saves one futile attempt here.
The constructor check spends the remaining attempt on the next unresolved fact.
The trials did not add a ledger entry or measure a throughput gain.

The ordinary ranking shows source-ineligible candidates and constructors with
explicit routes. Historical forecasts use their original ranking. The next
comparison exercised successful strict acceptance in both arms.

## Repeat locally

Run `compare.py freeze PLAN` with `PLAN` inside a new local test directory. The
command prints its SHA-256. Then use `compare.py measure PLAN --plan-sha256 HASH
--work NEW_LOCAL_DIRECTORY`. The measure command expects the registered shape of
two one-body families and two distinct orders. It recompiles only their Delphi
carrier and compares the saved per-body verdicts across the two fresh DLLs.

## Matched follow-up on TScreen

The previously unresolved references belong to `Classes.AddDataModule` and
`Classes.RemoveDataModule`. Their native storage references are `0x008FBE74` and
`0x008FBE88`. The same carrier MAP and complete byte replay of the separately
accepted `TScreen.Destroy` validated both bindings from the pinned `a8a21f9d`
ledger and layer. Changing either address by four bytes caused the expected
strict refusal. `TScreen.Create` passed its constructor CFG, relocation and
byte replay over all 342 bytes.

The comparator was `TScreen.GetMetricSettings`, 337 bytes from the same source
unit and compiler profile. It was already accepted in `a8a21f9d`. The measured
run proved it again using independent MAP, IDR, import and historical witnesses.
After timing stopped, its full proof matched the published record. The trial
counted the entire proven extent of the comparator, including 12 bytes beyond
its older index record. Both bodies were verified anew on four fresh DLL/MAP pairs with
the execution order of the four modes rotated across pairs.

| Order and binding preparation | Attempts for both | Attempts to first pass | Seconds to first pass | Seconds to both | Proven bytes/hour |
| --- | ---: | ---: | ---: | ---: | ---: |
| Size, react to refusal | 3 | 2 | 3.077 | 3.097 | 790,570 |
| Size, prepare before first trial | 2 | 1 | 2.981 | 3.005 | 815,647 |
| Dependencies, react to refusal | 3 | 1 | 2.743 | 3.129 | 783,120 |
| Dependencies, prepare before first trial | 2 | 1 | 2.748 | 2.984 | 820,810 |

Each mode proved the same 679 bytes. The dependency order alone reached the
first pass earlier and completed both bodies slightly later. Preparing the
bindings before the first attempt removed one strict check. Combining both
changes improved the median rate by 3.8% against size order with reactive
binding discovery.

Per-mode medians include fresh carrier preparation, input authentication,
binding checks and strict proofs. Each mode in a matched run is charged for
the same carrier preparation time. Shared Git snapshot preparation, coding
and installation sit outside the timed interval. These are rates for proof
work in this pair. The comparison had one newly proved body and one published
control and earned zero ledger credit. [Frozen pair](followup-plan.json) ·
[Proof, rejected substitutions and timed trials](followup-results.json)

Run `screen_followup.py NEW_LOCAL_DIRECTORY` to repeat the paired comparison
with the pinned Git objects and existing local Delphi environment.
