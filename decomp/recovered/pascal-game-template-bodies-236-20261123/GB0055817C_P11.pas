//sym TOSWOSSVectorFile.LoadFromStream
//bind System.TObject.Free 404574
unit GB0055817C_P11;
{ OSWFileOSS: TOSWOSSVectorFile.LoadFromStream reads an OSS skinned mesh: a header of six
  counts, the vertices, triangle vertex indices, texture coordinates (V flipped) and texture
  indices; it builds the normals, reads the bone weights of every vertex (sorted by weight
  and normalized), and reads the skeleton frames (one position and one rotation per frame
  step, rotation axis mirrored). }
interface
uses Classes;
type
  TAffineVector = array[0..2] of Single;
  TVector = array[0..3] of Single;
  TTexPoint = record
    S, T: Single;
  end;
  TBaseList = class(TPersistent)
  public
    F4: Integer;
    FCount: Integer;
    FC: array[$C..$23] of Byte;
    FList: Pointer;
    procedure dep_004A95B4(Value: Integer);                 { SetCount }
    function dep_004A967C: Integer;                         { DataSize }
    property Count: Integer read FCount write dep_004A95B4;
  end;
  TIntegerList = class(TBaseList)
  end;
  TAffineVectorList = class(TBaseList)
  public
    procedure dep_004A9E64(Index: Integer; const Value: TAffineVector);   { SetItems }
    property Items[Index: Integer]: TAffineVector write dep_004A9E64; default;
  end;
  TVectorList = class(TBaseList)
  public
    procedure dep_004AA9E8(Index: Integer; const Value: TVector);         { SetItems }
    property Items[Index: Integer]: TVector write dep_004AA9E8; default;
  end;
  TTexPointList = class(TBaseList)
  public
    constructor dep_004AA3F8;                                             { Create }
    function dep_004AA4BC(Index: Integer): TTexPoint;                     { GetItems }
    property Items[Index: Integer]: TTexPoint read dep_004AA4BC; default;
  end;
  TTexPointListClass = class of TTexPointList;
  TPersistentObjectList = class(TPersistent)
  public
    F4: Integer;
    FList: Pointer;
    FCount: Integer;
  end;
  TMeshObjectList = class(TPersistentObjectList)
  public
    F10: array[$10..$23] of Byte;
    FFrameCount: Integer;
  end;
  TSkeletonFrameList = class;
  TSkeletonFrame = class(TPersistent)
  public
    F4: array[$4..$F] of Byte;
    FPosition: TAffineVectorList;
    F14: Integer;
    FRotation: TVectorList;
    F1C: Integer;
    FIsQuaternion: Boolean;
    constructor dep_004F7AD4(AOwner: TSkeletonFrameList);   { CreateOwned }
  end;
  TSkeletonFrameList = class(TPersistentObjectList)
  public
    function dep_004F8404(Index: Integer): TSkeletonFrame;               { GetSkeletonFrame }
    property Items[Index: Integer]: TSkeletonFrame read dep_004F8404; default;
  end;
  TSkeletonFrameClass = class of TSkeletonFrame;
  TFGVertexNormalTexIndexList = class(TPersistent)
  public
    F4: array[$4..$1B] of Byte;
    FVertexIndices: TIntegerList;
    F20: Integer;
    FNormalIndices: TIntegerList;
    FTexCoordIndices: TIntegerList;
    constructor dep_005060A0(AOwner: TObject);              { CreateOwned }
  end;
  TFGVertexNormalTexIndexListClass = class of TFGVertexNormalTexIndexList;
  TSkinnedMeshObject = class(TPersistent)
  public
    F4: array[$4..$B] of Byte;
    FVertices: TAffineVectorList;
    FNormals: TAffineVectorList;
    F14: array[$14..$33] of Byte;
    FTexCoords: TAffineVectorList;
    F38: array[$38..$3F] of Byte;
    FFaceGroups: TObject;
    FMode: Byte;
    F45: array[$45..$5F] of Byte;
    FSkeletonFrames: TSkeletonFrameList;
    F64: Pointer;
    FVerticeBoneWeightCount: Integer;
    F6C: Integer;
    FBonesPerVertex: Integer;
    F74: array[$74..$7B] of Byte;
    FFrameCount: Integer;
    constructor dep_004F8E8C(AOwner: TMeshObjectList);      { CreateOwned }
    procedure dep_004F75BC(VertexIndices: TIntegerList; Mode: Byte; NormalIndices: TIntegerList);  { BuildNormals }
    procedure dep_004FBA38(Value: Integer);                 { SetVerticeBoneWeightCount }
    procedure dep_004FBA70(Value: Integer);                 { SetBonesPerVertex }
    procedure dep_00505D7C(VertexID, BoneIndex, BoneID: Integer; Weight: Single);  { sets a bone weight }
  end;
  TSkinnedMeshObjectClass = class of TSkinnedMeshObject;
  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure dep_00890850; virtual;
  end;
  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
    procedure dep_00890854; virtual;
  end;
  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  public
    procedure dep_004CC3A4; virtual;
    procedure dep_004CC3B0; virtual;
    procedure dep_004C99A8; virtual;
    procedure dep_004CAB0C; virtual;
    procedure dep_004C99EC; virtual;
    procedure dep_004C9928; virtual;
    procedure dep_004CA590; virtual;
    procedure dep_004CA690; virtual;
    procedure dep_004CA6AC; virtual;
    procedure dep_004CA740; virtual;
    procedure dep_004CA884; virtual;
    procedure dep_004CA8F4; virtual;
    procedure dep_004CA980; virtual;
    procedure dep_004C9EE4; virtual;
    procedure dep_004C9F04; virtual;
    procedure dep_004C9E8C; virtual;
    procedure dep_004C9A64; virtual;
    procedure dep_004CBBA0; virtual;
    procedure dep_004CBC20; virtual;
    procedure dep_004CB90C; virtual;
    procedure dep_004C99F0; virtual;
    procedure dep_004C99F4; virtual;
    procedure dep_004C9A0C; virtual;
    procedure dep_004CBD30; virtual;
    procedure dep_004CBF58; virtual;
    procedure dep_004CBFB4; virtual;
    procedure dep_004CB85C; virtual;
    procedure dep_004CB948; virtual;
    procedure dep_004CB8DC; virtual;
    procedure dep_004CC514; virtual;
  end;
  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  end;
  TOSWImmaterialSceneObject = class(TOSWCustomSceneObject)
  end;
  TOSWSceneObject = class(TOSWImmaterialSceneObject)
  end;
  TOSWBaseMesh = class(TOSWSceneObject)
  public
    procedure dep_00509AAC; virtual;
    procedure dep_00509C08; virtual;
    procedure dep_00509C6C; virtual;
    function dep_00509C98: TMeshObjectList; virtual;        { GetMeshObjects }
  end;
  TVertexBoneWeight = record
    BoneID: Integer;
    Weight: Single;
  end;
  TOSSFrame = record
    Position: TAffineVector;
    Rotation: TVector;
  end;
  TOSWOSSVectorFile = class(TPersistent)
  public
    F4: array[$4..$F] of Byte;
    FFrameStep: Integer;
    function dep_005091FC: TOSWBaseMesh;                    { Owner }
    procedure LoadFromStream(aStream: TStream);
  end;
const
  momTriangles = 0;
  momFaceGroups = 2;
var
  dep_004F6480: TSkinnedMeshObjectClass;                    { TSkinnedMeshObject (VMT self slot) }
  dep_004F67CC: TFGVertexNormalTexIndexListClass;           { TFGVertexNormalTexIndexList (VMT self slot) }
  dep_004A8C8C: TTexPointListClass;                         { TTexPointList (VMT self slot) }
  dep_004F5904: TSkeletonFrameClass;                        { TSkeletonFrame (VMT self slot) }
procedure dep_004A2188(var V: TAffineVector; X, Y, Z: Single);                { SetVector }
implementation
procedure TBaseList.dep_004A95B4(Value: Integer); begin end;
function TBaseList.dep_004A967C: Integer; begin Result := 0; end;
procedure TAffineVectorList.dep_004A9E64(Index: Integer; const Value: TAffineVector); begin end;
procedure TVectorList.dep_004AA9E8(Index: Integer; const Value: TVector); begin end;
constructor TTexPointList.dep_004AA3F8; begin end;
function TTexPointList.dep_004AA4BC(Index: Integer): TTexPoint; begin end;
function TSkeletonFrameList.dep_004F8404(Index: Integer): TSkeletonFrame; begin Result := nil; end;
constructor TSkeletonFrame.dep_004F7AD4(AOwner: TSkeletonFrameList); begin end;
constructor TFGVertexNormalTexIndexList.dep_005060A0(AOwner: TObject); begin end;
constructor TSkinnedMeshObject.dep_004F8E8C(AOwner: TMeshObjectList); begin end;
procedure TSkinnedMeshObject.dep_004F75BC(VertexIndices: TIntegerList; Mode: Byte; NormalIndices: TIntegerList); begin end;
procedure TSkinnedMeshObject.dep_004FBA38(Value: Integer); begin end;
procedure TSkinnedMeshObject.dep_004FBA70(Value: Integer); begin end;
procedure TSkinnedMeshObject.dep_00505D7C(VertexID, BoneIndex, BoneID: Integer; Weight: Single); begin end;
procedure TOSWCadenceAbleComponent.dep_00890850; begin end;
procedure TOSWUpdateAbleComponent.dep_00890854; begin end;
procedure TOSWBaseSceneObject.dep_004CC3A4; begin end;
procedure TOSWBaseSceneObject.dep_004CC3B0; begin end;
procedure TOSWBaseSceneObject.dep_004C99A8; begin end;
procedure TOSWBaseSceneObject.dep_004CAB0C; begin end;
procedure TOSWBaseSceneObject.dep_004C99EC; begin end;
procedure TOSWBaseSceneObject.dep_004C9928; begin end;
procedure TOSWBaseSceneObject.dep_004CA590; begin end;
procedure TOSWBaseSceneObject.dep_004CA690; begin end;
procedure TOSWBaseSceneObject.dep_004CA6AC; begin end;
procedure TOSWBaseSceneObject.dep_004CA740; begin end;
procedure TOSWBaseSceneObject.dep_004CA884; begin end;
procedure TOSWBaseSceneObject.dep_004CA8F4; begin end;
procedure TOSWBaseSceneObject.dep_004CA980; begin end;
procedure TOSWBaseSceneObject.dep_004C9EE4; begin end;
procedure TOSWBaseSceneObject.dep_004C9F04; begin end;
procedure TOSWBaseSceneObject.dep_004C9E8C; begin end;
procedure TOSWBaseSceneObject.dep_004C9A64; begin end;
procedure TOSWBaseSceneObject.dep_004CBBA0; begin end;
procedure TOSWBaseSceneObject.dep_004CBC20; begin end;
procedure TOSWBaseSceneObject.dep_004CB90C; begin end;
procedure TOSWBaseSceneObject.dep_004C99F0; begin end;
procedure TOSWBaseSceneObject.dep_004C99F4; begin end;
procedure TOSWBaseSceneObject.dep_004C9A0C; begin end;
procedure TOSWBaseSceneObject.dep_004CBD30; begin end;
procedure TOSWBaseSceneObject.dep_004CBF58; begin end;
procedure TOSWBaseSceneObject.dep_004CBFB4; begin end;
procedure TOSWBaseSceneObject.dep_004CB85C; begin end;
procedure TOSWBaseSceneObject.dep_004CB948; begin end;
procedure TOSWBaseSceneObject.dep_004CB8DC; begin end;
procedure TOSWBaseSceneObject.dep_004CC514; begin end;
procedure TOSWBaseMesh.dep_00509AAC; begin end;
procedure TOSWBaseMesh.dep_00509C08; begin end;
procedure TOSWBaseMesh.dep_00509C6C; begin end;
function TOSWBaseMesh.dep_00509C98: TMeshObjectList; begin Result := nil; end;
function TOSWOSSVectorFile.dep_005091FC: TOSWBaseMesh; begin Result := nil; end;
procedure dep_004A2188(var V: TAffineVector; X, Y, Z: Single); begin end;
procedure TOSWOSSVectorFile.LoadFromStream(aStream: TStream);
var
  K: Integer;
  WeightCount: Integer;
  FrameDataCount: Integer;
  BoneFrameCount: Integer;
  FrameCount: Integer;
  VertexCount: Integer;
  TriangleCount: Integer;
  TexCoordCount: Integer;
  Mesh: TSkinnedMeshObject;
  FaceGroup: TFGVertexNormalTexIndexList;
  Tmp: TVertexBoneWeight;
  Weights: array of array of TVertexBoneWeight;
  BoneCount: Integer;
  Frames: array of TOSSFrame;
  Sum: Single;
  Scale: Single;
  I, J: Integer;
  V: TAffineVector;
  Q: TVector;
  TexPoints: TTexPointList;
  MaxBones: Integer;
begin
  Mesh := dep_004F6480.dep_004F8E8C(dep_005091FC.dep_00509C98);
  Mesh.FMode := momFaceGroups;
  FaceGroup := dep_004F67CC.dep_005060A0(Mesh.FFaceGroups);
  aStream.Read(FrameDataCount, 4);
  aStream.Read(BoneFrameCount, 4);
  aStream.Read(FrameCount, 4);
  aStream.Read(VertexCount, 4);
  aStream.Read(TriangleCount, 4);
  aStream.Read(TexCoordCount, 4);
  Mesh.FVertices.Count := VertexCount;
  Mesh.FTexCoords.Count := TexCoordCount;
  Mesh.FNormals.Count := 0;
  FaceGroup.FVertexIndices.Count := TriangleCount * 3;
  FaceGroup.FTexCoordIndices.Count := TriangleCount * 3;
  FaceGroup.FNormalIndices.Count := 0;
  with Mesh.FVertices do
    aStream.Read(FList^, dep_004A967C);
  with FaceGroup.FVertexIndices do
    aStream.Read(FList^, dep_004A967C);
  TexPoints := dep_004A8C8C.dep_004AA3F8;
  TexPoints.Count := TexCoordCount;
  aStream.Read(TexPoints.FList^, TexPoints.dep_004A967C);
  for I := 0 to TexPoints.Count - 1 do
  begin
    dep_004A2188(V, TexPoints[I].S, -TexPoints[I].T, 0);
    Mesh.FTexCoords[I] := V;
  end;
  TexPoints.Free;
  with FaceGroup.FTexCoordIndices do
    aStream.Read(FList^, dep_004A967C);
  Mesh.dep_004F75BC(FaceGroup.FVertexIndices, momTriangles, nil);
  SetLength(Weights, VertexCount);
  MaxBones := 0;
  for I := 0 to VertexCount - 1 do
  begin
    aStream.Read(BoneCount, 4);
    SetLength(Weights[I], BoneCount);
    aStream.Read(Weights[I][0], BoneCount * SizeOf(TVertexBoneWeight));
    if MaxBones < BoneCount then
      MaxBones := BoneCount;
  end;
  Mesh.dep_004FBA70(MaxBones);
  Mesh.dep_004FBA38(VertexCount);
  for I := 0 to Mesh.FVerticeBoneWeightCount - 1 do
  begin
    WeightCount := Length(Weights[I]);
    for J := 0 to WeightCount - 1 do
      for K := J + 1 to WeightCount - 1 do
        if Weights[I][J].Weight < Weights[I][K].Weight then
        begin
          Tmp := Weights[I][J];
          Weights[I][J] := Weights[I][K];
          Weights[I][K] := Tmp;
        end;
    Sum := 0;
    for J := 0 to WeightCount - 1 do
      Sum := Sum + Weights[I][J].Weight;
    Scale := 1 / Sum;
    for J := 0 to WeightCount - 1 do
      Weights[I][J].Weight := Weights[I][J].Weight * Scale;
    for J := 0 to Mesh.FBonesPerVertex - 1 do
      if J < WeightCount then
        Mesh.dep_00505D7C(I, J, Weights[I][J].BoneID, Weights[I][J].Weight)
      else
        Mesh.dep_00505D7C(I, J, -1, 0);
    Weights[I] := nil;
  end;
  Weights := nil;
  SetLength(Frames, FrameDataCount div FFrameStep);
  Mesh.FFrameCount := FrameDataCount div FFrameStep;
  dep_005091FC.dep_00509C98.FFrameCount := FrameDataCount div FFrameStep;
  for I := 0 to FrameCount - 1 do
  begin
    aStream.Read(Frames[0], FrameDataCount * SizeOf(TOSSFrame));
    dep_004F5904.dep_004F7AD4(Mesh.FSkeletonFrames);
    Mesh.FSkeletonFrames[I].FIsQuaternion := True;
    Mesh.FSkeletonFrames[I].FPosition.Count := FrameDataCount div FFrameStep;
    Mesh.FSkeletonFrames[I].FRotation.Count := FrameDataCount div FFrameStep;
    for J := 0 to FrameDataCount - 1 do
      if J mod FFrameStep = 0 then
      begin
        Mesh.FSkeletonFrames[I].FPosition[J div FFrameStep] := Frames[J].Position;
        Frames[J].Rotation[0] := -Frames[J].Rotation[0];
        Frames[J].Rotation[1] := -Frames[J].Rotation[1];
        Frames[J].Rotation[2] := -Frames[J].Rotation[2];
        Q := Frames[J].Rotation;
        Mesh.FSkeletonFrames[I].FRotation[J div FFrameStep] := Q;
      end;
  end;
  Frames := nil;
end;
end.
