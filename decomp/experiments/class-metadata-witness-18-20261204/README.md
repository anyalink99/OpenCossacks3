# Class metadata from compiled class witnesses, eighteenth route (declarations only: data classes)

Versioned follow-up of [class-metadata-witness-17-20261204](../class-metadata-witness-17-20261204/README.md): the same
witness compile, provenance kinds, natural() gate, ancestor rule, property gate, V2/V4 gates, memberless type-stub rule,
detached-TypeInfo unit and field evidence (Q-META10-1, Q-META11-1), segment TypeInfo unit (Q-META12-1), fork rule of
every group (Q-META12-2), sibling-build unit (sixteenth route), bindings, emitter and replay; chunk prefix
`class_metadata_witness_31o/`, measurement variables `CW18_*`. Skeleton: `.local/wave13/META13/tools/mkw18.py`;
declarations: `mkdecl18a.py` .. `mkdecl18g.py` (same directory; `mk18.sh` rebuilds the directory from them). No gate,
rule or test is added or changed: tests 92/92 as in the seventeenth route.

## Declarations

Game classes without RTTI and without own routines (or with only a constructor / destructor): small data records
that the installed code of their unit (or of the class that owns them) creates and reads. Every field is evidenced
by installed game code: the class's own methods, unit-level routines of its unit (named IDR unit, or Q-META12-1
segment: "unit routine") or methods of another game class (V4); each field's name comes from the property / XML
attribute literal that code uses with it or from the parameter of the script declaration literal that passes it,
else it is descriptive after the role the code shows
(declarations.json `name_evidence`); undeclared class types take their nearest declarable ancestor (B2).

| Unit | Classes (own fields) |
| --- | --- |
| [XBehaviours](declarations/XBehaviours.pas) (extended) | TXRayCastBehaviourWheel (FPosition, FAbsolutePosition: TAffineVector; FMin, FMax, FStiffness: Single - from the property names 'Axis1WheelLeftPosition' / 'Min' / 'Max' / 'Stiffness' that TXRayCastBehaviour's property routines map to the wheel fields), TXRayCastBehaviourAxis (FOwner: TOSWBehaviour B2 of TXRayCastBehaviour, FDir: TAffineVector from 'Axis1Dir', FWheelLeft / FWheelRight), TXDecalChild (FDecal: TOSWCustomSceneObject B2 of TXDecal, FPosition from the XML attribute 'Position') |
| [dsCompiler](declarations/dsCompiler.pas) (new; IDR segment `_Unit376`, Q-META12-1) | TDSCompileLoopInfo (FContinueLabel / FBreakLabel: TDSBaseObject B2 of TDSLabel - the jump targets of the script compiler's 'continue' / 'break' statements; FName: the loop name) |
| [OSWBitmapFont](declarations/OSWBitmapFont.pas) (new) | TFontFamily (FFont: TOSWUpdateAbleComponent B2 of TOSWCustomBitmapFont, FMembers: TPersistentObjectList), TFontFamilyMember (FFontName / FStyleName from the XML attributes 'FontName' / 'StyleName', FFont) |
| [XDScriptDebug](declarations/XDScriptDebug.pas) (new) | TDebugPoint (a debug line: FLineStart / FLineEnd: TAffineVector passed to glVertex3fv, FColor: TVector passed to glColor4fv, FName) |
| [XCover](declarations/XCover.pas) (extended) | TXLODData (FDMin, FDMax from the XML attributes 'DMin' / 'DMax', the squares the setters store, FIndex, FFile from 'file') |
| [XPlayer](declarations/XPlayer.pas) (new) | TXTargetInfo (a saved target reference: FGameObject B2 of TXGameObject, FTargetKind: Byte, FIndex, FObjectIndex, FName, FObjectName - resolved into the game object's target after loading) |
| [XFOWRender](declarations/XFOWRender.pas) (new; IDR unit segment, B1) | TFOWLerpData (the fog renderer's grid of fading cells at [TOSWFOWRender + $CC]: FCount, FWidth, FHeight: Integer and FItems: Pointer, the ReallocMem block of the TFOWLerpInfo cells - from the unit's clear / set-count / resize routines), TFOWLerpInfo (one cell's fade: FStartTime: Double, 8-aligned, the 4 bytes at +$04 alignment; FValue, FStartValue, FTargetValue: Single - from the render routine sub_00763080) |
| [XGuiComboBox](declarations/XGuiComboBox.pas) (new; IDR unit segment, B1) | TXGuiListTab (a column of a GUI list box, named after the parameters of the script procedure `AddGUIListBoxTabProperty(index: Integer; cr, cb, cg, ca: Float; width: Integer; const atabstyle: String)` that adds it: FColor: TVector, FWidth: Integer, FTabStyle: Byte - an enumeration without TypeInfo named only by the table 'tsText' / 'tsImage') |
| [XStateMachine](declarations/XStateMachine.pas) (new; IDR segment `_Unit323`, Q-META12-1) | TXArgInfo (a saved argument of a state machine program, named after the XML attributes of its loader / save routines: FKey 'k', FSize 's', FTypeName 't', FIndex 'i', FSaveIndex 'a'; FActive: Boolean, descriptive) |
| [XColorTable](declarations/XColorTable.pas) (new; detached class TypeInfo unit, Q-META10-1) | TXColorTableItem (an environment colour table: 24 fields named F<attribute> after the XML attribute literals under which the table loader sub_00584C14 reads them - 'SkyDomeHorizon' .. 'ShadowBlendingDiffuse', 'FogStart', 'FogEnd', 'FogMode', 'HFogStart', 'HFogMode', 'FogBack', 'FogDepthFactor', 'CloudFogBackColor', 'SpaceHeightScale', 'FogExpDepthFactor', 'Name'; the colours are records TRGBA = record R, G, B, A: Byte (record alignment 1: FFogBack at +$41, after the FHFogMode byte), the record name of the accepted sub_0058486C of the same unit; the accepted environment-colours layer reads the same layout through its view TEnvironmentColourItemView) |
| [XLightPatterns](declarations/XLightPatterns.pas) (extended; uses OSWVectorTypes, OSWScene) and [OSWScene](declarations/OSWScene.pas) (enumeration added) | TXLightSourceData (the light source parameters of a light pattern: FPosition, FSpotDirection, FSpotExponent, FSpotCutOff, FConstAttenuation, FLinearAttenuation, FQuadraticAttenuation, FShining, FAmbient, FDiffuse, FSpecular, FLightStyle - named F<attribute> after the XML attribute literals of the pattern loader sub_007E7560, the names of the TOSWLightSource setters to which the apply routine sub_007E6C28 passes them); TLightStyle = (lsSpot, lsOmni, lsParallel) in OSWScene (EnumUnitName OSWScene of its native TypeInfo 0x4C7F24) |
| [XTracerFX](declarations/XTracerFX.pas) (new; IDR unit segment, B1) | TXTracerFXPoint (a point of a tracer particle's trail, from the unit's add-point / particle update / render routines; descriptive names: FPosition, FDirection, FVertex: TAffineVector; FKeyTime, FWidthScale, FLength: Single; FKeyIndex: Integer; FColor: TVector) |

## Selection

Final selection (stacked on class-metadata-witness-17): the guarded inventory v6 of main 5f538019d
(class-metadata-witness-16 installed) with the final ranges of class-metadata-witness-17 (99 B, 17 ranges) marked owned:
**273 B** in 30 ranges (16 classes): InstanceSize of the 16 declared classes (64 B) and the class names of
TXRayCastBehaviourWheel, TDSCompileLoopInfo, TFontFamilyMember, TXLightSourceData, TXColorTableItem, TXTracerFXPoint,
TXDecalChild, TXGuiListTab, TXTargetInfo, TFOWLerpInfo, TFOWLerpData, TDebugPoint, TXLODData and TXArgInfo (209 B);
identical to the measurement on inv-tfe-w17. Install after class-metadata-witness-17.

Not declared: TLOSInfo and TLOSData (XFOWRender): their Double time fields are only copied as two dwords, no 8-byte
access (Q-META13-4); TXShortCutInfo (XGui): its last 12 bytes (+$24 .. +$2F) are accessed by no installed routine of
its unit.

## V2 / V4 / dead nil uses

No V4 item (every cited routine is a method of the declared class or a unit routine of its unit), no V2 and no dead
nil uses. Full EXE checkpoint, source-edit and runtime stages
are pending.
