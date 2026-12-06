# Code fill before a unit's typed-constant literal block, batch 2 (typed-constant-literal-fill-2-20261206)

Versioned copy of [typed-constant-literal-fill-20261204](../typed-constant-literal-fill-20261204/README.md) (wave 14
DATA14W; rule, witness, discover, verify, tests and adapter unchanged except for the chunk prefix
`typed_constant_literal_fill_2_31/`). [kinds.py](kinds.py) lists the producers accepted since batch 1, as the
typed-N fill batches do (producer-list extension, owner decision Q-EXECB-1 / Q-EXECD-2):
* preceding (`struct`): linker-alignment-fill-typed-13-20261206's typed producers and every class-metadata-witness
  batch (VMT/class structures written outside /asm/);
* following: the same typed-constant AnsiString literal objects when another accepted producer owns them, opening the
  object at its refcount field: scalar typed constants of typed-constant-string-objects-1 (Q-DATA14-4) and the
  typed-constant literals of compiled-literal-pools-7/-9 (DATA7 Q2). `kinds.literal_at` still requires a native
  AnsiString object at the gap end. [tests.py](tests.py): 15 tests (two new for these producer lists).

Base: main 2ff67dc33 (guarded inventory v7 5,615,687). `discover.py INV`: `{"gaps": 5, "bytes": 12,
"native_mismatch": 0}`: 0x40BAA2 2 (SysUtils `.84` -> HexDisplayPrefix '$'), 0x4BF973 1 (EOSWShader class name ->
Table_008F4D04), 0x4C93C1 3 (EOpenGLError class name -> Table_008F4DC8), 0x875001 3 (TOSWSphere.TopCap PropInfo ->
TangentAttribName), 0x8D3491 3 (TFormHelloScreen TypeInfo -> HelloScreenFileName).
Full-EXE checkpoint, source-edit and runtime stages are pending (a fill carries no behaviour).

## Batch 1 (unchanged text)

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
through the SHA-pinned editor-type-declarations emitter (chunk prefix `typed_constant_literal_fill_2_31/`), as
literal-pool-zero-fill does, so the shared installer is unchanged. [kinds.py](kinds.py) declares the neighbours:
following = the refcount field of a typed-constant literal opening a native AnsiString object; preceding = type
information of the typed producers (the list of linker-alignment-fill-typed-7), a PropInfo record
(editor-published-schema, detached-class-property-schema) or an /asm/ class structure; literals, code and unowned
items are refused. `verify.py --inventory` checks both neighbours against a physical inventory. [tests.py](tests.py):
13 tests (kinds, rule refusals, inventory check positive and negative).

Base: main 082211925 (guarded inventory v6 5,605,743). `discover.py INV`: `{"gaps": 23, "bytes": 48,
"native_mismatch": 0}`. Three more gaps (0x4AFFE5, 0x4BF973, 0x4C93C1) wait for their unowned predecessors.
Full-EXE checkpoint, source-edit and runtime stages are pending (a fill carries no behaviour).
