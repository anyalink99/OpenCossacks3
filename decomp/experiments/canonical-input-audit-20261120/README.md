# Canonical input audit and archive comparisons

The timing pairs use one archived project snapshot, two complete inventory
passes over 503 compiler settings each and the separate backend manifest lookup
between them. Each variant ran three times in its own process. All four variants
produced the same inventory signature and the same 498 cache-eligible settings
and five refusals per pass. See [measurements and input counts](audit.json).

| Variant | Median seconds | Median peak working set, MiB | Additional Pascal text reads | Manifest parses |
| --- | ---: | ---: | ---: | ---: |
| Before changes | 37.05 | 825.11 | 16,518 | 3 |
| Single source read | 22.17 | 824.22 | 0 | 3 |
| Manifest reuse | 35.80 | 618.89 | 16,518 | 1 |
| Both | 21.69 | 618.94 | 0 | 1 |

The builder hashes the exact source bytes used to scan directives. It reads the
manifest each time and reuses the decoded object only within one build when its
SHA256 matches. The installer reads its own manifest. Tests cover edits at the
same length and timestamp, removed includes, wildcard resources, generated
outputs, layer order and verifier changes. The timing excludes compilation,
installation and the full checkpoint.

The saved compiler recipes and DLL/MAP hashes for `pascal-stock-rtl` and
`pascal-camera-presets` were checked before comparison. All 118 body observations
matched, including 239 external call references and five readable data
references. MAP contribution and public boundaries covered 34 `System.@` bodies.
In-memory control mutations changed a callee in each archive and a data target
in the camera archive. Their consumer body hashes stayed fixed while comparison
caught the external changes. These results cover direct observations in the
selected artifacts. They establish neither transitive behavior nor proof reuse
across builds. See [archive observations and controls](dependencies.json).

The [BSim holdout](bsim.json) uses two DLLs distinct from both images in the
earlier pilot. Both scorers were blinded to MAP names. Cases equal after masking
address operands were excluded and ties were charged against BSim. BSim returned
the same-symbol match in the top five for 20 of 20 queries across 60 reference
vectors. The name-blind call and instruction-length baseline found 12 of 20.
Ghidra setup and matching took about 18 seconds on the first run.

Use `python tools/recovery_knowledge.py --bsim-archive SYMBOL` to browse this set
by archived MAP symbol. The output identifies both DLLs and MAPs by hash and
reports their DLL virtual addresses. A similarity match carries zero source
credit. The bank keeps these hints separate from native addresses and the
recovery ranking.
