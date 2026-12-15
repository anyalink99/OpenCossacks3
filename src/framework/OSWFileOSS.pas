unit OSWFileOSS;

interface

uses Classes, OSWApplicationFileIO, OSWVectorFileObjects;

type
  TOSWOSSVectorFile = class(TVectorFile) // @size $14
  public
    class function Capabilities: TDataFileCapabilities; override; // @addr $558104 @slot $10
    procedure LoadFromStream(Stream: TStream); override; // @addr $55817C @slot $20
  end;

implementation
// @unit-initialization $558808
// @unit-finalization $5587D8

uses OSWGeometry, OSWVectorLists;

{ @routine $558104 TOSWOSSVectorFile_Capabilities }
class function TOSWOSSVectorFile.Capabilities: TDataFileCapabilities;
begin
  Result := [dfcRead];
end;
{ @end $558104 }

{ @routine $55817C TOSWOSSVectorFile_LoadFromStream }
procedure TOSWOSSVectorFile.LoadFromStream(Stream: TStream);
type
  TFrame = packed record
    Position: TAffineVector;
    Orientation: TQuaternion;
  end;

var
  Index, SubIndex, Other, InfluenceCount: Integer;
  FrameCount, Reserved, BoneCount, VertexCount, TriangleCount, TexCoordCount: Integer;
  StepFrames, ScaledFrameCount, DestFrame: Integer;
  Mesh: TSkinnedMeshObject;
  Group: TFGVertexNormalTexIndexList;
  TempWeight: TVertexBoneWeight;
  InfluenceCounts, InfluenceOffsets: array of Integer;
  AllWeights: array of TVertexBoneWeight;
  TotalWeights, WeightCapacity, WeightBase: Integer;
  ReadInfluenceCount: Integer;
  TempTexCoords: TTexPointList;
  MaxInfluences: Integer;
  TexCoordList: PAffineVectorArray;
  TempTexList: PListTexPoints;
  Transforms: array of TFrame;
  BoneFrame: TSkeletonFrame;
  PosData: PAffineVectorArray;
  QuatData: PListQuaternions;
  Orientation: TQuaternion;
  WeightSum, WeightScale: Single;
begin
  Mesh := TSkinnedMeshObject.CreateOwned(Owner.GetMeshObjects);
  Mesh.Mode := momFaceGroups;
  Group := TFGVertexNormalTexIndexList.CreateOwned(Mesh.FaceGroups);
  Stream.Read(FrameCount, SizeOf(FrameCount));
  Stream.Read(Reserved, SizeOf(Reserved));
  Stream.Read(BoneCount, SizeOf(BoneCount));
  Stream.Read(VertexCount, SizeOf(VertexCount));
  Stream.Read(TriangleCount, SizeOf(TriangleCount));
  Stream.Read(TexCoordCount, SizeOf(TexCoordCount));
  Mesh.Vertices.SetCount(VertexCount);
  Mesh.TexCoords.SetCount(TexCoordCount);
  Mesh.Normals.SetCount(0);
  Group.VertexIndices.SetCount(3 * TriangleCount);
  Group.TexCoordIndices.SetCount(3 * TriangleCount);
  Group.NormalIndices.SetCount(0);
  if Mesh.Vertices.DataSize > 0 then
    Stream.Read(Mesh.Vertices.Data^, Mesh.Vertices.DataSize);
  if Group.VertexIndices.DataSize > 0 then
    Stream.Read(Group.VertexIndices.Data^, Group.VertexIndices.DataSize);
  TempTexCoords := TTexPointList.Create;
  try
    TempTexCoords.SetCount(TexCoordCount);
    if TempTexCoords.DataSize > 0 then
      Stream.Read(TempTexCoords.FList^, TempTexCoords.DataSize);
    TempTexList := TempTexCoords.FList;
    TexCoordList := Mesh.TexCoords.Data;
    for Index := 0 to TexCoordCount - 1 do
    begin
      TexCoordList^[Index][0] := TempTexList^[Index].S;
      TexCoordList^[Index][1] := -TempTexList^[Index].T;
      TexCoordList^[Index][2] := 0;
    end;
  finally
    TempTexCoords.Free;
  end;
  if Group.TexCoordIndices.DataSize > 0 then
    Stream.Read(Group.TexCoordIndices.Data^, Group.TexCoordIndices.DataSize);
  Mesh.BuildNormals(Group.VertexIndices, momTriangles, nil);
  SetLength(InfluenceCounts, VertexCount);
  SetLength(InfluenceOffsets, VertexCount);
  WeightCapacity := VertexCount * 4;
  if WeightCapacity < 16 then
    WeightCapacity := 16;
  SetLength(AllWeights, WeightCapacity);
  TotalWeights := 0;
  MaxInfluences := 0;
  for Index := 0 to VertexCount - 1 do
  begin
    Stream.Read(ReadInfluenceCount, SizeOf(ReadInfluenceCount));
    InfluenceCounts[Index] := ReadInfluenceCount;
    InfluenceOffsets[Index] := TotalWeights;
    if ReadInfluenceCount > 0 then
    begin
      if TotalWeights + ReadInfluenceCount > WeightCapacity then
      begin
        while TotalWeights + ReadInfluenceCount > WeightCapacity do
          WeightCapacity := WeightCapacity * 2;
        SetLength(AllWeights, WeightCapacity);
      end;
      Stream.Read(AllWeights[TotalWeights], SizeOf(TVertexBoneWeight) * ReadInfluenceCount);
      Inc(TotalWeights, ReadInfluenceCount);
    end;
    if MaxInfluences < ReadInfluenceCount then
      MaxInfluences := ReadInfluenceCount;
  end;
  Mesh.SetBonesPerVertex(MaxInfluences);
  Mesh.SetVerticeBoneWeightCount(VertexCount);
  for Index := 0 to Mesh.VertexBoneWeightCount - 1 do
  begin
    InfluenceCount := InfluenceCounts[Index];
    WeightBase := InfluenceOffsets[Index];
    for SubIndex := 0 to InfluenceCount - 1 do
      for Other := SubIndex + 1 to InfluenceCount - 1 do
        if AllWeights[WeightBase + SubIndex].Weight < AllWeights[WeightBase + Other].Weight then
        begin
          TempWeight := AllWeights[WeightBase + SubIndex];
          AllWeights[WeightBase + SubIndex] := AllWeights[WeightBase + Other];
          AllWeights[WeightBase + Other] := TempWeight;
        end;
    WeightSum := 0;
    for SubIndex := 0 to InfluenceCount - 1 do
      WeightSum := WeightSum + AllWeights[WeightBase + SubIndex].Weight;
    if WeightSum <> 0 then
      WeightScale := 1 / WeightSum
    else
      WeightScale := 0;
    for SubIndex := 0 to InfluenceCount - 1 do
      AllWeights[WeightBase + SubIndex].Weight := AllWeights[WeightBase + SubIndex].Weight * WeightScale;
    for SubIndex := 0 to Mesh.BonesPerVertex - 1 do
      if SubIndex < InfluenceCount then
        Mesh.SetWeightedBone(Index, SubIndex, AllWeights[WeightBase + SubIndex].BoneID,
          AllWeights[WeightBase + SubIndex].Weight)
      else
        Mesh.SetWeightedBone(Index, SubIndex, -1, 0);
  end;
  AllWeights := nil;
  InfluenceCounts := nil;
  InfluenceOffsets := nil;
  StepFrames := ScaleFrames;
  if StepFrames < 1 then
    StepFrames := 1;
  if FrameCount > 0 then
    ScaledFrameCount := ((FrameCount - 1) div StepFrames) + 1
  else
    ScaledFrameCount := 0;
  SetLength(Transforms, FrameCount);
  Mesh.FrameCount := ScaledFrameCount;
  Owner.GetMeshObjects.FCachedMorphTargetCount := ScaledFrameCount;
  for Index := 0 to BoneCount - 1 do
  begin
    if FrameCount > 0 then
      Stream.Read(Transforms[0], SizeOf(Transforms[0]) * FrameCount);
    BoneFrame := TSkeletonFrame.CreateOwned(Mesh.BoneFrames);
    BoneFrame.TransformMode := sftQuaternion;
    BoneFrame.Positions.SetCount(ScaledFrameCount);
    BoneFrame.Quaternions.SetCount(ScaledFrameCount);
    PosData := BoneFrame.Positions.Data;
    QuatData := BoneFrame.Quaternions.Data;
    DestFrame := 0;
    SubIndex := 0;
    while SubIndex < FrameCount do
    begin
      PosData^[DestFrame] := Transforms[SubIndex].Position;
      Orientation := Transforms[SubIndex].Orientation;
      Orientation.ImagPart[0] := -Orientation.ImagPart[0];
      Orientation.ImagPart[1] := -Orientation.ImagPart[1];
      Orientation.ImagPart[2] := -Orientation.ImagPart[2];
      QuatData^[DestFrame] := Orientation;
      Inc(DestFrame);
      Inc(SubIndex, StepFrames);
    end;
  end;
  Transforms := nil;
end;
{ @end $55817C }

initialization
  RegisterVectorFileFormat('oss', 'OSS files', TOSWOSSVectorFile);
finalization
end.
