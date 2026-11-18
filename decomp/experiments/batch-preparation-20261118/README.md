# Small-batch preparation preflight

The first increment of the [measured batch follow-up](../action-dispatch-results-20261118/README.md)
is implemented in [prepare.py](prepare.py). It checks explicit-unit Delphi library
carriers before a compiler attempt. The current action-dispatch recipe reuses the
carrier layout and frozen inputs that passed the full checkpoint.

## MAP requirements before the first ActionFamily compilation

For a carrier that calls the pinned `fast-classes-103.terminals` helper, run the following advisory before choosing the DPR for compilation. It accepts the exported, unconditional `Keep`/class-array pattern used by ActionFamily. It checks the proposed Classes source against the previously proved unit and reads the helper contract and reference DPR at the historical decision commit.

```powershell
python decomp/experiments/batch-preparation-20261118/map_requirements.py --dpr PATH/ActionFamily.dpr
```

`required_symbols` lists all unconditional historical-boundary lookups. `warning_by_symbol` lists methods whose declaring class was kept explicitly in the earlier proved carrier and is missing from the proposed Keep list. A method may still be linked transitively. `append_reference_classes` restores the known reference class list in its original order and preserves existing entries. This bounded recipe can include more classes than strictly necessary. The forecast reads no candidate DLL, MAP, failure log or later proof. It does not decide ABI, ownership or proof acceptance. [Held-out MAP comparison and reproduction](../shared-batch-proof-20261118/README.md#actionfamily-map-requirements-before-compilation).

## Run before a producer

For the transitive MAP advisory, pass the producer and saved reference carrier to the same planning command. For example:

```powershell
$planner = 'decomp/experiments/batch-preparation-20261118/map_requirements.py'
$producer = 'decomp/experiments/action-family-20261118/build.py'
$rtl = '.local/fast-classes-103/proof-0xg4fi6p'
$root = '.local/binding-reuse-action-audit'
python $planner --producer $producer --rtl-archive $rtl --dpr "$root/carrier-dxns2mov/pascal-action-family/ActionFamily.dpr" > .local/transitive-first.json
python $planner --producer $producer --rtl-archive $rtl --dpr "$root/carrier-clsdx2p4/pascal-action-family/ActionFamily.dpr" > .local/transitive-second.json
python decomp/experiments/shared-batch-proof-20261118/grade_map_requirements.py --archives $root --forecast .local/transitive-first.json --second-forecast .local/transitive-second.json --rtl-archive $rtl
```

The transitive profile covers the reviewed ActionFamily producer, unit scope and layout unit. It reads pinned RTLProbe103 artifacts, checks their source and compiled proof rows against the pre-decision proof and traces Pascal ancestors, relocated method-table entries, direct branches and relocated method pointers. Each retained path records its instruction or table address in RTLProbe103. Reaching one overload establishes presence of its name for this specific helper. The producer guard also recognizes the archived ActionDispatch verifier, which imports the Classes helper module and never calls its terminals routine. Other producer revisions need a scope review.

On [the two archive pairs](../shared-batch-proof-20261118/transitive-map-results.json), the first forecast drops four false warnings and retains all five true ones. The second has zero warnings. Each of the three missed Variant helpers has an instruction-level caller example but no traced path from the selected or omitted classes. The two Pascal branches on `tkVariant` in Classes.pas provide a starting point for checking the compiled dispatch tables. Unresolved indirect edges stay open. These forecasts run independently of candidate DLLs and MAPs and provide no source or compilation credit.

### Table-aware archive series

The optional `--property-tables` flag on the planner adds bounded switch arms, the DLL unit initialization/finalization entries for Classes and Variants, and relocated loads of a class through its VMT self-pointer. The [twenty-check archive report](../shared-batch-proof-20261118/property-series-results.json) covers both property tables, seven Variant helpers, six previous false warnings, four full MAP comparisons and the ActionDispatch control. It records handler addresses, class references and call paths for review.

```powershell
python $planner --producer $producer --rtl-archive $rtl --property-tables --dpr "$root/carrier-dxns2mov/pascal-action-family/ActionFamily.dpr"
python decomp/experiments/shared-batch-proof-20261118/property_series.py --archives $root --rtl-archive $rtl
python decomp/experiments/batch-preparation-20261118/test_property_tables.py --rtl-archive $rtl
```

The series computes forecasts for both distinct DPRs before reading any candidate MAP. It then checks all 95 required names and replays the original terminal lookup on each of four saved DLLs. The first archive lacks eight names. The table-aware profile flags exactly those eight. The other three archives use the same corrected DPR and all contain the required names. The profile is a retrospective advisory for these inputs. The improved forecast adds no historical compiler run to the previous savings count.

### Declared source and pin checks

From the repository root, under the current maintenance or batch claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/batch-preparation-20261118/prepare.py check --recipe decomp/experiments/batch-preparation-20261118/action-dispatch.json
if ($LASTEXITCODE -ne 0) { throw 'Preparation refused; inspect the diagnostic before compiling' }
```

Only after a successful check, run the selected producer through the existing
guarded workflow. Keep its inputs unchanged between the two commands. The
producer still performs its own fresh checks; this preflight is not a reusable
proof certificate. `check` returns exit code 2 on refusal and prints a compact
summary by default. Add `--format json` for complete diagnostics and timings.

The helper checks:

- The DPR and explicitly declared unit sources match the recipe and pinned
  hashes. Relative source paths resolve in the same preserved directory layout;
  forward slashes in Delphi `in` paths are refused before compilation.
- All pinned inputs exist, have the expected hashes and use safe, unlinked
  repository-relative paths. Missing, escaped, drive-relative and alternate-data
  stream paths are refused.
- Loaded repository helper files appear in the pin inventory. An isolated
  import follows module objects, function globals/defaults/closures and class
  methods/properties, including helpers absent from `sys.modules`.
- The selected checkpoint's **actual pin checker** accepts the chosen verifier
  and the same manifest. Each checker runs in a separate process to prevent
  versioned adapters from contaminating another route. The tooling124 contract
  verifies the materialized reference EXE against committed baseline provenance.
- Pinned files retain their hashes after inspection.

Imports never call the verifier's main/producer. External process launches during
imports are refused. The tool reads trusted repository verifier code; it does not
provide a sandbox for arbitrary third-party Python. No compiler is invoked.

## Recipes and supported scope

Use [action-dispatch.json](action-dispatch.json) as the small recipe example:
verifier, pin manifest/base, checkpoint route, compiler-profile label, DPR and
declared sources. Repository-root and `decomp`-relative pin inventories are
recognized, but the chosen checkpoint must independently support that exact
verifier/inventory contract. The initial routes are Process123 and tooling124.
An unsupported new root-relative verifier is refused; this tool does not grant
it an exception to checkpoint policy.

For a new batch, prepare its source and input inventory first. The checkpoint
pin contract uses committed HEAD paths; untracked or merely staged new
sources/verifiers/manifests receive a refusal. Dirty-content/full-tree readiness
still belongs to the aggregate checkpoint. To inspect an imported helper inventory separately:

```powershell
& .local/recovery310/Scripts/python.exe decomp/experiments/batch-preparation-20261118/prepare.py inventory --verifier decomp/experiments/action-dispatch-20261117/validate.py
```

Its `files` map is a helper inventory for review, not a replacement for a complete
proof manifest. Native images, metadata, compiler libraries, source files and
inputs loaded only during production still need their existing explicit pins
and verification. This increment inspects the **loaded helper closure**, not
every possible later execution path. It never rewrites a frozen pin manifest.

Supported carriers use the established `d7-save-closure-no-carrier-assert-literals-v1`
profile and one explicit `uses Unit in 'relative\path.pas'` clause. Conditional
DPR directives and implicit unit/DCU search are refused as unsupported instead
of guessed. This is a bounded path check, not a Pascal syntax checker or compiler.
The recipe's profile label does not replace the producer's compiler/profile checks.

`READY` covers these preparation checks only. It does not prove native identity,
ABI/layout, interval ownership, accepted status, whole-tree checkpoint policy,
catalog freshness, installation or runtime behavior. Claims and full proofs
remain necessary. Layout inspection and finalization preflight are the next
separate increments.

## Validation and measured pilot

**17 targeted regression tests passed**, including source-path failures, missing
or changed source pins, unregistered from-import dependencies, property accessors,
process-launch refusal, original missing helper pins, checkpoint-route isolation
and rejection of staged-but-uncommitted new inputs.
An initial regression run caught the Windows rooted-path case; it was corrected
before the final suite and pilot.

[Eight saved pilot trials](pilot-results.json) used the already completed batch:

| Case | Result |
| --- | --- |
| Current preparation, five repetitions | Passed; median **0.540 s**, range 0.507–0.583 s |
| Original input manifest | Refused: 17 loaded helpers missing from pins |
| Earlier checkpoint pin contract | Refused before producer execution |
| Original forward-slash source path, isolated copy | Refused before compilation |

Every trial used zero compiler/producer invocations and added zero source bytes.
All 57 original inputs stayed unchanged. The replay demonstrates early detection
of known failures; it does not measure a recovery-throughput speedup or predict
time saved on an unseen batch. The successful full-EXE checkpoint of the prior
source tree was not rerun: this increment adds an independent preparation tool
and leaves installed source, shared checkers, frozen proofs and build inputs alone.

Reproduce tests through guarded `run` using `test_prepare.py`. `pilot.py` writes
an exclusive new `.local/preparation-pilot.json`; pass `--output-name trial-02.json`
for another trial without overwriting evidence. Its output records input/tool
hashes and observed times, including refused cases.
