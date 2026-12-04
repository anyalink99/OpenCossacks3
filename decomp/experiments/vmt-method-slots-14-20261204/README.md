# Virtual method slots of installed Pascal bodies (batch 16)

VMT method pointers whose method is an accepted, installed Pascal body that was accepted after batch 15
([vmt-method-slots-13-20261202](../vmt-method-slots-13-20261202/README.md)). Rule, checks, producer and replay are
those of batch 15 (versioned copy of its [slots.py](slots.py), [physical.py](physical.py), [verify.py](verify.py));
only the module, symbol and chunk prefixes differ: chunk prefix `vmt_method_slots_31c/`, symbol prefix `C3Slot31c_`.
No rule or check changed.

| Target body | Slots | Bytes |
| --- | ---: | ---: |
| `GB0086CC80_RND.TOSWImageGuiControl.InternalRender` 0x86CC80 (round 356, wave 13 RENDER) | 13 | 52 |
| `OSWVectorFileObjects.TFGVertexIndexList.TriangleCount` 0x506734 (wave 13 ABSORB, source absorption v1) | 3 | 12 |
| **total** (2 declared, 14 inherited) | **16** | **64** |

InternalRender: TOSWImageGuiControl's own slot 48 (+$C0, declared) and the same slot of its 12 descendants that
inherit it (TXButton, TXEditControl, TXGuiScroll, TXGuiHScroll, TXGuiVScroll, TXGuiLayer, TXGuiListBox,
TXGuiComboBox, TXGuiPageControlItem, TXGuiPageControl, TXProgressBar, TXBaseControl).
TriangleCount: TFGVertexIndexList's own slot 19 (+$4C, declared) and the inherited slot of TFGVertexNormalTexIndexList
and TFGIndexTexCoordList. Batch 15's README listed both bodies as the reason these slots were left open.

`python slots.py --discover INVENTORY_DIR` selects the slots ([slots.json](slots.json),
[recovery-targets.json](recovery-targets.json)); discovery (wave 13 META11) read the guarded inventory v6 of main
082211925 (C:/Temp/integ10/inv-m10, 5,605,743). [excluded-reservations.json](excluded-reservations.json) is empty
(refresh it with the other actors' active claims at integration). [verify.py](verify.py) replays the affected
chunks. Source-edit and runtime checks are pending.

Remaining slot of the vmt_metadata census: TOSWOSMVectorFile 0x553A14 -> 0x553F4C (body not installed; FUNCA/FUNCB
blocked).
