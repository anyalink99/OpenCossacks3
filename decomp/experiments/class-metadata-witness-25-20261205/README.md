# Class metadata from compiled class witnesses, twenty-fifth route (OSWGui controls, further selectable layers)

Versioned follow-up of [class-metadata-witness-24-20261205](../class-metadata-witness-24-20261205/README.md): the same
witness compile, provenance kinds, natural() gate, ancestor rule, property gate, V2/V3/V3b/V4 gates, memberless
type-stub rule, unit-evidence kinds (RTTI, IDR, detached TypeInfo, segment TypeInfo, sibling builds, PACKAGEINFO,
GLScene counterpart), dword-pair items, selectable accepted layers (L1), bindings, emitter and replay; chunk prefix
`class_metadata_witness_31v/`, measurement variables `CW25_*`. Skeleton: `.local/wave13/META19/tools/mkw25.py`;
declarations: `mkdecl25a.py` (L1 layers), `mkdecl25b.py` (OSWGui, XGui) in the same directory; `mk25.sh` rebuilds the
directory; shared helpers `m19lib25.py` (a copy of META17's m17lib24.py with the route names; the emitter starts a
class's own fields at the 8-aligned offset when its declarations.json entry has `block_align`, as
`evidence.block_start` does) and `.local/wave13/META13/tools/m13lib.py`.

**No gate, rule or test changes**: every gate, rule and test of the twenty-fourth route is kept unchanged (tests: the
twenty-fourth route's 141). The route adds declarations and nine L1 layers only.

## Declarations

| Unit | Classes |
| --- | --- |
| [OSWGui](declarations/OSWGui.pas) (new; RTTI unit name, TOSWGuiHitMask by its IDR method prefix) | TOSWGuiHitMask (TObject, $14: 04 FWidth, 08 FHeight, 0C FMask: array of array of Boolean, 10 FFileName), TOSWBaseGui (TOSWBaseSceneObject, $114), TOSWBaseGuiControl ($188), TOSWBaseGuiTextControl ($20C), TOSWDummyGuiControl ($188, no own fields), TOSWImageGuiControl ($264; own fields from $210, `block_align` 8 after TOSWBaseGuiControl's method pointers); the enumerations TOSWHAlign / TOSWVAlign (native TypeInfo) and the sets, phases and GLWindows event types of the accepted revision |
| [XGui](declarations/XGui.pas) (new; RTTI unit name) | TXGUICameraControl (TOSWBaseGuiControl, no own fields) |
| [XResource](declarations/XResource.pas) (amended) | TXResource.FBaseControl (native TXBaseControl): B2 again, now TOSWImageGuiControl (the ancestor rule refuses the earlier TOSWBaseSceneObject once the classes in between are declared) |

The GUI control layouts, types and names are those of the accepted source revision
`decomp/recovered/pascal-game-template-bodies-XProgressBar-20261205/OSWGui.pas` (and XPerformanceView-20261205's
identical first three classes): the attribute names of the classes' own XML readers (0x8689D0, 0x86A2B4, 0x86B824,
0x86C244), GLScene GLWindows event names (owner decision B3), descriptive names otherwise. That revision names the
Integer at TOSWBaseGuiControl+$180 `FTag180`, which natural() treats as a placeholder, so no route could witness
TOSWBaseGuiControl or any descendant; here it is `FTabOrder`, a descriptive name with an honest comment (identifier
not evidenced: TOSWBaseGuiControl.Create 0x869B14 stores -1 there, as VCL's TWinControl.Create does for its
FTabOrder; no other game routine reads or writes it). Every own field is re-evidenced for this route's checker by
an installed instruction with the field's width: own methods first, then the OSWGui unit routines that the accepted
revision cites for that class, then methods of exactly one descendant class (V4); Self is tracked from eax, also after
a constructor's `_ClassCreate` call; the 16-byte vectors are evidenced by their field address (lea, element width 4),
as earlier routes do for copied vectors. B2: TOSWBaseGuiTextControl.FBitmapFont (TOSWCustomBitmapFont as
TOSWUpdateAbleComponent), FSpaceText (TOSWSpaceText as TOSWImmaterialSceneObject), TOSWImageGuiControl.FMaterial
(TOSWMaterial as TOSWUpdateAbleObject); FHitMask has its real type TOSWGuiHitMask.

TOSWGuiHitMask (no TypeInfo, IDR method prefix OSWGui; names descriptive): the loader sub_0086D598 clears 04/08,
assigns its file name argument to 10, loads a TBitmap, SetLength(FMask, w, h) on 0C and stores the bitmap's extents
into 04/08; the hit test sub_0086D544 compares X with 04 and Y with 08 and reads FMask[X][Y]; the control's HitMask
getter sub_00869E14 returns the name at 10. The InitTable lists 0C (anonymous `.3` = array of `.2` = array of Boolean,
unit OSWGui; V3b selects its cell) and 10 (String).

## Selectable accepted layers (L1, Q-META17-2)

Appended to the twenty-third route's eight: OSWZipFile-20261130 (TZipFile), XRecordPackage-20261204 (TXPackage),
XCastleCollection-20261204 (TXCastleWall), OSWContext-20261205 (TOSWContextManager), OSWTexture-20261205
(TOSWTextureImage), XCliff2-20261205 (TXCliffBlockSetLibrary), XMapCover2-20261205 (TXTileCoverItem,
TXAngleTileZoneItem), XPerformanceView-20261205 (TXPerfView) and XProgressBar-20261205 (TXGuiLayer, TXProgressBar); the
last two select their GUI classes because their OSWGui ancestors are now witnessed by the declarations group (the
layers' own OSWGui classes stay unnatural there and are not compared). OSWImposter-20261204 would add
TOSWStaticImposterBuilderCoronas (12 B) but its unit belongs to META18's survey (not listed here).

## Selection

155 bytes in 18 classes (measured on the INTEG13 pack inventory inv-pack-E with the pack F claims through witness-24
owned; no overlap with the later pack F batches ofr17, cldt1, typed12, fill37): InstanceSize 60, class names 39,
InitTable entries 56 (field types and offsets).

| Class | Group | Bytes |
| --- | --- | --- |
| OSWGui.TOSWDummyGuiControl | declarations | 24 (InstanceSize, class name) |
| XGui.TXGUICameraControl | declarations | 23 (InstanceSize, class name) |
| OSWGui.TOSWGuiHitMask | declarations | 12 (InstanceSize, InitTable FMask type cell (V3b) and offset) |
| OSWGui.TOSWBaseGui, TOSWBaseGuiControl, TOSWBaseGuiTextControl, TOSWImageGuiControl | declarations | 16 (InstanceSize each) |
| OSWContext.TOSWContextManager | OSWContext-20261205 | 12 |
| XPerformanceView.TXPerfView | XPerformanceView-20261205 | 12 |
| XProgressBar.TXProgressBar | XProgressBar-20261205 | 12 |
| XGuiLayer.TXGuiLayer | XProgressBar-20261205 | 4 |
| XMapCover.TXTileCoverItem, TXAngleTileZoneItem | XMapCover2-20261205 | 16 |
| OSWZipFile.TZipFile | OSWZipFile-20261130 | 8 (InitTable field types) |
| OSWTexture.TOSWTextureImage | OSWTexture-20261205 | 4 |
| XCliff.TXCliffBlockSetLibrary | XCliff2-20261205 | 4 |
| XRecordPackage.TXPackage | XRecordPackage-20261204 | 4 (InitTable field type) |
| XCastleCollection.TXCastleWall | XCastleCollection-20261204 | 4 (InitTable field type) |

Provenance: declared 75 B, accepted layers 80 B.

## V2 / V4 / dead nil uses

B2 fields as listed above; V4 items (methods of exactly one descendant class): TOSWBaseGui.FNoScreenRect (a TXGuiScroll
method), FScreenRect (TXGuiLayer, TXGUICameraControl), TOSWBaseGuiControl.FGuiName (TXGuiPageControlItem), FInherited
(TXGuiLayer). No V2 items and no dead nil uses. Full EXE
checkpoint, source-edit and runtime stages are pending.

## Notes for later routes

* The GUI descendants of the OSWGui classes (XButton TXButton, XGuiScroll, XGuiComboBox, XGuiPageControl,
  XGuiBackground, XEditControl, XGroupGUI, XGui TXBaseControl) are now declarable: their parents are witnessed.
* A naming revision of OSWGui (v2 of the XProgressBar / XPerformanceView layers) could adopt `FTabOrder`; the selected
  bytes do not depend on the name.
* TOSWTextureImage (OSWTexture-20261205 layer) is witnessed; its image descendants (TOSWRefTextureImage,
  TOSWPictureImage, TOSWPersistentImage, TOSWPicFileImage, TOSWDDSImage, TOSWCubeMapImage) need the OSWTexture unit of
  the declarations group to declare it; TOSWBlankImage / TOSWFloatDataImage publish Width/Height through overridden
  virtual getters (slot accessors that the property gate binds only to dep_<VA> names, which an override cannot carry).
