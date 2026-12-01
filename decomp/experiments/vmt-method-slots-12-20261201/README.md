# Virtual method slots of installed Pascal bodies (batch 14, overloads)

73 VMT method pointers (292 bytes) whose method is an accepted, installed Pascal body. Rule, checks, producer and
replay are those of [vmt-method-slots-20261127](../vmt-method-slots-20261127/README.md) (versioned copy of
[vmt-method-slots-11-20261130](../vmt-method-slots-11-20261130/README.md)); chunk prefix `vmt_method_slots_31a/`,
symbol prefix `C3Slot31a_`.

One change in [slots.py](slots.py) `installed()`: a Pascal name that several ledger bodies share (an overload, for
example `Classes.TStream.Seek` at 0x427D9C and 0x427E20, which two different layers install) was dropped by the
earlier batches ("the symbol must name exactly one accepted address"). Each such body is now named by its ledger
row, `NAME@VVVVVVVV`, the entry address of that accepted body; unique names are unchanged. The slot then holds the
entry of an installed routine (owner decision 2026-12-01: code-entry pointers of installed routines are ownership
evidence). The emitter still writes `dd C3Slot31a_<name>_<hash>` with `equ` of the installed address; the verifier
still requires one name per address, the HIGHLOW record of the slot, the catalogued address and the declaring class.

| Target body | Slots | Bytes |
| --- | ---: | ---: |
| `GB00477748_OUT2.TCustomForm.SetFocusedControl` (round 317, unique name; accepted after batch 13's discovery) | 20 | 80 |
| `Classes.TList.Error@00424C54` (overload) | 15 | 60 |
| `Classes.TStream.Seek@00427E20` / `@00427D9C` (overloads) | 12 + 5 | 68 |
| `TntWideStrings.TWideStrings.AddStrings@008D6D00` / `@008D6DCC` (overloads) | 5 + 5 | 40 |
| `Classes.THandleStream.SetSize@00428140` / `@00428154` (overloads) | 3 + 3 | 24 |
| `TXCloud.DoRender`, `TXMapGenerator.Destroy`, `TXTerrainData.Destroy`, `TXAnimationCyclesList.Destroy` (round 315) | 4 | 16 |
| `GB00810B70_CL3.TXTerrain.RayCastIntersect` (round 329) | 1 | 4 |
| **total** (13 declared, 3 at standard vmtDestroy/vmtFreeInstance offsets) | **73** | **292** |

`python slots.py --discover INVENTORY_DIR` selects the slots ([slots.json](slots.json),
[recovery-targets.json](recovery-targets.json)); [excluded-reservations.json](excluded-reservations.json) is empty
(refresh it with the other actors' active claims at integration). [verify.py](verify.py) replays the affected
chunks. Source-edit and runtime checks are pending.

Remaining slots of the vmt_metadata census (80 B) point to bodies that are not installed (OSWGui 0x86CC80 x13,
OSWVectorFileObjects 0x506734 x3, 0x51A78C, 0x553F4C, 0x534F30): they follow when those bodies are accepted.
