# Virtual method slots of installed Pascal bodies (batch 17)

VMT method pointers whose method is an accepted, installed Pascal body that was accepted after batch 16
([vmt-method-slots-14-20261204](../vmt-method-slots-14-20261204/README.md)). Rule, checks, producer and replay are
those of batch 16 (versioned copy of its [slots.py](slots.py), [physical.py](physical.py), [verify.py](verify.py));
only the module, symbol and chunk prefixes differ: chunk prefix `vmt_method_slots_31d/`, symbol prefix `C3Slot31d_`.
No rule or check changed.

| Target body | Slots | Bytes |
| --- | ---: | ---: |
| `GB00553F4C_B1.TOSWOSMVectorFile.SaveToStream` 0x553F4C | 1 | 4 |
| **total** (1 declared, 0 inherited) | **1** | **4** |

SaveToStream: slot 10 (+$28) of the OSWFileOSM TOSWOSMVectorFile (VMT 0x5539EC), cell 0x553A14. Batch 16's README
listed it as the last open slot of the vmt_metadata census (body not installed then); the body is installed now.

`python slots.py --discover INVENTORY_DIR` selects the slots ([slots.json](slots.json),
[recovery-targets.json](recovery-targets.json)); discovery (wave 14 MISC1) read the guarded inventory v10 of pack 8
(C:/Temp/integ15/inv-pack-8, main acd602a20, 5,619,012). [excluded-reservations.json](excluded-reservations.json)
holds the VA ranges of the active claims at discovery (refresh at integration). [verify.py](verify.py) replays the
affected chunks. Source-edit and runtime checks are pending.
