# Alignment between declared items (batch 23)
11 gaps contribute 22 bytes beside the TypeInfo, class-metadata and DATA records installed after batch 22 (wave 10,
2026-12-02: library-DCU and System built-in TypeInfo, class-metadata witness 4, initialized globals 4). The rule,
producer, generator, replay, verify and storage adapter are those of
[batch 22](../linker-alignment-fill-22-20261201/README.md) (batch 21's), unchanged except for the module name and the
manifest tag `alignment_fill23_proof` (declared neighbours: zero before a string, the Delphi code fill otherwise;
a following manifest item must have the declared kind; other following items are checked against the physical
inventory by verify.py). Gaps whose native bytes differ from the rule stay native (579 B).

| prev | next | fill | gaps | bytes |
| --- | --- | --- | ---: | ---: |
| string | installed procedure | code | 2 | 4 |
| string | declared struct | code | 9 | 18 |
| **total** | | | **11** | **22** |
