unit GB007644CC_RENDR;
//VA 007644CC
//SYM TOSWFOWRender.PrepareLOS
//EXTRA GC0088F088_P12.pas
//NOTE hand-written Pascal (from P5's draft): TOSWFOWRender one-time setup of the line-of-sight cells and their lerp records
interface
{$A4}
uses Classes;
type
  TVector = array[0..3] of Single;
  PVector = ^TVector;
  TMatrix = array[0..3] of TVector;
  PMatrix = ^TMatrix;

  TProgressTimes = record
    deltaTime, newTime: Double;
  end;
  TOSWObjectStyle = (osDirectDraw, osDoesTemperWithColorsOrFaceWinding, osIgnoreDepthBuffer,
    osNoVisibilityCulling);
  TOSWObjectStyles = set of TOSWObjectStyle;
  TObjectChange = (ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure);
  TObjectChanges = set of TObjectChange;
  TOSWObjectsSorting = (osInherited, osNone, osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst);
  TOSWVisibilityCulling = (vcInherited, vcNone, vcObjectBased, vcHierarchical);
  TOSWProgressEvent = procedure(Sender: TObject; const deltaTime, newTime: Double) of object;

  TOSWCoordinates = class(TObject);       { OSWMisc (type reference) }
  TOSWScene = class(TComponent);          { OSWScene (type reference) }
  TOSWBehaviours = class(TObject);        { OSWScene (type reference) }
  TOSWObjectEffects = class(TObject);     { OSWScene (type reference) }
  TPersistentObjectList = class(TObject); { OSWPersistentClasses (type reference) }
  TRenderContextInfo = record end;        { OSWRenderContextInfo (type reference) }

  { OSWContext: GLScene TGLContextHandle / TGLListHandle (handle at +8) }
  TOSWContextHandle = class(TObject)
  private
    FRenderingContext: TObject;
    FHandle: Cardinal;
  public
    procedure dep_004C06C0;  { AllocateHandle }
    property Handle: Cardinal read FHandle;
  end;
  TOSWListHandle = class(TOSWContextHandle)
  end;

  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure DoProgress(const progressTime: TProgressTimes); virtual;
  end;

  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
    procedure NotifyChange(Sender: TObject); virtual;
  end;

  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  private
    FAbsoluteMatrix, FInvAbsoluteMatrix: PMatrix;   { 30, 34 }
    FLocalMatrix: PMatrix;                          { 38 }
    FObjectStyle: TOSWObjectStyles;                 { 3C }
    FListHandle: TOSWListHandle;                    { 40 }
    FPosition: TOSWCoordinates;                     { 44 }
    FDirection, FUp: TOSWCoordinates;               { 48, 4C }
    FScaling: TOSWCoordinates;                      { 50 }
    FChanges: TObjectChanges;                       { 54 }
    FParent: TOSWBaseSceneObject;                   { 58 }
    FScene: TOSWScene;                              { 5C }
    FChildren: TPersistentObjectList;               { 60 }
    FVisible: Boolean;                              { 64 }
    FUpdateCount: Integer;                          { 68 }
    FShowAxes: Boolean;                             { 6C }
    FRotation: TOSWCoordinates;                     { 70 }
    FIsCalculating: Boolean;                        { 74 }
    FObjectsSorting: TOSWObjectsSorting;            { 75 }
    FVisibilityCulling: TOSWVisibilityCulling;      { 76 }
    FOnProgress: TOSWProgressEvent;                 { 78 }
    FOnTransformationChanged: TNotifyEvent;         { 80 }
    FOnStructureChanged: TNotifyEvent;              { 88 }
    FGLBehaviours: TOSWBehaviours;                  { 90 }
    FGLObjectEffects: TOSWObjectEffects;            { 94 }
    FTagObject: TObject;                            { 98 }
    FTagFloat: Single;                              { 9C }
  public
    procedure SetVisible(aValue: Boolean); virtual;                 { 14  0x4CC3A4 }
    procedure dep_004CC3B0; virtual;                                { 15 }
    procedure dep_004C99A8; virtual;                                { 16 }
    procedure dep_004CAB0C; virtual;                                { 17 }
    procedure dep_004C99EC; virtual;                                { 18 }
    function GetHandle(var rci: TRenderContextInfo): Cardinal; virtual; { 19  0x4C9928 }
    procedure dep_004CA590; virtual;                                { 20 }
    procedure dep_004CA690; virtual;                                { 21 }
    procedure dep_004CA6AC; virtual;                                { 22 }
    procedure dep_004CA740; virtual;                                { 23 }
    procedure dep_004CA884; virtual;                                { 24 }
    function RayCastIntersect(const rayStart, rayVector: TVector; intersectPoint: PVector = nil;
      intersectNormal: PVector = nil): Boolean; virtual;            { 25  0x4CA8F4 }
    procedure dep_004CA980; virtual;                                { 26 }
    procedure dep_004C9EE4; virtual;                                { 27 }
    procedure dep_004C9F04; virtual;                                { 28 }
    procedure dep_004C9E8C; virtual;                                { 29 }
    procedure dep_004C9A64; virtual;                                { 30 }
    procedure dep_004CBBA0; virtual;                                { 31 }
    procedure Remove(aChild: TOSWBaseSceneObject; keepChildren: Boolean); virtual; { 32  0x4CBC20 }
    procedure dep_004CB90C; virtual;                                { 33 }
    procedure dep_004C99F0; virtual;                                { 34 }
    procedure dep_004C99F4; virtual;                                { 35 }
    procedure BuildList(var rci: TRenderContextInfo); virtual;      { 36  0x4C9A0C }
    procedure dep_004CBD30; virtual;                                { 37 }
    procedure dep_004CBF58; virtual;                                { 38 }
    procedure dep_004CBFB4; virtual;                                { 39 }
    procedure StructureChanged; virtual;                            { 40  0x4CB85C }
    procedure dep_004CB948; virtual;                                { 41 }
    procedure TransformationChanged; virtual;                       { 42  0x4CB8DC }
    procedure dep_004CC514; virtual;                                { 43 }
    property Parent: TOSWBaseSceneObject read FParent;
    property TagObject: TObject read FTagObject;
  end;

  {XFOWRender line-of-sight cell (items of TLOSData)}
  TLOSCell = class(TObject)
  private
    F4: Integer;
    FX: Integer;
    FY: Integer;
    FValue: Integer;
    F14: Integer;
    FLastValue: Integer;
    FIndex: Integer;
  public
    function dep_00761FE4: Single; {visibility: 0 when FLastValue > 0, else 1}
  end;
  TLOSCells = array[0..MaxInt div 8] of TLOSCell;
  {XFOWRender fog lerp record (items of TFOWLerpData)}
  TFOWLerpRec = record
    F0: Pointer;
    F4: Integer;
    FX: Integer;
    FY: Integer;
    FTarget: Single;
    FCurrent: Single;
    FStart: Single;
  end;
  TFOWLerp = ^TFOWLerpRec;
  TFOWLerps = array[0..MaxInt div 8] of TFOWLerp;
  {XFOWRender.TLOSData (VMT 00761DE8, size 64h)}
  TLOSData = class(TObject)
  private
    FCount: Integer;
    F8: Integer;
    FC: Integer;
    FCells: ^TLOSCells;
  public
    procedure dep_00762B48;
  end;
  {XFOWRender.TFOWLerpData (VMT 00761E9C, size 14h)}
  TFOWLerpData = class(TObject)
  private
    FCount: Integer;
    F8: Integer;
    FC: Integer;
    FLerps: ^TFOWLerps;
  end;
  {XFOWRender.TOSWFOWRender (VMT 00761EF8, size 120h); fields from its Create 00762E58}
  TOSWFOWRender = class(TOSWBaseSceneObject)
  private
    FMapX: Integer;
    FMapY: Integer;
    FA8: Single;
    FAC: Integer;
    FB0: Boolean;
    FColor: TVector;
    FLOSPrepared: Boolean;
    FLOSData: TLOSData;
    FLerpData: TFOWLerpData;
  public
    procedure PrepareLOS;
  end;
implementation


procedure TOSWContextHandle.dep_004C06C0; begin end;
procedure TOSWCadenceAbleComponent.DoProgress(const progressTime: TProgressTimes); begin end;
procedure TOSWUpdateAbleComponent.NotifyChange(Sender: TObject); begin end;
procedure TOSWBaseSceneObject.SetVisible(aValue: Boolean); begin end;
procedure TOSWBaseSceneObject.dep_004CC3B0; begin end;
procedure TOSWBaseSceneObject.dep_004C99A8; begin end;
procedure TOSWBaseSceneObject.dep_004CAB0C; begin end;
procedure TOSWBaseSceneObject.dep_004C99EC; begin end;
procedure TOSWBaseSceneObject.dep_004CA590; begin end;
procedure TOSWBaseSceneObject.dep_004CA690; begin end;
procedure TOSWBaseSceneObject.dep_004CA6AC; begin end;
procedure TOSWBaseSceneObject.dep_004CA740; begin end;
procedure TOSWBaseSceneObject.dep_004CA884; begin end;
function TOSWBaseSceneObject.RayCastIntersect(const rayStart, rayVector: TVector; intersectPoint: PVector;
  intersectNormal: PVector): Boolean; begin Result := False; end;
procedure TOSWBaseSceneObject.dep_004CA980; begin end;
procedure TOSWBaseSceneObject.dep_004C9EE4; begin end;
procedure TOSWBaseSceneObject.dep_004C9F04; begin end;
procedure TOSWBaseSceneObject.dep_004C9E8C; begin end;
procedure TOSWBaseSceneObject.dep_004C9A64; begin end;
procedure TOSWBaseSceneObject.dep_004CBBA0; begin end;
procedure TOSWBaseSceneObject.Remove(aChild: TOSWBaseSceneObject; keepChildren: Boolean); begin end;
procedure TOSWBaseSceneObject.dep_004CB90C; begin end;
procedure TOSWBaseSceneObject.dep_004C99F0; begin end;
procedure TOSWBaseSceneObject.dep_004C99F4; begin end;
procedure TOSWBaseSceneObject.BuildList(var rci: TRenderContextInfo); begin end;
procedure TOSWBaseSceneObject.dep_004CBD30; begin end;
procedure TOSWBaseSceneObject.dep_004CBF58; begin end;
procedure TOSWBaseSceneObject.dep_004CBFB4; begin end;
procedure TOSWBaseSceneObject.StructureChanged; begin end;
procedure TOSWBaseSceneObject.dep_004CB948; begin end;
procedure TOSWBaseSceneObject.TransformationChanged; begin end;
procedure TOSWBaseSceneObject.dep_004CC514; begin end;

function TOSWBaseSceneObject.GetHandle(var rci: TRenderContextInfo): Cardinal; begin Result := 0; end;
function TLOSCell.dep_00761FE4: Single; begin Result := 0; end;
procedure TLOSData.dep_00762B48; begin end;
procedure TOSWFOWRender.PrepareLOS;
var
  I: Integer;
  Lerp: TFOWLerp;
begin
  if FLOSPrepared or (FLOSData.FCount = 0) then Exit;
  FLOSData.dep_00762B48;
  for I := 0 to FLOSData.FCount - 1 do
  begin
    with FLOSData.FCells^[I] do
    begin
      FLastValue := FValue;
      FX := FMapX;
      FY := FMapY;
      FIndex := I;
    end;
    Lerp := FLerpData.FLerps^[I];
    Lerp.FX := FMapX;
    Lerp.FY := FMapY;
    Lerp.FTarget := FLOSData.FCells^[I].dep_00761FE4;
    Lerp.FCurrent := Lerp.FTarget;
    Lerp.FStart := Lerp.FTarget;
    Lerp := nil;
  end;
  FLOSPrepared := True;
end;
end.
