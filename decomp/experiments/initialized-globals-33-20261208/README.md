# Initialized DATA globals, batch 33 (batch 32 code + native-bindings companions + empty AnsiString)

Code: [initialized-globals-32-20261208](../initialized-globals-32-20261208/README.md) (batch 31 code) unchanged except
names (unit `InitializedGlobals33`, chunk prefix `initialized_globals_33_34/globals_`, witness
`InitializedGlobals33Witness`) and three additions. Wave 14 POOL17, DATA14W scope takeover (coordinator 2026-12-08).
The additions are extensions of the approved `companion` type source, decided by POOL17 and logged in
`.local/wave13/POOL17/status.md`:

1. **native-bindings companions** (`discover.companions`): an accepted, installed layer whose build binds its own
   unit variables by name in `native-bindings.json` (`{"Unit.Ident": VA}`) supplies companion declarations like a
   template layer's `targets.json`. Every condition must hold: the experiment's proof is in the accepted ledger, and
   its layer is installed under the same module name; the exact `"Unit.Ident": VA` pair is recorded in that accepted
   proof.json; `Unit` is a `.pas` source of the layer; `Ident` is declared exactly once in the unit's interface; the VA
   lies in DATA/BSS. verify.py pins that layer's native-bindings.json and proof.json.
2. **`AnsiString` scalar**, only for the value `''`: a companion `AnsiString` whose four native bytes are zero (nil)
   is written `G<VA>: AnsiString = '';`. dcc32 oracle (Delphi 7.1): `const S: AnsiString = ''` compiles to 4 zero
   bytes with no fill. A non-nil AnsiString points at its literal and is not expressible here.
3. **demonstration edit**: after the Integer variant, the first Cardinal scalar gets value + 1.

Why the UTF8 constants needed (1): the native readers in C3OSWSerialization.DecodeUTF8 only copy the low Word
(`mov cx, word ptr [0x8FB43C]`), so the `instruction` source says Word. But the 2-byte tails are `00 00`, not the
`8B C0` fill that dcc32 puts after a Word typed constant (oracle). The accepted reader's own unit declares the four
names `Cardinal`. The oracle also shows that dcc32 compiles an Integer/Cardinal assigned to a Word element as
`mov dx, word ptr [X]`, so the narrow read is the Cardinal's truncation. The `companion` source settles the type,
as it already does when the instruction type does not fit the extent.

Selection (inventory C:/Temp/integ15/inv-pack-7, worktree of main 73cfad2cb + the ScriptGlobalCells revision frozen
in the clone; reservations = `reservations.py` on `recovery.py status` with POOL17's claims 84ec0818 and 0ccefb93 as
own): 9 objects, 36 B.

| Object | Type (source) | Value | Declared by |
| --- | --- | --- | --- |
| G008FB27C | AnsiString (companion) | '' | GB008921F8.dep_008FB27C (template 88; cleared by the native finalization) |
| G008FB28C | AnsiString (companion) | '' | GB00892270_G6.dep_008FB28C (template 277) |
| G008FB43C | Cardinal (companion) | 65533 | C3OSWSerialization.UTF8Replacement (save-replay-15) |
| G008FB448 | Cardinal (companion) | 1023 | C3OSWSerialization.UTF8Mask |
| G008FB44C | Cardinal (companion) | 55296 | C3OSWSerialization.UTF8High |
| G008FB450 | Cardinal (companion) | 56320 | C3OSWSerialization.UTF8Low |
| G008FBF50 | Pointer (instruction) | @GC006C858C.dep_008FA520 | CustomDirectory import cell |
| G008FC028 | Pointer (instruction) | @GC0074E67C.dep_008FA528 | PatternPath import cell |
| G008FC5D4 | Pointer (instruction) | @GC0074E67C.dep_008FA524 | PatternPath import cell |

The three pointer cells became selectable with DATA14W's CustomDirectoryCell / PatternPathCells source revisions
(pack 7). Demonstration edit: G008FB43C 65533 -> 65534. tests.py: 28 tests (slot rule; 9 native-bindings companion
tests including the negative cases: binding missing from the proof, another VA in the proof, unaccepted experiment,
uninstalled layer, implementation-section variable, unit outside the layer, code address; 3 AnsiString tests).

Install (`verify.py --install`, inputs-sha256.json from the proof, `verify.py`, pm check, register
`.local/wave13/POOL17/registration-ig33.py.txt`); none of its objects depends on the ScriptGlobalCells revision. Follow-up:
the HIGHLOW words of the three pointer cells (next RELOC round). Pending: source-edit/runtime stages; full-EXE
checkpoint.
