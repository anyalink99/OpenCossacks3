# A: observed source provenance

Status: host implementation checkpoint; native loader observation is pending.
`provenance.py` builds G0 source maps from explicitly observed source bytes and
insertions. It does not emulate mod precedence or parse include markers to infer
ownership. It preserves immutable file identity, actual origin labels, byte
snapshots/hashes, repeated insertion occurrences and empty/missing/failed reads.

`SourceMapBuilder.add_file` receives the bytes returned by the actual selected
stream, its resolved origin and declared encoding. `append` records each actual
insertion with source offsets or an explicit synthetic/anchor reason. Nested
insertions/resume are supported only with observed parent IDs and explicit byte
ranges; the native path researched in A0 is a flat list, not evidence of nesting.

`location` resolves merged byte spans and can retain the native token's absolute
1-based position and raw line/column in extensions. `resolve_merged_span` returns
exact, anchor or unknown. EOF/empty locations, synthetic separators and spans
crossing insertion boundaries never inherit a neighbouring filename. Unknown
locations remain observations and are not added as exact G0 location records.

`seal` verifies equality against the bytes actually passed to the compiler and
returns an owned immutable snapshot. A map ID must be unique per sealed source
snapshot; B's registry enforces identity on registration. Raw line endings, tabs,
BOM, NUL and non-ASCII bytes are preserved. The chosen G0 encoding is explicit;
unknown decoding must not be guessed merely to satisfy the schema.

## Native boundary

The actual loader/open/tokenizer adapters are not implemented. Findings and
remaining native gaps are in [A0](../../experiments/diagnostics-source/README.md).
Instrument stream selection and each append in `007089B8`, retain `Token +04`
before mutation, and compare the final `Source +90` with the input used by compile.
Do not reread the logical path for an older report. Mod callback binding and
parser-node physical source ranges still require static evidence. Inline code
without that provenance remains generated/unknown or explicitly approximate.
No DLL, EXE patch, recovered-source claim or runtime verification is supplied here.

## Verification

```powershell
python tools/diagnostics_workflow.py run A -- python decomp/diagnostics/source/verify.py -v
```

Initial guarded attempt on 2026-11-16 refused with `stale_base` before tests ran:
remote main advanced during work. Upstream `a4b1f2ae` was subsequently merged
without conflicts; the repeated guarded run passed all **10 tests**.
The cases cover forged markers, repeat/mod identities, zero-length outcomes,
boundaries, explicit nested/resume events, transformed anchors, actual-input
mismatch, atomic refusal, raw byte preservation and a synthetic A -> B -> D chain.
