# Mass Map of Recovery Obstacles

Reproducible scan of all 22,368 entries of the existing index without altering
the game, Pascal layers, baseline, or manual function naming:

```powershell
python decomp/decomp.py census --project recovered --output .local/new-census.json
```

`report.json` holds the summary; `report.jsonl` holds one record per address
with instruction features, direct dependencies, and static CFG validation results.
Reference/index/manifest/string-file SHAs are recorded in the summary.
Re-running does not overwrite an existing report.

Snapshot from this iteration:

- 796 known Pascal bodies and 94 stock-DCU bodies;
- 21,478 remaining index entries;
- most common combination: conditionals + direct calls + stack — 3,750 bodies,
  245,526 declared bytes;
- direct calls occur in 17,479 remaining bodies;
- relocated image-data in 7,774, x87 in 2,464;
- 2,762 bodies (113,313 declared bytes) have a closed verifiable CFG with no
  unresolved direct callee dependencies; these are **not ready sources**;
- 75 recursive SCCs in the indexed direct-call graph;
- `$00705944` has 4,159 indexed direct callers: recovering shared dependencies
  matters far more than cosmetic naming.

Features overlap: a single body can contain calls, x87, stack, and data references.
Declared bytes can double-count due to shared tails and must not be summed as disjoint
PE coverage or turned into a completion percentage. A closed CFG does not recover
prototypes, object fields, or semantics. Indirect calls and unknown tails are never
fabricated into guessed graph edges.

The next bulk backend should be guided by this data: ordinary CFGs with stack/calls
plus independent bindings for data and shared runtime dependencies. `graph-link`
already lifts some placement limits for edited sources, but does not synthesize missing
source code for 3,750 functions automatically.
