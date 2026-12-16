# REA: Evaluation on Ten Previously Rejected Functions

On October 12, 2026, `rea-agents@6.4.0` was run live over stdio MCP with Ghidra 12.1, language `x86:LE:32:default`, and compiler spec `borlanddelphi`. The EXE was not executed. The original binary and existing `ghidra-rpc` database were untouched; the temporary REA database was closed via `close_binary`.

**Recovery speedup was not confirmed in this run.** REA provided convenient dossiers and graphs, but both independent arms produced two exact bodies each. Combined output: three new candidates, 807 bytes.

| Arm | Exact bodies | Bytes | Addresses |
|---|---:|---:|---|
| Replay of previous latest sources | 0/10 | 0 | — |
| Control: previous RPC context + compiler feedback | 2/10 | 622 | `004E11A4`, `006489A8` |
| Previous context + REA + compiler feedback | 2/10 | 636 | `00568820`, `006489A8` |
| Union of arms | 3/10 | 807 | `004E11A4`, `00568820`, `006489A8` |

This raises the confirmed candidate set of the previous medium sample from 13/40 to 16/40. There is no automatic inclusion into the production recovery project.

## What Was Tested

The list of ten prior failures was frozen before fetching REA context: two functions with branches, three with loops, five with calls; 2,243 bytes total. The sample is targeted, not random. Known unsupported instructions of the verifier are excluded; it does not represent the entire game.

The same pinned DCC32 and **unchanged** boundary and machine-body checks were used. Success means full-body match after proven binding of address fields. Inline ASM, raw byte insertion, and widening the allowed instruction set were not used. Called functions are represented by stubs and are not recovered by this proof.

Each arm received at most two passes over ten candidates and up to an eight-minute refinement budget. The REA arm completed two passes in 369.38 seconds after collecting and initially reviewing context. Pass two hit a compile error: `with` shadowed local variable names with record fields. The failed build is archived separately; only that scoping bug was fixed.

The cold first REA query took 235.08 seconds, including import and initial analysis. That time, installation, and initial context review are excluded from the refinement budget. For the control arm, only 118.67 seconds from first source artifact to completion were timed accurately; prior analysis time was not timed. These intervals **must not be divided to compute a speedup factor**.

The control arm was executed by an independent agent following the parallel bundled REA skill workflow. The main arm did not read its ideas or sources until fixing all of its own candidates, though it received aggregate counts earlier. Contexts of the main and child agents differed; there were no repeats or randomizations, and tokens were not measured. This is an exploratory trial, not a causal A/B benchmark.

## What REA Actually Provided

- 34 live MCP calls; two errors correspond to the missing function `006489A8` when requesting a dossier and trace.
- Dossiers for 9/10 targets. In the fresh database `006489A8` does not belong to any recognized function; the limited Windows provider was not patched to force a result.
- Reads of all ten ranges: SHA256 of each matched the frozen reference.
- Four available interprocedural graphs, all budget-capped including depth 1; 97 unknown-records stored in total. These are static Ghidra graphs, not execution traces.
- Context for one caller and three additionally inspected callees.
- Export of 41 canonical evidence records and clean session shutdown.

An audit revealed an REA export limitation: four internal root-dossier IDs referenced inside graphs are absent from the exported records. Standard dossiers for those same four addresses were requested and saved separately, but under different IDs; missing records were not synthesized or substituted. Hence the export is not fully referentially closed (`evidence-audit.json`). Independent machine-body acceptance does not depend on those links.

Inspection of `0082AD50` was practically useful: the direct dossier for `004A2504` showed three register arguments and `RET`, while `004A368C` consumed a stack integer and used `RET 4`. A number erroneously attributed to the first call in an earlier hypothesis belonged to the next call. The graph left some bindings unknown. A new hypothesis with nested vector results achieved the exact 444-byte length, but registers/operations did not match completely; the function was not credited.

## Meaning of the Three Accepted Results

| Address | Bytes | Source arm | What remains unknown |
|---|---:|---|---|
| `00568820` | 185 | REA arm | Splitting a temporary pointer in `else` allowed register allocation to match. This does not prove REA necessity or original source text. |
| `006489A8` | 451 | Both arms | Record copy from fixed offset 4. REA gave no dossier for this function; its variant here relied on prior compiler feedback and raw byte reads. |
| `004E11A4` | 171 | Control | Candidate takes two extra register parameters unused by the body's behavior. Matching does not establish the original prototype. |

In particular, no succeeding candidate proves recovery of original names, types, classes, dependency semantics, or exact API. Integration requires separate proofs of prototypes and call context.

Remaining limitations: hidden parent stack frame for nested `0085F558`/`006A96BC`, loop and addressing forms in `004E30B4`/`004D8730`, and register allocation in `007468C4`/`005E1CE0`/`0082AD50`. The current standalone harness does not model source nesting; verification rules were not relaxed for these cases.

## Verification and Artifacts

Independent rebuild of the union yielded **3/3**. Three negative controls—altered constant, field offset, and wrong call address binding—yielded **0/3**. Hashes of the reference binary, manifest, index, and both verifier modules are saved and re-checked.

- `summary.json`, `protocol.json`, `treatment-budget.json`, `control-summary.json`: results and measurement constraints.
- `accepted.json`, `accepted-submissions.json`, `accepted-pascal/`: three candidates, source SHA256s, and full re-verification proofs.
- `*-submissions.json`, `*-report.json`, `*-compiler.json`: all attempts including the compile error, baseline, and negative controls.
- `rea-requests.json`, `mcp-commands.json`, `mcp-schemas.json`: actual requests, timings, errors, and schemas used.
- `evidence-bundle.json.gz`: complete, unabridged REA export. Unpacked size: 21,395,280 bytes; SHA256 recorded in `summary.json`.
- `evidence-audit.json`, `artifact-hashes.json`: referential-integrity limitations and archive file checksums.
- `evidence/`: readable condensed views with `canonical_evidence_id` and C pseudocode. They explicitly do not claim to be canonical records; full SSA/nodes/edges are in the bundle.
- `runtime.json`, `rea-package.json`, `rea-package-lock.json`: pinned runtime and npm dependency tree.

DLLs, EXEs, `node_modules`, and the temporary Ghidra database are excluded from the archive.

## Reproduction

From the repository root, with the pinned compiler available:

```powershell
New-Item -ItemType Directory -Force decomp/.local/rea-pilot-20261012
Copy-Item decomp/experiments/rea-pilot-20261012/selection.json decomp/.local/rea-pilot-20261012/selection.json
python decomp/toolchain/c3/rea_pilot.py evaluate-batch --submissions decomp/experiments/rea-pilot-20261012/accepted-submissions.json --round review-positive
python decomp/toolchain/c3/rea_pilot.py evaluate-batch --submissions decomp/experiments/rea-pilot-20261012/negative-byte-submissions.json --round review-negative-bytes
python decomp/toolchain/c3/rea_pilot.py evaluate-batch --submissions decomp/experiments/rea-pilot-20261012/negative-binding-submissions.json --round review-negative-binding
```

Each new run requires a fresh `--round` name so previous results are not overwritten. The tool verifies all frozen pins before compilation.

To replay MCP requests: install dependencies from the saved lockfile into `decomp/.local/rea-pilot-20261012/tool`, then run the client with a new empty session directory. It uses the Ghidra/Java paths from `rea_mcp_client.py`; adjust them for another machine. During replay, the exported bundle path is automatically rewritten to the new session directory.

```powershell
New-Item -ItemType Directory -Force decomp/.local/rea-pilot-20261012/tool
Copy-Item decomp/experiments/rea-pilot-20261012/rea-package.json decomp/.local/rea-pilot-20261012/tool/package.json
Copy-Item decomp/experiments/rea-pilot-20261012/rea-package-lock.json decomp/.local/rea-pilot-20261012/tool/package-lock.json
npm ci --prefix decomp/.local/rea-pilot-20261012/tool --ignore-scripts --no-audit --no-fund
python decomp/toolchain/c3/rea_mcp_client.py --session-directory decomp/.local/rea-review-session --replay decomp/experiments/rea-pilot-20261012/mcp-commands.json
```

A fresh import may differ in timings and evidence IDs. Acceptance of Pascal candidates does not depend on REA/Ghidra and is reproduced by the first three commands.

Practical conclusion: REA is worth keeping as a supplementary analysis and evidence-packaging tool. This trial does not justify replacing existing `ghidra-rpc` or promising a sharp jump in exact Delphi recovery. The next substantive step is modeling types, prototypes, and nested procedures, verifying each assumption separately.
