# Alignment between declared items (batch 21)
383 gaps contribute 800 bytes beside the bodies and data installed after batch 20 (rounds 295-329, the 2026-11-30 evening data families: relocations, compiled literals and strings, anonymous dynamic-array TypeInfo, typed descriptions). The rule and producer are those of batches 2-5 (declared neighbours: zero before a string, the Delphi code fill otherwise), the checks those of batches 6 and 20: a following item that is a manifest item (installed procedure or string field) must have the declared kind; a following item outside the manifest is a declared `struct` (code fill) or `string` (zero) and verify.py checks it against the physical inventory. Gaps whose native bytes differ from the rule stay native (841 B, mostly zero tails after literal pools). Run replay.py on this layer's materialized manifest; run verify.py INVENTORY_DIR on the final physical inventory.

| next item | prev | fill | gaps | bytes |
| --- | --- | --- | ---: | ---: |
| installed procedure (manifest) | code | code | 89 | 198 |
| installed procedure (manifest) | string | code | 12 | 25 |
| declared struct (class/VMT/TypeInfo of an assembly producer) | string / code | code | 111 | 214 |
| declared string (literal, string field, constant) | string | zero | 107 | 232 |
| declared string | code | zero | 64 | 131 |
| **total** | | | **383** | **800** |
