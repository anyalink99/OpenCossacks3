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
  PARTIAL: the routines that work on the mesh object internals of OSWVectorFileObjects (bounds, auto centering and
  scaling, pooled batch rendering, imposter rendering, loading/saving the .lod text format) are marked
  `PORT: TODO` and must be completed once OSWVectorFileObjects and XMeshObjectsLibrary are ported. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWGeometry, OSWMisc, OSWPersistentClasses, OSWVectorLists, OSWScene,
  OSWTexture, OSWVectorFileObjects, OSWOctree, OSWImposter, OSWSerializer, XBaseActor, XShaderLOD,
  XMeshObjectsLibrary;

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
    FDynamicUniforms: TObject;                   { 1B4 TXDynamicUniforms (XLightShader, not ported: stays nil) }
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
    property ShaderLODList: TXShaderLODList read FShaderLODList;
    property DynamicUniforms: TObject read FDynamicUniforms;
    property LibItemOwner: TObject read FLibItem write FLibItem;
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
  end;

var
  { 0x008F6328: the mesh data of the pooled batch being built (0x566078 .. 0x566E78) }
  G008F6328: TXMeshObjectsData;

{ 0x560AEC }
function Sub_00560AEC: TXMeshObjectsData;

implementation

uses
  OSWApplicationFileIO, debug, GameUnit352;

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
begin
  { PORT: TODO 0x560CD4 (635 bytes): custom extents of the owner actor, else the extents of the first mesh object
    (morph target / morphable / generic, OSWVectorFileObjects 0x505D98, 0x4FB73C, slot 19) transformed by the last
    (or last but one, if the identity TLF frame is used) transformation frame for aarTLF actors. Needs
    OSWVectorFileObjects. Until then: the custom extents or a unit box. }
  if FOwner.FOwner.FCustomExtents then
  begin
    FMinimum := FOwner.FOwner.FCustomExtentsMin;
    FMaximum := FOwner.FOwner.FCustomExtentsMax;
  end
  else
  begin
    Sub_004A2188(FMinimum, -0.5, -0.5, -0.5);
    Sub_004A2188(FMaximum, 0.5, 0.5, 0.5);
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
begin
  { PORT: TODO 0x560F80: extents of morph frame Frame div ScaleFrames of the first mesh object (needs
    OSWVectorFileObjects). The initial values and the empty-list case are those of the original. }
  Sub_004A2188(AMin, 3.4E38, 3.4E38, 3.4E38);
  Sub_004A2188(AMax, 1.5E-45, 1.5E-45, 1.5E-45);
  Sub_004A2188(AMin, -0.5, -0.5, -0.5);
  Sub_004A2188(AMax, 0.5, 0.5, 0.5);
end;

function TXLODActorItem.Sub_005610D0: TAffineVector;
begin
  if not FBoundsValid then
    Sub_00560CD4;
  Result := FMaximum;
end;

procedure TXLODActorItem.Sub_005610F8(var V: TAffineVector);
begin
  if not FCenterValid then
  begin
    { PORT: TODO 0x5610F8: sum of the vertex centers of all mesh objects (mesh object slot 21) divided by their
      count (needs OSWVectorFileObjects). }
    V := NullVector;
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
begin
  { PORT: TODO 0x561200 (805 bytes): select this LOD in the owner actor (SetActorIndex/SetLODIndex), release the
    current mesh data, look the file up in the owner's mesh objects library (0x55B850) or create it there
    (0x55B884) and load it with the vector file format class of the extension (0x4F7094/0x4F722C, under the
    scene's begin/end update 0x4CFEF4/0x4CFEF8); then the tangent space and bone texcoord options
    (0x4FB178/0x4FB1A4/0x4FB150/0x4FB128/0x4FB1D0/0x4FB214, only when GL_ARB_vertex_program 0x901B35 is present).
    Needs OSWVectorFileObjects and XMeshObjectsLibrary. }
  if AFileName <> '' then
  begin
    FOwner.FOwner.SetActorIndex(FOwner.FIndex);
    FOwner.FOwner.SetLODIndex(FIndex);
    Sub_0056157C;
    if FMeshData = nil then
      FMeshData := XMeshObjectsLibrary.Sub_0055B60C;
    FMeshData.Sub_0055B730;
    FFileName := AFileName;
  end;
end;

function TXLODActorItem.Sub_00561528: TObject;
begin
  { PORT: TODO 0x561528: the first mesh object of class TMorphableMeshObject (VMT 0x4F6368) (needs
    OSWVectorFileObjects) }
  Result := nil;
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
begin
  { PORT: TODO 0x561594 (434 bytes): ray cast against the triangles of the mesh objects (0x4FB3F0 extract
    triangles, 0x4A758C RayCastTriangleIntersect), nearest hit, results back to absolute coordinates, normal
    normalized for inverted normals (needs OSWVectorFileObjects). }
  Result := False;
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
begin
  { PORT: TODO 0x561B80 (960 bytes): writes 'Name', 'LODList.Items.<i>' (ScaleFrames, DistanceMin, DistanceMax,
    FrameInterpolation, TangentSpace, TangentSpaceFake, the four texcoord indices, TangentSpaceFileName,
    MeshObjects.LoadFromFile) and 'ImposterBuilder' (Impostored, ImposterFrame and the builder settings) with the
    OSWSerializer writers 0x8971C4/0x895430/0x8970B0/0x89713C/0x896E90/0x896F1C/0x897600/0x898178. Editor-only
    path (SaveToFile). }
  Result := Node <> nil;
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
begin
  if Sub_00562434 > 0 then
  begin
    if FOctree = nil then
      FOctree := TOctree.Create;
    { PORT: TODO 0x562570: InitializeTree(bounds of LOD 0, triangles of the mesh objects of LOD FCollisionMeshIndex
      (0x4FB3F0), TreeDepth) (needs OSWVectorFileObjects). The tree stays empty. }
    FOctree.Sub_004F4248;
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
    { PORT: TODO 0x562988: the default builder settings (material library of the mesh library +8, SampleSize 64,
      SamplingRatioBias 1.5, corona 0 elevation 0 / 8 samples, Lighting 2, SamplesAlphaScale 1, BackColor
      0x8F58BC, BuildOffset 0x8F4A98, ImposterOptions [1, 3], ImposterReference 0, AlphaTreshold 0.3, Compression/
      MagFilter/MinFilter 1, MinDistance 0) through the OSWImposter setters. }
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
  { PORT: TODO XLightShader: if FDynamicUniforms = nil then FDynamicUniforms := TXDynamicUniforms.Create (0x858E14);
    FDynamicUniforms.Sub_008590D4 (clear) }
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
  FDynamicUniforms.Free;          { PORT: Destroy in the game; nil until XLightShader is ported }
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
    { PORT: TODO XLightShader: FDynamicUniforms.Sub_00858E88(Src.FDynamicUniforms) (assign) }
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
begin
  { PORT: TODO 0x562F24 (3835 bytes): the .lod text loader. Order of the original: delete the collections
    (0x565624), slot B4, defaults (0x562BA8), parse AStream with TOSWParserEx (0x8986C0/0x89917C), root struct 0:
    HorizonRadiusFactor, SortID, CustomExtents(+Min/Max), MeshPooled, MeshChildPooled, MeshPoolMinDist,
    MeshPoolMaxDist, MeshChildPoolMaxDist, MatPooled/ShaderLODList, DynamicUniforms, DistanceMax, Roll/Pitch/Turn
    angle, ShowAxes, Tag, TagFloat, VisibilityCulling, Visible, NormalsOrientation, ObjectsSorting, AnimationMode,
    CurrentFrame, CurrentFrameDelta, StartFrame, EndFrame, FrameInterpolation, Interval, Reference,
    UseMeshMaterials, IgnoreMissingTextures, LODIndex, ActorIndex, AutoCentering, Direction, Up, Position, Scale,
    Options, RenderOptimizeOptions, ObjectStyle, Animations.LoadFromFile, TransformationFrameList.LoadFromFile,
    ActorList.Items (name, collisionmeshindex, LODList.items via 0x5617EC, ImposterBuilder); then the
    transformation frames (0x5644B0), slots A8/BC?/C8/C4, 0x4C9F24, 0x5652FC, actor/LOD index, start/end/current
    frame, CurrentFrameBlend := -1, CurrentFrameDelta, 0x567064, 0x567430.
    Needs the setters of OSWVectorFileObjects/OSWScene/XBaseActor; the shape is in the bundle body. }
  Sub_00565624;
  Sub_00562BA8;
  FFileNameTransformationFrameList := '';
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
begin
  { PORT: TODO 0x56457C (1737 bytes): the .lod text writer (TOSWParserEx 0x899DBC root, the keys of the loader in
    the order AutoCentering, Direction, Up, Position, Scale, HorizonRadiusFactor, SortID, CustomExtents..., then
    'ActorList.Items.<i>' via 0x561B80, saved with 0x899ADC(AFileName)). Editor-only path. }
end;

procedure TXLODActor.Sub_005644B0(const AFileName: AnsiString);
begin
  { PORT: TODO 0x5644B0: FIdentityTLFFrame := -1; load a TStringList (0x4229D8) from AFileName (mode $40),
    FFileNameTransformationFrameList := AFileName, TransformationFrameList.Sub_004F8024(list) (needs
    OSWVectorFileObjects TSkeletonFrame loader and write access to XBaseActor.FIdentityTLFFrame). }
  FFileNameTransformationFrameList := AFileName;
end;

function TXLODActor.Sub_004CA690: TVector;
begin
  if GetCurrentLODActorCollection <> nil then
    Result := GetCurrentLODActorCollection.Sub_00562470
  else
    Result := inherited Sub_004CA690;
end;

procedure TXLODActor.Sub_00509ABC;
begin
  { PORT: TODO 0x5650AC (338 bytes): auto centering of every LOD of every collection (center 0x5610F8 or the
    negated box center per axis, translate the mesh objects 0x4FB3C4) (needs OSWVectorFileObjects). }
end;

procedure TXLODActor.Sub_00509B78;
begin
  { PORT: TODO 0x565208: auto scaling of every LOD by the AutoScaling coordinates (+C8) when not (1,1,1)
    (vertices of every mesh object 0x4AA0B4) (needs OSWVectorFileObjects). }
end;

procedure TXLODActor.Sub_005652FC;
begin
  { PORT: TODO 0x5652FC (513 bytes): GotColors := some mesh object has as many colors as vertices; then the
    missing colors of the others are filled with 0x8F4AF4 (needs OSWVectorFileObjects). }
  GotColors := False;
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
begin
  { PORT: TODO 0x565A0C (420 bytes): with baroCompileFrameOnRequest and animations (or a non-morph reference),
    compiles every LOD of the current collection: render mode 2 -> mesh object 0x4FBF94(rci, TangentSpace,
    ShaderLODFallback); render mode 0 and (no interpolation or aarTLF) and DistanceMax <= FDistanceMax -> renders
    it once (SetLODIndex, FrameInterpolation 0, ScaleFrames, slot of 0x553610); then restores the LOD index
    (needs OSWVectorFileObjects). The Prepared flag is set as in the original. }
  Sub_005658F4(FActorIndex).FPrepared := True;
end;

procedure TXLODActor.Sub_00565BB0(var rci: TRenderContextInfo);
begin
  { PORT: TODO 0x565BB0 (224 bytes): no recovered body; disassemble before use. }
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
      Result := C.FImposterBuilder.Sub_0055E158(TOSWBaseSceneObject(C), AMaterial);  // the game passes the collection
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
begin
  { PORT: TODO 0x565E68 (527 bytes): saves the animation state, selects the imposter's collection with LOD 0 and
    its frame (ImposterFrame when the morphable mesh has more than one morph target), renders with glPushMatrix /
    glMultMatrixf(LocalMatrix) / 0x553610 (repeated per pass of the material 0x4F00DC/0x4F025C) / glPopMatrix,
    ignoreMaterials cleared, then restores the state (needs OSWVectorFileObjects for 0x561528). }
end;

procedure TXLODActor.Sub_00566078(var rci: TRenderContextInfo; Count: Integer);
begin
  FDistance2 := FMeshPoolMinDist2;
  SetLODIndex(Sub_005658F4(FActorIndex).Sub_00562394(FMeshPoolMinDist2));
  G008F6328 := Sub_00565814;
  { PORT: TODO 0x566078 (rest): G008F6328.Count(+28) := 0, create the vertex/normal/texcoord lists (+18/+1C/+20,
    TAffineVectorList) and with GotColors the color list (+24, TVectorList), grow them to
    3 * triangle count of the mesh objects (0x4FB530) * Count (needs XMeshObjectsLibrary/OSWVectorFileObjects). }
end;

procedure TXLODActor.Sub_005661A0(var rci: TRenderContextInfo; var M: TMatrix);
begin
  { PORT: TODO 0x5661A0 (3285 bytes): appends the current frame of the current LOD, transformed by M (and the
    blended/interpolated transformation frames for aarTLF), to the pooled batch G008F6328; flushes at 65000
    vertices (0x566E78); skinned meshes (render mode 2) use 0x4FC3E0/0x4FC468/0x505458/0x505828; counts
    G008F61FC/G008F6204/G008F6208 (needs OSWVectorFileObjects). }
end;

procedure TXLODActor.Sub_00566E78(var rci: TRenderContextInfo);
begin
  { PORT: TODO 0x566E78 (492 bytes): draws the pooled batch G008F6328 with client arrays (vertex 0x8074, normal
    0x8075 unless ignoreMaterials, color 0x8076 with GotColors, texcoord 0x8078 via the multitexture client
    entry points 0x902E30/0x902E34/0x902E38, glDrawArrays(GL_TRIANGLES, 0, Count) inside the
    0x9029A0/0x9029A4 lock when 0x901B84) (needs XMeshObjectsLibrary for the lists). }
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
begin
  { PORT: TODO 0x567298 / 0x5671B0: once (FShaderLODChecked), when the light shader supports GLSL (0x85AAE4),
    for every shader LOD level: shader programs 0x85B214(level, 1/2) that are bone shaders (+29): skinned LODs in
    the level's distance range with more bones (0x4FB258) than the program (+2C) disable the level (F4 := F8,
    FC := -2), else set ShaderLODFallback (needs XLightShader and OSWVectorFileObjects). }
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
