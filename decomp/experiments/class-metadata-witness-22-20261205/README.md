# Class metadata from compiled class witnesses, twenty-second route (declarations only)

Versioned follow-up of [class-metadata-witness-21-20261205](../class-metadata-witness-21-20261205/README.md): the same
witness compile, provenance kinds, natural() gate, ancestor rule, property gate, V2/V4 gates, memberless type-stub rule,
detached-TypeInfo unit and field evidence (Q-META10-1, Q-META11-1), segment TypeInfo unit (Q-META12-1), fork rule of
every group (Q-META12-2), sibling-build unit (sixteenth route), PACKAGEINFO unit (Q-META14-1), bindings, emitter and
replay; chunk prefix `class_metadata_witness_31s/`, measurement variables `CW22_*`. Skeleton:
`.local/wave13/META16/tools/mkw22.py`; declarations: `mkdecl22a.py` .. `mkdecl22f.py` (same directory; `mk22.sh`
rebuilds the directory; shared helpers `m16lib.py` and `.local/wave13/META13/tools/m13lib.py`).

No rule, gate or test changes: every gate, rule and test of the twenty-first route is kept; the twenty-second route adds
declarations only. Field names come from the XML attribute names of the installed load routines of the unit, from the
published properties of the class's detached TypeInfo record (field accessors; F + property for the object fields
that the record publishes with a PropType this group does not declare), and, where no name reaches the image, from
the role that the installed code gives the field (descriptive: owner, index, cached animation index, next move step,
file name, item list; each recorded as "descriptive (no name reaches the image)" in declarations.json), or, for the
GLScene classes of the OSW units, from the GLScene field of the same place and role that the installed code confirms
(FLightID, FSceneBuffer, FInvLifeTime, FInvIntervalRatio, FDoScale, FDoRotate). The saved depth states of
TXZBufferEffect (FSavedZWrite, FSavedZTest) are descriptive. Undeclared
class types take their nearest declarable ancestor (B2, the real class in the field comment and declarations.json;
`type_code` cites the constructor's class reference load where the constructor creates the object).

## Declarations

| Unit | Classes |
| --- | --- |
| [XTrackPointPreset](declarations/XTrackPointPreset.pas) (new; detached TypeInfo unit of TXTrackPointPreset / TXTrackPointLibrary, segment TypeInfo unit of TXTrackPointMoveInfo; forward declaration of TXTrackPointPreset) | TXTrackPointMoveInfo (FOwner: the preset that creates it; FIndex: its position in the sorted item list; seven Singles named by the attributes of its load routine sub_00871B70; FNextMoveStep: the next item's MoveStep, +Inf for the last; seven animation names AnimCycle .. AnimTRight, each followed by the cached animation index that its getter resolves), TXTrackPointPreset (FItems: attribute 'Items'; FName: attribute 'Name', default 'noname'; MaxTurnAngle .. SlowSpeedDist and ZeroStart: attributes of its load routine sub_00872284; eight animation names AnimIdleTurnLeft .. AnimRight with their cached indexes), TXTrackPointLibrary (FItems: the presets; FFileName: stored by the file loader sub_0087278C) |
| [XResource](declarations/XResource.pas) (new; detached TypeInfo unit) | TXResource (103 fields: every offset 04 .. 19C is the field accessor of one published property of its detached TypeInfo record 0x74BAEC except 44; String / TObject / declared-PropType fields and FDisplayMode by the record's field accessors; 25 object fields of undeclared PropType classes by the installed constructor and accessors, B2; 44 FHDRCollectionFileName: the XML attribute 'HDRCollectionFileName' of the unit's load routine sub_00750C70 and save routine 0x74F95C, String by the InitTable) |
| [XTypes](declarations/XTypes.pas) (declared enumeration unit) | TXDisplayMode = (dmUndef, dmWindow, dmWindowFullScreen, dmFullScreen): names and EnumUnitName of its native TypeInfo 0x511E64, the PropType of TXResource.DisplayMode |
| [OSWScene](declarations/OSWScene.pas) (declared unit) | TOSWLightSource (A4 .. CC: the published field accessors of its class TypeInfo 0x4C8070; A0 FLightID: GLScene TGLLightSource.FLightID, the OpenGL light number that the unit's light registration routine sub_004CFCD4 stores and the light setup routine sub_004D08BC passes to glEnable / glLightfv; published properties in the native NameIndex order, setters bound to the installed bodies, Position and OnProgress republished), TOSWFogEnvironment (1C .. 29: published field accessors of 0x4C8938; 18 FSceneBuffer: the constructor stores AOwner as TOSWSceneBuffer, B2 TOSWUpdateAbleObject), TFogMode / TFogDistance (names and EnumUnitName OSWScene of their native TypeInfo 0x4C883C / 0x4C8878) |
| [OSWParticleFX](declarations/OSWParticleFX.pas) (declared unit) | TPFXLifeColor (0C, 10, 14, 20, 28: published field accessors of its class TypeInfo 0x8882FC; 18 FInvLifeTime, 1C FInvIntervalRatio, 24 FDoScale, 25 FDoRotate: the GLScene TGLPFXLifeColor fields of the same place and role, evidenced by the installed constructor, setters and the unit's life color interpolation routines; setters bound) |
| [XStars](declarations/XStars.pas) (new; RTTI unit name) | TXStars (18 .. 30: every own field is the field accessor of one published property of its class TypeInfo 0x58AF2C; the PropType TXDateTimeManager is declared by the twenty-first route; setters bound, FileName read-only) |
| [XObjectEffect](declarations/XObjectEffect.pas) (declared unit; eighth-route practice) | TXZBufferEffect (10 FZWrite, 12 FZTest, 14 FColorBuffer, 15 FNoColorBuffer: the value names of its XML load routine sub_006CC32C, save routine sub_006CC4A8 and flag lookup sub_006CC22C; 11 FSavedZWrite / 13 FSavedZTest: ByteBool, descriptive: the depth-write / depth-test states that the pre-render routine sub_006CC608 saves and the post-render routine sub_006CC688 restores), TXHighlightEffect (10 FHighlightRender: the value name of its parameter routines sub_006D8204 / sub_006D8318, the render tree's published HighlightRender stored by its filer reader, B2 TOSWBaseSceneObject (native TXHighlightRender); 14 FMaterialIndex, 18 FVisible: value names of its XML load routine sub_006D83C8) |

## Selection

Measured selection (stacked on class-metadata-witness-20 and -21): C:/Temp/w13-META16-inv/inv-m16a = INTEG11's
guarded inventory inv-pack-C (5,611,364) with the claim ranges of class-metadata-witness-20 (151 B) and -21 (96 B)
marked owned: **40 B** in 10 ranges: the InstanceSize cells of the 10 classes (TOSWLightSource, TOSWFogEnvironment,
TXStars, TXZBufferEffect, TXHighlightEffect, TXResource, TXTrackPointMoveInfo, TXTrackPointPreset,
TXTrackPointLibrary, TPFXLifeColor); their class names and type data are already owned. The enumerations TXDisplayMode,
TFogMode and TFogDistance are compared (enum rows) but add no bytes. Witness classes 895 (witness-21: 885), accepted
762 (752); mismatches (11), unit forks (122) and the three accepted-layer compile failures are those of the
twenty-first route. Install after class-metadata-witness-21; the final selection is re-measured on the integrator's
inventory of that main revision.

## V2 / V4 / dead nil uses

B2 fields: the 25 TXResource object fields listed in declarations.json (`native_type`, `not_declarable`; TOSWTextureLibrary
takes Classes' TOwnedCollection) TOSWFogEnvironment.FSceneBuffer (TOSWSceneBuffer, declared as TOSWUpdateAbleObject) and
TXHighlightEffect.FHighlightRender (TXHighlightRender, declared as TOSWBaseSceneObject). No V2 items, no V4 items and no dead nil uses. Full EXE checkpoint, source-edit and
runtime stages are pending.
