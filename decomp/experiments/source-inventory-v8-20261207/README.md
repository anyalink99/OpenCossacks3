# Guarded physical inventory v8: byte-identical memoised manifest encoder (PERF15)

`inventory.py` executes inventory v7 (SHA-256 pinned, unchanged) after one rebinding: `tools/project_manifest.py`'s
`encode` (json.dumps with indent=2, sort_keys, ensure_ascii: CPython 3.10 uses the pure-Python encoder for indent)
is replaced by `fast_encode.encode`, which returns the same bytes for every value and reuses, within the process, the
text of unchanged subtrees (layers) between record v3's pre-revision views. The rule (`fast_encode.py` docstring): a
container's indented text is composed from its children's level-0 texts, a child's text at level L is its level-0
text with every newline followed by 2L spaces; children are memoised by the SHA-256 of their canonical compact
encoding (C encoder). No file cache: nothing is read from an earlier process.

Outputs: every v7 output file is written by v7 itself and is byte-identical (summary.json, physical-ranges.csv,
owners.json and the v3..v7 reports); `DIR/source-inventory-v8.json` pins v8's inputs and gives encoder statistics.

Proof (2026-12-07, HEAVY slot, separate clone):

| main commit | v7 wall | v8 wall | outputs (9 files) |
| --- | ---: | ---: | --- |
| 962be831c | 802 s (loaded machine) | 734 s | all byte-identical |
| 1775a20ba | 450 s | 385 s | all byte-identical |

Tests: `test_inventory.py` (12: 3,000 random JSON values on the composed path and at the default threshold incl.
newlines in strings, non-ASCII, big ints, -0.0, empty containers, tuples; non-str keys fall back; NaN and mixed key
types refused as json.dumps refuses them; memo shared across object identities; a changed value is re-encoded
(negative: no stale memo hit); v7 pin; the binding; a changed v7 refused). `--real` also compares both encoders on the
materialized project.json and every layer file of the bundle.

```
python decomp/experiments/source-inventory-v8-20261207/test_inventory.py
python decomp/experiments/source-inventory-v8-20261207/inventory.py --output DIR
```
