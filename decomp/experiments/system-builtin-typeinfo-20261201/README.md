# System built-in TypeInfo from a witness compile of the accepted System.pas (rule candidate)

Needs an owner decision (a witness DPR, like the class-metadata witness families' declaration DPRs, but over the
accepted System unit instead of new declarations).

The game image starts its CODE section with the TypeInfo records that the System unit carries for the compiler's
built-in types: Boolean, WideChar, Char, Shortint, Smallint, Integer, Byte, Word, Cardinal, Int64, Single, Double,
String, WideString, Variant, OleVariant (0x401000..0x401154), and the interfaces IInterface and IDispatch
(0x4011C8..0x401227). No accepted source declares them (`Integer =` appears in no Pascal text), no installed body
reads them through a link-proof patch, and the installed System source layer (pascal-system-source, profile
d7-system-unit-source-v1) compiles System.pas but links none of them, because its probe DPR takes no TypeInfo.

[witness.py](witness.py) compiles the installed layer's pinned System.pas, SysInit.pas and getmem.inc with the same
compiler and the same two commands as decomp/toolchain/c3/d7_system_compile.py, with
[witness/SystemTypeInfoWitness.dpr](witness/SystemTypeInfoWitness.dpr) as the program: it only takes `TypeInfo(...)`
of each listed type, so nothing of it reaches the records. The witness image then holds the same block as the game,
byte for byte at the same addresses for 0x401000..0x401154, and the two interface records elsewhere.

* **Pairing:** by kind and name, unique in the native CODE section and in the witness image, for the names that the
  witness DPR lists.
* **Models:** compiled-typeinfo-tails-20261130's layouts and encoding, plus two layouts that it does not parse: the
  head-only String/WideString/Variant/OleVariant records and Boolean (the compiler writes no unit name after its
  value names). A type reference (Boolean's base type, IDispatch's parent) is the native cell of the record of that
  name. The code fill between two paired neighbours is the compiled fill when the gap is the same in both images.
* **Emitter:** the accepted editor-type-declarations producer (chunk prefix `system_builtin_typeinfo_31/`).

| Part | Bytes |
| --- | ---: |
| 16 built-in type records (0x401000..0x401154), with 22 B of fill between them | 340 |
| IInterface, IDispatch (self, kind, name, parent, flags, GUID, unit, counts) | 95 |
| **total** | **435** |

All 435 B are FRAG class T bytes. TInterfacedObject's interface data after them (thunks, IMT, IntfTable at
0x401228..0x401270) is class data and is left to the class-metadata families.

Files: witness.py, witness/SystemTypeInfoWitness.dpr, discover.py, verify.py, physical.py, routes.py,
selection.json, placements.json, pairings.json, system-layer.json (the System layer settings the witness compiles),
recovery-targets.json, excluded-reservations.json, inputs-sha256.json. Full EXE, source-edit and runtime stages are
pending.
