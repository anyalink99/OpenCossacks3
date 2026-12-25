unit XLODActor;
{$I oc3.inc}

{ Port of the native unit XLODActor (0x00560AEC..0x00567538): the LOD actor TXLODActor (VMT 0x560418,
  InstanceSize 0x1E0, parent XBaseActor.TXBaseActor), its actor collections TXLODActorCollection (one per named
  actor, each a list of LOD levels with an optional octree and imposter builder) and the LOD levels
  TXLODActorItem (distance range, mesh objects shared through XMeshObjectsLibrary, tangent space options).
  Ported from this repository's decomp/ recovery (template bodies) and the disassembly of decomp/game-g/cossacks.exe.
  Field order and types follow the class witness of this unit (decomp/experiments, wave4-cmw-part6); offsets of the
  32-bit game in braces. Fields are public: XLODProxyActor, XLODActorLibrary, XSpacePartition and XDScriptProject
  read and write them directly. Names used by those units are kept (FDistance2 = squared camera distance,
  FLODLevel/FLODLinks/FLibItem = AAGroup/AAGroups/LibItemOwner, FFrameScale = ScaleFrames).
  Virtual overrides carry the name of the slot's introducing method (Sub_<VA of the introducer>), routines without a
  recovered name are Sub_<own VA>.
  All routines are ported (bundle bodies checked against the disassembly where the recovery was ambiguous). }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWGeometry, OSWMisc, OSWPersistentClasses, OSWVectorLists, OSWScene,
  OSWTexture, OSWVectorFileObjects, OSWOctree, OSWImposter, OSWSerializer, XBaseActor, XShaderLOD,
  XMeshObjectsLibrary, XLightShader;

type
  TXLODActor = class;
  TXLODActorCollection = class;

  { the pool mode of the meshes / materials (names cXShaderLODChildPooledNames, 0x008F6184) }
  TXPoolOption = (poNone, poLibMat, poFull);

  { the hit triangle of a LOD ray cast (the octree triangle info) }
  TXLODPickInfo = TOctreeTriangleInfo;
  PXLODPickInfo = ^TXLODPickInfo;

  { one LOD level of an actor collection (class at 0x55FF98, InstanceSize 0x88) }
  TXLODActorItem = class(TObject)
  public
    FOwner: TXLODActorCollection;                { 04 }
    FIndex: Integer;                             { 08 }
    FFileName: AnsiString;                       { 0C mesh objects file }
    FDimensions: TVector;                        { 10 }
    FDimensionsValid: Boolean;                   { 20 }
    FMinimum: TAffineVector;                     { 24 }
    FMaximum: TAffineVector;                     { 30 }
    FBoundsValid: Boolean;                       { 3C }
    FCenter: TAffineVector;                      { 40 }
    FCenterValid: Boolean;                       { 4C }
    FDistanceMin: Single;                        { 50 }
    FDistanceMin2: Single;                       { 54 }
    FDistanceMax: Single;                        { 58 }
    FDistanceMax2: Single;                       { 5C }
    FMeshData: TXMeshObjectsData;                { 60 shared mesh objects (XMeshObjectsLibrary) }
    FMeshDataOwned: Boolean;                     { 64 created by this item (not found in the library) }
    FFrameScale: Integer;                        { 68 ScaleFrames }
    FTangentSpace: Boolean;                      { 6C }
    FTangentSpaceFake: Boolean;                  { 6D }
    FBinormalsTexCoordIndex: Integer;            { 70 }
    FTangentsTexCoordIndex: Integer;             { 74 }
    FWeightsTexCoordIndex: Integer;              { 78 }
    FMatIndicesTexCoordIndex: Integer;           { 7C }
    FTangentSpaceFileName: AnsiString;           { 80 }
    FShaderLODFallback: Boolean;                 { 84 set by 0x5671B0 when the shader LOD cannot hold the bones }
    FFrameInterpolation: TActorFrameInterpolation; { 85 }
    constructor Create(AOwner: TXLODActorCollection);                           { 0x560AF4 }
    destructor Destroy; override;                                               { 0x560BA4 }
    procedure SetDistanceMin(const Value: Single);                              { 0x560BD8 }
    procedure SetDistanceMax(const Value: Single);                              { 0x560C00 }
    procedure Sub_00560C28;                                                     { clean the mesh items }
    procedure Sub_00560C3C(var R: TVector);                                     { dimensions }
    procedure Sub_00560CD4;                                                     { compute the bounds }
    procedure Sub_00560F50(var AMin, AMax: TAffineVector);                      { bounds }
    procedure Sub_00560F80(Frame: Integer; var AMin, AMax: TAffineVector);      { bounds of a frame }
    function Sub_005610D0: TAffineVector;                                       { maximum }
    procedure Sub_005610F8(var V: TAffineVector);                               { center }
    procedure Sub_0056119C(const AFileName: AnsiString);                        { load the mesh objects file }
    procedure Sub_00561200(const AFileName: AnsiString; AStream: TStream);      { load the mesh objects stream }
    function Sub_00561528: TObject;                                             { first morphable mesh object }
    procedure Sub_0056157C;                                                     { invalidate }
    function Sub_00561594(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean;
    property DistanceMin: Single read FDistanceMin write SetDistanceMin;
    property DistanceMax: Single read FDistanceMax write SetDistanceMax;
    property ScaleFrames: Integer read FFrameScale write FFrameScale;
    property FrameInterpolation: TActorFrameInterpolation read FFrameInterpolation write FFrameInterpolation;
  end;

  { the LOD levels of one named actor (class at 0x560260, InstanceSize 0x2C) }
  TXLODActorCollection = class(TObject)
  public
    FOwner: TXLODActor;                          { 04 }
    FName: AnsiString;                           { 08 }
    FItems: TPersistentObjectList;               { 0C TXLODActorItem }
    FIndex: Integer;                             { 10 }
    FOctree: TOctree;                            { 14 }
    FPrepared: Boolean;                          { 18 }
    FImposterBuilder: TOSWStaticImposterBuilder; { 1C }
    FImpostored: Boolean;                        { 20 }
    FImposterFrame: Integer;                     { 24 }
    FCollisionMeshIndex: Integer;                { 28 }
    constructor Create(AOwner: TXLODActor);                                     { 0x561754 }
    destructor Destroy; override;                                               { 0x5617B0 }
    function Sub_005617EC(Node: TOSWParserStruct): Boolean;                     { load 'LODList.items' }
    function Sub_00561B80(Node: TOSWParserStruct): Boolean;                     { save }
    procedure Sub_00562260;                                                     { clear }
    function Sub_005622B0: TXLODActorItem;                                      { add an item }
    function Sub_005622DC(Index, Range: Integer): TXLODActorItem;               { item with the largest range }
    function Sub_0056233C(Index: Integer): TXLODActorItem;                      { item or nil }
    function Sub_00562358(const Distance2: Single): Integer;                    { LOD of a distance }
    function Sub_00562394(const Distance2: Single): Integer;                    { LOD of a pool distance }
    function Sub_005623E0(const DMin, DMax: Single): TXLODActorItem;            { item with that range }
    function Sub_00562434: Integer;                                             { count }
    procedure Sub_0056243C;                                                     { clean all items }
    function Sub_00562470: TVector;                                             { dimensions of LOD 0 }
    procedure Sub_005624AC(var AMin, AMax: TAffineVector);                      { bounds of LOD 0 }
    procedure Sub_005624F4(Frame: Integer; var AMin, AMax: TAffineVector);      { bounds of a frame of LOD 0 }
    function Sub_00562544(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean;
    procedure Sub_00562570(TreeDepth: Integer);                                 { build the octree }
    procedure Sub_00562618;                                                     { free the octree }
    function Sub_0056262C(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector;
      Triangle: PXLODPickInfo): Boolean;
    function Sub_0056276C(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean;
    function Sub_00562878(const RayStart, RayVector: TVector; const Velocity, Radius: Single;
      IntersectPoint, IntersectNormal: PVector): Boolean;
    procedure Sub_00562988(Value: Boolean);                                     { SetImpostored }
    property Name: AnsiString read FName write FName;
    property Count: Integer read Sub_00562434;
  end;

  TXLODActor = class(TXBaseActor)
  public
    FActors: TPersistentObjectList;              { 158 TXLODActorCollection }
    FActorIndex: Integer;                        { 15C }
    FLODIndex: Integer;                          { 160 }
    FDistance2: Single;                          { 164 squared distance to the camera }
    FDistanceMax: Single;                        { 168 }
    FDistanceMax2: Single;                       { 16C }
    FCurrentItem: TXLODActorItem;                { 170 }
    FLibActorName: AnsiString;                   { 174 }
    FFileNameTransformationFrameList: AnsiString; { 178 }
    FMeshObjectsLibrary: TXMeshObjectsLibrary;   { 17C }
    FHorizonRadiusFactor: Single;                { 180 }
    FSortID: Integer;                            { 184 }
    FMeshPooled: Boolean;                        { 188 }
    FMeshChildPooled: TXPoolOption;              { 189 }
    FMeshPoolMinDist: Single;                    { 18C }
    FMeshPoolMinDist2: Single;                   { 190 }
    FMeshPoolMaxDist: Single;                    { 194 }
    FMeshPoolMaxDist2: Single;                   { 198 }
    FMeshPoolMinDistIM2: Single;                 { 19C }
    FMeshPoolMaxDistIM2: Single;                 { 1A0 }
    FMeshChildPoolMaxDist: Single;               { 1A4 }
    FMeshChildPoolMaxDist2: Single;              { 1A8 }
    FShaderLODList: TXShaderLODList;             { 1AC }
    FShaderLODChecked: Boolean;                  { 1B0 }
    FDynamicUniforms: TXDynamicUniforms;         { 1B4 }
    FLODLevel: Integer;                          { 1B8 AAGroup }
    FLODLinks: TPersistentObjectList;            { 1BC AAGroups: the actors of the other LOD levels }
    FLibItem: TObject;                           { 1C0 LibItemOwner (TXLODActorLibItem) }
    FCustomExtents: Boolean;                     { 1C4 }
    FCustomExtentsMin: TAffineVector;            { 1C8 }
    FCustomExtentsMax: TAffineVector;            { 1D4 }
  protected
    function GetHandleList: TPersistentObjectList; override;                    { slot E4, 0x565788 }
  public
    constructor Create(AOwner: TComponent); override;                           { 0x562AC8 }
    destructor Destroy; override;                                               { 0x562CB8 }
    procedure Assign(Source: TPersistent); override;                            { 0x562D18 }
    procedure Sub_004C99A8; override;                                           { slot 40, 0x565500 }
    function Sub_004CAB0C: AnsiString; override;                                { slot 44, 0x567350 }
    function Sub_004CA690: TVector; override;                                   { slot 54, 0x56507C }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; renderSelf, renderChildren: Boolean); override; { slot 98, 0x56596C }
    function Sub_00509C98: TMeshObjectList; override;                     { slot BC, 0x5657EC mesh objects }
    procedure Sub_00509ABC; override;                                           { slot C4, 0x5650AC auto centering }
    procedure Sub_00509B78; override;                                           { slot C8, 0x565208 auto scaling }
    procedure Sub_00509408(const AFileName: String); override;                  { slot CC, 0x562EC0 LoadFromFile }
    procedure Sub_00509468(const AFileName: String; AStream: TStream); override; { slot D0, 0x562F24 LoadFromStream }
    procedure Sub_0050956C(const AFileName: String); override;                  { slot D4, 0x564518 SaveToFile }
    procedure Sub_005095CC(const AFileName: String; AStream: TStream); override; { slot D8, 0x56457C SaveToStream }
    procedure Sub_00562EC0(const AFileName: String);                            { = slot CC (own VA) }
    procedure Sub_00564518(const AFileName: String);                            { = slot D4 (own VA) }
    procedure Sub_00562BA8;                                                     { defaults }
    procedure Sub_00562C8C;                                                     { free the actor collections }
    procedure Sub_005644B0(const AFileName: AnsiString);                        { load the transformation frames }
    procedure Sub_005652FC;                                                     { colors present }
    function GetLODCount: Integer;                                              { 0x565538 }
    function GetActorCount: Integer;                                            { 0x56554C }
    procedure SetActorIndex(Value: Integer);                                    { 0x565560 }
    function GetActorName: AnsiString;                                          { 0x565570 }
    procedure SetActorName(const Value: AnsiString);                            { 0x5655A0 }
    procedure SetLODIndex(Value: Integer);                                      { 0x5655E8 }
    function Sub_005655F8: TXLODActorCollection;                                { add a collection }
    procedure Sub_00565624;                                                     { delete all collections }
    function Sub_0056566C(Index: Integer): Boolean;                             { valid actor index }
    function Sub_00565688(Actor, LOD: Integer): Boolean;                        { valid actor/LOD index }
    function GetCurrentLODActorCollection: TXLODActorCollection;                { 0x5656C0 }
    procedure Sub_005656E8(Range: Integer);                                     { select the widest LOD }
    function GetCurrentLODActorItem: TXLODActorItem;                            { 0x565734 }
    function Sub_005657B0(Actor, LOD: Integer): TMeshObjectList;          { mesh objects of a LOD }
    function Sub_00565814: TXMeshObjectsData;                                   { mesh data of the current LOD }
    procedure SetDistanceMax(const Value: Single);                              { 0x565834 }
    procedure SetMeshPoolMinDist(const Value: Single);                          { 0x565864 }
    procedure SetMeshPoolMaxDist(const Value: Single);                          { 0x565894 }
    procedure SetMeshChildPoolMaxDist(const Value: Single);                     { 0x5658C4 }
    function Sub_005658F4(Index: Integer): TXLODActorCollection;                { collection by index }
    function Sub_00565904(const AName: AnsiString): TXLODActorCollection;       { collection by name }
    function Sub_00565958(Actor, LOD: Integer): TXLODActorItem;                 { item }
    procedure Sub_00565974(var rci: TRenderContextInfo);                        { render }
    procedure Sub_00565A0C(var rci: TRenderContextInfo);                        { prepare the LODs }
    procedure Sub_00565BB0(var rci: TRenderContextInfo);
    function Sub_00565C90(Actor: Integer; const RayStart, RayVector: TVector;
      IntersectPoint, IntersectNormal: PVector): Boolean;
    function Sub_00565CC0(Actor: Integer; const RayStart, RayVector: TVector;
      IntersectPoint, IntersectNormal: PVector; Triangle: PXLODPickInfo): Boolean;
    function Sub_00565D14(Actor: Integer; const RayStart, RayVector: TVector;
      IntersectPoint, IntersectNormal: PVector): Boolean;
    function Sub_00565D64(Actor: Integer; const RayStart, RayVector: TVector; const Velocity, Radius: Single;
      IntersectPoint, IntersectNormal: PVector): Boolean;
    function Sub_00565DBC(Actor: Integer; AMaterial: TObject): TImposter;      { imposter of an actor }
    function Sub_00565E2C(AImposter: TImposter): Single;                        { imposter radius }
    procedure Sub_00565E18(AImposter: TImposter);                               { release an imposter }
    procedure Sub_00565E68(var rci: TRenderContextInfo; AImposter: TImposter);  { render into an imposter }
    procedure Sub_00566078(var rci: TRenderContextInfo; Count: Integer);        { begin a pooled batch }
    procedure Sub_005661A0(var rci: TRenderContextInfo; var M: TMatrix);        { add to the pooled batch }
    procedure Sub_00566E78(var rci: TRenderContextInfo);                        { flush the pooled batch }
    procedure Sub_00567064;                                                     { pool distances }
    procedure Sub_00567298(AShader: TObject);                                   { check the shader LODs }
    procedure Sub_005673D0;                                                     { release the imposters }
    procedure Sub_00567430;                                                     { maximum distance }
    procedure Sub_005674DC;                                                     { forget the current item }
    property Actors: TPersistentObjectList read FActors;
    property CurrentItem: TXLODActorItem read GetCurrentLODActorItem;
  published
    property ActorIndex: Integer read FActorIndex write SetActorIndex;
    property ActorCount: Integer read GetActorCount;
    property ActorName: AnsiString read GetActorName write SetActorName;
    property LODIndex: Integer read FLODIndex write SetLODIndex;
    property LODCount: Integer read GetLODCount;
    property DistanceMax: Single read FDistanceMax write SetDistanceMax;
    property LibActorName: AnsiString read FLibActorName write FLibActorName;
    property MeshObjectsLibrary: TXMeshObjectsLibrary read FMeshObjectsLibrary write FMeshObjectsLibrary;
    property HorizonRadiusFactor: Single read FHorizonRadiusFactor write FHorizonRadiusFactor;
    property SortID: Integer read FSortID write FSortID;
    property MeshPooled: Boolean read FMeshPooled write FMeshPooled;
    property MeshChildPooled: TXPoolOption read FMeshChildPooled write FMeshChildPooled;
    property MeshPoolMinDist: Single read FMeshPoolMinDist write SetMeshPoolMinDist;
    property MeshPoolMaxDist: Single read FMeshPoolMaxDist write SetMeshPoolMaxDist;
    property MeshChildPoolMaxDist: Single read FMeshChildPoolMaxDist write SetMeshChildPoolMaxDist;
  published
    property ShaderLODList: TXShaderLODList read FShaderLODList;
    property DynamicUniforms: TXDynamicUniforms read FDynamicUniforms;
    property LibItemOwner: TObject read FLibItem write FLibItem;
  published
    property DirectLODIndex: Integer read FLODIndex write FLODIndex;
    property DirectActorIndex: Integer read FActorIndex write FActorIndex;
    property SqrDistanceToCamera: Single read FDistance2 write FDistance2;
    property DistanceMax2: Single read FDistanceMax2;
    property CurrentLODActorItem: TXLODActorItem read GetCurrentLODActorItem;
    property CurrentLODActorCollection: TXLODActorCollection read GetCurrentLODActorCollection;
    property FileNameTransformationFrameList: AnsiString read FFileNameTransformationFrameList write FFileNameTransformationFrameList;
    property MeshPoolMinDist2: Single read FMeshPoolMinDist2;
    property MeshPoolMaxDist2: Single read FMeshPoolMaxDist2;
    property MeshPoolMinDistIM2: Single read FMeshPoolMinDistIM2;
    property MeshPoolMaxDistIM2: Single read FMeshPoolMaxDistIM2;
    property MeshChildPoolMaxDist2: Single read FMeshChildPoolMaxDist2;
    property AAGroup: Integer read FLODLevel write FLODLevel;
    property AAGroups: TPersistentObjectList read FLODLinks;
  end;

var
  { 0x008F6328: the mesh data of the pooled batch being built (0x566078 .. 0x566E78) }
  G008F6328: TXMeshObjectsData;

{ 0x560AEC }
function Sub_00560AEC: TXMeshObjectsData;

implementation

uses
  D7Compare, OSWApplicationFileIO, debug, GameUnit352, OSWOpenGL, OSWXOpenGL;

const
  { 0x008F6318: the names of TImposterOption written/read under 'ImposterOptions' }
  cXImposterOptionNames: array[TImposterOption] of AnsiString = ('impoBlended', 'impoAlphaTest',
    'impoPerspectiveCorrection', 'impoRotated');

function Sub_00560AEC: TXMeshObjectsData;
begin
  Result := G008F6328;
end;

{ ================================================================================================================ }
{ TXLODActorItem }

constructor TXLODActorItem.Create(AOwner: TXLODActorCollection);
begin
  FOwner := AOwner;
  FDistanceMin := 0.0;
  FDistanceMin2 := FDistanceMin * FDistanceMin;
  FDistanceMax := 1000.0;
  FDistanceMax2 := FDistanceMax * FDistanceMax;
  FFrameInterpolation := TActorFrameInterpolation(0);
  FIndex := 0;
  FDimensionsValid := False;
  FBoundsValid := False;
  FCenterValid := False;
  FMeshData := XMeshObjectsLibrary.Sub_0055B60C;
  FMeshDataOwned := False;
  FFrameScale := 1;
  FTangentSpace := False;
  FTangentSpaceFake := False;
  FBinormalsTexCoordIndex := 1;
  FTangentsTexCoordIndex := 2;
  FWeightsTexCoordIndex := 4;
  FMatIndicesTexCoordIndex := 5;
  FTangentSpaceFileName := '';
  FShaderLODFallback := False;
end;

destructor TXLODActorItem.Destroy;
begin
  FMeshData.Sub_0055B740;          { release the shared mesh data }
  inherited;
end;

procedure TXLODActorItem.SetDistanceMin(const Value: Single);
begin
  if FDistanceMin = Value then Exit;
  FDistanceMin := Value;
  FDistanceMin2 := Sqr(Value);
end;

procedure TXLODActorItem.SetDistanceMax(const Value: Single);
begin
  if FDistanceMax = Value then Exit;
  FDistanceMax := Value;
  FDistanceMax2 := Sqr(Value);
end;

procedure TXLODActorItem.Sub_00560C28;
begin
  if not FMeshDataOwned then Exit;
  FMeshData.FItems.Clean;          { VMT slot 0x4C of the list = Clean (0x89E1A0) }
end;

procedure TXLODActorItem.Sub_00560C3C(var R: TVector);
var
  A, B: TAffineVector;
begin
  if not FDimensionsValid then
  begin
    Sub_00560F50(A, B);
    FDimensions[0] := Sub_004A6C14(Abs(A[0]), Abs(B[0]));
    FDimensions[1] := Sub_004A6C14(Abs(A[1]), Abs(B[1]));
    FDimensions[2] := Sub_004A6C14(Abs(A[2]), Abs(B[2]));
    FDimensionsValid := True;
  end;
  Sub_004A229C(R, FDimensions);
end;

procedure TXLODActorItem.Sub_00560CD4;
var
  G: TXLODActor;
  R: TAffineVector;
begin
  if FOwner.FOwner.FCustomExtents then
  begin
    FMinimum := FOwner.FOwner.FCustomExtentsMin;
    FMaximum := FOwner.FOwner.FCustomExtentsMax;
  end
  else if FMeshData.FMeshObjects.Count = 0 then
  begin
    Sub_004A2188(FMinimum, -0.5, -0.5, -0.5);
    Sub_004A2188(FMaximum, 0.5, 0.5, 0.5);
  end
  else if (FMeshData.FMeshObjects.Sub_004FB2F0(0) is TSkinnedMeshObject) and
          (TSkinnedMeshObject(FMeshData.FMeshObjects.Sub_004FB2F0(0)).FFrameCount > 0) then
    TSkinnedMeshObject(FMeshData.FMeshObjects.Sub_004FB2F0(0)).Sub_00505D98(
      TSkinnedMeshObject(FMeshData.FMeshObjects.Sub_004FB2F0(0)).FFrameCount - 1, FMinimum, FMaximum)
  else if (FOwner.FOwner.FReference = aarMorph) and
          (FMeshData.FMeshObjects.Sub_004FB2F0(0) is TMorphableMeshObject) and
          (TMorphableMeshObject(FMeshData.FMeshObjects.Sub_004FB2F0(0)).FMorphTargets.Count > 0) then
    with TMorphableMeshObject(FMeshData.FMeshObjects.Sub_004FB2F0(0)).FMorphTargets do
    begin
      Sub_004FB73C(Count - 1).Sub_004F74E0;
      Sub_004A21B4(Self.FMinimum, Sub_004FB73C(Count - 1).FExtentMin);
      Sub_004A21B4(Self.FMaximum, Sub_004FB73C(Count - 1).FExtentMax);
    end
  else
    FMeshData.FMeshObjects.Sub_004FB2F0(0).Sub_004F74D4(FMinimum, FMaximum);
  G := FOwner.FOwner;
  if (G.FReference = aarTransform) and (G.FTransformationFrameList.Sub_004F8010 > 0) then
    { the game computes the transformed extents and drops them (FMinimum/FMaximum stay as they are) }
    if G.GetIdentityTLFFrame = -1 then
    begin
      R := Sub_004A4910(FMinimum, G.Sub_005530DC(G.FTransformationFrameList.Sub_004F8010 - 1));
      R := Sub_004A4910(FMaximum, G.Sub_005530DC(G.FTransformationFrameList.Sub_004F8010 - 1));
    end
    else
    begin
      R := Sub_004A4910(FMinimum, G.Sub_005530DC(G.FTransformationFrameList.Sub_004F8010 - 2));
      R := Sub_004A4910(FMaximum, G.Sub_005530DC(G.FTransformationFrameList.Sub_004F8010 - 2));
    end;
  FBoundsValid := True;
end;

procedure TXLODActorItem.Sub_00560F50(var AMin, AMax: TAffineVector);
begin
  if not FBoundsValid then
    Sub_00560CD4;
  Sub_004A21B4(AMin, FMinimum);
  Sub_004A21B4(AMax, FMaximum);
end;

procedure TXLODActorItem.Sub_00560F80(Frame: Integer; var AMin, AMax: TAffineVector);
var
  K: Integer;
  W: TMorphableMeshObject;
  B: TMeshObject;
begin
  Sub_004A2188(AMin, 3.4E38, 3.4E38, 3.4E38);
  Sub_004A2188(AMax, 1.5E-45, 1.5E-45, 1.5E-45);
  if FMeshData.FMeshObjects.Count = 0 then
  begin
    Sub_004A2188(AMin, -0.5, -0.5, -0.5);
    Sub_004A2188(AMax, 0.5, 0.5, 0.5);
  end
  else
  begin
    K := Frame div FFrameScale;
    if FMeshData.FMeshObjects.Sub_004FB2F0(0) is TSkinnedMeshObject then
      TSkinnedMeshObject(FMeshData.FMeshObjects.Sub_004FB2F0(0)).Sub_00505D98(K, AMin, AMax)
    else if FMeshData.FMeshObjects.Sub_004FB2F0(0) is TMorphableMeshObject then
    begin
      W := TMorphableMeshObject(FMeshData.FMeshObjects.Sub_004FB2F0(0));
      W.FMorphTargets.Sub_004FB73C(K).Sub_004F74E0;
      Sub_004A21B4(AMin, W.FMorphTargets.Sub_004FB73C(K).FExtentMin);
      Sub_004A21B4(AMax, W.FMorphTargets.Sub_004FB73C(K).FExtentMax);
    end
    else
    begin
      B := FMeshData.FMeshObjects.Sub_004FB2F0(0);
      B.Sub_004F74E0;
      Sub_004A21B4(AMin, B.FExtentMin);
      Sub_004A21B4(AMax, B.FExtentMax);
    end;
  end;
end;

function TXLODActorItem.Sub_005610D0: TAffineVector;
begin
  if not FBoundsValid then
    Sub_00560CD4;
  Result := FMaximum;
end;

procedure TXLODActorItem.Sub_005610F8(var V: TAffineVector);
var
  I, N: Integer;
begin
  if not FCenterValid then
  begin
    V := NullVector;
    N := 0;
    for I := 0 to FMeshData.FMeshObjects.Count - 1 do
      FMeshData.FMeshObjects.Sub_004FB2F0(I).Sub_004F7514(V, N);
    if N > 0 then
      Sub_004A35D4(V, 1 / N);
    Sub_004A21B4(FCenter, V);
    FCenterValid := True;
  end;
  Sub_004A21B4(V, FCenter);
end;

procedure TXLODActorItem.Sub_0056119C(const AFileName: AnsiString);
var
  S: TStream;
begin
  if not OSWApplicationFileIO.Sub_004C3618(AFileName) then Exit;
  S := OSWApplicationFileIO.Sub_004C32FC(AFileName, $20, False);
  try
    Sub_00561200(AFileName, S);
  finally
    S.Free;
  end;
end;

procedure TXLODActorItem.Sub_00561200(const AFileName: AnsiString; AStream: TStream);
var
  A: TXLODActor;
  O: TVectorFile;
begin
  if AFileName <> '' then
  begin
    A := FOwner.FOwner;
    A.SetActorIndex(FOwner.FIndex);
    A.SetLODIndex(FIndex);
    Sub_0056157C;
    FMeshData.Sub_0055B740;
    FMeshData := A.FMeshObjectsLibrary.Sub_0055B850(AFileName);
    FMeshDataOwned := False;
    if FMeshData = nil then
    begin
      FMeshData := A.FMeshObjectsLibrary.Sub_0055B884(A, AFileName);
      FMeshDataOwned := True;
      if A.FMeshPooled and NotTrue(A.FMeshPoolMinDist > FDistanceMin) then
        FMeshData.FMeshObjects.Field20 := 1
      else
        FMeshData.FMeshObjects.Field20 := 0;
      if (FFrameInterpolation = afpSkin) or (FFrameInterpolation = afpLSkin) then
        FMeshData.FMeshObjects.Field20 := 2;
      if A.FUseMeshMaterials then
        A.SetMaterialLibrary(A.Material.FMaterialLibrary);
      O := TVectorFileClass(Sub_004F7094.Sub_004F722C(AFileName)).Create(A);
      try
        O.ResourceName := AFileName;
        O.Sub_00509210(A.FNormalsOrientation);
        O.FDefaultModeValue := FFrameScale;
        if A.Scene <> nil then
          A.Scene.Sub_004CFEF4;
        try
          O.LoadFromStream(AStream);
        finally
          if A.Scene <> nil then
            A.Scene.Sub_004CFEF8;
        end;
      finally
        O.Free;
      end;
      if FTangentSpace and GL_ARB_vertex_program then
      begin
        FMeshData.FMeshObjects.Sub_004FB178(FBinormalsTexCoordIndex);
        FMeshData.FMeshObjects.Sub_004FB1A4(FTangentsTexCoordIndex);
        if FTangentSpaceFake or (FMeshData.FMeshObjects.Field20 = 0) or (Length(FTangentSpaceFileName) > 0) then
          FMeshData.FMeshObjects.Sub_004FB150
        else
          FMeshData.FMeshObjects.Sub_004FB128;
      end;
      if (FMeshData.FMeshObjects.Field20 = 2) and GL_ARB_vertex_program then
      begin
        FMeshData.FMeshObjects.Sub_004FB1D0(FWeightsTexCoordIndex);
        FMeshData.FMeshObjects.Sub_004FB214(FMatIndicesTexCoordIndex);
      end;
    end;
    if FMeshData = nil then
      FMeshData := XMeshObjectsLibrary.Sub_0055B60C;
    FMeshData.Sub_0055B730;
    FFileName := AFileName;
  end;
end;

function TXLODActorItem.Sub_00561528: TObject;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FMeshData.FMeshObjects.Count - 1 do
    if FMeshData.FMeshObjects.Sub_004FB2F0(I) is TMorphableMeshObject then
    begin
      Result := FMeshData.FMeshObjects.Sub_004FB2F0(I);
      Break;
    end;
end;

procedure TXLODActorItem.Sub_0056157C;
begin
  Sub_00560C28;
  FDimensionsValid := False;
  FBoundsValid := False;
  FCenterValid := False;
end;

function TXLODActorItem.Sub_00561594(const RayStart, RayVector: TVector;
  IntersectPoint, IntersectNormal: PVector): Boolean;
var
  L: TAffineVectorList;
  D, Best: Single;
  A2, B2, V1, V2: TVector;
  I: Integer;
begin
  L := FMeshData.FMeshObjects.Sub_004FB3F0(nil, nil);
  try
    Sub_004A229C(A2, FOwner.FOwner.Sub_004CA4D8(RayStart));
    Sub_004A229C(B2, FOwner.FOwner.Sub_004CA4D8(RayVector));
    Best := -1;
    I := 0;
    while I < L.Count do
    begin
      if Sub_004A758C(A2, B2, L.List^[I], L.List^[I + 1], L.List^[I + 2], @V1, @V2) then
      begin
        D := Sub_004A396C(A2, V1);
        if (D < Best) or (Best < 0) then
        begin
          Best := D;
          if IntersectPoint <> nil then IntersectPoint^ := V1;
          if IntersectNormal <> nil then IntersectNormal^ := V2;
        end;
      end;
      Inc(I, 3);
    end;
  finally
    L.Free;
  end;
  Result := Best >= 0;
  if Result then
  begin
    if IntersectPoint <> nil then
      Sub_004A229C(IntersectPoint^, FOwner.FOwner.Sub_004CA518(IntersectPoint^));
    if IntersectNormal <> nil then
    begin
      Sub_004A229C(IntersectNormal^, FOwner.FOwner.Sub_004CA518(IntersectNormal^));
      if Ord(FOwner.FOwner.NormalsOrientation) = 1 then
        Sub_004A35B4(IntersectNormal^);
    end;
  end;
end;

{ ================================================================================================================ }
{ TXLODActorCollection }

constructor TXLODActorCollection.Create(AOwner: TXLODActor);
begin
  FOwner := AOwner;
  FItems := TPersistentObjectList.Create;
  FIndex := 0;
  FOctree := nil;
  FPrepared := False;
  FImposterBuilder := nil;
  FImpostored := False;
  FImposterFrame := 0;
end;

destructor TXLODActorCollection.Destroy;
begin
  Sub_00562260;
  FItems.Free;
  FImposterBuilder.Free;
  inherited;
end;

function TXLODActorCollection.Sub_005617EC(Node: TOSWParserStruct): Boolean;
var
  Item: TXLODActorItem;
  N: TOSWParserStruct;
  S: AnsiString;
  X, Y: Single;
  I, V: Integer;
  B: Boolean;
begin
  Result := False;
  if Node = nil then Exit;
  for I := 0 to Node.Sub_008959B0 - 1 do
  begin
    N := Node.Sub_00895D5C(I);
    X := 0;
    Y := 0;
    if N.Sub_00895F10(X, 'DistanceMin') and N.Sub_00895F10(Y, 'DistanceMax') then
    begin
      Item := Sub_005623E0(X, Y);
      if Item = nil then
      begin
        Item := Sub_005622B0;
        Item.SetDistanceMin(X);
        Item.SetDistanceMax(Y);
      end;
      V := 1;
      N.Sub_00895E58(V, 'ScaleFrames');
      Item.FFrameScale := V;
      S := '';
      N.Sub_00895F6C(S, 'FrameInterpolation');
      Item.FFrameInterpolation := TActorFrameInterpolation(OSWSerializer.Sub_00895358(G008F5DF4, S,
        Ord(Item.FFrameInterpolation)));
      B := False;
      N.Sub_00895DFC(B, 'TangentSpace');
      Item.FTangentSpace := B;
      B := False;
      N.Sub_00895DFC(B, 'TangentSpaceFake');
      Item.FTangentSpaceFake := B;
      V := 1;
      N.Sub_00895E58(V, 'BinormalsTexCoordIndex');
      Item.FBinormalsTexCoordIndex := V;
      V := 2;
      N.Sub_00895E58(V, 'TangentsTexCoordIndex');
      Item.FTangentsTexCoordIndex := V;
      V := 4;
      N.Sub_00895E58(V, 'WeightsTexCoordIndex');
      Item.FWeightsTexCoordIndex := V;
      V := 5;
      N.Sub_00895E58(V, 'MatIndicesTexCoordIndex');
      Item.FMatIndicesTexCoordIndex := V;
      S := '';
      N.Sub_00895F6C(S, 'TangentSpaceFileName');
      Item.FTangentSpaceFileName := S;
      S := '';
      N.Sub_00895F6C(S, 'MeshObjects.LoadFromFile');
      if OSWApplicationFileIO.Sub_004C3618(S) then
        Item.Sub_0056119C(S);
    end;
  end;
  FPrepared := False;
  Result := True;
end;

function TXLODActorCollection.Sub_00561B80(Node: TOSWParserStruct): Boolean;
var
  S: AnsiString;
  I: Integer;
  Root, N3, W, Z: TOSWParserStruct;
  E: TXLODActorItem;
  Opts: TImposterOptions;
begin
  Result := False;
  if Node <> nil then
  begin
    Root := Node;
    Root.Sub_008971C4('Name', FName);
    Node := Node.Sub_00895430('LODList.Items');
    for I := 0 to Sub_00562434 - 1 do
    begin
      W := Node.Sub_00895430(IntToStr(I));
      E := Sub_0056233C(I);
      W.Sub_008970B0('ScaleFrames', E.FFrameScale);
      W.Sub_0089713C('DistanceMin', E.FDistanceMin);
      W.Sub_0089713C('DistanceMax', E.FDistanceMax);
      W.Sub_008971C4('FrameInterpolation', G008F5DF4[Ord(E.FFrameInterpolation)]);
      W.Sub_00896E90('TangentSpace', E.FTangentSpace);
      W.Sub_00896E90('TangentSpaceFake', E.FTangentSpaceFake);
      W.Sub_008970B0('BinormalsTexCoordIndex', E.FBinormalsTexCoordIndex);
      W.Sub_008970B0('TangentsTexCoordIndex', E.FTangentsTexCoordIndex);
      W.Sub_008970B0('WeightsTexCoordIndex', E.FWeightsTexCoordIndex);
      W.Sub_008970B0('MatIndicesTexCoordIndex', E.FMatIndicesTexCoordIndex);
      W.Sub_008971C4('TangentSpaceFileName', E.FTangentSpaceFileName);
      W.Sub_008971C4('MeshObjects.LoadFromFile', E.FFileName);
    end;
    W := Root.Sub_00895430('ImposterBuilder');
    W.Sub_00896E90('Impostored', FImpostored);
    W.Sub_008970B0('ImposterFrame', FImposterFrame);
    if FImposterBuilder <> nil then
    begin
      W.Sub_008970B0('SampleSize', FImposterBuilder.SampleSize);
      W.Sub_0089713C('SamplingRatioBias', FImposterBuilder.SamplingRatioBias);
      if FImposterBuilder.Coronas.Count > 0 then
        W.Sub_008970B0('Samples', FImposterBuilder.Coronas.Sub_0055E6AC(0).Samples);
      N3 := W.Sub_00895430('Coronas');
      for I := 0 to FImposterBuilder.Coronas.Count - 1 do
      begin
        Z := N3.Sub_00895430('*');
        Z.Sub_0089713C('Elevation', FImposterBuilder.Coronas.Sub_0055E6AC(I).Elevation);
        Z.Sub_008970B0('Samples', FImposterBuilder.Coronas.Sub_0055E6AC(I).Samples);
      end;
      W.Sub_008970B0('Lighting', Ord(FImposterBuilder.Lighting));
      W.Sub_0089713C('SamplesAlphaScale', FImposterBuilder.SamplesAlphaScale);
      W.Sub_00896F1C('BackColor', FImposterBuilder.BackColor.FColor, 4);
      W.Sub_00897600('BuildOffset', FImposterBuilder.BuildOffset.Sub_00890C98, 3);
      Opts := FImposterBuilder.ImposterOptions;
      W.Sub_00898178('ImposterOptions', cXImposterOptionNames, Opts, 1);
      W.Sub_008970B0('ImposterReference', Ord(FImposterBuilder.ImposterReference));
      W.Sub_0089713C('AlphaTreshold', FImposterBuilder.AlphaTreshold);
      S := cOSWTextureCompressionNames[FImposterBuilder.Compression];
      W.Sub_008971C4('Compression', S);
      S := cGLMagFilterNames[FImposterBuilder.MagFilter];
      W.Sub_008971C4('MagFilter', S);
      S := cGLMinFilterNames[FImposterBuilder.MinFilter];
      W.Sub_008971C4('MinFilter', S);
      W.Sub_0089713C('MinDistance', FImposterBuilder.MinDistance);
    end;
    Result := True;
  end;
end;

procedure TXLODActorCollection.Sub_00562260;
var
  I: Integer;
begin
  Sub_00562618;
  if FImposterBuilder <> nil then
    FImposterBuilder.Sub_0055DEC4;
  for I := Sub_00562434 - 1 downto 0 do
  begin
    FItems.Sub_0089DF30(I).Destroy;
    FItems.Sub_0089DE54(I);
  end;
  FPrepared := False;
end;

function TXLODActorCollection.Sub_005622B0: TXLODActorItem;
begin
  Result := TXLODActorItem.Create(Self);
  Result.FIndex := FItems.Sub_0089DD90(Result);
  FPrepared := False;
end;

function TXLODActorCollection.Sub_005622DC(Index, Range: Integer): TXLODActorItem;
var
  E, I: Integer;
  Best: Single;
begin
  Result := TXLODActorItem(FItems.List^[Index]);
  Best := Result.FDistanceMax2;
  E := Range + Index;
  if E >= FItems.Count then
    E := FItems.Count - 1;
  for I := Index + 1 to E do
    if Best <= TXLODActorItem(FItems.List^[I]).FDistanceMin2 then
    begin
      Result := TXLODActorItem(FItems.List^[I]);
      Best := Result.FDistanceMax2;
    end;
end;

function TXLODActorCollection.Sub_0056233C(Index: Integer): TXLODActorItem;
begin
  if (Index >= 0) and (Index < FItems.Count) then
    Result := TXLODActorItem(FItems.List^[Index])
  else
    Result := nil;
end;

function TXLODActorCollection.Sub_00562358(const Distance2: Single): Integer;
var
  I: Integer;
begin
  Result := FItems.Count - 1;
  for I := FItems.Count - 1 downto 0 do
    if Distance2 >= TXLODActorItem(FItems.List^[I]).FDistanceMin2 then
    begin
      Result := I;
      Break;
    end;
end;

function TXLODActorCollection.Sub_00562394(const Distance2: Single): Integer;
var
  I, N: Integer;
begin
  N := FItems.Count - 1;
  Result := N;
  for I := N downto 0 do
    if (Distance2 >= FOwner.FMeshPoolMinDist2) and (Distance2 >= TXLODActorItem(FItems.List^[I]).FDistanceMin2) then
    begin
      Result := I;
      Break;
    end;
end;

function TXLODActorCollection.Sub_005623E0(const DMin, DMax: Single): TXLODActorItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Sub_00562434 - 1 do
    if (DMin = TXLODActorItem(FItems.List^[I]).FDistanceMin) and
       (DMax = TXLODActorItem(FItems.List^[I]).FDistanceMax) then
    begin
      Result := Sub_0056233C(I);
      Break;
    end;
end;

function TXLODActorCollection.Sub_00562434: Integer;
begin
  Result := FItems.Count;
end;

procedure TXLODActorCollection.Sub_0056243C;
var
  I: Integer;
begin
  for I := 0 to Sub_00562434 - 1 do
    TXLODActorItem(FItems.Sub_0089DF30(I)).Sub_00560C28;
  FPrepared := False;
end;

function TXLODActorCollection.Sub_00562470: TVector;
begin
  if FItems.Count > 0 then
    TXLODActorItem(FItems.List^[0]).Sub_00560C3C(Result)
  else
    Sub_004A225C(Result, 0.5, 0.5, 0.5, 0);
end;

procedure TXLODActorCollection.Sub_005624AC(var AMin, AMax: TAffineVector);
begin
  if FItems.Count > 0 then
    TXLODActorItem(FItems.List^[0]).Sub_00560F50(AMin, AMax)
  else
  begin
    Sub_004A2188(AMin, -0.5, -0.5, -0.5);
    Sub_004A2188(AMax, 0.5, 0.5, 0.5);
  end;
end;

procedure TXLODActorCollection.Sub_005624F4(Frame: Integer; var AMin, AMax: TAffineVector);
begin
  if FItems.Count > 0 then
    TXLODActorItem(FItems.List^[0]).Sub_00560F80(Frame, AMin, AMax)
  else
  begin
    Sub_004A2188(AMin, -0.5, -0.5, -0.5);
    Sub_004A2188(AMax, 0.5, 0.5, 0.5);
  end;
end;

function TXLODActorCollection.Sub_00562544(const RayStart, RayVector: TVector;
  IntersectPoint, IntersectNormal: PVector): Boolean;
begin
  if FItems.Count > 0 then
    Result := TXLODActorItem(FItems.List^[0]).Sub_00561594(RayStart, RayVector, IntersectPoint, IntersectNormal)
  else
    Result := False;
end;

procedure TXLODActorCollection.Sub_00562570(TreeDepth: Integer);
var
  O: TAffineVectorList;
  A, B: TAffineVector;
  L: TOctree;
begin
  if Sub_00562434 > 0 then
  begin
    if FOctree = nil then
      FOctree := TOctree.Create;
    Sub_005624AC(A, B);
    O := TXLODActorItem(FItems.Sub_0089DF30(FCollisionMeshIndex)).FMeshData.FMeshObjects.Sub_004FB3F0(nil, nil);
    try
      L := FOctree;
      L.Sub_004F4248;
      L.Sub_004F4410(A, B, O, TreeDepth);
    finally
      O.Free;
    end;
  end;
end;

procedure TXLODActorCollection.Sub_00562618;
begin
  FOctree.Free;
  FOctree := nil;
end;

function TXLODActorCollection.Sub_0056262C(const RayStart, RayVector: TVector;
  IntersectPoint, IntersectNormal: PVector; Triangle: PXLODPickInfo): Boolean;
var
  V1, V2: TVector;
  I: Integer;
begin
  debug.Sub_008CE250(FOctree <> nil, 'Octree must have been prepared and setup before use.');
  Sub_004A229C(V1, FOwner.Sub_004CA4D8(RayStart));
  Sub_004A229C(V2, FOwner.Sub_004CA4D8(RayVector));
  Result := FOctree.Sub_004F49C4(V1, V2, IntersectPoint, IntersectNormal, POctreeTriangleInfo(Triangle));
  if Result then
  begin
    if IntersectPoint <> nil then
      Sub_004A229C(IntersectPoint^, FOwner.Sub_004CA518(IntersectPoint^));
    if IntersectNormal <> nil then
    begin
      Sub_004A229C(IntersectNormal^, FOwner.Sub_004CA518(IntersectNormal^));
      if Ord(FOwner.NormalsOrientation) = 1 then
        Sub_004A35B4(IntersectNormal^);
    end;
    if Triangle <> nil then
      for I := 0 to 2 do
        Sub_004A21B4(Triangle^.Vertex[I], FOwner.Sub_004CA538(Triangle^.Vertex[I]));
  end;
end;

function TXLODActorCollection.Sub_0056276C(const RayStart, RayVector: TVector;
  IntersectPoint, IntersectNormal: PVector): Boolean;
var
  A, B: TVector;
begin
  debug.Sub_008CE250(FOctree <> nil, 'Octree must have been prepared and setup before use.');
  Sub_004A229C(A, FOwner.Sub_004CA4D8(RayStart));
  Sub_004A229C(B, FOwner.Sub_004CA4D8(RayVector));
  Result := FOctree.Sub_004F49C4(A, B, IntersectPoint, IntersectNormal, nil);
  if Result then
  begin
    if IntersectPoint <> nil then
      Sub_004A229C(IntersectPoint^, FOwner.Sub_004CA518(IntersectPoint^));
    if IntersectNormal <> nil then
    begin
      Sub_004A229C(IntersectNormal^, FOwner.Sub_004CA518(IntersectNormal^));
      if Ord(FOwner.NormalsOrientation) = 1 then
        Sub_004A35B4(IntersectNormal^);
    end;
  end;
end;

function TXLODActorCollection.Sub_00562878(const RayStart, RayVector: TVector; const Velocity, Radius: Single;
  IntersectPoint, IntersectNormal: PVector): Boolean;
var
  A, B: TVector;
begin
  debug.Sub_008CE250(FOctree <> nil, 'Octree must have been prepared and setup before use.');
  Sub_004A229C(A, FOwner.Sub_004CA4D8(RayStart));
  Sub_004A229C(B, FOwner.Sub_004CA4D8(RayVector));
  Result := FOctree.Sub_004F4B74(A, B, Velocity, Radius, IntersectPoint, IntersectNormal);
  if Result then
  begin
    if IntersectPoint <> nil then
      Sub_004A229C(IntersectPoint^, FOwner.Sub_004CA518(IntersectPoint^));
    if IntersectNormal <> nil then
    begin
      Sub_004A229C(IntersectNormal^, FOwner.Sub_004CA518(IntersectNormal^));
      if Ord(FOwner.NormalsOrientation) = 1 then
        Sub_004A35B4(IntersectNormal^);
    end;
  end;
end;

procedure TXLODActorCollection.Sub_00562988(Value: Boolean);
begin
  if Value = FImpostored then Exit;
  if Value then
  begin
    FImpostored := True;
    FImposterFrame := 0;
    if FImposterBuilder <> nil then
    begin
      FImposterBuilder.Sub_0055DEC4;
      FImposterBuilder.Free;
      FImposterBuilder := nil;
    end;
    FImposterBuilder := TOSWStaticImposterBuilder.Create(FOwner);
    FImposterBuilder.PixelBuffer := FOwner.FMeshObjectsLibrary.FPixelBuffer;
    FImposterBuilder.SampleSize := $40;
    FImposterBuilder.SamplingRatioBias := 1.5;
    if FImposterBuilder.Coronas.Count > 0 then
    begin
      FImposterBuilder.Coronas.Sub_0055E6AC(0).Elevation := 0;
      FImposterBuilder.Coronas.Sub_0055E6AC(0).Samples := 8;
    end;
    FImposterBuilder.Lighting := siblLocalLighting;
    FImposterBuilder.SamplesAlphaScale := 1;
    FImposterBuilder.BackColor.FColor := clrTransparent;
    FImposterBuilder.BuildOffset.Sub_00890C7C(NullVector);
    FImposterBuilder.ImposterOptions := [impoAlphaTest, impoRotated];
    FImposterBuilder.ImposterReference := TImposterReference(0);
    FImposterBuilder.AlphaTreshold := 0.3;
    FImposterBuilder.Compression := tcNone;
    FImposterBuilder.MagFilter := maLinear;
    FImposterBuilder.MinFilter := miLinear;
    FImposterBuilder.MinDistance := 0;
  end
  else
  begin
    FImpostored := False;
    if FImposterBuilder <> nil then
    begin
      FImposterBuilder.Sub_0055DEC4;
      FImposterBuilder.Free;
      FImposterBuilder := nil;
    end;
  end;
end;

{ ================================================================================================================ }
{ TXLODActor }

constructor TXLODActor.Create(AOwner: TComponent);
begin
  FLODLevel := -1;
  FCustomExtents := False;
  Sub_004A2188(FCustomExtentsMin, -0.5, -0.5, -0.5);
  Sub_004A2188(FCustomExtentsMax, 0.5, 0.5, 0.5);
  FActors := TPersistentObjectList.Create;
  FLODLinks := TPersistentObjectList.Create;
  inherited Create(AOwner);
  Sub_00509C08;                    { VMT slot B4 }
  Sub_00562BA8;
  Animations := TXAnimations.Create;
  Material.FRegUserEnabled := False;
  Material.FNotifyTexEnabled := False;
end;

procedure TXLODActor.Sub_00562BA8;
begin
  FActorIndex := 0;
  FLODIndex := 0;
  FCurrentItem := nil;
  FDistance2 := 0;
  SetDistanceMax(50.0);
  FHorizonRadiusFactor := 1.0;
  FSortID := 0;
  FMeshPooled := False;
  FMeshChildPooled := poNone;
  FMeshPoolMinDist := 0;
  FMeshPoolMinDist2 := 0;
  FMeshPoolMaxDist := 0;
  FMeshPoolMaxDist2 := 0;
  FMeshPoolMinDistIM2 := 0;
  FMeshPoolMaxDistIM2 := 0;
  FMeshChildPoolMaxDist := 0;
  FMeshChildPoolMaxDist2 := 0;
  if FShaderLODList = nil then
    FShaderLODList := TXShaderLODList.Create;
  FShaderLODList.Sub_00546B10;
  if FDynamicUniforms = nil then
    FDynamicUniforms := TXDynamicUniforms.Create;
  TXDynamicUniforms(FDynamicUniforms).Sub_008590D4;
  FShaderLODChecked := False;
end;

procedure TXLODActor.Sub_00562C8C;
begin
  if FActors = nil then Exit;
  Sub_00565624;
  FActors.Destroy;
  FActors := nil;
end;

destructor TXLODActor.Destroy;
begin
  Animations.Destroy;
  Sub_00562C8C;
  FShaderLODList.Destroy;
  FDynamicUniforms.Destroy;
  FLODLinks.Free;
  inherited Destroy;
end;

procedure TXLODActor.Assign(Source: TPersistent);
var
  Src: TXLODActor;
begin
  inherited Assign(Source);
  if Source is TXLODActor then
  begin
    Src := TXLODActor(Source);
    FActors.Assign(Src.FActors);
    FActorIndex := Src.FActorIndex;
    FLODIndex := Src.FLODIndex;
    FCurrentItem := Src.FCurrentItem;
    FDistance2 := Src.FDistance2;
    Animations.Assign(Src.Animations);
    SetDistanceMax(Src.FDistanceMax);
    FHorizonRadiusFactor := Src.FHorizonRadiusFactor;
    FSortID := Src.FSortID;
    FMeshPooled := Src.FMeshPooled;
    FMeshChildPooled := Src.FMeshChildPooled;
    FMeshPoolMinDist := Src.FMeshPoolMinDist;
    FMeshPoolMinDist2 := Src.FMeshPoolMinDist2;
    FMeshPoolMaxDist := Src.FMeshPoolMaxDist;
    FMeshPoolMaxDist2 := Src.FMeshPoolMaxDist2;
    FMeshPoolMinDistIM2 := Src.FMeshPoolMinDistIM2;
    FMeshPoolMaxDistIM2 := Src.FMeshPoolMaxDistIM2;
    FMeshChildPoolMaxDist := Src.FMeshChildPoolMaxDist;
    FMeshChildPoolMaxDist2 := Src.FMeshChildPoolMaxDist2;
    FShaderLODList.Sub_00546A88(Src.FShaderLODList);
    TXDynamicUniforms(FDynamicUniforms).Sub_00858E88(TXDynamicUniforms(Src.FDynamicUniforms));
    FShaderLODChecked := Src.FShaderLODChecked;
    FLODLevel := Src.FLODLevel;
    FCustomExtents := Src.FCustomExtents;
    FCustomExtentsMin := Src.FCustomExtentsMin;
    FCustomExtentsMax := Src.FCustomExtentsMax;
  end;
end;

procedure TXLODActor.Sub_00509408(const AFileName: String);
var
  S: TStream;
begin
  if not OSWApplicationFileIO.Sub_004C3618(AFileName) then Exit;
  S := OSWApplicationFileIO.Sub_004C32FC(AFileName, $20, False);
  try
    Sub_00509468(AFileName, S);
  finally
    S.Free;
  end;
end;

procedure TXLODActor.Sub_00562EC0(const AFileName: String);
begin
  Sub_00509408(AFileName);
end;

procedure TXLODActor.Sub_00564518(const AFileName: String);
begin
  Sub_0050956C(AFileName);
end;

procedure TXLODActor.Sub_00509468(const AFileName: String; AStream: TStream);
var
  Doc: TOSWParserEx;
  Node, LN, Cor, P1: TOSWParserStruct;
  LODIdx, ActorIdx, CurFrame, StartFr, EndFr, I, J: Integer;
  CurDelta, F: Single;
  S1, S2, S: AnsiString;
  B: Boolean;
  O1: TMeshAutoCenterings;
  O2: TXActorOptions;
  O3: TXBaseActorRenderOptimizeOptions;
  O4: TOSWObjectStyles;
  Opts: TImposterOptions;
  V4: TVector;
  V3: TAffineVector;
  Item: TXLODActorCollection;
begin
  if AStream = nil then Exit;
  Sub_00565624;
  Sub_00509C08;
  Sub_00562BA8;
  S1 := '';
  S2 := '';
  FFileNameTransformationFrameList := '';
  LODIdx := 0;
  ActorIdx := 0;
  CurFrame := 0;
  CurDelta := 0;
  StartFr := 0;
  EndFr := 0;
  Doc := TOSWParserEx.Create;
  Doc.Sub_0089917C(AStream);
  Node := Doc.Sub_008990A4(0);
  if Node <> nil then
  begin
    F := 1;
    Node.Sub_00895F10(F, 'HorizonRadiusFactor');
    FHorizonRadiusFactor := F;
    I := 0;
    Node.Sub_00895E58(I, 'SortID');
    FSortID := I;
    B := False;
    Node.Sub_00895DFC(B, 'CustomExtents');
    FCustomExtents := B;
    if FCustomExtents then
    begin
      Sub_004A2188(V3, -0.5, -0.5, -0.5);
      Node.Sub_008977B8(@V3, 'CustomExtentsMin', 3);
      FCustomExtentsMin := V3;
      Sub_004A2188(V3, 0.5, 0.5, 0.5);
      Node.Sub_008977B8(@V3, 'CustomExtentsMax', 3);
      FCustomExtentsMax := V3;
    end;
    B := False;
    Node.Sub_00895DFC(B, 'MeshPooled');
    FMeshPooled := B;
    S := '';
    Node.Sub_00895F6C(S, 'MeshChildPooled');
    FMeshChildPooled := TXPoolOption(OSWSerializer.Sub_00895358(cXShaderLODChildPooledNames, S, Ord(FMeshChildPooled)));
    F := 0;
    Node.Sub_00895F10(F, 'MeshPoolMinDist');
    SetMeshPoolMinDist(F);
    F := 0;
    Node.Sub_00895F10(F, 'MeshPoolMaxDist');
    SetMeshPoolMaxDist(F);
    F := 0;
    Node.Sub_00895F10(F, 'MeshChildPoolMaxDist');
    SetMeshChildPoolMaxDist(F);
    FShaderLODChecked := False;
    FShaderLODList.Sub_00546B10;
    if Node.Sub_008959F8('MatPooled') = nil then
      FShaderLODList.Sub_00546DBC(Node.Sub_008959F8('ShaderLODList'))
    else
    begin
      B := False;
      Node.Sub_00895DFC(B, 'MatPooled');
      FShaderLODList.FEnabled := B;
      S := '';
      Node.Sub_00895F6C(S, 'MatChildPooled');
      FShaderLODList.FChildPooled := OSWSerializer.Sub_00895358(cXShaderLODChildPooledNames, S,
        FShaderLODList.FChildPooled);
      if FShaderLODList.FEnabled then
      begin
        FShaderLODList.Sub_00546B28;
        F := 0;
        Node.Sub_00895F10(F, 'MatPoolMinDist');
        FShaderLODList.Sub_00546B1C(0).MinDist := F;
        FShaderLODList.Sub_00546B1C(0).MinDistIM := F;
        F := 0;
        Node.Sub_00895F10(F, 'MatPoolMaxDist');
        FShaderLODList.Sub_00546B1C(0).MaxDist := F;
        FShaderLODList.Sub_00546B1C(0).MaxDistIM := F;
        FShaderLODList.Sub_00546B1C(0).ShaderID := -1;
        FShaderLODList.Sub_00546B1C(0).ShaderIDIM := -2;
      end;
      F := 0;
      Node.Sub_00895F10(F, 'MatChildPoolMaxDist');
      FShaderLODList.Sub_005469B4(F);
      FShaderLODList.Sub_00546C34;
    end;
    TXDynamicUniforms(FDynamicUniforms).Sub_00859044(Node.Sub_008959F8('DynamicUniforms'));
    F := 100;
    Node.Sub_00895F10(F, 'DistanceMax');
    SetDistanceMax(F);
    F := 0;
    Node.Sub_00895F10(F, 'RollAngle');
    RollAngle := F;
    F := 0;
    Node.Sub_00895F10(F, 'PitchAngle');
    PitchAngle := F;
    F := 0;
    Node.Sub_00895F10(F, 'TurnAngle');
    TurnAngle := F;
    B := False;
    Node.Sub_00895DFC(B, 'ShowAxes');
    ShowAxes := B;
    I := 0;
    Node.Sub_00895E58(I, 'Tag');
    Tag := I;
    F := 0;
    Node.Sub_00895F10(F, 'TagFloat');
    TagFloat := F;
    S := '';
    Node.Sub_00895F6C(S, 'VisibilityCulling');
    VisibilityCulling := TOSWVisibilityCulling(OSWSerializer.Sub_00895358(cOSWVisibilityCullingNames, S,
      Ord(VisibilityCulling)));
    B := False;
    Node.Sub_00895DFC(B, 'Visible');
    Visible := B;
    S := '';
    Node.Sub_00895F6C(S, 'NormalsOrientation');
    NormalsOrientation := TMeshNormalsOrientation(OSWSerializer.Sub_00895358(G008F5DEC, S, Ord(FNormalsOrientation)));
    S := '';
    Node.Sub_00895F6C(S, 'ObjectsSorting');
    ObjectsSorting := TOSWObjectsSorting(OSWSerializer.Sub_00895358(cOSWObjectsSortingNames, S, Ord(ObjectsSorting)));
    S := '';
    Node.Sub_00895F6C(S, 'AnimationMode');
    FAnimationMode := TActorAnimationMode(OSWSerializer.Sub_00895358(G008F5D44, S, Ord(FAnimationMode)));
    I := 0;
    Node.Sub_00895E58(I, 'CurrentFrame');
    CurFrame := I;
    F := 0;
    Node.Sub_00895F10(F, 'CurrentFrameDelta');
    CurDelta := F;
    I := 0;
    Node.Sub_00895E58(I, 'StartFrame');
    StartFr := I;
    I := 0;
    Node.Sub_00895E58(I, 'EndFrame');
    EndFr := I;
    S := '';
    Node.Sub_00895F6C(S, 'FrameInterpolation');
    FFrameInterpolation := TActorFrameInterpolation(OSWSerializer.Sub_00895358(G008F5DF4, S,
      Ord(FFrameInterpolation)));
    I := 100;
    Node.Sub_00895E58(I, 'Interval');
    FInterval := I;
    FOrignInterval := I;
    S := '';
    Node.Sub_00895F6C(S, 'Reference');
    FReference := TActorAnimationReference(OSWSerializer.Sub_00895358(G008F5DDC, S, Ord(FReference)));
    B := False;
    Node.Sub_00895DFC(B, 'UseMeshMaterials');
    UseMeshMaterials := B;
    B := True;
    Node.Sub_00895DFC(B, 'IgnoreMissingTextures');
    FIgnoreMissingTextures := B;
    I := 0;
    Node.Sub_00895E58(I, 'LODIndex');
    LODIdx := I;
    I := 0;
    Node.Sub_00895E58(I, 'ActorIndex');
    ActorIdx := I;
    O1 := [];
    LN := Node.Sub_008959F8('AutoCentering');
    if LN <> nil then
      for I := 0 to LN.Sub_008959B0 - 1 do
        if OSWSerializer.Sub_00895398(G008F5E04, LN.Sub_00895D5C(I), J) then
          Include(O1, TMeshAutoCentering(J));
    FAutoCentering := O1;
    V4 := YHmgVector;
    Node.Sub_00896550(V4, 'Direction', 3);
    FDirection.Sub_00890CD0(V4);
    V4 := NullHmgVector;
    V4[2] := -1;
    Node.Sub_00896550(V4, 'Up', 3);
    FUp.Sub_00890CD0(V4);
    V4 := NullHmgVector;
    Node.Sub_00896550(V4, 'Position', 3);
    FPosition.Sub_00890CD0(V4);
    V4 := XYZWHmgVector;
    Node.Sub_00896550(V4, 'Scale', 3);
    FScaling.Sub_00890CD0(V4);
    O2 := [];
    LN := Node.Sub_008959F8('Options');
    if LN <> nil then
      for I := 0 to LN.Sub_008959B0 - 1 do
        if OSWSerializer.Sub_00895398(G008F61F0, LN.Sub_00895D5C(I), J) then
          Include(O2, TXActorOption(J));
    Options := O2;
    O3 := [];
    LN := Node.Sub_008959F8('RenderOptimizeOptions');
    if LN <> nil then
      for I := 0 to LN.Sub_008959B0 - 1 do
        if OSWSerializer.Sub_00895398(G008F61F8, LN.Sub_00895D5C(I), J) then
          Include(O3, TXBaseActorRenderOptimizeOption(J));
    RenderOptimizeOptions := O3;
    O4 := [];
    LN := Node.Sub_008959F8('ObjectStyle');
    if LN <> nil then
      for I := 0 to LN.Sub_008959B0 - 1 do
        if OSWSerializer.Sub_00895398(ctOSWObjectStyle, LN.Sub_00895D5C(I), J) then
          Include(O4, TOSWObjectStyle(J));
    FObjectStyle := O4;
    S1 := '';
    Node.Sub_00895F6C(S1, 'Animations.LoadFromFile');
    if OSWApplicationFileIO.Sub_004C3618(S1) then
      FAnimations.Sub_005516BC(S1);
    S2 := '';
    Node.Sub_00895F6C(S2, 'TransformationFrameList.LoadFromFile');
    LN := Node.Sub_008959F8('ActorList.Items');
    Item := nil;
    for I := 0 to LN.Sub_008959B0 - 1 do
    begin
      if LN.Sub_00895D5C(I).Sub_00895F6C(S, 'name') then
        Item := Sub_00565904(S);
      if Item = nil then
      begin
        Item := Sub_005655F8;
        Item.FName := S;
      end;
      Item.FCollisionMeshIndex := LN.Sub_00895D5C(I).Sub_00896A8C('collisionmeshindex', 0);
      Item.Sub_005617EC(LN.Sub_00895D5C(I).Sub_008959F8('LODList.items'));
      P1 := LN.Sub_00895D5C(I).Sub_008959F8('ImposterBuilder');
      if (P1 <> nil) and (Item.FImposterBuilder = nil) and P1.Sub_008967B4('Impostored', False) then
      begin
        Item.FImpostored := True;
        Item.FImposterFrame := P1.Sub_00896A8C('ImposterFrame', 0);
        Item.FImposterBuilder := TOSWStaticImposterBuilder.Create(Self);
        Item.FImposterBuilder.PixelBuffer := FMeshObjectsLibrary.FPixelBuffer;
        Item.FImposterBuilder.SampleSize := P1.Sub_00896A8C('SampleSize', 64);
        Item.FImposterBuilder.SamplingRatioBias := P1.Sub_00896B1C('SamplingRatioBias', 1.5);
        Item.FImposterBuilder.Coronas.Sub_0055E6AC(0).Samples := P1.Sub_00896A8C('Samples', 8);
        Cor := P1.Sub_008959F8('Coronas');
        if Cor <> nil then
        begin
          if Cor.Sub_008959B0 > 0 then
          begin
            Item.FImposterBuilder.Coronas.Sub_0055E6AC(0).Elevation := Cor.Sub_00895D5C(0).Sub_00896B1C('Elevation', 0);
            Item.FImposterBuilder.Coronas.Sub_0055E6AC(0).Samples := Cor.Sub_00895D5C(0).Sub_00896A8C('Samples', 8);
          end;
          for J := 1 to Cor.Sub_008959B0 - 1 do
            Item.FImposterBuilder.Coronas.Sub_0055E674(Cor.Sub_00895D5C(J).Sub_00896A8C('Samples', 0),
              Cor.Sub_00895D5C(J).Sub_00896B1C('Elevation', 0));
        end;
        Item.FImposterBuilder.Lighting := TSIBLigthing(P1.Sub_00896A8C('Lighting', 2));
        if Ord(Item.FImposterBuilder.Lighting) <> 2 then
          Item.FImposterBuilder.Lighting := siblLocalLighting;
        Item.FImposterBuilder.SamplesAlphaScale := P1.Sub_00896B1C('SamplesAlphaScale', 1);
        Item.FImposterBuilder.BackColor.FColor := P1.Sub_008968D4('BackColor', clrTransparent, 4);
        Item.FImposterBuilder.BuildOffset.Sub_00890C7C(P1.Sub_008974F4('BuildOffset', NullVector, 3));
        P1.Sub_00898004('ImposterOptions', cXImposterOptionNames, @Opts, 1);
        if not (impoRotated in Opts) then
          Include(Opts, impoRotated);
        Item.FImposterBuilder.ImposterOptions := Opts;
        Item.FImposterBuilder.ImposterReference := TImposterReference(P1.Sub_00896A8C('ImposterReference', 0));
        Item.FImposterBuilder.AlphaTreshold := P1.Sub_00896B1C('AlphaTreshold', 0.3);
        S := P1.Sub_00896BAC('Compression', cOSWTextureCompressionNames[TOSWTextureCompression(1)]);
        Item.FImposterBuilder.Compression := TOSWTextureCompression(OSWSerializer.Sub_00895358(
          cOSWTextureCompressionNames, S, Ord(Item.FImposterBuilder.Compression)));
        S := P1.Sub_00896BAC('MagFilter', cGLMagFilterNames[TGLMagFilter(1)]);
        Item.FImposterBuilder.MagFilter := TGLMagFilter(OSWSerializer.Sub_00895358(cGLMagFilterNames, S,
          Ord(Item.FImposterBuilder.MagFilter)));
        S := P1.Sub_00896BAC('MinFilter', cGLMinFilterNames[TGLMinFilter(1)]);
        Item.FImposterBuilder.MinFilter := TGLMinFilter(OSWSerializer.Sub_00895358(cGLMinFilterNames, S,
          Ord(Item.FImposterBuilder.MinFilter)));
        Item.FImposterBuilder.MinDistance := P1.Sub_00896B1C('MinDistance', Item.FImposterBuilder.MinDistance);
      end;
    end;
  end;
  if OSWApplicationFileIO.Sub_004C3618(S2) then
    Sub_005644B0(S2);
  Sub_004CB8DC;
  Sub_004C9F24;
  Sub_00509B78;
  Sub_00509ABC;
  Sub_005652FC;
  SetActorIndex(ActorIdx);
  SetLODIndex(LODIdx);
  StartFrame := StartFr;
  EndFrame := EndFr;
  CurrentFrame := CurFrame;
  FCurrentFrameBlend := -1;
  FCurrentFrameDelta := CurDelta;
  Doc.Free;
  Sub_00567064;
  Sub_00567430;
end;

procedure TXLODActor.Sub_0050956C(const AFileName: String);
var
  S: TStream;
begin
  if not OSWApplicationFileIO.Sub_004C3618(AFileName) then Exit;  { 0x564518: ValueReader 0x8469A4 in the game }
  S := OSWApplicationFileIO.Sub_004C32FC(AFileName, $FFFF, False);
  try
    Sub_005095CC(AFileName, S);
  finally
    S.Free;
  end;
end;

procedure TXLODActor.Sub_005095CC(const AFileName: String; AStream: TStream);
var
  S: Single;
  Str: AnsiString;
  B: Boolean;
  I: Integer;
  Doc: TOSWParserEx;
  N, C: TOSWParserStruct;
  E1: TMeshAutoCentering;
  E2: TXActorOption;
  E3: TXBaseActorRenderOptimizeOption;
  E4: TOSWObjectStyle;
  V: TVector;
  W: TAffineVector;
begin
  Doc := TOSWParserEx.Create;
  N := Doc.Sub_00899DBC(nil, '', '', '');
  C := N.Sub_00895430('AutoCentering');
  for E1 := Low(TMeshAutoCentering) to High(TMeshAutoCentering) do
  begin
    B := E1 in FAutoCentering;
    C.Sub_00895DFC(B, G008F5E04[Ord(E1)]);
  end;
  V := FDirection.FCoords;
  N.Sub_00896550(V, 'Direction', 3);
  V := FUp.FCoords;
  N.Sub_00896550(V, 'Up', 3);
  V := FPosition.FCoords;
  N.Sub_00896550(V, 'Position', 3);
  V := FScaling.FCoords;
  N.Sub_00896550(V, 'Scale', 3);
  S := FHorizonRadiusFactor;
  N.Sub_00895F10(S, 'HorizonRadiusFactor');
  I := FSortID;
  N.Sub_00895E58(I, 'SortID');
  B := FCustomExtents;
  N.Sub_00895DFC(B, 'CustomExtents');
  if FCustomExtents then
  begin
    W := FCustomExtentsMin;
    N.Sub_008977B8(@W, 'CustomExtentsMin', 3);
    W := FCustomExtentsMax;
    N.Sub_008977B8(@W, 'CustomExtentsMax', 3);
  end;
  B := FMeshPooled;
  N.Sub_00895DFC(B, 'MeshPooled');
  Str := cXShaderLODChildPooledNames[Ord(FMeshChildPooled)];
  N.Sub_00895F6C(Str, 'MeshChildPooled');
  S := FMeshPoolMinDist;
  N.Sub_00895F10(S, 'MeshPoolMinDist');
  S := FMeshPoolMaxDist;
  N.Sub_00895F10(S, 'MeshPoolMaxDist');
  S := FMeshChildPoolMaxDist;
  N.Sub_00895F10(S, 'MeshChildPoolMaxDist');
  FShaderLODList.Sub_00546F00(N.Sub_00895430('ShaderLODList'));
  TXDynamicUniforms(FDynamicUniforms).Sub_00859088(N.Sub_00895430('DynamicUniforms'));
  S := FDistanceMax;
  N.Sub_00895F10(S, 'DistanceMax');
  S := RollAngle;
  N.Sub_00895F10(S, 'RollAngle');
  S := PitchAngle;
  N.Sub_00895F10(S, 'PitchAngle');
  S := TurnAngle;
  N.Sub_00895F10(S, 'TurnAngle');
  B := ShowAxes;
  N.Sub_00895DFC(B, 'ShowAxes');
  I := Tag;
  N.Sub_00895E58(I, 'Tag');
  S := TagFloat;
  N.Sub_00895F10(S, 'TagFloat');
  Str := cOSWVisibilityCullingNames[VisibilityCulling];
  N.Sub_00895F6C(Str, 'VisibilityCulling');
  B := Visible;
  N.Sub_00895DFC(B, 'Visible');
  Str := G008F5DEC[Ord(FNormalsOrientation)];
  N.Sub_00895F6C(Str, 'NormalsOrientation');
  Str := cOSWObjectsSortingNames[ObjectsSorting];
  N.Sub_00895F6C(Str, 'ObjectsSorting');
  C := N.Sub_00895430('Options');
  for E2 := Low(TXActorOption) to High(TXActorOption) do
  begin
    B := E2 in FOptions;
    C.Sub_00895DFC(B, G008F61F0[E2]);
  end;
  C := N.Sub_00895430('RenderOptimizeOptions');
  for E3 := Low(TXBaseActorRenderOptimizeOption) to High(TXBaseActorRenderOptimizeOption) do
  begin
    B := E3 in FRenderOptimizeOptions;
    C.Sub_00895DFC(B, G008F61F8[E3]);
  end;
  C := N.Sub_00895430('ObjectStyle');
  for E4 := Low(TOSWObjectStyle) to High(TOSWObjectStyle) do
  begin
    B := E4 in FObjectStyle;
    C.Sub_00895DFC(B, ctOSWObjectStyle[E4]);
  end;
  Str := G008F5D44[Ord(FAnimationMode)];
  N.Sub_00895F6C(Str, 'AnimationMode');
  I := FCurrentFrame;
  N.Sub_00895E58(I, 'CurrentFrame');
  S := FCurrentFrameDelta;
  N.Sub_00895F10(S, 'CurrentFrameDelta');
  I := FStartFrame;
  N.Sub_00895E58(I, 'StartFrame');
  I := FEndFrame;
  N.Sub_00895E58(I, 'EndFrame');
  Str := G008F5DF4[Ord(FFrameInterpolation)];
  N.Sub_00895F6C(Str, 'FrameInterpolation');
  I := FOrignInterval;
  N.Sub_00895E58(I, 'Interval');
  Str := G008F5DDC[Ord(FReference)];
  N.Sub_00895F6C(Str, 'Reference');
  if FAnimations <> nil then
  begin
    Str := FAnimations.FileName;
    N.Sub_00895F6C(Str, 'Animations.LoadFromFile');
  end;
  if FTransformationFrameList <> nil then
  begin
    Str := FFileNameTransformationFrameList;
    N.Sub_00895F6C(Str, 'TransformationFrameList.LoadFromFile');
  end;
  B := FUseMeshMaterials;
  N.Sub_00895DFC(B, 'UseMeshMaterials');
  B := FIgnoreMissingTextures;
  N.Sub_00895DFC(B, 'IgnoreMissingTextures');
  I := FLODIndex;
  N.Sub_00895E58(I, 'LODIndex');
  I := FActorIndex;
  N.Sub_00895E58(I, 'ActorIndex');
  for I := 0 to GetActorCount - 1 do
    if Sub_0056566C(I) then
      Sub_005658F4(I).Sub_00561B80(N.Sub_00895430('ActorList.Items.' + IntToStr(I)));
  Doc.Sub_00899ADC(AStream);
  Doc.Free;
end;

procedure TXLODActor.Sub_005644B0(const AFileName: AnsiString);
var
  L: TStringList;
  S: TStream;
begin
  FIdentityTLFFrame := -1;
  L := TStringList.Create;
  S := OSWApplicationFileIO.Sub_004C32FC(AFileName, $40, False);
  L.LoadFromStream(S);
  S.Free;
  FFileNameTransformationFrameList := AFileName;
  FTransformationFrameList.Sub_004F8024(L);
  L.Destroy;
end;

function TXLODActor.Sub_004CA690: TVector;
begin
  if GetCurrentLODActorCollection <> nil then
    Result := GetCurrentLODActorCollection.Sub_00562470
  else
    Result := inherited Sub_004CA690;
end;

procedure TXLODActor.Sub_00509ABC;
var
  I, J: Integer;
  V, A, B, C: TAffineVector;
begin
  if FAutoCentering <> [] then
    for I := 0 to GetActorCount - 1 do
      for J := 0 to TXLODActorCollection(FActors.Sub_0089DF30(I)).Sub_00562434 - 1 do
      begin
        if macUseBarycenter in FAutoCentering then
        begin
          TXLODActorCollection(FActors.Sub_0089DF30(I)).Sub_0056233C(J).Sub_005610F8(C);
          V := Sub_004A3564(C);
        end
        else
        begin
          TXLODActorCollection(FActors.Sub_0089DF30(I)).Sub_0056233C(J).Sub_00560F50(A, B);
          if macCenterX in FAutoCentering then V[0] := (A[0] + B[0]) * -0.5 else V[0] := 0;
          if macCenterY in FAutoCentering then V[1] := (A[1] + B[1]) * -0.5 else V[1] := 0;
          if macCenterZ in FAutoCentering then V[2] := (A[2] + B[2]) * -0.5 else V[2] := 0;
        end;
        TXLODActorCollection(FActors.Sub_0089DF30(I)).Sub_0056233C(J).FMeshData.FMeshObjects.Sub_004FB3C4(V);
      end;
end;

procedure TXLODActor.Sub_00509B78;
var
  I, J, K: Integer;
  V: TAffineVector;
  O: TMeshObjectList;
begin
  if (FAutoScaling.FCoords[0] <> 1) or (FAutoScaling.FCoords[1] <> 1) or (FAutoScaling.FCoords[2] <> 1) then
  begin
    Sub_004A22F4(V, FAutoScaling.FCoords[0], FAutoScaling.FCoords[1], FAutoScaling.FCoords[2]);
    for I := 0 to GetActorCount - 1 do
      for J := 0 to TXLODActorCollection(FActors.Sub_0089DF30(I)).Sub_00562434 - 1 do
      begin
        O := Sub_005657B0(I, J);
        if O <> nil then
          for K := 0 to O.Count - 1 do
            O.Sub_004FB2F0(K).FVertices.Sub_004AA0B4(V);
      end;
  end;
end;

procedure TXLODActor.Sub_005652FC;
var
  I, J, K, M: Integer;
  L: TMeshObjectList;
begin
  FGotColors := False;
  for I := 0 to GetActorCount - 1 do
  begin
    for J := 0 to TXLODActorCollection(FActors.Sub_0089DF30(I)).Sub_00562434 - 1 do
    begin
      L := Sub_005657B0(I, J);
      for K := 0 to L.Count - 1 do
        if L.Sub_004FB2F0(K).FVertices.Count = L.Sub_004FB2F0(K).FColors.Count then
        begin
          FGotColors := True;
          Break;
        end;
      if FGotColors then
        Break;
    end;
    if FGotColors then
      Break;
  end;
  if FGotColors then
    for I := 0 to GetActorCount - 1 do
      for J := 0 to TXLODActorCollection(FActors.Sub_0089DF30(I)).Sub_00562434 - 1 do
      begin
        L := Sub_005657B0(I, J);
        for K := 0 to L.Count - 1 do
          if L.Sub_004FB2F0(K).FVertices.Count <> L.Sub_004FB2F0(K).FColors.Count then
          begin
            L.Sub_004FB2F0(K).FColors.Sub_004A95B4(L.Sub_004FB2F0(K).FVertices.Count);
            for M := 0 to L.Sub_004FB2F0(K).FColors.Count - 1 do
              L.Sub_004FB2F0(K).FColors.Sub_004AA238(M, XYZWHmgVector);
          end;
      end;
end;

procedure TXLODActor.Sub_004C99A8;
var
  I: Integer;
begin
  for I := 0 to GetActorCount - 1 do
    TXLODActorCollection(FActors.Sub_0089DF30(I)).Sub_0056243C;
  inherited Sub_004C99A8;
end;

function TXLODActor.GetLODCount: Integer;
begin
  Result := GetCurrentLODActorCollection.Sub_00562434;
end;

function TXLODActor.GetActorCount: Integer;
begin
  if FActors <> nil then
    Result := FActors.Count
  else
    Result := 0;
end;

procedure TXLODActor.SetActorIndex(Value: Integer);
begin
  FActorIndex := Value;
  FCurrentItem := nil;
end;

function TXLODActor.GetActorName: AnsiString;
begin
  if GetCurrentLODActorCollection <> nil then
    Result := GetCurrentLODActorCollection.FName
  else
    Result := '';
end;

procedure TXLODActor.SetActorName(const Value: AnsiString);
var
  I: Integer;
begin
  for I := 0 to GetActorCount - 1 do
    if SameText(TXLODActorCollection(FActors.List^[I]).FName, Value) then
    begin
      SetActorIndex(I);
      Break;
    end;
end;

procedure TXLODActor.SetLODIndex(Value: Integer);
begin
  FLODIndex := Value;
  FCurrentItem := nil;
end;

function TXLODActor.Sub_005655F8: TXLODActorCollection;
begin
  Result := TXLODActorCollection.Create(Self);
  Result.FIndex := FActors.Sub_0089DD90(Result);
end;

procedure TXLODActor.Sub_00565624;
var
  I: Integer;
begin
  for I := GetActorCount - 1 downto 0 do
  begin
    FActors.Sub_0089DF30(I).Destroy;
    FActors.Sub_0089DE54(I);
  end;
  FCurrentItem := nil;
end;

function TXLODActor.Sub_0056566C(Index: Integer): Boolean;
begin
  Result := (FActors <> nil) and (Index >= 0) and (Index < FActors.Count);
end;

function TXLODActor.Sub_00565688(Actor, LOD: Integer): Boolean;
begin
  Result := Sub_0056566C(Actor) and (LOD >= 0) and
    (LOD < TXLODActorCollection(FActors.List^[Actor]).FItems.Count);
end;

function TXLODActor.GetCurrentLODActorCollection: TXLODActorCollection;
begin
  if Sub_0056566C(FActorIndex) then
    Result := Sub_005658F4(FActorIndex)
  else
    Result := nil;
end;

procedure TXLODActor.Sub_005656E8(Range: Integer);
begin
  FCurrentItem := TXLODActorCollection(FActors.List^[FActorIndex]).Sub_005622DC(FLODIndex, Range);
  FLODIndex := FCurrentItem.FIndex;
  ScaleFrames := FCurrentItem.FFrameScale;
end;

function TXLODActor.GetCurrentLODActorItem: TXLODActorItem;
begin
  if (FCurrentItem = nil) and Sub_00565688(FActorIndex, FLODIndex) then
  begin
    FCurrentItem := Sub_00565958(FActorIndex, FLODIndex);
    ScaleFrames := FCurrentItem.FFrameScale;
  end;
  Result := FCurrentItem;
end;

function TXLODActor.GetHandleList: TPersistentObjectList;
begin
  if GetCurrentLODActorItem <> nil then
    Result := GetCurrentLODActorItem.FMeshData.FItems
  else
    Result := inherited GetHandleList;
end;

function TXLODActor.Sub_005657B0(Actor, LOD: Integer): TMeshObjectList;
begin
  if Sub_00565688(Actor, LOD) then
    Result := Sub_00565958(Actor, LOD).FMeshData.FMeshObjects
  else
    Result := Sub_00509C98;
end;

function TXLODActor.Sub_00509C98: TMeshObjectList;
begin
  if GetCurrentLODActorItem <> nil then
    Result := GetCurrentLODActorItem.FMeshData.FMeshObjects
  else
    Result := inherited Sub_00509C98;
end;

function TXLODActor.Sub_00565814: TXMeshObjectsData;
begin
  if GetCurrentLODActorItem <> nil then
    Result := GetCurrentLODActorItem.FMeshData
  else
    Result := nil;
end;

procedure TXLODActor.SetDistanceMax(const Value: Single);
begin
  if FDistanceMax = Value then Exit;
  FDistanceMax := Value;
  FDistanceMax2 := Sqr(Value);
end;

procedure TXLODActor.SetMeshPoolMinDist(const Value: Single);
begin
  if FMeshPoolMinDist = Value then Exit;
  FMeshPoolMinDist := Value;
  FMeshPoolMinDist2 := Sqr(Value);
end;

procedure TXLODActor.SetMeshPoolMaxDist(const Value: Single);
begin
  if FMeshPoolMaxDist = Value then Exit;
  FMeshPoolMaxDist := Value;
  FMeshPoolMaxDist2 := Sqr(Value);
end;

procedure TXLODActor.SetMeshChildPoolMaxDist(const Value: Single);
begin
  if FMeshChildPoolMaxDist = Value then Exit;
  FMeshChildPoolMaxDist := Value;
  FMeshChildPoolMaxDist2 := Sqr(Value);
end;

function TXLODActor.Sub_005658F4(Index: Integer): TXLODActorCollection;
begin
  Result := TXLODActorCollection(FActors.List^[Index]);
end;

function TXLODActor.Sub_00565904(const AName: AnsiString): TXLODActorCollection;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to GetActorCount - 1 do
    if SameText(Sub_005658F4(I).FName, AName) then
    begin
      Result := Sub_005658F4(I);
      Break;
    end;
end;

function TXLODActor.Sub_00565958(Actor, LOD: Integer): TXLODActorItem;
begin
  Result := TXLODActorCollection(FActors.List^[Actor]).Sub_0056233C(LOD);
end;

procedure TXLODActor.Sub_004CBF58(var rci: TRenderContextInfo; renderSelf, renderChildren: Boolean);
begin
  { 0x56596C: empty (the proxies render the master through 0x565974) }
end;

procedure TXLODActor.Sub_00565974(var rci: TRenderContextInfo);
begin
  if not TXLODActorCollection(FActors.List^[FActorIndex]).FPrepared then
    Sub_00565A0C(rci);
  if rci.ignoreMaterials and (Tag = 300) then
    if FDistance2 > TagFloat then Exit;
  if (FDistance2 >= FDistanceMax2) and (Ord(rci.drawState) <> 2) then Exit;
  if rci.ignoreMaterials then
    Sub_005656E8(1);
  FrameInterpolation := GetCurrentLODActorItem.FFrameInterpolation;
  Sub_0055385C(rci);
end;

procedure TXLODActor.Sub_00565A0C(var rci: TRenderContextInfo);
var
  Sv, I: Integer;
begin
  if not Sub_005658F4(FActorIndex).FPrepared and (baroCompileFrameOnRequest in FRenderOptimizeOptions) and
     (((FReference = aarMorph) and (FAnimations <> nil) and (FAnimations.Count > 0)) or
      (FReference <> aarMorph)) then
  begin
    Sv := FLODIndex;
    for I := 0 to Sub_005658F4(FActorIndex).Sub_00562434 - 1 do
      if Sub_00565958(FActorIndex, I).FMeshData.FMeshObjects.Field20 = 2 then
        TSkinnedMeshObject(Sub_00565958(FActorIndex, I).FMeshData.FMeshObjects.Sub_004FB2F0(0)).Sub_004FBF94(rci,
          Sub_00565958(FActorIndex, I).FTangentSpace, Sub_00565958(FActorIndex, I).FShaderLODFallback)
      else if Sub_00565958(FActorIndex, I).FMeshData.FMeshObjects.Field20 = 0 then
        if ((Sub_00565958(FActorIndex, I).FFrameInterpolation = afpNone) or (FReference = aarTransform)) and
           NotTrue(Sub_00565958(FActorIndex, I).FDistanceMax > FDistanceMax) then
        begin
          SetLODIndex(I);
          FFrameInterpolation := afpNone;
          FScaleFrames := Sub_00565958(FActorIndex, I).FFrameScale;
          Sub_004C9928(rci);
        end;
    SetLODIndex(Sv);
  end;
  Sub_005658F4(FActorIndex).FPrepared := True;
end;

procedure TXLODActor.Sub_00565BB0(var rci: TRenderContextInfo);
var
  Sv, I, J: Integer;
  C: TXLODActorCollection;
  Imp: TImposter;
begin
  Sv := FActorIndex;
  for I := GetActorCount - 1 downto 0 do
  begin
    SetActorIndex(I);
    Sub_00565A0C(rci);
    C := Sub_005658F4(I);
    if C.FImpostored and (C.FImposterBuilder <> nil) then
      for J := C.FImposterBuilder.ImposterRegister.Count - 1 downto 0 do
      begin
        Imp := TImposter(C.FImposterBuilder.ImposterRegister.Sub_0089DF30(J));
        if not Imp.Sub_0055DCAC(rci, 0.2, 4000) or not Imp.Sub_0055DD98 then
          Imp.FBuilder.Sub_0055F498(rci, Imp.FImpostoredObject, Imp.FMaterial, Imp);
      end;
  end;
  SetActorIndex(Sv);
end;

function TXLODActor.Sub_00565C90(Actor: Integer; const RayStart, RayVector: TVector;
  IntersectPoint, IntersectNormal: PVector): Boolean;
begin
  Result := Sub_005658F4(Actor).Sub_00562544(RayStart, RayVector, IntersectPoint, IntersectNormal);
end;

function TXLODActor.Sub_00565CC0(Actor: Integer; const RayStart, RayVector: TVector;
  IntersectPoint, IntersectNormal: PVector; Triangle: PXLODPickInfo): Boolean;
begin
  if Sub_005658F4(Actor).FOctree = nil then
    Sub_005658F4(Actor).Sub_00562570(3);
  Result := Sub_005658F4(Actor).Sub_0056262C(RayStart, RayVector, IntersectPoint, IntersectNormal, Triangle);
end;

function TXLODActor.Sub_00565D14(Actor: Integer; const RayStart, RayVector: TVector;
  IntersectPoint, IntersectNormal: PVector): Boolean;
begin
  if Sub_005658F4(Actor).FOctree = nil then
    Sub_005658F4(Actor).Sub_00562570(3);
  Result := Sub_005658F4(Actor).Sub_0056276C(RayStart, RayVector, IntersectPoint, IntersectNormal);
end;

function TXLODActor.Sub_00565D64(Actor: Integer; const RayStart, RayVector: TVector; const Velocity, Radius: Single;
  IntersectPoint, IntersectNormal: PVector): Boolean;
begin
  if Sub_005658F4(Actor).FOctree = nil then
    Sub_005658F4(Actor).Sub_00562570(3);
  Result := Sub_005658F4(Actor).Sub_00562878(RayStart, RayVector, Velocity, Radius, IntersectPoint,
    IntersectNormal);
end;

function TXLODActor.Sub_00565DBC(Actor: Integer; AMaterial: TObject): TImposter;
var
  C: TXLODActorCollection;
begin
  Result := nil;
  if (Actor >= 0) and (Actor < FActors.Count) then
  begin
    C := TXLODActorCollection(FActors.List^[Actor]);
    if C.FImpostored and (C.FImposterBuilder <> nil) then
    begin
      Result := C.FImposterBuilder.Sub_0055E158(TOSWBaseSceneObject(Pointer(C)), AMaterial);  // the game passes the collection
      Result.OnRender := Sub_00565E68;
      Result.OnRadius := Sub_00565E2C;
    end;
  end;
end;

procedure TXLODActor.Sub_00565E18(AImposter: TImposter);
begin
  { 0x565E18 }
  AImposter.RequestCount := AImposter.RequestCount - 1;
  if AImposter.RequestCount <= 0 then
    AImposter.Free;
end;

function TXLODActor.Sub_00565E2C(AImposter: TImposter): Single;
var
  L: TVector;
begin
  { 0x565E2C: dimensions of the imposter's collection (+10) scaled by Scale, length }
  L := TXLODActorCollection(TObject(PPointer(PByte(AImposter) + $10)^)).Sub_00562470;
  Sub_004A3664(L, Scale.AsVector);
  Result := Sub_004A3224(L);
end;

procedure TXLODActor.Sub_00565E68(var rci: TRenderContextInfo; AImposter: TImposter);
var
  V: Integer;
  E: TXLODActorCollection;
  SActor, SLOD, SScale, SFrame, SBlend, SStartBlend, SEndBlend, SStart, SEnd: Integer;
  SDelta: Single;
  SInterp: TActorFrameInterpolation;
  SMode: TActorAnimationMode;
  SIgnore: Boolean;
begin
  E := TXLODActorCollection(Pointer(AImposter.FImpostoredObject));
  if TMorphableMeshObject(TXLODActorItem(E.FItems.List^[0]).Sub_00561528).FMorphTargets.Count > 1 then
    V := E.FImposterFrame
  else
    V := 0;
  SActor := FActorIndex;
  SLOD := FLODIndex;
  SInterp := FFrameInterpolation;
  SScale := FScaleFrames;
  SFrame := FCurrentFrame;
  SBlend := FCurrentFrameBlend;
  SStartBlend := FStartFrameBlend;
  SEndBlend := FEndFrameBlend;
  SStart := FStartFrame;
  SEnd := FEndFrame;
  SDelta := FCurrentFrameDelta;
  SMode := FAnimationMode;
  SetActorIndex(E.FIndex);
  SetLODIndex(0);
  FFrameInterpolation := TXLODActorItem(E.FItems.Sub_0089DF30(0)).FFrameInterpolation;
  FScaleFrames := TXLODActorItem(E.FItems.Sub_0089DF30(0)).FFrameScale;
  FCurrentFrame := V;
  FCurrentFrameBlend := -1;
  FStartFrameBlend := -1;
  FEndFrameBlend := -1;
  FStartFrame := V;
  FEndFrame := V;
  FCurrentFrameDelta := 0;
  FAnimationMode := TActorAnimationMode(0);
  SIgnore := rci.ignoreMaterials;
  rci.ignoreMaterials := False;
  glPushMatrix;
  glMultMatrixf(PGLfloat(FLocalMatrix));
  if AImposter.FMaterial <> nil then
  begin
    TOSWLibMaterial(AImposter.FMaterial).Sub_004F00DC(rci);
    repeat
      Sub_00553610(rci);
    until not TOSWLibMaterial(AImposter.FMaterial).Sub_004F025C(rci);
  end
  else
    Sub_00553610(rci);
  glPopMatrix;
  rci.ignoreMaterials := SIgnore;
  SetActorIndex(SActor);
  SetLODIndex(SLOD);
  FFrameInterpolation := SInterp;
  FScaleFrames := SScale;
  FCurrentFrame := SFrame;
  FCurrentFrameBlend := SBlend;
  FStartFrameBlend := SStartBlend;
  FEndFrameBlend := SEndBlend;
  FStartFrame := SStart;
  FEndFrame := SEnd;
  FCurrentFrameDelta := SDelta;
  FAnimationMode := SMode;
end;

procedure TXLODActor.Sub_00566078(var rci: TRenderContextInfo; Count: Integer);
var
  M: Integer;
begin
  FDistance2 := FMeshPoolMinDist2;
  SetLODIndex(Sub_005658F4(FActorIndex).Sub_00562394(FMeshPoolMinDist2));
  G008F6328 := Sub_00565814;
  G008F6328.FCount := 0;
  if G008F6328.FVertices = nil then G008F6328.FVertices := TAffineVectorList.Create;
  if G008F6328.FNormals = nil then G008F6328.FNormals := TAffineVectorList.Create;
  if G008F6328.FTexCoords = nil then G008F6328.FTexCoords := TAffineVectorList.Create;
  if FGotColors and (G008F6328.FColors = nil) then G008F6328.FColors := TVectorList.Create;
  M := G008F6328.FMeshObjects.Sub_004FB530 * 3 * Count;
  if M > G008F6328.FVertices.Count then G008F6328.FVertices.Count := M;
  if M > G008F6328.FNormals.Count then G008F6328.FNormals.Count := M;
  if M > G008F6328.FTexCoords.Count then G008F6328.FTexCoords.Count := M;
  if FGotColors then
    G008F6328.FColors.Count := M
  else if G008F6328.FColors <> nil then
    G008F6328.FColors.Count := 0;
end;

procedure TXLODActor.Sub_005661A0(var rci: TRenderContextInfo; var M: TMatrix);
var
  Mesh: TMeshObjectList;
  Obj: TMorphableMeshObject;
  Skin: TSkinnedMeshObject;
  Sub: TFGIndexTexCoordList;
  Pool: TXMeshObjectsData;
  Q, R, T1C, A20, A24, K, Lo, Hi, I, L10: Integer;
  S: Single;
  L2C, L30, L34: PAffineVectorArray;
  L38: PIntegerArray;
  L3C: PVectorArray;
  B40: Boolean;
  L70, LB0, TF0, L130, L170: TMatrix;

  { the blend frame range of the current blend (same code at every use in the game) }
  procedure FrameToBlend;
  begin
    A20 := (FScaleFrames - 1 + FStartFrameBlend) div FScaleFrames;
    A24 := (FEndFrameBlend - (FScaleFrames - 1)) div FScaleFrames;
    K := FCurrentFrameBlend div FScaleFrames;
    if K > A24 then K := A24
    else if K < A20 then K := A20;
  end;

  procedure BlendFactor;
  begin
    S := Sub_004A6E64((A24 - (K + FCurrentFrameDelta)) / (A24 - A20), 0, 1);
  end;

  procedure NextBlendFrame;
  begin
    T1C := Sub_00551BA0 div FScaleFrames;
    if T1C > A24 then T1C := A24
    else if T1C < A20 then T1C := A20;
  end;

  procedure GrowPool(N: Integer);
  begin
    if N + Pool.FCount >= Pool.FVertices.Count then
    begin
      Pool.FVertices.Count := Pool.FVertices.Count + N * 100;
      Pool.FNormals.Count := Pool.FNormals.Count + N * 100;
      Pool.FTexCoords.Count := Pool.FTexCoords.Count + N * 100;
      if FGotColors then Pool.FColors.Count := Pool.FColors.Count + N * 100;
    end;
  end;

begin
  Pool := G008F6328;
  if Pool.FCount >= 65000 then
  begin
    Sub_00566E78(rci);
    G008F6328.FCount := 0;
  end;
  Mesh := Sub_00509C98;
  Q := FCurrentFrame div FScaleFrames;
  if FReference <> aarNone then
  begin
    Lo := (FScaleFrames - 1 + FStartFrame) div FScaleFrames;
    Hi := (FEndFrame - (FScaleFrames - 1)) div FScaleFrames;
    if Q > Hi then Q := Hi
    else if Q < Lo then Q := Lo;
  end;
  if Mesh.Field20 = 2 then
  begin
    Skin := TSkinnedMeshObject(Mesh.List^[0]);
    Sub := TFGIndexTexCoordList(Skin.FFaceGroups.Sub_00509074(0));
    GrowPool(Sub.FVertexIndices.Count);
    case GetCurrentLODActorItem.FFrameInterpolation of
      afpSkin:
        if FCurrentFrameBlend > -1 then
        begin
          FrameToBlend;
          BlendFactor;
          Skin.Sub_004FC3E0(K, Q, S, @M, Pool.FVertices.List, Pool.FNormals.List, Pool.FTexCoords.List,
            Pool.FCount, rci);
        end
        else
          Skin.Sub_00505458(Q, @M, Pool.FVertices.List, Pool.FNormals.List, Pool.FTexCoords.List, Pool.FCount, rci);
      afpLSkin:
        begin
          R := Sub_00551BD8 div FScaleFrames;
          if R > Hi then R := Hi
          else if R < Lo then R := Lo;
          if FCurrentFrameBlend > -1 then
          begin
            FrameToBlend;
            NextBlendFrame;
            BlendFactor;
            if Q = R then
              Skin.Sub_004FC3E0(K, Q, S, @M, Pool.FVertices.List, Pool.FNormals.List, Pool.FTexCoords.List,
                Pool.FCount, rci)
            else
              Skin.Sub_004FC468(K, T1C, Q, R, FCurrentFrameDelta, S, @M, Pool.FVertices.List, Pool.FNormals.List,
                Pool.FTexCoords.List, Pool.FCount, rci);
          end
          else if Q = R then
            Skin.Sub_00505458(Q, @M, Pool.FVertices.List, Pool.FNormals.List, Pool.FTexCoords.List, Pool.FCount, rci)
          else
            Skin.Sub_00505828(Q, R, FCurrentFrameDelta, @M, Pool.FVertices.List, Pool.FNormals.List,
              Pool.FTexCoords.List, Pool.FCount, rci);
        end;
    end;
    Inc(G008F61FC, TFaceGroup(Skin.FFaceGroups.List^[0]).Sub_00506734);
    Exit;
  end;
  L70 := M;
  L70[3] := WHmgVector;
  if FReference = aarTransform then
  begin
    if (GetCurrentLODActorItem.FFrameInterpolation = afpNone) or (FAnimationMode = TActorAnimationMode(0)) then
    begin
      if FCurrentFrameBlend > -1 then
      begin
        FrameToBlend;
        BlendFactor;
        TF0 := Sub_004A2C34(FTransformationFrameList.Sub_004F7CC8^[Q], FTransformationFrameList.Sub_004F7CC8^[K], S);
        L70 := Sub_004A405C(TF0, L70);
        LB0 := Sub_004A405C(TF0, M);
        Inc(G008F6204);
      end
      else
      begin
        L70 := Sub_004A405C(FTransformationFrameList.Sub_004F7CC8^[Q], L70);
        LB0 := Sub_004A405C(FTransformationFrameList.Sub_004F7CC8^[Q], M);
      end;
    end
    else
    begin
      R := Sub_00551BD8 div FScaleFrames;
      if R > Hi then R := Hi
      else if R < Lo then R := Lo;
      if FCurrentFrameBlend > -1 then
      begin
        FrameToBlend;
        NextBlendFrame;
        BlendFactor;
        Sub_00552E8C(Q, R, FCurrentFrameDelta, L130);
        Sub_00552E8C(K, T1C, FCurrentFrameDelta, L170);
        TF0 := Sub_004A2C34(L130, L170, S);
        L70 := Sub_004A405C(TF0, L70);
        LB0 := Sub_004A405C(TF0, M);
        Inc(G008F6208);
      end
      else
      begin
        Sub_00552E8C(Q, R, FCurrentFrameDelta, TF0);
        L70 := Sub_004A405C(TF0, L70);
        LB0 := Sub_004A405C(TF0, M);
      end;
    end;
  end
  else
    LB0 := M;
  Obj := TMorphableMeshObject(Mesh.List^[0]);
  L3C := Obj.FColors.List;
  if ((Q = 0) and (Obj.FMorphTargets.Count <= 1)) or (Obj.FMorphTargets.Count <= Q) then
  begin
    L2C := Obj.FVertices.List;
    L30 := Obj.FNormals.List;
    B40 := Obj.FVertices.Count = Obj.FNormals.Count;
  end
  else
  begin
    L2C := Obj.FMorphTargets.Sub_004FB73C(Q).FVertices.List;
    L30 := Obj.FMorphTargets.Sub_004FB73C(Q).FNormals.List;
    B40 := Obj.FMorphTargets.Sub_004FB73C(Q).FVertices.Count = Obj.FMorphTargets.Sub_004FB73C(Q).FNormals.Count;
  end;
  Sub := TFGIndexTexCoordList(Obj.FFaceGroups.Sub_00509074(0));
  L34 := Sub.FTexCoords.List;
  L38 := Sub.FVertexIndices.List;
  GrowPool(Sub.FVertexIndices.Count);
  if not rci.ignoreMaterials then
  begin
    if B40 then
      for I := 0 to Sub.FVertexIndices.Count - 1 do
      begin
        L10 := L38^[I];
        Sub_004A4964(Pool.FVertices.List^[Pool.FCount], L2C^[L10], LB0);
        Sub_004A4A04(Pool.FNormals.List^[Pool.FCount], L30^[L10], L70);
        Pool.FTexCoords.List^[Pool.FCount] := L34^[I];
        if FGotColors then Pool.FColors.List^[Pool.FCount] := L3C^[L10];
        Inc(Pool.FCount);
      end
    else
      for I := 0 to Sub.FVertexIndices.Count - 1 do
      begin
        Sub_004A4964(Pool.FVertices.List^[Pool.FCount], L2C^[L38^[I]], LB0);
        Pool.FTexCoords.List^[Pool.FCount] := L34^[I];
        { the game indexes the colours with the stale index of the loop above (uninitialised here) }
        if FGotColors then Pool.FColors.List^[Pool.FCount] := L3C^[L10];
        Inc(Pool.FCount);
      end;
  end
  else
    for I := 0 to Sub.FVertexIndices.Count - 1 do
    begin
      Sub_004A4964(Pool.FVertices.List^[Pool.FCount], L2C^[L38^[I]], LB0);
      Pool.FTexCoords.List^[Pool.FCount] := L34^[I];
      Inc(Pool.FCount);
    end;
  Inc(G008F61FC, Sub.Sub_00506734);
end;

procedure TXLODActor.Sub_00566E78(var rci: TRenderContextInfo);
begin
  if not rci.ignoreMaterials then
  begin
    glEnableClientState(GL_VERTEX_ARRAY);
    glVertexPointer(3, GL_FLOAT, 0, G008F6328.FVertices.List);
    glEnableClientState(GL_NORMAL_ARRAY);
    glNormalPointer(GL_FLOAT, 0, G008F6328.FNormals.List);
    if FGotColors or ((G008F6328.FColors <> nil) and (G008F6328.FColors.Count = G008F6328.FVertices.Count)) then
    begin
      glEnableClientState(GL_COLOR_ARRAY);
      glColorPointer(4, GL_FLOAT, 0, G008F6328.FColors.List);
    end;
    xglEnableClientState(GL_TEXTURE_COORD_ARRAY);
    xglTexCoordPointer(2, GL_FLOAT, 12, G008F6328.FTexCoords.List);
    if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, G008F6328.FCount);
    glDrawArrays(GL_TRIANGLES, 0, G008F6328.FCount);
    if GL_EXT_compiled_vertex_array then glUnlockArraysEXT;
    xglDisableClientState(GL_TEXTURE_COORD_ARRAY);
    if FGotColors or ((G008F6328.FColors <> nil) and (G008F6328.FColors.Count = G008F6328.FVertices.Count)) then
      glDisableClientState(GL_COLOR_ARRAY);
    glDisableClientState(GL_NORMAL_ARRAY);
    glDisableClientState(GL_VERTEX_ARRAY);
  end
  else
  begin
    glEnableClientState(GL_VERTEX_ARRAY);
    glVertexPointer(3, GL_FLOAT, 0, G008F6328.FVertices.List);
    xglEnableClientState(GL_TEXTURE_COORD_ARRAY);
    xglTexCoordPointer(2, GL_FLOAT, 12, G008F6328.FTexCoords.List);
    if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, G008F6328.FCount);
    glDrawArrays(GL_TRIANGLES, 0, G008F6328.FCount);
    if GL_EXT_compiled_vertex_array then glUnlockArraysEXT;
    xglDisableClientState(GL_TEXTURE_COORD_ARRAY);
    glDisableClientState(GL_VERTEX_ARRAY);
  end;
end;

procedure TXLODActor.Sub_00567064;
var
  I: Integer;
  C: TXLODActorCollection;
begin
  if FMeshPooled then
  begin
    FMeshPoolMinDistIM2 := FMeshPoolMinDist2;
    FMeshPoolMaxDistIM2 := FMeshPoolMaxDist2;
    if (Tag = 300) and (FMeshPoolMaxDistIM2 > TagFloat) then
      FMeshPoolMaxDistIM2 := TagFloat;
    if FMeshPoolMinDistIM2 > FMeshPoolMaxDistIM2 then
      FMeshPoolMinDistIM2 := FMeshPoolMaxDistIM2;
    C := TXLODActorCollection(FActors.Sub_0089DF30(FActorIndex));
    for I := C.Sub_00562434 - 1 downto 0 do
      if C.Sub_0056233C(I).FDistanceMax = FMeshPoolMinDist then
      begin
        FMeshPoolMinDistIM2 := C.Sub_0056233C(I).FDistanceMin2;
        FMeshPoolMaxDistIM2 := C.Sub_0056233C(I).FDistanceMax2;
        if (Tag = 300) and (FMeshPoolMaxDistIM2 > TagFloat) then
          FMeshPoolMaxDistIM2 := TagFloat;
        if FMeshPoolMinDistIM2 > FMeshPoolMaxDistIM2 then
          FMeshPoolMinDistIM2 := FMeshPoolMaxDistIM2;
        Break;
      end;
  end;
end;

procedure TXLODActor.Sub_00567298(AShader: TObject);
var
  U: TXLODActorItem;
  Level: TXShaderLOD;
  Target: TXCustomShader;

  { 0x5671B0 }
  procedure Sub_005671B0;
  var
    I, J: Integer;
  begin
    for I := GetActorCount - 1 downto 0 do
      for J := Sub_005658F4(I).Sub_00562434 - 1 downto 0 do
      begin
        U := Sub_005658F4(I).Sub_0056233C(J);
        if (U.FMeshData.FMeshObjects.Field20 = 2) and (U.FDistanceMin2 >= Level.MinDistSqr) and   { 567226, jb }
           (U.FDistanceMin2 < Level.MaxDistSqr) then
          if U.FMeshData.FMeshObjects.Sub_004FB258 > Target.F2C then
          begin
            Level.ShaderID := Level.ShaderIDNoBones;
            Level.ShaderIDIM := -2;
          end
          else
            U.FShaderLODFallback := True;
      end;
  end;

var
  I: Integer;
begin
  if not FShaderLODChecked and TXLightShader(AShader).GetGLSLSupport then
    for I := FShaderLODList.Sub_00546B4C - 1 downto 0 do
    begin
      Level := FShaderLODList.Sub_00546B1C(I);
      Target := TXLightShader(AShader).Sub_0085B214(Level.ShaderID, TXShaderType(1));
      if (Target <> nil) and Target.F29 then Sub_005671B0;
      Target := TXLightShader(AShader).Sub_0085B214(Level.ShaderID, TXShaderType(2));
      if (Target <> nil) and Target.F29 then Sub_005671B0;
    end;
  FShaderLODChecked := True;
end;

function TXLODActor.Sub_004CAB0C: AnsiString;
begin
  Result := FLibActorName + '(' + IntToStr(FLODIndex) + ')';
end;

procedure TXLODActor.Sub_005673D0;
var
  I, J: Integer;
  C: TXLODActorCollection;
begin
  for I := GetActorCount - 1 downto 0 do
  begin
    C := Sub_005658F4(I);
    if C.FImpostored and (C.FImposterBuilder <> nil) then
      for J := C.FImposterBuilder.ImposterRegister.Count - 1 downto 0 do
        TImposter(C.FImposterBuilder.ImposterRegister.Sub_0089DF30(J)).Sub_0055DDA4;
  end;
end;

procedure TXLODActor.Sub_00567430;
var
  I: Integer;
  C: TXLODActorCollection;
begin
  for I := 0 to FActors.Count - 1 do
  begin
    C := TXLODActorCollection(FActors.List^[I]);
    if C.FImpostored and (C.FImposterBuilder <> nil) then
      if FDistanceMax < C.FImposterBuilder.MinDistance then
        SetDistanceMax(C.FImposterBuilder.MinDistance);
  end;
  if FMeshPooled then
    if FDistanceMax < FMeshPoolMaxDist then
      SetDistanceMax(FMeshPoolMaxDist);
  if FDistanceMax >= FShaderLODList.MaxDist then Exit;
  SetDistanceMax(FShaderLODList.MaxDist);
end;

procedure TXLODActor.Sub_005674DC;
begin
  FCurrentItem := nil;
end;

{ 0x5674E8 / 0x567530: the unit finalization/initialization only count the unit init counter }

end.
