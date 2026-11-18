# Recovery iteration timings, 18 November 2026

On this checkout a normal guarded invocation of the 15-method action-family
acceptance verifier fell from a median of 14.44 s to 8.69 s. The command
contacts the live coordination remote and freshly compiles and checks Pascal.
The 40% reduction applies to this invocation on this host and connection.

| Matched workload, three trials per version | Previous median | Current median |
| --- | ---: | ---: |
| Guarded run through fresh 15-body acceptance | 14.44 s | 8.69 s |
| Materialize an already current 109,279,053-byte manifest | 4.91 s | 2.36 s |
| Retrieve six exact-address evidence packets as JSON | 7.68 s | 1.61 s |
| Manifest, six evidence packets and fresh 15-body acceptance within one guarded session | 16.93 s | 7.83 s |

The first and last rows are separate experiments. The last row excludes the outer
coordination guard. Both use the same previously accepted family. They measure
repeated machine work. Discovery of new source, human investigation, installation
and the aggregate checkpoint are outside the timings. No new source bytes were
claimed. All twelve verifier invocations required 90 input pins and exact frozen
proof equality for all 15 methods.

## Changes in the working path

The normal guard fetches main and the coordination branch in one atomic Git
fetch. A failed fetch triggers an explicit check for a missing coordination
branch. Only confirmed remote absence enables bootstrap from main alone.
Ownership, overlap checks and publication still use the existing protocol.

Manifest materialization verifies every referenced part and the canonical digest
of its expanded contents. An existing equivalent project.json is checked against
that same digest. Its raw bytes are preserved, including alternative formatting.
Pretty-printing the full expanded tree is needed only for creation or refresh.
The independent manifest checkpoint check still runs its original comparison.

For an exact-address shortlist, use the following command from the repository root.

```powershell
python decomp/experiments/recovery-throughput-20261118/catalog_batch.py 0x42ee54 0x42ee60 0x42eea0
```

The command reuses the existing catalog's evidence producer and summary formatter
inside one process. Each address has its own query report and gaps. Optional
attempt reports, journals and archives apply to the whole selection. Remote refs
are the last-fetched observations. The paired comparison matched every JSON field
except the observation timestamp, including inputs, gaps and claim records.

## Canonical cache investigation

Across the dispatch and family checkpoints there were 279 and 280 compilation
misses and 83 assembly misses in each. All 279 earlier compiler configurations
and all 83 assembler input sets matched a later entry. For every matched pair
the only changed context field was `reference_inputs.native_index_v2.json`.
The aggregate cache context includes the full inventory of `decomp/reference`.
The index is regenerated after accepting ownership changes. The extra compiler
entry in the later build had no matching earlier compiler input set.

[cache_diff.py](cache_diff.py) selects entries by the retained build window,
checks their count against its baseline receipt, recomputes their keys and uses
the original store reader to authenticate each receipt and every artifact.
Timestamps select the candidate cohort. Authentication verifies its contents.
This comparison describes the retained windows and does not establish that
discarding the field is safe. A narrower artifact key would require a verified
dependency boundary for compilation/assembly and the current ownership, catalog
and full-image checks on the assembled tree.

The local aggregate checkpoint passed on `ca6fdd01` with 19 tooling suites,
two fresh proofs, a valid ledger and a byte-exact 5,768,048-byte image. Its
canonical build took 245.67 s. Comparing the family checkpoint to this one
identified a second trigger. For 278 matched compiler inputs and all 83
assembler input sets the sole changed context field was the environment digest.
Two further compiler misses had different compiler input sets. The digest
alone does not identify which variable changed. Across the earlier 279 matched
compiler pairs all executable PE sections had identical names, RVAs and raw
contents, while every complete image and every MAP differed. Sample MAP
differences include temporary compiler junction paths. This limits what can
be inferred about reproducibility from matching code sections alone.

## Reproduce

Use the configured recovery interpreter and an active resource claim. Run
[benchmark.py](benchmark.py) under `tools/recovery.py run --claim UUID -- python`
with `--output .local/NEW-EVIDENCE.json`. Run [bench_guard.py](bench_guard.py)
under the same guard with `--claim UUID --output .local/NEW-GUARD.json`.
Both use the baseline code at `91e37f2d` and alternate
old/new, new/old, old/new in a single checkout. The first uses a temporary copy
of the tracked manifest bundle and existing generated file. The second runs the
normal command with real remote checks. The proof and catalog inputs must stay
stable across trials. Results include subprocess startup and output decoding.

[Evidence and manifest trials](evidence-timings.json) · [Guarded trials](guard-timings.json)
