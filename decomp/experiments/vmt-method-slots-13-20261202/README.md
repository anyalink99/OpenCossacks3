# Virtual method slots of installed Pascal bodies (batch 15)

VMT method pointers whose method is an accepted, installed Pascal body that was accepted after batch 14
([vmt-method-slots-12-20261201](../vmt-method-slots-12-20261201/README.md)). Rule, checks, producer and replay are
those of batch 14 (versioned copy of its [slots.py](slots.py), [physical.py](physical.py), [verify.py](verify.py));
only the module, symbol and chunk prefixes differ: chunk prefix `vmt_method_slots_31b/`, symbol prefix `C3Slot31b_`.

| Target body | Slots | Bytes |
| --- | ---: | ---: |
| `GB00534F30_CODEB.TDSManager.Compile` (round 345; owner decision A4, one-off) | 2 | 8 |
| `GB0051A78C_A2ALT.TDSUnit.AddFunction` (round 348; owner decision A4 extended to 0051A78C) | 2 | 8 |
| **total** (2 declared, 2 inherited) | **4** | **16** |

TDSManager.Compile: TDSManager's own slot 19 (declared) and TXDMScript's slot 19 (inherited from TDSManager).
TDSUnit.AddFunction: TDSUnit's own slot 12 (declared) and TDSManager's slot 12 (inherited from TDSUnit).
`python slots.py --discover INVENTORY_DIR` selects the slots ([slots.json](slots.json),
[recovery-targets.json](recovery-targets.json)); [excluded-reservations.json](excluded-reservations.json) is empty
(refresh it with the other actors' active claims at integration). [verify.py](verify.py) replays the affected
chunks. Source-edit and runtime checks are pending.

Remaining slots of the vmt_metadata census point to bodies that are not installed (OSWGui 0x86CC80 x13,
OSWVectorFileObjects 0x506734 x3, 0x553F4C and five more): they follow when those bodies are accepted.
