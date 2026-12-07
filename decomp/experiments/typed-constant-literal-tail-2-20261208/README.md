# Zero tail after a typed-constant literal, version 2 (record members, typed strings before a VMT, PChar fields)

Version 2 of [typed-constant-literal-tail-20261204](../typed-constant-literal-tail-20261204/README.md) (Q-EXECD-4;
wave 14 POOL17, COORDINATOR 2026-12-08). Every check of version 1 is kept; chunk prefix
`typed_constant_literal_tail_2_33/`, own adapter, pins and tests. Version 2 adds neighbour kinds (kinds.py), each
measured with the pinned DCC32 by [witness.py](witness.py) `check2` (a second fixture of 12 units: zero tails of 0, 1,
2 and 3 bytes for each kind; version 1's fixture and check run unchanged):

| Preceding item (owner) | Following item | Source form (fixture) |
| --- | --- | --- |
| `Table_<cell>[k].terminator` (editor-typed-ansistrings) | installed procedure | v1, unchanged |
| AnsiString literal of a record-array string member (`SynEditKeyCmds.EditorCommandStrs`, synedit-command-name-storage); the owner range is exactly one native AnsiString object | installed procedure | `const Strs: array[..] of TEntry = ((Value: ..; Name: '...'), ..)` |
| literal object of a typed AnsiString constant (`<Unit>.<Name>.literal`, typed-constant-string-objects-1); one whole native object | the next class's VMT self-pointer cell (`C3_class_..._vmtSelfPtr`, source-vmt-header-fields), which holds the VMT = cell + $4C | `const HexS: string = '...'; type TS = class ... end;` |
| PChar text of a typed-constant record field (`source_operand_fields:PAnsiChar:<text>`, niotid-chunk-fields): exactly `<text>#0`, referenced by exactly one dword, in DATA | installed procedure | `procedure A; const WC: TWC = (...; name: '...'); function C` |

rule.py (no native read): version 1's checks for a gap before a procedure; a gap before a VMT has the same shape (1-3
bytes, four-byte aligned end), lies outside installed code and no installed procedure starts at its end.
verify.py --inventory checks each gap's neighbours by kind (kinds.preceding_ok, kinds.vmt_start).
[tests.py](tests.py): 29 tests (version 1's 13 adapted to the kind fields; 16 new, 10 of them refusals: wrong
evidence or symbol, partial object, gap start not the object end, PChar text differing from its symbol, no / two
references, reference outside DATA, missing NUL, VMT cell at the wrong distance or naming another VMT, unknown kind,
VMT gap where a procedure starts, VMT gap shape).

## Selection (inventory C:/Temp/integ15/inv-pack-3 of main 844eef574): 3 gaps, 8 B

| Gap | Bytes | Preceding | Following |
| --- | ---: | --- | --- |
| 0x40BAAE | 2 | SysUtils.HexDisplayPrefix literal '$' (0x40BAA4) | TThreadLocalCounter VMT self pointer 0x40BAB0 (VMT 0x40BAFC) |
| 0x47B1E1 | 3 | Forms WindowClass.lpszClassName 'TApplication'#0 (0x47B1D4; cell 0x8F3B38) | TApplication.Create 0x47B1E4 |
| 0x8A78B1 | 3 | SynEditKeyCmds.EditorCommandStrs last Name 'ecString' (0x8A78A0) | 0x8A78B4 |

Install: `python verify.py --install` (fixture compiles, ~1 min), `python verify.py`, pm check, register the block of
`.local/wave13/POOL17/registration-tclt2.py.txt` at the top of storage_adapters(); after an inventory
`python verify.py --inventory INV`. Pending: full EXE checkpoint (integrator); a fill has no behaviour of its own.
