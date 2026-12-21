unit OSWFileOSS;
{$I oc3.inc}

{ The OSS vector file format (native unit OSWFileOSS, code 0x558104..0x558810): a skinned mesh with per-vertex bone
  weights and skeleton frames (position + quaternion). Ported from the disassembly of decomp/game-g/cossacks.exe;
  the records read from the file keep the on-disk layout. }

interface

uses Classes, SysUtils, OSWVectorTypes, OSWVectorLists, OSWApplicationFileIO, OSWVectorFileObjects;

type
  { adds no fields to TVectorFile }
  TOSWOSSVectorFile = class(TVectorFile)
  public
    class function Capabilities: TDataFileCapabilities; override;     { 0x558104 }
    procedure LoadFromStream(Stream: TStream); override;               { 0x55817C }
  end;

implementation

uses OSWGeometry;

type
  { per-vertex bone weight in the file (8 bytes) }
  TOSSBoneWeight = packed record
    BoneID: LongInt;            { 00 }
    Weight: Single;             { 04 }
  end;
  { skeleton frame entry in the file ($1C bytes) }
  TOSSFrame = packed record
    Position: TAffineVector;    { 00 }
    Rotation: TQuaternion;      { 0C  imaginary part negated on load }
  end;

{ 0x558104: the constant byte 1 }
class function TOSWOSSVectorFile.Capabilities: TDataFileCapabilities;
begin
  Result := [dfcRead];
end;

{ 0x55817C. PORT: the frame block is read as FrameDataCount entries into an array of FrameDataCount div step
  entries, as in the original (the step, field +10 of the vector file, is 1 for the game's files). }
procedure TOSWOSSVectorFile.LoadFromStream(Stream: TStream);
var
  FrameDataCount, BoneFrameCount, FrameCount, VertexCount, TriangleCount, TexCoordCount: Integer;
  Mesh: TSkinnedMeshObject;
  FaceGroup: TFGVertexNormalTexIndexList;
  TexPoints: TTexPointList;
  V: TAffineVector;
  Weights: array of array of TOSSBoneWeight;
  Frames: array of TOSSFrame;
  Tmp: TOSSBoneWeight;
  BoneCount, MaxBones, WeightCount, I, J, K: Integer;
  Sum, Scale: Single;
  Q: TQuaternion;
begin
  Mesh := TSkinnedMeshObject.CreateOwned(Sub_005091FC.Sub_00509C98);
  Mesh.FMode := momFaceGroups;
  FaceGroup := TFGVertexNormalTexIndexList.CreateOwned(Mesh.FFaceGroups);
  Stream.Read(FrameDataCount, 4);
  Stream.Read(BoneFrameCount, 4);
  Stream.Read(FrameCount, 4);
  Stream.Read(VertexCount, 4);
  Stream.Read(TriangleCount, 4);
  Stream.Read(TexCoordCount, 4);
  Mesh.FVertices.Sub_004A95B4(VertexCount);
  Mesh.FTexCoords.Sub_004A95B4(TexCoordCount);
  Mesh.FNormals.Sub_004A95B4(0);
  FaceGroup.FVertexIndices.Sub_004A95B4(TriangleCount * 3);
  FaceGroup.FTexCoordIndices.Sub_004A95B4(TriangleCount * 3);
  FaceGroup.FNormalIndices.Sub_004A95B4(0);
  Stream.Read(Mesh.FVertices.List^, Mesh.FVertices.Sub_004A967C);
  Stream.Read(FaceGroup.FVertexIndices.List^, FaceGroup.FVertexIndices.Sub_004A967C);
  TexPoints := TTexPointList.Create;
  TexPoints.Sub_004A95B4(TexCoordCount);
  Stream.Read(TexPoints.List^, TexPoints.Sub_004A967C);
  for I := 0 to TexPoints.Count - 1 do
  begin
    Sub_004A2188(V, TexPoints.Sub_004AA4BC(I).S, -TexPoints.Sub_004AA4BC(I).T, 0);
    Mesh.FTexCoords.Sub_004A9E64(I, V);
  end;
  TexPoints.Free;
  Stream.Read(FaceGroup.FTexCoordIndices.List^, FaceGroup.FTexCoordIndices.Sub_004A967C);
  Mesh.Sub_004F75BC(FaceGroup.FVertexIndices, momTriangles, nil);

  SetLength(Weights, VertexCount);
  MaxBones := 0;
  for I := 0 to VertexCount - 1 do
  begin
    Stream.Read(BoneCount, 4);
    SetLength(Weights[I], BoneCount);
    Stream.Read(Weights[I][0], BoneCount * 8);
    if MaxBones < BoneCount then
      MaxBones := BoneCount;
  end;
  Mesh.Sub_004FBA70(MaxBones);
  Mesh.Sub_004FBA38(VertexCount);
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
    Scale := 1.0 / Sum;
    for J := 0 to WeightCount - 1 do
      Weights[I][J].Weight := Weights[I][J].Weight * Scale;
    for J := 0 to Mesh.FBonesPerVertex - 1 do
      if J < WeightCount then
        Mesh.Sub_00505D7C(I, J, Weights[I][J].BoneID, Weights[I][J].Weight)
      else
        Mesh.Sub_00505D7C(I, J, -1, 0);
    Weights[I] := nil;
  end;
  Weights := nil;

  SetLength(Frames, FrameDataCount div FDefaultModeValue);
  Mesh.FFrameCount := FrameDataCount div FDefaultModeValue;
  Sub_005091FC.Sub_00509C98.FCachedMorphCount := FrameDataCount div FDefaultModeValue;
  for I := 0 to FrameCount - 1 do
  begin
    Stream.Read(Frames[0], FrameDataCount * $1C);
    TSkeletonFrame.CreateOwned(Mesh.FSkeletonFrames);
    Mesh.FSkeletonFrames.Sub_004F8404(I).FTransformMode := sftQuaternion;
    Mesh.FSkeletonFrames.Sub_004F8404(I).FPosition.Sub_004A95B4(FrameDataCount div FDefaultModeValue);
    Mesh.FSkeletonFrames.Sub_004F8404(I).FQuaternion.Sub_004A95B4(FrameDataCount div FDefaultModeValue);
    for J := 0 to FrameDataCount - 1 do
      if J mod FDefaultModeValue = 0 then
      begin
        Mesh.FSkeletonFrames.Sub_004F8404(I).FPosition.Sub_004A9E64(J div FDefaultModeValue, Frames[J].Position);
        Frames[J].Rotation.ImagPart[0] := -Frames[J].Rotation.ImagPart[0];
        Frames[J].Rotation.ImagPart[1] := -Frames[J].Rotation.ImagPart[1];
        Frames[J].Rotation.ImagPart[2] := -Frames[J].Rotation.ImagPart[2];
        Q := Frames[J].Rotation;
        Mesh.FSkeletonFrames.Sub_004F8404(I).FQuaternion.Sub_004AA9E8(J div FDefaultModeValue, Q);
      end;
  end;
  Frames := nil;
end;

initialization
  { PORT: the registration was missing: skinned unit models (.oss) failed with "Unknown file extension" and
    the actor was left without meshes (access violation when the unit was drawn) }
  Sub_004F70B4('oss', 'OSS files', TOSWOSSVectorFile);

end.
