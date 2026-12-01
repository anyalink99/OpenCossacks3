unit GB00810B70_CL3;

{ XTerrain: TXTerrain.RayCastIntersect (VMT slot 25 override): marches the ray over the height field
  (bounded by the terrain plus its border on each side) in steps of twice the ray vector, refines the hit by
  bisection down to RayCastPrecision, and falls back to the closest point on the terrain outline when the ray
  leaves the terrain or every outline corner lies behind it. }

{$A4} { field alignment of the OSW scene units (see OSWSceneObjects.inc) }

interface

uses Classes, GC810B70_CL3;

type
  TAffineVector = array[0..2] of Single;
  TVector = array[0..3] of Single;
  PVector = ^TVector;
  TMatrix = array[0..3] of TVector;
  { ---- OSWScene / OSWObjects scene-object chain: reconstructed declarations (CL3, wave 5) ----
    TOSWBaseSceneObject (VMT 0x4C659C, size 0xA0, parent TOSWUpdateAbleComponent): GLScene TGLBaseSceneObject
    fields in GLScene order, offsets checked against the OSW code:
      ctor 0x4C96F4: FChildren(60) := nil, FObjectStyle(3C), FChanges(54), FPosition(44) FRotation(70)
      FDirection(48) FUp(4C) FScaling(50) := TOSWCoordinates.Create, FLocalMatrix(38) := GetMem(64) identity,
      FVisible(64) := True, FObjectsSorting(75), FVisibilityCulling(76), FTagObject(98) := nil, FTagFloat(9C) := 0;
      Destroy 0x4C980C frees FLocalMatrix, FGLObjectEffects(94), FGLBehaviours(90), FListHandle(40), the five
      coordinates, removes itself from FParent(58) (virtual Remove) and frees FChildren;
      Assign 0x4CAB18 copies FVisible, FShowAxes(6C), FObjectsSorting, FVisibilityCulling, FRotation, FScene(5C),
      the three events 78/80/88, behaviours/effects (GetBehaviours 0x4CC3E4 / GetEffects 0x4CC430 create 90/94 on
      demand), Tag and FTagFloat (9C);
      the events: 78 FOnProgress (GLScene), 80 fired by TransformationChanged 0x4CB8DC (slot 42, sets
      ocTransformation), 88 fired by StructureChanged 0x4CB85C (slot 40, sets ocStructure): OSW TNotifyEvent additions.
    Virtual slots 14..43 at their native VAs (as the accepted round-259 declaration), GLScene names where the slot is
    identified: SetVisible 14, GetHandle 19, RayCastIntersect 25, Remove 32, StructureChanged 40,
    TransformationChanged 42.
    TOSWCustomSceneObject (0x4C6DF8, 0xA8): FMaterial A0, FHint A4 (accepted round 259);
    TOSWImmaterialSceneObject (0x4C708C, 0xA8); TOSWCameraInvariantObject (0x4C73F0, 0xAC): FCamInvarianceMode A8
    (RTTI of TOSWDummyCube, ctor 0x4CEB94);
    TOSWDummyCube (0x8739A4, 0xC8): RTTI CubeSize B0, EdgeColor B4, VisibleAtRunTime B8, Amalgamate B9,
    OnVisibilityDetermination C0; ctor 0x8753B8: FCubeSize := 1, FEdgeColor := TOSWColor.Create, FGroupList(BC) :=
    TOSWVirtualHandle.Create; the 4 bytes at AC are read or written nowhere in the image (ctor, Destroy 0x875450,
    Assign 0x87548C, the DummyCube methods and TXTerrain, its only descendant): UNRESOLVED field, declared below
    with that note.
    ALIGNMENT: the native sizes are not rounded to 8 although the chain holds method pointers (TOSWCameraInvariantObject
    0xAC, TOSWDummyCube 0xC8 + TXTerrain fields from C8): dcc32 7 rounds such classes to 8 under A8 (measured: the
    probe compiler puts TOSWCameraInvariantObject at 0xB0), so these units were compiled with 4-byte field alignment;
    the including unit states $A4. }

  TProgressTimes = record
    deltaTime, newTime: Double;
  end;
  PMatrix = ^TMatrix;
  TOSWObjectStyle = (osDirectDraw, osDoesTemperWithColorsOrFaceWinding, osIgnoreDepthBuffer,
    osNoVisibilityCulling);
  TOSWObjectStyles = set of TOSWObjectStyle;
  TObjectChange = (ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure);
  TObjectChanges = set of TObjectChange;
  TOSWObjectsSorting = (osInherited, osNone, osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst);
  TOSWVisibilityCulling = (vcInherited, vcNone, vcObjectBased, vcHierarchical);
  TOSWProgressEvent = procedure(Sender: TObject; const deltaTime, newTime: Double) of object;
  TOSWCameraInvarianceMode = (cimNone, cimPosition, cimOrientation);

  TOSWCoordinates = class(TObject);       { OSWMisc (type reference) }
  TOSWListHandle = class(TObject);        { OSWContext (type reference) }
  TOSWVirtualHandle = class(TObject);     { _Unit100 (type reference) }
  TOSWColor = class(TObject);             { OSWTexture (type reference) }
  TOSWScene = class(TComponent);          { OSWScene (type reference) }
  TOSWBehaviours = class(TObject);        { OSWScene (type reference) }
  TOSWObjectEffects = class(TObject);     { OSWScene (type reference) }
  TOSWMaterial = class(TObject);          { OSWTexture (type reference) }
  TPersistentObjectList = class(TObject); { OSWPersistentClasses (type reference) }
  TRenderContextInfo = record end;        { OSWRenderContextInfo (type reference) }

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
    procedure dep_004C9A0C; virtual;                                { 36 }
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

  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  private
    FMaterial: TOSWMaterial;                        { A0 }
    FHint: string;                                  { A4 }
  end;

  TOSWImmaterialSceneObject = class(TOSWCustomSceneObject)
  end;

  TOSWSceneObject = class(TOSWImmaterialSceneObject)
  end;

  TOSWCameraInvariantObject = class(TOSWImmaterialSceneObject)
  private
    FCamInvarianceMode: TOSWCameraInvarianceMode;   { A8 }
  end;

  TOSWVisibilityDeterminationEvent = function(Sender: TObject; var rci: TRenderContextInfo): Boolean of object;

  TOSWDummyCube = class(TOSWCameraInvariantObject)
  private
    FUnresolvedAC: Integer;                         { AC  UNRESOLVED: 4 bytes no code reads or writes }
    FCubeSize: Single;                              { B0 }
    FEdgeColor: TOSWColor;                          { B4 }
    FVisibleAtRunTime, FAmalgamate: Boolean;        { B8, B9 }
    FGroupList: TOSWVirtualHandle;                  { BC }
    FOnVisibilityDetermination: TOSWVisibilityDeterminationEvent; { C0 }
  end;
  { ---- XTerrain.TXTerrain: reconstructed declaration (CL3, wave 5) ----
    VMT 0x80CB8C, size 0xF0, parent TOSWDummyCube. RTTI published: TerrainData C8 (TXTerrainData, read-only),
    HeightField CC (TXHeightField, read-only), TerrainSet D0 (write SetTerrainSet 0x80CFCC), Width D4 (write
    SetWidth 0x80CFB0), Height D8 (write SetHeight 0x80CFBC), ParentSceneObject DC (field/field), WaterManager E0
    (field/field), RayCastPrecision EC (Single, field/field). Unpublished: E4 = TXShaderLODList (ctor 0x80CD9C:
    TXShaderLODList.Create, freed by Destroy 0x80CF20), E8 = the TXTerrainBorders scene object (SetSize 0x80CF5C
    passes Max(Width, Height) to TXTerrainBorders.SetSizes 0x779344 = its fields 118/11C; 0x80CFE4 forwards the
    terrain set to 0x779370). ctor: FHeightField := TXHeightField.Create(Self), FTerrainData := TXTerrainData.Create,
    TerrainSet/Width/Height := 0, FRayCastPrecision := 0.1.
    Overrides (VMT): Create 11 (0x80CD9C), 18 (0x80CF1C), RayCastIntersect 25 (0x810B70); Destroy 0x80CF20.
    0x80FFE0 = height of the terrain surface at (X, Z) (static method, eax = Self, two Single stack params). }

  TXTerrainData = class(TObject);         { XTerrainData (type reference) }
  TXHeightField = class(TObject);         { XHeightField (type reference) }
  TXTerrainSet = class(TObject);          { _Unit268 (type reference) }
  TXWaterManager = class(TObject);        { XWaterManager (type reference) }
  TXShaderLODList = class(TObject);       { _Unit146 (type reference) }

  TXTerrainDataLite = class(TObject);     { _Unit266 (type reference) }
  TOSWHeightField = class(TOSWSceneObject); { OSWGraph (type reference) }
  TOSWFBOHandle = class(TObject);         { _Unit100 (type reference) }

  TXTerrain = class;

  { XTerrainBorders.TXTerrainBorders (VMT 0x778304, size 0x160, parent TOSWSceneObject; no InitTable, no own
    published properties, so the field names are descriptive). Layout from its code:
      ctor 0x7792A4: FUseDisplayLists(120) := True, FScaleU/FScaleV(154/158) := 0.5, FActive(15C) := True, then
        0x77848C: FBorderData[0..7] (A8..C4) := TXTerrainDataLite.Create (each linked back to Self with its own
        height callback 0x788AFC..0x788CBC), FBorderFields[0..7] (C8..E4) := AddNewChild(TOSWHeightField),
        FPatchChanged[0..7] (E8..EF), FPatchesBuilt(F0) := False, 0x77919C: FFBOHandles[0..7] (F4..110) :=
        TOSWFBOHandle.Create, FListHandles[0..11] (124..150) := nil, SetSizes(128.0, 16.0);
      SetSizes 0x779344: FSize(118) := ASize, FBorderWidth(11C) := ABorderWidth;
      0x7790E4/0x779370: FTerrain(114) is the owning TXTerrain (its Width D4 / Height D8, terrain set);
      Destroy 0x779318 -> 0x778FCC frees FBorderData and FListHandles, 0x779234 frees FFBOHandles;
      0x77CB30 creates the display lists of FListHandles on demand (TOSWListHandle) when FUseDisplayLists. }
  TXTerrainBorders = class(TOSWSceneObject)
  private
    FBorderData: array[0..7] of TXTerrainDataLite;   { A8 }
    FBorderFields: array[0..7] of TOSWHeightField;   { C8 }
    FPatchChanged: array[0..7] of Boolean;           { E8 }
    FPatchesBuilt: Boolean;                          { F0 }
    FFBOHandles: array[0..7] of TOSWFBOHandle;       { F4 }
    FTerrain: TXTerrain;                             { 114 }
    FSize: Single;                                   { 118 }
    FBorderWidth: Single;                            { 11C }
    FUseDisplayLists: Boolean;                       { 120 }
    FListHandles: array[0..11] of TOSWListHandle;    { 124 }
    FScaleU, FScaleV: Single;                        { 154, 158 }
    FActive: Boolean;                                { 15C }
  end;

  TXTerrain = class(TOSWDummyCube)
  private
    FTerrainData: TXTerrainData;            { C8 }
    FHeightField: TXHeightField;            { CC }
    FTerrainSet: TXTerrainSet;              { D0 }
    FWidth: Integer;                        { D4 }
    FHeight: Integer;                       { D8 }
    FParentSceneObject: TOSWBaseSceneObject; { DC }
    FWaterManager: TXWaterManager;          { E0 }
    FShaderLODList: TXShaderLODList;        { E4 }
    FTerrainBorders: TXTerrainBorders;      { E8 }
    FRayCastPrecision: Single;              { EC }
  public
    function dep_0080FFE0(X, Z: Single): Single;  { height at (X, Z) }
    function RayCastIntersect(const rayStart, rayVector: TVector; intersectPoint: PVector = nil;
      intersectNormal: PVector = nil): Boolean; override;
  published
    property TerrainData: TXTerrainData read FTerrainData;
    property HeightField: TXHeightField read FHeightField;
    property ParentSceneObject: TOSWBaseSceneObject read FParentSceneObject write FParentSceneObject;
    property WaterManager: TXWaterManager read FWaterManager write FWaterManager;
    property RayCastPrecision: Single read FRayCastPrecision write FRayCastPrecision;
  end;
function dep_004A3278(const V: TVector): Single;                      { VectorNorm }
function dep_004A6A5C(V: Single): Integer;                            { Round }
function dep_004A36CC(const V: TVector; Factor: Single): TVector;     { VectorScale }
procedure dep_004A2188(var V: TAffineVector; const X, Y, Z: Single); { SetVector }
function dep_004A215C(const V: TVector): TAffineVector;               { AffineVectorFromVector }
function dep_004A2504(const V1, V2: TAffineVector): TAffineVector;    { VectorSubtract }
function dep_004A3528(const V1, V2: TAffineVector): Single;           { VectorAngleCosine }
function dep_004A238C(const V1, V2: TVector): TVector;                { VectorAdd }
procedure dep_004A5B0C(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector;
  var Closest0, Closest1: TAffineVector);                             { SegmentSegmentClosestPoint }
function dep_004A5AD4(const Point, SegmentStart, SegmentStop: TAffineVector): Single; { PointSegmentDistance }
function dep_004A21E8(X, Y, Z, W: Single): TVector;                   { VectorMake }
procedure dep_004A35F4(var V: TVector; Factor: Single);               { ScaleVector }
function dep_004A3224(const V: TVector): Single;                      { VectorLength }
function dep_0050FBA0(Value, Low, High: Integer): Boolean;            { InRange }

implementation

function dep_004A3278(const V: TVector): Single; begin Result := 0; end;
function dep_004A6A5C(V: Single): Integer; begin Result := 0; end;
function dep_004A36CC(const V: TVector; Factor: Single): TVector; begin end;
procedure dep_004A2188(var V: TAffineVector; const X, Y, Z: Single); begin end;
function dep_004A215C(const V: TVector): TAffineVector; begin end;
function dep_004A2504(const V1, V2: TAffineVector): TAffineVector; begin end;
function dep_004A3528(const V1, V2: TAffineVector): Single; begin Result := 0; end;
function dep_004A238C(const V1, V2: TVector): TVector; begin end;
procedure dep_004A5B0C(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector;
  var Closest0, Closest1: TAffineVector); begin end;
function dep_004A5AD4(const Point, SegmentStart, SegmentStop: TAffineVector): Single; begin Result := 0; end;
function dep_004A21E8(X, Y, Z, W: Single): TVector; begin end;
procedure dep_004A35F4(var V: TVector; Factor: Single); begin end;
function dep_004A3224(const V: TVector): Single; begin Result := 0; end;
function dep_0050FBA0(Value, Low, High: Integer): Boolean; begin Result := False; end;

function TXTerrain.dep_0080FFE0(X, Z: Single): Single; begin Result := 0; end;
procedure TOSWCadenceAbleComponent.DoProgress(const progressTime: TProgressTimes); begin end;
procedure TOSWUpdateAbleComponent.NotifyChange(Sender: TObject); begin end;
procedure TOSWBaseSceneObject.SetVisible(aValue: Boolean); begin end;
procedure TOSWBaseSceneObject.dep_004CC3B0; begin end;
procedure TOSWBaseSceneObject.dep_004C99A8; begin end;
procedure TOSWBaseSceneObject.dep_004CAB0C; begin end;
procedure TOSWBaseSceneObject.dep_004C99EC; begin end;
function TOSWBaseSceneObject.GetHandle(var rci: TRenderContextInfo): Cardinal; begin Result := 0; end;
procedure TOSWBaseSceneObject.dep_004CA590; begin end;
procedure TOSWBaseSceneObject.dep_004CA690; begin end;
procedure TOSWBaseSceneObject.dep_004CA6AC; begin end;
procedure TOSWBaseSceneObject.dep_004CA740; begin end;
procedure TOSWBaseSceneObject.dep_004CA884; begin end;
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
procedure TOSWBaseSceneObject.dep_004C9A0C; begin end;
procedure TOSWBaseSceneObject.dep_004CBD30; begin end;
procedure TOSWBaseSceneObject.dep_004CBF58; begin end;
procedure TOSWBaseSceneObject.dep_004CBFB4; begin end;
procedure TOSWBaseSceneObject.StructureChanged; begin end;
procedure TOSWBaseSceneObject.dep_004CB948; begin end;
procedure TOSWBaseSceneObject.TransformationChanged; begin end;
procedure TOSWBaseSceneObject.dep_004CC514; begin end;
function TOSWBaseSceneObject.RayCastIntersect(const rayStart, rayVector: TVector; intersectPoint: PVector;
  intersectNormal: PVector): Boolean; begin Result := False; end;


function TXTerrain.RayCastIntersect(const rayStart, rayVector: TVector;
  intersectPoint: PVector; intersectNormal: PVector): Boolean;
var
  d: Single;
  allBehind: Boolean;
  h: Single;
  halfW, halfH: Integer;
  w, hh: Integer;
  p, prevP, step, longStep, farP: TVector;
  best, c0, c1: TAffineVector;
  corners: array[0..3] of TAffineVector;
  i: Integer;
begin
  Result := True;
  if dep_004A3278(rayVector) < dep_008F5CC4 then Exit;
  w := dep_004A6A5C(FTerrainBorders.FSize * 2) + FWidth;
  hh := dep_004A6A5C(FTerrainBorders.FSize * 2) + FHeight;
  halfW := w div 2;
  halfH := hh div 2;
  longStep := dep_004A36CC(rayVector, 2);
  p := rayStart;
  prevP := p;
  dep_004A2188(corners[0], dep_008F5CC4, 0, dep_008F5CC4);
  dep_004A2188(corners[1], w - dep_008F5CC4, 0, dep_008F5CC4);
  dep_004A2188(corners[2], w - dep_008F5CC4, 0, hh - dep_008F5CC4);
  dep_004A2188(corners[3], dep_008F5CC4, 0, hh - dep_008F5CC4);
  for i := 0 to 3 do
  begin
    corners[i][0] := corners[i][0] - halfW;
    corners[i][2] := corners[i][2] - halfH;
    corners[i][1] := dep_0080FFE0(corners[i][0], corners[i][2]);
  end;
  if dep_0080FFE0(rayStart[0], rayStart[2]) < rayStart[1] then
    d := 1
  else
    d := -1;
  while True do
  begin
    allBehind := True;
    for i := 0 to 3 do
      if dep_004A3528(dep_004A215C(rayVector), dep_004A2504(corners[i], dep_004A215C(p))) > 0 then
        allBehind := False;
    if allBehind then
    begin
      Result := False;
      if intersectPoint = nil then Exit;
      d := 3.4e38;
      farP := dep_004A238C(prevP, step);
      for i := 0 to 3 do
      begin
        dep_004A5B0C(corners[i], corners[(i + 1) mod 4], dep_004A215C(prevP), dep_004A215C(farP), c0, c1);
        if dep_004A5AD4(c0, dep_004A215C(prevP), dep_004A215C(farP)) < d then
        begin
          d := dep_004A5AD4(c0, dep_004A215C(prevP), dep_004A215C(farP));
          best := c0;
        end;
      end;
      intersectPoint^ := dep_004A21E8(best[0], best[1], best[2], 0);
      Exit;
    end;
    h := dep_0080FFE0(p[0], p[2]);
    if (h - p[1]) * d >= 0 then
    begin
      if intersectPoint = nil then Exit;
      step := dep_004A36CC(longStep, -0.5);
      while dep_004A3224(step) >= FRayCastPrecision do
      begin
        h := dep_0080FFE0(p[0], p[2]);
        if (h - p[1]) * d <= 0 then
        begin
          dep_004A35F4(step, -1);
          d := -d;
        end;
        if dep_0050FBA0(dep_004A6A5C(p[0]) + halfW, 0, w) and dep_0050FBA0(dep_004A6A5C(-p[2]) + halfH, 0, hh) then
        begin
          p := dep_004A238C(p, step);
          dep_004A35F4(step, 0.5);
        end
        else
          Break;
      end;
      if dep_0050FBA0(dep_004A6A5C(p[0]) + halfW, 0, w) and dep_0050FBA0(dep_004A6A5C(-p[2]) + halfH, 0, hh) then
      begin
        intersectPoint^ := p;
        Exit;
      end;
      Result := False;
      d := 3.4e38;
      for i := 0 to 3 do
      begin
        dep_004A5B0C(corners[i], corners[(i + 1) mod 4], dep_004A215C(rayStart), dep_004A215C(p), c0, c1);
        if dep_004A5AD4(c0, dep_004A215C(rayStart), dep_004A215C(p)) < d then
        begin
          d := dep_004A5AD4(c0, dep_004A215C(rayStart), dep_004A215C(p));
          best := c0;
        end;
      end;
      intersectPoint^ := dep_004A21E8(best[0], best[1], best[2], 0);
      Exit;
    end;
    prevP := p;
    p := dep_004A238C(p, longStep);
  end;
  Result := False;
end;

end.
