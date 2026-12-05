# Class metadata from compiled class witnesses, twenty-sixth route (GUI buttons and background, atmosphere effect)

Versioned follow-up of [class-metadata-witness-25-20261205](../class-metadata-witness-25-20261205/README.md): the same
witness compile, provenance kinds, natural() gate, ancestor rule, property gate, V2/V3/V3b/V4 gates, memberless
type-stub rule, unit-evidence kinds, dword-pair items, selectable accepted layers (L1), bindings, emitter and replay;
chunk prefix `class_metadata_witness_31w/`, measurement variables `CW26_*`. Skeleton:
`.local/wave13/META19/tools/mkw26.py`; rule: `mkrule26.py`; declarations: `mkdecl26a.py` .. `mkdecl26d.py` in the same directory; `mk26.sh` rebuilds the
directory; shared helpers `m19lib26.py` (m19lib25.py with the route names) and `.local/wave13/META13/tools/m13lib.py`.

Every gate, rule and test of the twenty-fifth route is kept unchanged (its 141 tests keep their expectations, among
them "B3 refuses an ambiguous name"). The route needs the OSWGui controls that the twenty-fifth route declares (stacked
on witness-25) and adds one COORDINATOR rule (`mkrule26.py`, 8 tests incl. negatives):

* **Q-META19-1** (COORDINATOR YES 2026-12-05, extension of the B3 / unique-chain gate): a class chain (and class name)
  that several native classes share is paired with the one class whose evidenced native unit (the unit evidence of
  the fork test) is exactly the compiled unit, when every other class of that chain is evidenced in other units only
  or, without unit evidence, lies in another IDR unit segment (B1 placement, here also an unnamed `_UnitNNN`;
  `discover.pair_by_unit`, `placed_unit`); B3 accepts such a GLScene-only name through the same pairing
  (`b3_dup_allowed`, next to the unchanged `b3_allowed`); verify.py requires that the selected native class of a
  duplicated name is the one declarations.json names. Everything else stays unpaired, as before.

## Declarations

| Unit | Classes |
| --- | --- |
| [XGuiBackground](declarations/XGuiBackground.pas) (new; RTTI unit name) | TXGuiBackground (TOSWBaseGuiControl, $1CC): nine materials (B2 TOSWUpdateAbleObject for TOSWMaterial) and two Integer offsets named after the attributes of its XML reader sub_005F7584 / writer sub_005F78D8 (MatSideLeft .. MatTile, SideOffset, CornerOffset; each material setter sub_005F7CE8 .. sub_005F7D48 hands the name to TOSWMaterial.SetLibMaterialName of one field); six Single texture offsets, descriptive (Create stores Random; the render routine sub_005F7D54 passes them to the quad routine sub_005F81FC, which adds them to the glTexCoord2f coordinates of the tile and the four sides) |
| [XButton](declarations/XButton.pas) (new; RTTI unit name) | TXButton (TOSWImageGuiControl, $2A8; `block_align` 8): the five visible-property sets (B2 TObject for TXButtonVisibleProperties) after the element names of its reader sub_0057EB50 (DownProperty, CheckOnProperty, UpProperty, DisableProperty, HoverProperty), FEnable / FHoverEnabled / FButtonStyle after its attribute names (the style through the name table 0x8F7080: TXButtonStyle = (bsButton, bsCheckbox, bsUser), type identifier descriptive, no TypeInfo), FCurrentProperty / FPendingProperty / FChecked / FMouseTarget and the three TNotifyEvent events FOnButtonDown / FOnButtonUp / FOnButtonClick descriptive after their role (MouseDown / MouseUp overrides, slots 58 / 59; OnButtonClick as GLScene GLWindows' TGLButton); TXButtonItem (TCollectionItem, $14): the published properties `button` (TXButton) and `Name` read and write their fields (field accessors $C / $10) |
| [XGuiPageControl](declarations/XGuiPageControl.pas) (new; RTTI unit name) | TXGuiPageControlItem (TXButton, no own fields) |
| [OSWAtmosphere](declarations/OSWAtmosphere.pas) (amended) | TOSWBAtmosphereFX (TOSWObjectPostEffect, $1C): FManager (B2 TOSWCadenceAbleComponent for TOSWAtmosphereFXManager; the setter sub_00800278 unregisters from the old manager and registers with the new one, whose effect list at +$30 its Create makes), FAtmosphere (B2 TOSWBaseSceneObject for TOSWAtmosphere, created by Create), FUnscale / FUnrotate / FUnposition after the script property names of its property setter sub_0080045C |
| [XGuiScroll](declarations/XGuiScroll.pas) (new; RTTI unit name) | TXGuiScroll (TOSWImageGuiControl, $298; `block_align` 8): the three TXButton children Create adds (FThumb, FIncButton, FDecButton: the thumb mouse-down handler sub_005A8664 starts a drag for FThumb, the click handler sub_005A86D8 adds / subtracts FStep for the other two), FPosition (Single, clamped by SetPosition sub_005A8C70), FStep (Integer, Create 10), FDragCursor / FDragPosition (drag start), FOnChange (TNotifyEvent after the alignment dword at $284), FHorizontal (TXGuiHScroll.Create True, TXGuiVScroll.Create False), FScrollSpeed (Single, read by the progress routine sub_005A8364, never written); names descriptive (no reader literal or published property names them); TXGuiHScroll, TXGuiVScroll (no own fields) |
| [XProgressBar](declarations/XProgressBar.pas) (new; IDR unit segment / method prefixes, no TypeInfo) | TXProgressBarTypeBase (TObject, $14): FControl (the control the element's attribute `name` names; TXProgressBar's loader 0x76ABD8 stores it), FMin / FMax (attributes `min` / `max` of the reader 0x76A030 and writer 0x76A074), FProgressBar (the constructor argument: the loader creates each kind with ecx = the bar; B2 TOSWImageGuiControl for TXProgressBar); TXProgressBarTypeRandomMat / RandomText / RandomTextW ($1C): FSetup (the child element `setup` the kind's reader keeps; B2 TObject for TOSWParserStruct) and FApplied (Boolean, descriptive); TXProgressBarTypeSetup ($18): FSetup |
| [OSWScene](declarations/OSWScene.pas) (amended) | EOpenGLError (Exception, no own fields; VMT 0x4C93B4 in the OSWScene segment, paired by Q-META19-1; the second EOpenGLError 0x4AFFD8 of the opengl32 import segment _Unit97 is not described) |

Every own field is evidenced by installed instructions with the field's width: own methods, unit routines of the
class's unit (the reader/writer, setters, render and mouse routines; the register holding Self named in each item's
note), the method pointers by their Code / Data words.

## Selection

65 bytes in 13 classes, all from the `declarations` group (measured on C:/Temp/w13-META19-inv/inv-m19b = the
witness-25 measurement inventory with witness-25's 155 B and the later pack F batches ofr17, cldt1, typed12, fill37
marked owned): InstanceSize 52 B, class name 13 B.

| Class | Bytes |
| --- | --- |
| OSWScene.EOpenGLError (VMT 0x4C93B4, Q-META19-1) | 17 (InstanceSize, class name) |
| XButton.TXButton, TXButtonItem | 8 (InstanceSize) |
| XGuiPageControl.TXGuiPageControlItem | 4 |
| XGuiBackground.TXGuiBackground | 4 |
| XGuiScroll.TXGuiScroll, TXGuiHScroll, TXGuiVScroll | 12 |
| XProgressBar.TXProgressBarTypeRandomMat, RandomText, RandomTextW, Setup | 16 |
| OSWAtmosphere.TOSWBAtmosphereFX | 4 |

The class names of the other classes and TXProgressBarTypeBase's InstanceSize were owned before; TXProgressBarTypeBase
is declared as the witnessed parent of the kinds.

## Not taken

* TXGuiComboBox (+$26C..+$274), TXGuiListBox (+$284, +$29C..+$2A4), TXGuiPageControl (+$26C, +$270), TXEditControl
  (+$270, +$274), TXGroupHUDItem / TXGroupHUDCollection: more than one own dword that no installed routine of the class
  or its unit addresses with Self (the XGuiComboBox unit routines that touch +$26C..+$274 are TXGuiListBox's).
* TXButtonCollection: its published MaterialLibraryInterface needs TXMaterialLibraryInterface declared (META18's unit).
* EOpenGLError of the opengl32 import segment _Unit97 (17 B): no unit evidence for that segment.

Full EXE checkpoint, source-edit and runtime stages are pending.
