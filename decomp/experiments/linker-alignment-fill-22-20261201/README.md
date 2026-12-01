# Alignment between declared items (batch 22)
17 gaps contribute 32 bytes beside the bodies and data installed after batch 21 (rounds 330-338 and the wave-8 data
families installed by publication route 14). The rule, producer, generator, replay, verify and storage adapter are
those of [batch 21](../linker-alignment-fill-21-20261201/README.md), unchanged except for the module name and the
manifest tag `alignment_fill22_proof` (declared neighbours: zero before a string, the Delphi code fill otherwise;
a following manifest item must have the declared kind; other following items are checked against the physical
inventory by verify.py). Gaps whose native bytes differ from the rule stay native (567 B).

| prev | next | fill | gaps | bytes |
| --- | --- | --- | ---: | ---: |
| code | installed procedure | code | 2 | 2 |
| string | installed procedure | code | 2 | 3 |
| string | declared struct | code | 13 | 27 |
| **total** | | | **17** | **32** |
