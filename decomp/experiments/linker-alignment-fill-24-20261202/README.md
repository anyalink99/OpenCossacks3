# Alignment between declared items (batch 24)
11 gaps contribute 20 bytes beside the bodies and records installed after batch 23 (wave 10, 2026-12-02: rounds
339-347, compiled pool pointer tables, compiled TypeInfo tails 3-8, class-metadata witnesses 6/7, initialized globals
5/6). The rule, producer, generator, replay, verify and storage adapter are those of
[batch 23](../linker-alignment-fill-23-20261202/README.md) (batch 21's), unchanged except for the module name and the
manifest tag `alignment_fill24_proof` (declared neighbours: zero before a string, the Delphi code fill otherwise;
a following manifest item must have the declared kind; other following items are checked against the physical
inventory by verify.py). Gaps whose native bytes differ from the rule stay native (617 B).

| prev | next | fill | gaps | bytes |
| --- | --- | --- | ---: | ---: |
| installed procedure | installed procedure | code | 6 | 12 |
| installed procedure | string | zero | 1 | 1 |
| string | declared struct | code | 4 | 7 |
| **total** | | | **11** | **20** |
