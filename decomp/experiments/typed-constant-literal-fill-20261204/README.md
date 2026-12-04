# Code fill before a unit's typed-constant literal block (owner decision Q-EXECD-2, 2026-12-04)

Delphi 7 emits the AnsiString literals of a unit's typed constants (`const T: array[..] of AnsiString = (...)`, owned
by [editor-typed-ansistrings-20261128](../editor-typed-ansistrings-20261128/README.md) as `Table_<cell>[k].*`) as one
block in CODE after the unit's type information and VMTs. The block start is aligned like a procedure: the gap
between the preceding record and the first literal object is the Delphi code fill `90` / `8B C0` / `8D 40 00`; inside
the block the literals are zero-padded (already owned by the zero-fill families). The accepted fill rule
(`alignment_fill_install.py`, zero before every string item) refuses these gaps as native mismatches.

[witness.py](witness.py) compiles a 16-unit fixture with the pinned DCC32 (`decomp/recovered/tools/Delphi7`): class
TypeInfo with a published property, TypeInfo without own properties, a plain VMT and an enumeration, with type names
of growing length. Result: code fill of 0, 1, 2 and 3 bytes between the record and the block in all 13 units whose
block follows the record, zero padding of 0-3 bytes between the literals of every block. The native image agrees: in
all 95 owned cases a block literal following another literal is zero-padded, and every unowned gap before a block
that follows type information / PropInfo / VMT data is code fill.

[rule.py](rule.py) (new, versioned family; no native byte read) checks each declared gap from the manifest (1-3 bytes,
four-byte aligned end, no installed routine starts at or covers it) and emits the code fill; the bytes are written
through the SHA-pinned editor-type-declarations emitter (chunk prefix `typed_constant_literal_fill_31/`), as
literal-pool-zero-fill does, so the shared installer is unchanged. [kinds.py](kinds.py) declares the neighbours:
following = the refcount field of a typed-constant literal opening a native AnsiString object; preceding = type
information of the typed producers (the list of linker-alignment-fill-typed-7), a PropInfo record
(editor-published-schema, detached-class-property-schema) or an /asm/ class structure; literals, code and unowned
items are refused. `verify.py --inventory` checks both neighbours against a physical inventory. [tests.py](tests.py):
13 tests (kinds, rule refusals, inventory check positive and negative).

Base: main 082211925 (guarded inventory v6 5,605,743). `discover.py INV`: `{"gaps": 23, "bytes": 48,
"native_mismatch": 0}`. Three more gaps (0x4AFFE5, 0x4BF973, 0x4C93C1) wait for their unowned predecessors.
Full-EXE checkpoint, source-edit and runtime stages are pending (a fill carries no behaviour).
