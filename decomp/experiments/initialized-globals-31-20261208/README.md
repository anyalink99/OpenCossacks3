# Initialized DATA globals, batch 31 (batch 2 code + `slot` type source): OGLTextureLODBias and its pointer cell

Code: [initialized-globals-29-20261208](../initialized-globals-29-20261208/README.md) (batch 2 code, versioned) unchanged
except names (unit `InitializedGlobals31`, chunk prefix `initialized_globals_31_32/globals_`, witness
`InitializedGlobals31Witness`) and one more type source, `slot` ([slot.py](slot.py); COORDINATOR 2026-12-08, DATA14W
blocked cells, cells agreed with DATA14W). discover.decide takes it only for an object without a direct accepted
reader, companion declaration or relocated cell; verify.py re-derives it from the same inputs (no inventory).

`slot`: the type of an object T that no accepted instruction reads directly, fixed by the accepted readers of the
pointer cells that hold its address. All must hold (slot.py docstring):

* every relocated reference to T is a 4-aligned DATA cell C whose relocated value is exactly T (an unrelocated dword
  is not a reference and gives no evidence);
* every relocated reference to C is the patched operand of an accepted reader `mov r32, [C]` (pinned patch) of an
  installed, accepted plain interface routine (`discover.code_entries`);
* the first later instruction of that routine that uses r32 as a base dereferences [r32 + 0] before r32 is written
  again (another displacement would reach a second target); all dereferences have one width; no x87 operand there
  names another float type;
* the routine's accepted source uses `NativeSlot_<C>` (declared once in its unit's interface) only as
  `PField0_<T>(NativeSlot_<C>)^.Value`; every read names one type R; a write names R or stores `X: <T> absolute P`
  of `P: R` with the same size;
* SizeOf(R) = the dereference width = the object extent.

[tests.py](tests.py): 16 tests on a synthetic image with the native accessor byte patterns: acceptance; negative:
mixed-width reader, second target (+4), unrelocated cell, cell with another value, a second pointer cell without a
reader, no reader, an unaccepted code reference, a reader outside the accepted entries, a reader of another type
(PField0_Integer read), an unaliased Integer write, an untyped source use, register overwritten before the
dereference, an x87 operand of another float type, an object with cells, an extent other than SizeOf.

Selection (inventory C:/Temp/integ15/inv-pack-4, base work/pool17-ig29 = d76cbab92 + IG29 proposal): 2 objects, 8 B.

| Object | Bytes | Type source | Value | Readers |
| --- | ---: | --- | --- | --- |
| G008F4C90 | 4 | slot: Single | `0.0` | ScriptMapPlayers.GetOGLTextureLODBias (read, `PField0_Single`), SetOGLTextureLODBias (write of `Bits0: Integer absolute bias: Single`), through cell 0x8FCCE8, [eax+0] width 4 |
| G008FCCE8 | 4 | instruction: Pointer (batch 2 in-unit pointer rule, unchanged) | `@G008F4C90` | the same two `mov eax, [0x8FCCE8]` |

0x8FCCE8 is the cell that pascal-script-values reads through its `NativeSlot_008FCCE8` stand-in (sentinel value, not
the native bytes); this batch gives its native value a declaration. With 0x8F4C90 declared, batch 2's unchanged cell
rule holds for it (the coordinator's condition "if IG5's object rule then holds": IG5's object binding needs a compiled
pointer in the reader layer, which the stand-in is not; batch 2's rule is the applicable approved one).

excluded-reservations.json: `reservations.py` on `recovery.py status` (all active claims, including POOL17's IG29 and
IG30) plus the five intervals DATA14W keeps. Claim 28d8ce28 (0x8F4C90..0x8F4C94, 0x8FCCE8..0x8FCCEC). Install as batch
29: `verify.py --install`, inputs-sha256.json from the proof, `verify.py`, pm check, register
`.local/wave13/POOL17/registration-ig31.py.txt`. Demonstration edit (verify.py, batch 31 variant): G008F4C90 0.0 -> 1.0 (the first Single/Double scalar with a decimal literal); the challenge still requires that only its bytes change.
Follow-up: the HIGHLOW word of 0x8FCCE8 (next RELOC round). Pending: source-edit/runtime stages; full-EXE checkpoint.
