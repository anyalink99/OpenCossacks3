unit XCollisionMask;
{ Source revision of GB0084A3E8 (game-template-bodies-81-20261123): the real unit XCollisionMask (IDR _Unit332) with
  the collision interface's constructor TXCollisionInterface.Create (0x84A3E8, 94 B; IDR name
  _Unit332.TXCollisionInterface.Create). The declarations are those of the XWorld destructor revision
  (game-template-bodies-XWorldDestroy-20261204), unchanged except for TXCollisionInterface's constructor and the
  boundary dep_0084A4F8: its option types and its two classes in their native order, each with its complete field
  layout. Names and types come from the unit's RTTI, identical in the C3 game, the C3 editor and the RW, XIII and
  MotBW builds: the six enumerations and three sets (TypeInfo 0x8495DC..0x849860), the mask TXCollisionMask (VMT
  0x849970, size 0x20, parent TObject; class TypeInfo 0x849998 with the published properties Width 08, Height 0C,
  Reflect 10, OnChange 18) and the collision interface TXCollisionInterface (VMT 0x849A98, size 0x50, parent TObject;
  class TypeInfo 0x849AB4, emitted for the published property XGroup.TXGroup.CollisionInterface, with the published
  properties World 04 (TObject), Mask 08, Path 0C, GameObject 10 (TObject), Priority 14, NullPriority 18, Rotate 1C,
  ScaleFactor 20, TransformMaskOptions 24, LayerOptions 25, Options 26, TestTypeOption 27, TestPriorityOption 28,
  TestUnitOption 29, IsStanding 2A, Failed 2B and OnFailed 30). The fields carry the property names with the F prefix;
  the properties themselves and the other methods are not needed here and are not declared.

  The constructor clears World and Mask, creates the path finder (`TXPath.Create`, the native constructor 0x85BE1C;
  the class reference is the TXPath VMT cell 0x85BBAC), gives it the interface as its collision interface (TXPath
  0x08), sets ScaleFactor to 1.0 and IsStanding to False and calls 0x84A4F8, the routine that clears the mask (through
  0x84A0E0) and resets Rotate, ScaleFactor, the two priorities and the six options; its name is not evidenced, so it
  stays the boundary dep_0084A4F8. The class reference links TXPath's VMT, whose InitTable names XPath's anonymous
  `.3`, `.5` and `.6`.

  TXCollisionMask.FMask is the unit's two-level Boolean grid (InitTable 0x849970: `.3` at 4; 0x84A0E0 clears
  FMask[Y][X]); the class is `.1`, the grid's inner and outer levels `.2`/`.3` (the native records 0x8498D8 and
  0x849900, unit XCollisionMask); TXCollisionInterface is `.4`. A method pointer is 8-aligned: FOnChange follows
  FReflect at 0x18 and FOnFailed follows FFailed at 0x30 (the native OnChange call reads 0x18/0x1A/0x1C; 0x84A480
  copies 0x30/0x34; XGameObject 0x7C5E0F/0x7C5E12 sets OnFailed).
  The private fields 0x38..0x4D have no RTTI: the position and the settings saved by 0x84A548 (it erases the mask at
  the saved position through 0x84D080, saves X/Y and ScaleFactor, Rotate and the six options, and writes the mask
  through 0x84D648, which sets IsStanding); 0x84D080 uses the saved X/Y as integer offsets, the saved scale factor
  as a Single, the saved rotation as an Integer and tests tmoScale/tmoRotate in the saved transform options. Their
  names are invented and do not reach the image. TXCollisionInterface.FPath is the XPath unit's TXPath; FWorld and
  FGameObject are TObject as the RTTI says (XWorld uses this unit). }

interface

uses
  Classes, XPath;

type
  TXCollisionTransformMaskOption = (tmoScale, tmoRotate, tmoIntervalRotate);
  TXCollisionTransformMaskOptions = set of TXCollisionTransformMaskOption;
  TXCollisionLayerOption = (cloTerrain, cloWater, cloSky);
  TXCollisionLayerOptions = set of TXCollisionLayerOption;
  TXCollisionOption = (coTest, coWrite);
  TXCollisionOptions = set of TXCollisionOption;
  TXCollisionTestTypeOption = (cttoNone, cttoPriority, cttoClassificationUnit, cttoBaseNameUnit);
  TXCollisionTestPriorityOption = (ctpoNever, ctpoAlways, ctpoLess, ctpoLequal, ctpoEqual, ctpoGequal, ctpoGreater,
    ctpoNotEqual);
  TXCollisionTestUnitOption = (ctuoAlways, ctuoNever, ctuoAlwaysWithList, ctuoNeverWithList);

  TXCollisionMask = class(TObject)
    FMask: array of array of Boolean;                             { 04 }
    FWidth: Integer;                                              { 08 }
    FHeight: Integer;                                             { 0C }
    FReflect: Boolean;                                            { 10 }
    FOnChange: TNotifyEvent;                                      { 18 }
  end;

  TXCollisionInterface = class(TObject)
    FWorld: TObject;                                              { 04 }
    FMask: TXCollisionMask;                                       { 08 }
    FPath: TXPath;                                                { 0C }
    FGameObject: TObject;                                         { 10 }
    FPriority: Integer;                                           { 14 }
    FNullPriority: Integer;                                       { 18 }
    FRotate: Integer;                                             { 1C }
    FScaleFactor: Single;                                         { 20 }
    FTransformMaskOptions: TXCollisionTransformMaskOptions;       { 24 }
    FLayerOptions: TXCollisionLayerOptions;                       { 25 }
    FOptions: TXCollisionOptions;                                 { 26 }
    FTestTypeOption: TXCollisionTestTypeOption;                   { 27 }
    FTestPriorityOption: TXCollisionTestPriorityOption;           { 28 }
    FTestUnitOption: TXCollisionTestUnitOption;                   { 29 }
    FIsStanding: Boolean;                                         { 2A }
    FFailed: Boolean;                                             { 2B }
    FOnFailed: TNotifyEvent;                                      { 30 }
    FStandX, FStandY: Integer;                                    { 38 }
    FStandScaleFactor: Single;                                    { 40 }
    FStandRotate: Integer;                                        { 44 }
    FStandTransformMaskOptions: TXCollisionTransformMaskOptions;  { 48 }
    FStandLayerOptions: TXCollisionLayerOptions;                  { 49 }
    FStandOptions: TXCollisionOptions;                            { 4A }
    FStandTestTypeOption: TXCollisionTestTypeOption;              { 4B }
    FStandTestPriorityOption: TXCollisionTestPriorityOption;      { 4C }
    FStandTestUnitOption: TXCollisionTestUnitOption;              { 4D }
    procedure dep_0084A4F8;
    constructor Create;
  end;

implementation

procedure TXCollisionInterface.dep_0084A4F8; begin end;

constructor TXCollisionInterface.Create;
begin
  FWorld := nil;
  FMask := nil;
  FPath := TXPath.Create;
  FPath.FCollision := Self;
  FScaleFactor := 1.0;
  FIsStanding := False;
  dep_0084A4F8;
end;

end.
