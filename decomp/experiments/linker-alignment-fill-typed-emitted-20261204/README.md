# Typed alignment fill through the emitted route (owner question Q-EXECD-3 = Q-EXECA-2)

The typed alignment-fill rule ([linker-alignment-fill-typed-7](../linker-alignment-fill-typed-7-20261204/README.md)
and its predecessors: Delphi code fill `90` / `8B C0` / `8D 40 00` before a type-information record that opens with
its PPTypeInfo self cell, DCC32 witness [witness.py](witness.py)) is written by the shared
`alignment_fill_install.py`, which only works in chunk rows with a `source_strings` route. The chunks rewritten by the
type emitters (compiled_typeinfo_tails_*, class_metadata_witness_*, ...) have none, so 20 such gaps stayed native,
e.g. XWorld 0x7D6F9F..0x7D7072, XTopology/XTopZone 0x7D9D51..0x7D9F3F, XViewFrustum 0x82885B..0x8288E6, XTerrainSet
0x82D4EB. As [linker-alignment-fill-emitted-20261201](../linker-alignment-fill-emitted-20261201/) does for the
code->code rule, this family writes the typed rule through the SHA-pinned editor-type-declarations emitter (chunk
prefix `alignment_fill_typed_emitted_31/`). No new byte rule and no shared tool change.

* [discover.py](discover.py) `INVENTORY_DIR [--check]`: unowned 1-3 byte CODE gap ending on a four-byte boundary, in
  one opaque read of a chunk row without `source_strings`, outside the alignment-fill installer's items, the
  following range opens a type-information record of a typed producer (`typed.record_start`, the typed-7 list), the
  preceding range has a declared kind (`typed.kind`: code / string / struct). Native bytes are only compared to
  report mismatches.
* [rule.py](rule.py) (no native byte read) re-derives each gap from the manifest (shape, declared neighbours, no
  installed routine starts at or covers it) and emits the code fill.
* [verify.py](verify.py): typed witness + procedure-padding witness of installed-pascal-alignment-20261124, then the
  accepted emitter verifier (poisoned opaque bytes, NASM reassembly of every affected chunk, `--install`);
  `--inventory DIR` checks the declared neighbours against a physical inventory.
* [tests.py](tests.py): 10 tests (rule shapes and refusals, emitted rows, inventory check positive and negative).

Base: main 082211925 (guarded inventory v6 5,605,743). `discover.py INV`: `{"gaps": 20, "bytes": 35,
"native_mismatch": 0}`; disjoint from typed-7 (chunks with `source_strings`), LPZF-6 (following item is code) and
typed-constant-literal-fill (following item is a literal refcount). Install after those three batches.
Full-EXE checkpoint, source-edit and runtime stages are pending (a fill carries no behaviour).
