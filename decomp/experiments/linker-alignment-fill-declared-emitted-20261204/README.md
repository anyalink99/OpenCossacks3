# Declared-kind alignment fill through the emitted route (owner question Q-EXECD-5)

`alignment_fill_install.py` writes the Delphi 7 alignment fill from the kind of the following item (zero bytes
before a `string` item = other source data such as literals and pool constants, the code fill `90` / `8B C0` /
`8D 40 00` before `code` or a `struct`), with neighbours that are not manifest items declared per gap and checked
against a physical inventory, but only inside chunks with a `source_strings` route.
[linker-alignment-fill-emitted-20261201](../linker-alignment-fill-emitted-20261201/) (code -> code) and
[linker-alignment-fill-typed-emitted-20261204](../linker-alignment-fill-typed-emitted-20261204/README.md)
(-> type-information record, Q-EXECD-3) write two cases of that rule through the SHA-pinned editor-type-declarations
emitter for the chunks without that route; this family writes the remaining declared kinds the same way (chunk prefix
`alignment_fill_declared_emitted_31/`). No new byte rule and no shared tool change.

[witness.py](witness.py) compiles two fresh DCC32 fixtures with the pinned compiler: `Pool` (24 procedures whose
literal pools hold 1- and 3-byte set constants, Extended and Single constants, RET on every alignment): zero fill of
0-3 bytes between the RET and the first pool constant and of 1-3 bytes between pool constants; `Vmt` (8 units with a
dynamic-array type and a class with one method, names of growing length): code fill of 0-3 bytes between the
TypeInfo record and the VMT and between the class name and the method.

* [discover.py](discover.py) `INVENTORY_DIR [--check]`: unowned 1-3 byte CODE gap ending on a four-byte boundary in
  one opaque read of a chunk row without `source_strings`, both neighbours owned with declared kinds (`typed.kind`),
  not code -> code, the following item does not open a type-information record; native bytes only compared to report
  mismatches.
* [rule.py](rule.py) (no native byte read): shape, declared kinds, an installed procedure starts at the gap end
  exactly when the following kind is `code`, outside installed code; zero before `string`, code fill otherwise.
* [verify.py](verify.py): witness, then the accepted emitter verifier (poisoned opaque bytes, NASM reassembly of every
  affected chunk, `--install`); `--inventory DIR` checks the declared kinds against a physical inventory.
* [tests.py](tests.py): 10 tests.

Base: main 082211925 (guarded inventory v6 5,605,743). `discover.py INV`: `{"gaps": 16, "bytes": 36,
"native_mismatch": 3}` (the 3 bytes are LPZF-6's gap 0x82E945): 10 zero fills between literals of one routine's pool,
2 zero fills between a routine end and its first pool literal (0x7D73BA, 0x82CF11), 3 code fills before an /asm/ VMT
header (0x7D9D9A, 0x7D9F3F, 0x828889), 1 code fill between a class-reflection item and an installed procedure
(0x82BA03). Install after linker-alignment-fill-typed-emitted. Full-EXE checkpoint, source-edit and runtime stages
are pending (a fill carries no behaviour).
