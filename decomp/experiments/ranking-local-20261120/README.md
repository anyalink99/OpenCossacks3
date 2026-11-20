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
explicit routes. Historical forecasts use their original ranking. Item 15 still
needs a comparison on fresh comparable families where strict acceptance occurs.

## Repeat locally

Run `compare.py freeze PLAN` with `PLAN` inside a new local test directory. The
command prints its SHA-256. Then use `compare.py measure PLAN --plan-sha256 HASH
--work NEW_LOCAL_DIRECTORY`. The measure command expects the registered shape of
two one-body families and two distinct orders. It recompiles only their Delphi
carrier and compares the saved per-body verdicts across the two fresh DLLs.
