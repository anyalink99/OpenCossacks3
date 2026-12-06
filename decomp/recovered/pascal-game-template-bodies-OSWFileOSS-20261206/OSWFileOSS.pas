unit OSWFileOSS;
{ OSWFileOSS (real unit, source revision of round 236's GB0055817C_P11): TOSWOSSVectorFile.LoadFromStream reads an
  OSS skinned mesh: a header of six counts, the vertices, triangle vertex indices, texture coordinates (V flipped) and
  texture indices; it builds the normals, reads the bone weights of every vertex (sorted by weight and normalized),
  and reads the skeleton frames (one position and one rotation per frame step, rotation axis mirrored).
  The unit's only class is TOSWOSSVectorFile (VMT 0x558090, parent TVectorFile, size $14, no own fields); with the
  implementation section it takes the anonymous numbers .1 and .2, so the loader's local dynamic arrays are .3
  (array of TVertexBoneWeight), .4 (array of .3) and .5 (array of TOSSFrame), the native names (0x558110..0x55817B).
  The record names are not evidenced (no TypeInfo). }
interface
uses Classes, GB0055817C_P11;
type
  TOSWOSSVectorFile = class(TVectorFile)
  public
    procedure LoadFromStream(aStream: TStream); override;
  end;
implementation
type
  TVertexBoneWeight = record
    BoneID: Integer;
    Weight: Single;
  end;
  TOSSFrame = record
    Position: TAffineVector;
    Rotation: TVector;
  end;

var
  dep_004F6480: TSkinnedMeshObjectClass;                    { TSkinnedMeshObject (VMT self slot) }
  dep_004F67CC: TFGVertexNormalTexIndexListClass;           { TFGVertexNormalTexIndexList (VMT self slot) }
  dep_004A8C8C: TTexPointListClass;                         { TTexPointList (VMT self slot) }
  dep_004F5904: TSkeletonFrameClass;                        { TSkeletonFrame (VMT self slot) }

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
