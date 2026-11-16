# Manifest storage migration — 16 November 2026

The recovered manifest had grown to 104,154,864 bytes. Its 282 Pascal settings
objects each carried the same library inventory. Whitespace-only compaction
would still leave roughly 60 MB in one Git blob.

The versioned `project-manifest.json` index references 285 JSON parts: a base,
282 Pascal settings objects, one library inventory and one compiler-support
inventory. Every reference has a SHA256; the index also pins a digest of the
entire expanded JSON value. The largest part is 6,584,386 bytes; total tracked
manifest storage is 59,604,079 bytes. A 10 MiB limit fails before writing an
oversized part. Layers retain full proof objects and their original order.

`tools/project_manifest.py materialize` generates the ignored legacy
`decomp/recovered/project.json`. Immutable historical compilers/checkers keep
reading the same structure. Setup and the main recovery/build entry points
materialize it automatically. Locally edited generated files are preserved:
run `pack` explicitly to export a recovery script's changes, then `check` and
review the Git diff. A receipt under the ignored project `.local` directory
allows refreshing an unedited generated file after an upstream change.

Git readers resolve parts from the requested commit, never the working tree.
The manifest121 route adapts fast119's Git manifest read and permits exactly
the listed storage/entry-point migration paths. It reuses the original metadata
comparison, interval checks, proof-input inventory, historical file protection,
new-proof execution, ledger check, canonical baseline95 build and whole-image
hash/size comparison. The generated manifest is checked against the bundle
before and after execution. Frozen validators and source proofs are unchanged.

```powershell
python tools/project_manifest.py pack
python tools/project_manifest.py check
python tools/test_project_manifest.py
python decomp/experiments/validation-manifest-121/test_runner.py
python tools/recovery_fast_validate.py --claim WINDOW_UUID --cache SHORT_OWNED_CACHE --workers 4
```

This is storage/tooling maintenance with zero source credit. The migration
checks lossless reconstruction and full byte-exact building; it does not claim
source-edit or game/runtime validation. Published Git history is retained.
Fresh execution receipts remain under the local checkpoint directory.

## JPEG side outputs encountered during verification

The first full build produced the exact 5,768,048-byte baseline SHA256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`,
but cache54 rejected its final input inventory. Its conservative include scanner
rejects JPEG's inactive Linux `jdapimin.o` reference; the fresh-compilation
fallback also cannot classify `JConsts.dcu`, `jpeg.dcu` and
`ScriptProbe98aa.drc` emitted beside sources in `pascal-fast-script-98aa`.

The local `baseline.py` adapter invokes unchanged baseline95 and removes only
these three newly created auxiliary files after that layer's fresh compile.
It requires pinned corresponding sources, absence of preexisting outputs,
unchanged input hashes, no unexpected new files and exact inventory restoration.
Existing files, changed inputs and unexpected outputs cause refusal. The full
cache54 before/after inventory comparison remains mandatory; this layer remains
uncacheable and always compiles fresh. Other layers use the original cache path.
The original compiler/proof implementations and frozen cache code are unchanged.
