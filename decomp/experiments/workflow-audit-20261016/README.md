**Cossacks EXE Recovery Audit — October 16, 2026.**

Recommendation: keep the existing strict proof loop, expand Delphi ABI/bounds/data support and the candidate queue; use Ghidra RPC as a persistent context source and apply REA selectively. Running an LLM across the entire EXE right now would repeatedly hit tooling limitations. This measurement did not determine the full recovery cost in Weekly Usage: the counter did not move, and complex code classes do not yet pass verification.

This is an audit and bounded calibration, not a change to the production pipeline. The original EXE, manifest, checkers, and recovered project are preserved. Old uncommitted REA materials are preserved separately from this work.

**Actual coverage.**

| Layer | Bodies | Bytes | What is proven |
|---|---:|---:|---|
| Function index | 22,368 | 2,997,258 | Declared ranges; interval union yields the same unique bytes |
| Pascal in current recovered | 796 | 17,572 | Bodies recompile; 3.56% of indexed bodies, 0.586% of bytes |
| Stock DCU in recovered | 94 | 4,115 | Linked library bodies; not recovered RTL source |
| Separate experiments, not yet installed | 64 | 4,236 | 36 small RPC + 13 medium RPC + 3 new from REA/control + 12 Sol; zero overlap with recovered |
| Remaining after all these proofs | 21,414 | 2,971,335 | Do not automatically treat as game code: libraries and unknown categories remain here |

Counting all experiments, Pascal-body evidence totals 860 bodies / 21,808 bytes, i.e., 0.728% of indexed bytes. Installing experimental bodies into the main project has not yet been performed. Even body-exact does not prove original names, prototypes, structs, or recovery of callees.

The current `recovered/build/cossacks.exe` indeed matches the original SHA256 `1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`. It is a full mixed build with ASM/opaque, not complete Pascal source. A fresh build of the entire project was not launched in this audit; the existing output, manifest, and individual experimental proofs were verified.

Outside the index in executable sections lie 2,330,470 bytes: 2,193,599 in CODE and 136,871 in `.bind`. This is a mix of embedded data and unknown code, not 2.33 MB of proven missing functions. Until this region is classified, the "whole EXE" denominator is not closed. Remaining PE data is also required for a complete project, but is not functions.

Among remaining bodies there are 187 groups of literally identical bytes, 588 members, 401 duplicates beyond the first. This is useful material for templates, though relocations and context may differ; these duplicates are not subtracted from the workload. RTTI provides 1,308 classes, 14 forms, and 28,205 entry-point facts; this is context, not recovered bodies. `metadata_links` holds 7,008 addresses with hints. `delphi_metadata.compiler` is `None`, and IDR fingerprints show candidates from multiple versions: the pinned DCC32 and code matches do not prove a single exact original compiler build.

**What works in existing workflows.**

| Workflow | Confirmed result | Limitation and next step |
|---|---|---|
| `decompiled/`, `findings/`, metadata, Ghidra naming | Exploratory context, class/data/subsystem links | Link claims to VA, evidence, and confidence; do not count pseudo-C or names as source recovery |
| `decomp/source` + address linker | 161 of 164 prior candidates accepted, 14,273 bytes; 58 literal / 103 address-resolved | Curated workbench; its 98% rate cannot be extrapolated to the full EXE |
| Template recovery | 635 additional bodies, 3,299 bytes; fast batch compile/checks | Narrow families; promote stable new LLM findings into parameterized templates |
| CPU behavior harness | Register, flag, and owned-memory checks; 40,640 cases for 635 accepted templates | Bounded integer loop; no general proof for FPU/SEH/calls or all inputs |
| Stock RTL/DCU probes | 94 of 147 candidates; 49 unresolved identities, 4 indirect-jump/table blocks | Expand probes, preserve ambiguity; do not mix DCUs and owned Pascal bodies |
| Persistent pipeline | Pins, checkpoint/journal, resume, bounded retry, whole-image hash | Automates current templates/DCUs, not full LLM recovery; three jobs repeated the same six failures |
| Ghidra RPC | Small: 36/40, 367 bytes; medium: 13/40, 2,714 bytes | Good context transport, but types/ABI require compiler verification; samples vary in difficulty |
| REA | Treatment 2/10; control 2/10; union 3 new bodies, 807 bytes | Speedup not established: control timing incomplete, single run, different histories. 9/10 dossiers, 4/5 traces, 97 unknowns |
| Graph-link / out-of-line | Two setter bodies grew 7→22 bytes with shared helper, 256 CPU cases; separate leaf 7→15 | Demonstrates modifiability, not new recovered functions or a general linker |
| Game runtime smoke | Menu/map/short simulation previously confirmed | Long runs and all subsystems uncovered. Replay excluded by current project rules |

In REA, the canonical bundle contains 41 entries, 21.4 MB uncompressed; four referenced evidence IDs are not closed inside the bundle. This does not invalidate individual byte/proof results, but requires a separate evidence-completeness status. Cold import took about 235 seconds; keeping a session alive and requesting bounded context is more sensible than re-importing per address.

**New Sol calibration.**

Model `gpt-6.1-sol`, reasoning `high`, confirmed by local child-agent telemetry. Speed/service tier is not disclosed, so Standard is not claimed. The main Astra chat did not run the audit during the run, but waited and sent short status messages. Their overhead is not separable in the account counter: this is a Sol run window with parent supervision, not an ideally isolated single-model measurement. The user confirmed no other tasks on the account. A separate 3→4% counter increase before launch belongs to prep/audit and is not attributed to Sol.

Frozen seed 20261016, 24 new VAs, four from each of six mutually exclusive groups. Excluded baseline 890 and all 80 addresses from prior selections, not just successes. Selection was fixed before reading context; no replacements after failures. Size capped at 1,200 bytes; the tail of 278 functions / 735,814 bytes was not tested. Full classification precedence is saved in `calibration/selection.json`.

| Group | Pool size | Selected | Exact | Bytes selected → exact |
|---|---:|---:|---:|---:|
| Simple | 673 | 4 | 2 | 40 → 8 |
| Branches | 479 | 4 | 4 | 90 → 90 |
| Loops | 110 | 4 | 2 | 224 → 97 |
| Direct calls | 8,035 | 4 | 4 | 153 → 153 |
| Data / indirect / FPU / SEH | 8,800 | 4 | 0 | 472 → 0 |
| Boundaries / large bodies | 3,023 | 4 | 0 | 1,676 → 0 |
| Total | 21,120 | 24 | 12 | 2,655 → 348 |

Pool plus excluded tail = 21,398, differing from the total remaining 21,414 due to excluding all prior selections and newly accepted bodies. This is not a summation error. Hard/boundary groups plus tail account for roughly 84.7% of pool bytes. Equal four-item strata do not reflect EXE proportions; 50% sample success is not a forecast of full coverage.

14 Pascal candidates, at most two substantive passes: 11 exact after pass 1, 12 after pass 2. Accepted 348 bytes, 13.1% of selected bytes; 2 literal, 10 address-resolved. Ten cases diagnosed without compilation, two rejected. Main causes: CDQ/IDIV unsupported by bounds checker, x87, FS/SEH, REP, indirect calls, non-standard register ABI, parent frame, and non-contiguous ranges. Understanding a formula does not equal an accepted body; a checker blocker does not mean the model failed to understand the code.

Independent re-verification of all 12 accepted bodies against archived DLL/MAP and unmodified checkers, checking PAS matches submissions: **12/12 confirmed, 348 bytes**, pins preserved. This is not a new runtime test or fresh recompilation.

Measurement window 23:09:37–23:20:00 UTC Oct 15 (02:09:37–02:20:00 MSK Oct 16), 623 seconds. Evidence RPC 13.77 s, connection RPC 19.91 s, successful batch compile+verify 0.677 s; these do not include all failed attempts. The remaining time cannot be called pure model compute.

Final token counter for the entire child session: 2,602,651 input, of which 2,521,216 cached; 81,435 uncached input and 21,527 output. Reasoning 3,978 is already included in output. Cache hit rate ~96.87% of input. Repeated context transmission is counted on every call; this is not 2.6M distinct tokens read. The final counter includes the response after the final usage snapshot; a separate prior counter is saved in JSON. These numbers are useful for comparing runs, but give no formula for translating into weekly percentage.

**Weekly Usage: measurement and scenarios.**

Observed: **4% → 4% → 4%**, single Pro window with reset `1792649594`. Reported delta: 0 pp. This is not zero actual consumption. Under standard integer rounding and timely updates, such a reading is consistent with usage below 1 pp; rounding/delay rules are unconfirmed, so even that bound is conditional. Neither reliable average cost per function nor an upper bound on full project cost can be derived.

Subscription consumption depends on model, context, and mode. API prices and credit rates do not translate directly into included quota. Fast/Ultrafast also change consumption, and the mode of this run is unknown. Source: [official OpenAI documentation](https://learn.chatgpt.com/docs/pricing).

To illustrate scale, introduce **q** — future measured consumption for a comparable 24-function batch in percentage points of weekly quota. Conditional single-pass cost: `21,414 / 24 × q = 892.25 × q`. This is a sensitivity model assuming uniform average effort per function, not an extrapolation of proven success; large bodies and early refusals violate that assumption.

| Assumed q (NOT measured) | One pass over remainder | Equivalent full weekly quotas | Three such passes |
|---|---:|---:|---:|
| 0.1 pp | 89% | 0.89 | 268% |
| 0.3 pp | 268% | 2.68 | 803% |
| 0.8 pp | 714% | 7.14 | 2,141% |

These are three examples of possible single-pass cost, without assigning probabilities. "Three passes" is an arithmetic scenario, not a claim that three suffice. Here 100% means one full weekly quota of this account, not a calendar week of continuous work. Cost differences across groups are unmeasured; no reliable weighted budget can be built from a single aggregate delta=0.

| Desired outcome | What the current measurement estimates | What is excluded |
|---|---|---|
| Program map and static understanding | Conditional first-pass survey cost by the formula above | Semantic verification, unknown code, shared types, and subsystem links |
| Buildable, editable project with verified high-level implementations | Mixed project already exists; full source recovery budget unmeasured | Backend/ABI, FPU/SEH, data, integration, behavior fixtures, runtime; number of re-passes unknown |
| Full native recovery with byte-exact proof | Individual bodies verified; full-coverage cost and feasibility not upper-bounded | All prior tasks plus boundaries/internal entries/tables/placement and closing unknown code; ASM copy of original EXE does not count |

For the last two goals, giving a finite numerical range now would invent the cost of the unsupported tail. Future budget formula: `sum(N_group × cost_per_attempt_group × attempts_per_accepted_group) + shared_backend + integration + unknown_code`. For an unsupported group, zero refusal cost cannot substitute for its completion cost.

**Improvement priority order and acceptance criteria.**

| Priority | Change | Expected benefit / effort | How to verify |
|---|---|---|---|
| P0 | Unified ledger by binary hash + VA/ranges, statuses understood/candidate/body-exact/integrated/behavior-tested | High transparency, small/medium work; removes double-counting of 64 experimental bodies | Recount yields exactly 796 Pascal + 94 DCU in baseline; all 64 separate |
| P0 | Failure cache keyed by body/source/context hash and relevant generator/checker versions | Eliminates repeated useless attempts; small/medium work | With unchanged inputs, six prior failures are not recompiled; relevant edit re-enables retry |
| P0 | Supportability preflight and separate understand / recover / backend-blocked queues | Avoid spending expensive source passes on known impossible proofs | All ten blockers in the new sample get accurate categories before generation; context reading remains available |
| P1 | Decouple recovery boundary proofs from graph-link relocation limits; add CDQ/IDIV and Delphi parent-frame/ABI support | High systemic payoff, medium/large work | Keep all prior positive/negative controls; test real bodies and corrupted bounds/bindings, never widen whitelists blindly |
| P1 | Bulk RTL/VCL probes, shared type/ABI catalog, dependency/SCC promotion | High payoff on shared callees; medium/large work | Fresh full body proofs, ambiguity preserved; largest hub 0x00705944 has 4,159 direct callers, which is potential reach, not guaranteed new bodies |
| P1 | Stable LLM queue: compact dossier, bounded passes, compile feedback, persisted evidence | Scales the working Sol workflow; medium work | Metrics: accepted bytes/attempt, uncached input/output, refusal reason; fresh frozen sample and equal budget for both variants |
| P2 | FPU/SEH, indirect target sets, data, and whole-game behavior | Required for the bulk of bytes; large work, budget unknown | Fixtures for FPU/exceptions/memory, negative cases, then bounded native runtime checkpoints |
| P2 | Close unknown CODE and `.bind` regions | Pins down full EXE scope; large work | Every region classified as code/data/padding/unknown with proof, without automatic function attribution |

Currently the pipeline's global input key includes all `toolchain/c3/*.py`: even an unrelated script edit invalidates a job. Splitting stage dependencies is therefore useful while keeping compiler/binary/checker pin checks mandatory. This audit deliberately keeps its scripts outside `toolchain` to avoid changing its key.

The next economically meaningful measurement comes after P0 and the first ABI/checker upgrade: pre-frozen batches with separate cost tracking by complexity, the same model mode, and short context. For ~10–20% relative rounding error, a total counter delta of ~10 pp is needed given conservative 1–2 pp uncertainty; update latency should be determined first. This is a proposal for the next stage; no such spend was run in this audit.

**Reproducibility.**

From the repository root: `python decomp/experiments/workflow-audit-20261016/build_audit.py` recomputes facts from saved inputs; `python decomp/experiments/workflow-audit-20261016/verify_calibration.py` replays proofs against archived MAP/DLL. Full sources, evidence, compile outputs, and usage snapshots live in `calibration/`. `audit-facts.json`, `independent-validation.json`, `calibration-token-telemetry.json`, and `forecast.json` are machine outputs. Calibration is finished; broad implementation, candidate integration, commit/push, and launching the installed game were not performed.
