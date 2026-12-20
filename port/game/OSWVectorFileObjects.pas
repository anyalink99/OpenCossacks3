unit OSWVectorFileObjects;
{$I oc3.inc}

{ PARTIAL SKELETON of the native unit OSWVectorFileObjects (0x004F5xxx..0x0050Axxx, bundle 380 KB, queue q1, not
  ported yet). It exists so that XBaseActor, XLODActor, XLODProxyActor and the units above them compile. It holds:
  - the declarations of port/decl/OSWVectorFileObjects.pas (fields public, layouts unchanged),
  - the enumerations whose names are in GameUnit352 (0x008F5DDC, 0x008F5DF4, 0x008F5E04),
  - the members the ported units call, with the VMT slots of TOSWBaseMesh (VMT 0x4F6C38, InstanceSize 0xDC:
    slots B0..E0 introduced here, read from the game image).
  Bodies: the small accessors are real (from the disassembly / bundle); every other body is a `PORT: TODO` stub
  (no mesh loading, no rendering). Replace the whole unit with the real port of the bundle. Do not extend the
  stubs with invented behaviour. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWMisc, OSWApplicationFileIO, OSWPersistentClasses, OSWVectorLists,
  OSWScene, OSWTexture;

type
  TMeshNormalsOrientation = (mnoDefault, mnoInvert);
  TActorAnimationMode = (aamNone, aamPlayOnce, aamLoop, aamBounceForward, aamBounceBackward, aamLoopBackward,
    aamExternal);
  { names 0x008F5DDC }
  TActorAnimationReference = (aarMorph, aarSkeleton, aarNone, aarTransform);
  { names 0x008F5DF4 }
  TActorFrameInterpolation = (afpNone, afpLinear, afpSkin, afpLSkin);
  { names 0x008F5E04 }
  TMeshAutoCentering = (macCenterX, macCenterY, macCenterZ, macUseBarycenter);
  TMeshAutoCenterings = set of TMeshAutoCentering;
  TMeshObjectMode = (momTriangles, momTriangleStrip, momFaceGroups);
  TSkeletonFrameTransform = (sftRotation, sftQuaternion);

  TVectorFile = class(TDataFile)
  public
    FNormalsOrientation: TMeshNormalsOrientation;
    FDefaultModeValue: Integer;
  end;

  TVectorFileFormatsList = class(TPersistentObjectList);

  TSkeletonFrameList = class(TPersistentObjectList)
  public
    FOwner: TPersistent;
  end;

  TSkeletonColliderList = class(TPersistentObjectList)
  public
    FOwner: TPersistent;
  end;

  { the transformation frames of an actor (layout of the GLScene-named class; offsets not verified) }
  TSkeletonFrame = class(TPersistentObject)
  public
    FOwner: TSkeletonFrameList;
    FName: AnsiString;
    FPosition: TAffineVectorList;
    FRotation: TAffineVectorList;
    FLocalMatrixList: PMatrixArray;
    FQuaternion: TQuaternionList;
    FTransformMode: TSkeletonFrameTransform;
    constructor Create; override;
    destructor Destroy; override;
    function Sub_004F7CC8: PMatrixArray;                    { LocalMatrixList (built on demand) }
    procedure Sub_004F7FD4;                                 { FlushLocalMatrixList }
    function Sub_004F8010: Integer;                         { frame count }
    procedure Sub_004F8024(AList: TStrings);                { load the frames of a text list }
    property Position: TAffineVectorList read FPosition;
    property Rotation: TAffineVectorList read FRotation;
    property Quaternion: TQuaternionList read FQuaternion;
    property TransformMode: TSkeletonFrameTransform read FTransformMode write FTransformMode;
  end;

  TMeshObjectList = class;
  TFaceGroups = class;                           { s11a: added (face groups of a mesh object) }

  { base mesh object: IPersistentObject at +4, so the fields start at +8 (0x4FADDC reads Visible at +14) }
  TBaseMeshObject = class(TPersistentObject)
  public
    FName: AnsiString;                           { 08 }
    FVertices: TAffineVectorList;                { 0C }
    FNormals: TAffineVectorList;                 { 10 }
    FVisible: Boolean;                           { 14 }
    procedure Sub_004F74BC;                                 { Clear: normals and vertices }
    procedure Sub_004F74E0;                                 { EnsureExtents }
    property Vertices: TAffineVectorList read FVertices;
    property Normals: TAffineVectorList read FNormals;
    property Visible: Boolean read FVisible write FVisible;
  end;

  TMeshObject = class(TBaseMeshObject)
  public
    FFaceGroups: TFaceGroups;                    { native +40; s11a: added, read by OSWBaseMeshSilhouette }
    function Sub_004FB5E0: Integer; virtual;                { TriangleCount; PORT: TODO }
    procedure Sub_004FA860(var rci: TRenderContextInfo); virtual; { slot $6C BuildList; s5d: added (XCover), PORT: TODO }
  end;

  TMeshMorphTarget = class(TBaseMeshObject);

  TMeshMorphTargetList = class(TPersistentObjectList)
  public
    function Sub_004FB73C(Index: Integer): TMeshMorphTarget; { GetMeshMorphTarget }
  end;

  TMorphableMeshObject = class(TMeshObject)
  public
    FMorphTargets: TMeshMorphTargetList;
    property MorphTargets: TMeshMorphTargetList read FMorphTargets;
  end;

  TSkinnedMeshObject = class(TMorphableMeshObject)
  public
    procedure Sub_004FC164(Frame: Integer; var rci: TRenderContextInfo);
    procedure Sub_004FC1B4(Frame1, Frame2: Integer; Delta: Single; var rci: TRenderContextInfo);
    procedure Sub_004FC21C(BlendFrame, Frame: Integer; T: Single; var rci: TRenderContextInfo);
    procedure Sub_004FC2E4(BlendFrame1, BlendFrame2, Frame1, Frame2: Integer; Delta, T: Single;
      var rci: TRenderContextInfo);
  end;

  { the mesh objects of a mesh (VMT 0x4F608C) }
  TMeshObjectList = class(TPersistentObjectList)
  public
    FOwner: TObject;                             { owner mesh }
    Field20: Integer;                            { render mode: 0 morph, 1, 2 skinned (read by XBaseActor/XLODActor) }
    FCachedMorphCount: Integer;
    procedure Sub_004FADDC(var rci: TRenderContextInfo);    { render the visible mesh objects }
    procedure Sub_004FAE10(var rci: TRenderContextInfo; Frame: Integer);
    procedure Sub_004FB024(Index: Integer);                 { MorphTo }
    procedure Sub_004FB068(Index1, Index2: Integer; Factor: Single); { Lerp }
    function Sub_004FB0C0: Integer;                         { MorphTargetCount }
    function Sub_004FB2F0(Index: Integer): TMeshObject;     { GetMeshObject }
    function Sub_004FB530: Integer;                         { TriangleCount }
    procedure Sub_004FB3C4(const Delta: TAffineVector);     { Translate; s5d: added (XCover), PORT: TODO }
  end;

  TOSWBaseMesh = class(TOSWSceneObject)
  public
    FNormalsOrientation: TMeshNormalsOrientation; { A8 }
    FMaterialLibrary: TOSWMaterialLibrary;        { AC }
    FLightmapLibrary: TOSWMaterialLibrary;        { B0 }
    FField0225: TVector;                          { B4 }
    FUseMeshMaterials: Boolean;                   { C4 }
    FOverlaySkeleton: Boolean;                    { C5 }
    FIgnoreMissingTextures: Boolean;              { C6 }
    FAutoCentering: TMeshAutoCenterings;          { C7 }
    FAutoScaling: TOSWCoordinates;                { C8 }
    FField0465: Boolean;                          { CC }
    FConnectivity: TObject;                       { D0 }
    FMeshObjects: TMeshObjectList;                { D4 }
    FSkeleton: TPersistentObject;                 { D8 TSkeleton }
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary);   { 0x5098C4 }
    procedure SetLightmapLibrary(Value: TOSWMaterialLibrary);
    procedure SetNormalsOrientation(Value: TMeshNormalsOrientation); { 0x509968 }
    procedure SetUseMeshMaterials(Value: Boolean);              { 0x509CAC }
  public
    constructor Create(AOwner: TComponent); override;           { 0x509214 }
    function Sub_00509AAC(V, Lo, Hi: Integer): Integer; virtual; { slot B0 }
    procedure Sub_00509C08; virtual;                            { slot B4 }
    procedure Sub_00509C6C; virtual;                            { slot B8 }
    function Sub_00509C98: TMeshObjectList; virtual;            { slot BC MeshObjects }
    procedure Sub_00509CA0(Source: TPersistent); virtual;       { slot C0 }
    procedure Sub_00509ABC; virtual;                            { slot C4 PerformAutoCentering }
    procedure Sub_00509B78; virtual;                            { slot C8 PerformAutoScaling }
    procedure Sub_00509408(const AFileName: String); virtual;   { slot CC LoadFromFile }
    procedure Sub_00509468(const AFileName: String; AStream: TStream); virtual; { slot D0 LoadFromStream }
    procedure Sub_0050956C(const AFileName: String); virtual;   { slot D4 SaveToFile }
    procedure Sub_005095CC(const AFileName: String; AStream: TStream); virtual; { slot D8 SaveToStream }
    procedure Sub_00509648(const AFileName: String); virtual;   { slot DC AddDataFromFile }
    procedure Sub_005096A8(const AFileName: String; AStream: TStream); virtual; { slot E0 AddDataFromStream }
    property MeshObjects: TMeshObjectList read FMeshObjects;
    property AutoScaling: TOSWCoordinates read FAutoScaling;
  published
    property AutoCentering: TMeshAutoCenterings read FAutoCentering write FAutoCentering default [];
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMaterialLibrary;
    property LightmapLibrary: TOSWMaterialLibrary read FLightmapLibrary write SetLightmapLibrary;
    property UseMeshMaterials: Boolean read FUseMeshMaterials write SetUseMeshMaterials default True;
    property NormalsOrientation: TMeshNormalsOrientation read FNormalsOrientation write SetNormalsOrientation
      default mnoDefault;
    property IgnoreMissingTextures: Boolean read FIgnoreMissingTextures write FIgnoreMissingTextures;
  end;

  TFaceGroupMeshMode = (fgmmTriangles, fgmmTriangleStrip, fgmmFlatTriangles, fgmmTriangleFan);

  TFaceGroup = class(TPersistentObject)
  public
    FOwner: TPersistentObjectList;               { 08 TFaceGroups }
    FMaterialName: String;                       { 0C }
    FMaterialCache: TOSWLibMaterial;             { 10 }
    FLightMapIndex: Integer;                     { 14 }
    FRenderGroupID: Integer;                     { 18 }
    function Sub_00506734: Integer; virtual; abstract; { slot $4C TriangleCount; s11a: added }
  end;

  TFGVertexIndexList = class(TFaceGroup)
  public
    FVertexIndices: TIntegerList;                { 1C }
    FMode: TFaceGroupMeshMode;                   { 20 }
    function Sub_00506734: Integer; override;    { 0x506734 TriangleCount; s11a: added }
  end;

  { the face groups of a mesh object; s11a: added }
  TFaceGroups = class(TPersistentObjectList)
  public
    function Sub_00509074(Index: Integer): TFaceGroup; { 0x509074 GetFaceGroup }
  end;

  { s5d: added (XCover reads the texture coordinates of face group 0) }
  TFGIndexTexCoordList = class(TFGVertexIndexList)
  public
    FTexCoords: TAffineVectorList;               { 24 }
  end;

  TFGVertexNormalTexIndexList = class(TFGVertexIndexList)
  public
    FNormalIndices: TIntegerList;                { 24 }
    FTexCoordIndices: TIntegerList;              { 28 }
  end;

implementation

{ TSkeletonFrame }

constructor TSkeletonFrame.Create;
begin
  inherited Create;
  FPosition := TAffineVectorList.Create;
  FRotation := TAffineVectorList.Create;
  FQuaternion := TQuaternionList.Create;
end;

destructor TSkeletonFrame.Destroy;
begin
  Sub_004F7FD4;
  FRotation.Free;
  FPosition.Free;
  FQuaternion.Free;
  inherited Destroy;
end;

function TSkeletonFrame.Sub_004F7CC8: PMatrixArray;
begin
  { PORT: TODO 0x4F7CC8 (776 bytes): builds the local matrix of every frame from Position and Rotation or
    Quaternion (by TransformMode). }
  Result := FLocalMatrixList;
end;

procedure TSkeletonFrame.Sub_004F7FD4;
begin
  if Assigned(FLocalMatrixList) then
  begin
    FreeMem(FLocalMatrixList);
    FLocalMatrixList := nil;
  end;
end;

function TSkeletonFrame.Sub_004F8010: Integer;
begin
  { PORT: TODO 0x4F8010: calls through the slot 0x008FC724 (frame count); the position count stands in. }
  Result := FPosition.Count;
end;

procedure TSkeletonFrame.Sub_004F8024(AList: TStrings);
begin
  { PORT: TODO 0x4F8024 (728 bytes): parse the frames of the text list. }
end;

{ TBaseMeshObject }

procedure TBaseMeshObject.Sub_004F74BC;
begin
  FNormals.Clear;
  FVertices.Clear;
end;

procedure TBaseMeshObject.Sub_004F74E0;
begin
  { PORT: TODO 0x4F74E0: computes the cached extents when they are both null. }
end;

{ TFGVertexIndexList / TFaceGroups (s11a) }

{ 0x506734: mode 4 (quads) is not in TFaceGroupMeshMode here, hence Ord }
function TFGVertexIndexList.Sub_00506734: Integer;
begin
  case Ord(FMode) of
    0, 2: Result := FVertexIndices.Count div 3;
    1, 3:
      begin
        Result := FVertexIndices.Count - 2;
        if Result < 0 then
          Result := 0;
      end;
    4: Result := FVertexIndices.Count div 2;
  else
    Result := 0;
  end;
end;

{ 0x509074 }
function TFaceGroups.Sub_00509074(Index: Integer): TFaceGroup;
begin
  Result := TFaceGroup(FList^[Index]);
end;

{ TMeshObject }

function TMeshObject.Sub_004FB5E0: Integer;
begin
  Result := 0;   { PORT: TODO TriangleCount by mode }
end;

{ 0x4FA860 (slot $6C); s5d: added }
procedure TMeshObject.Sub_004FA860(var rci: TRenderContextInfo);
begin
  { PORT: TODO BuildList of the mesh object (0x4FA860) }
end;

{ TMeshMorphTargetList }

function TMeshMorphTargetList.Sub_004FB73C(Index: Integer): TMeshMorphTarget;
begin
  Result := TMeshMorphTarget(List^[Index]);
end;

{ TSkinnedMeshObject }

procedure TSkinnedMeshObject.Sub_004FC164(Frame: Integer; var rci: TRenderContextInfo);
begin
  { PORT: TODO 0x4FC164 }
end;

procedure TSkinnedMeshObject.Sub_004FC1B4(Frame1, Frame2: Integer; Delta: Single; var rci: TRenderContextInfo);
begin
  { PORT: TODO 0x4FC1B4 }
end;

procedure TSkinnedMeshObject.Sub_004FC21C(BlendFrame, Frame: Integer; T: Single; var rci: TRenderContextInfo);
begin
  { PORT: TODO 0x4FC21C }
end;

procedure TSkinnedMeshObject.Sub_004FC2E4(BlendFrame1, BlendFrame2, Frame1, Frame2: Integer; Delta, T: Single;
  var rci: TRenderContextInfo);
begin
  { PORT: TODO 0x4FC2E4 }
end;

{ TMeshObjectList }

procedure TMeshObjectList.Sub_004FADDC(var rci: TRenderContextInfo);
begin
  { PORT: TODO 0x4FADDC: for every visible mesh object call its render slot 27 (0x6C). }
end;

procedure TMeshObjectList.Sub_004FAE10(var rci: TRenderContextInfo; Frame: Integer);
begin
  { PORT: TODO 0x4FAE10 (531 bytes) }
end;

procedure TMeshObjectList.Sub_004FB024(Index: Integer);
begin
  { PORT: TODO 0x4FB024: MorphTo(Index) of every morphable mesh object. }
end;

procedure TMeshObjectList.Sub_004FB068(Index1, Index2: Integer; Factor: Single);
begin
  { PORT: TODO 0x4FB068: Lerp(Index1, Index2, Factor) of every morphable mesh object. }
end;

function TMeshObjectList.Sub_004FB0C0: Integer;
var
  I: Integer;
begin
  { 0x4FB0C0 (bundle body; check the cache field offset when porting) }
  if FCachedMorphCount = -1 then
  begin
    FCachedMorphCount := MaxInt;
    for I := 0 to Count - 1 do
      if Sub_004FB2F0(I) is TMorphableMeshObject then
        with TMorphableMeshObject(Sub_004FB2F0(I)) do
          if Self.FCachedMorphCount > MorphTargets.Count then
            Self.FCachedMorphCount := MorphTargets.Count;
    if FCachedMorphCount = MaxInt then
      FCachedMorphCount := 0;
  end;
  Result := FCachedMorphCount;
end;

function TMeshObjectList.Sub_004FB2F0(Index: Integer): TMeshObject;
begin
  Result := TMeshObject(List^[Index]);
end;

function TMeshObjectList.Sub_004FB530: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to Count - 1 do
    Result := Result + Sub_004FB2F0(I).Sub_004FB5E0;
end;

{ 0x4FB3C4; s5d: added }
procedure TMeshObjectList.Sub_004FB3C4(const Delta: TAffineVector);
begin
  { PORT: TODO Translate the vertices of every mesh object (0x4FB3C4) }
end;

{ TOSWBaseMesh }

constructor TOSWBaseMesh.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  { PORT: TODO 0x509214: ObjectStyle flag, the skeleton (0x4F8B14) and the AutoScaling coordinates
    (0x890888 with 0x8FC6C8); FField0225 := -1.0 at +B4 as in the game. }
  if FMeshObjects = nil then
  begin
    FMeshObjects := TMeshObjectList.Create;
    FMeshObjects.FOwner := Self;
    FMeshObjects.FCachedMorphCount := -1;
  end;
  FUseMeshMaterials := True;
  FAutoCentering := [];
  FField0225[0] := -1.0;
end;

procedure TOSWBaseMesh.SetMaterialLibrary(Value: TOSWMaterialLibrary);
begin
  { PORT: TODO 0x5098C4: also drops the handles (0x509C48) and the free notifications of the old/new library }
  if FMaterialLibrary = Value then Exit;
  FMaterialLibrary := Value;
  Sub_004CB85C;
end;

procedure TOSWBaseMesh.SetLightmapLibrary(Value: TOSWMaterialLibrary);
begin
  if FLightmapLibrary = Value then Exit;
  FLightmapLibrary := Value;
  Sub_004CB85C;
end;

procedure TOSWBaseMesh.SetNormalsOrientation(Value: TMeshNormalsOrientation);
begin
  if Value <> FNormalsOrientation then
  begin
    FNormalsOrientation := Value;
    Sub_004CB85C;                 { slot A0 StructureChanged }
  end;
end;

procedure TOSWBaseMesh.SetUseMeshMaterials(Value: Boolean);
begin
  if Value <> FUseMeshMaterials then
  begin
    FUseMeshMaterials := Value;
    { PORT: TODO 0x509CAC: if the list handle is allocated (+CC) and not Value: 0x509C48 }
    Sub_004CB85C;
  end;
end;

function TOSWBaseMesh.Sub_00509AAC(V, Lo, Hi: Integer): Integer;
begin
  if V < Lo then
    Result := Lo
  else if V > Hi then
    Result := Hi
  else
    Result := V;
end;

procedure TOSWBaseMesh.Sub_00509C08;
begin
  Sub_004CB85C;
end;

procedure TOSWBaseMesh.Sub_00509C6C;
begin
  { PORT: TODO 0x509C6C: mesh objects slot 20 and the lightmap library +34 call 0x4F0DC8 }
end;

function TOSWBaseMesh.Sub_00509C98: TMeshObjectList;
begin
  Result := FMeshObjects;
end;

procedure TOSWBaseMesh.Sub_00509CA0(Source: TPersistent);
begin
  FMeshObjects.Assign(Source);
end;

procedure TOSWBaseMesh.Sub_00509ABC;
begin
  { PORT: TODO 0x509ABC }
end;

procedure TOSWBaseMesh.Sub_00509B78;
begin
  { PORT: TODO 0x509B78 }
end;

procedure TOSWBaseMesh.Sub_00509408(const AFileName: String);
var
  S: TStream;
begin
  if AFileName = '' then Exit;
  S := OSWApplicationFileIO.Sub_004C32FC(AFileName, $20, False);
  try
    Sub_00509468(AFileName, S);
  finally
    S.Free;
  end;
end;

procedure TOSWBaseMesh.Sub_00509468(const AFileName: String; AStream: TStream);
begin
  { PORT: TODO 0x509468 (260 bytes): vector file format by extension, LoadFromStream, auto scaling/centering }
end;

procedure TOSWBaseMesh.Sub_0050956C(const AFileName: String);
var
  S: TStream;
begin
  if AFileName = '' then Exit;
  S := OSWApplicationFileIO.Sub_004C32FC(AFileName, $FFFF, False);
  try
    Sub_005095CC(AFileName, S);
  finally
    S.Free;
  end;
end;

procedure TOSWBaseMesh.Sub_005095CC(const AFileName: String; AStream: TStream);
begin
  { PORT: TODO 0x5095CC }
end;

procedure TOSWBaseMesh.Sub_00509648(const AFileName: String);
begin
  { PORT: TODO 0x509648 }
end;

procedure TOSWBaseMesh.Sub_005096A8(const AFileName: String; AStream: TStream);
begin
  { PORT: TODO 0x5096A8 }
end;

end.
