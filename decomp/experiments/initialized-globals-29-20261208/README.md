# Initialized DATA globals, batch 29 (batch 2 code, versioned copy): the FastCode StrIComp table and the cells pointing into it

Code: [initialized-globals-2-20261130](../initialized-globals-2-20261130/README.md) unchanged except names (unit
`InitializedGlobals29`, chunk prefix `initialized_globals_29_30/globals_`, witness `InitializedGlobals29Witness`;
wave 14 POOL17, COORDINATOR 2026-12-08, cells agreed with DATA14W). Batch 2's rules apply unchanged: a cell names the
entry of an accepted, installed plain interface routine (`code_entries`), a `dep_` variable of an accepted template
unit, or another object of this unit; its type comes from the accepted companion declaration or the reader
instruction. What changed since batch 2 is only the base: round 352 (StrIComp_IA32, 0x416C38) is installed now.

Selection (inventory C:/Temp/integ15/inv-pack-4, base d76cbab92): 21 objects, 84 B.

| Cells | Bytes | Value |
| --- | ---: | --- |
| 0x8F2DD4..0x8F2DFC (`_Unit29` FastCode dispatch slots, companion `GCFastCodeDispatchInit.dep_008F2DD4..DF8`) | 40 | `@GB00416C38_FC.StrIComp_IA32` (x10) |
| 0x8FBB34, 0x8FBBCC, 0x8FBD78, 0x8FBF0C, 0x8FBF4C, 0x8FC24C, 0x8FC9C4, 0x8FCCE0, 0x8FCDE8, 0x8FCE20 | 40 | `@G008F2Dxx` (the slots above) |
| 0x8FBCF0 | 4 | `@GC008F1A08.dep_0090513C` |

excluded-reservations.json: the active claims of other actors (`reservations.py` on `recovery.py status`, own claim
3477c624 excluded) plus five intervals DATA14W keeps for initialized-globals-revision-1 (0x8FA71D..0x8FA728,
0x8FBF50, 0x8FC028, 0x8FC5D4, 0x8FCCEC; agreed 2026-12-08), which `reservations.py` alone does not list while those
cells are unclaimed. Install: `verify.py --install` under claim 3477c624, write inputs-sha256.json from the proof (as
batch 2), `verify.py`, pm check, register `.local/wave13/POOL17/registration-ig29.py.txt`. Follow-up: the 21 HIGHLOW
words (next RELOC round). Demonstration edit (verify.py `edit_unit`, versioned change): batch 2 edits the first nonzero Integer, which this
all-pointer batch lacks; here the first Pointer cell naming another object of this unit (G008FBB34 = @G008F2DDC)
is redirected to the next object (@G008F2DE0), and the mixed-build challenge still requires that exactly that cell's
bytes change. Pending: source-edit/runtime stages; full-EXE checkpoint.
