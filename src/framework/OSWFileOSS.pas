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
  TFrame = record
    Position: TAffineVector;
    Orientation: TQuaternion;
  end;

var
  Index, SubIndex, Other, InfluenceCount: Integer;
  FrameCount, Reserved, BoneCount, VertexCount, TriangleCount, TexCoordCount: Integer;
  Mesh: TSkinnedMeshObject;
  Group: TFGVertexNormalTexIndexList;
  TempWeight: TVertexBoneWeight;
  WeightLists: array of array of TVertexBoneWeight;
  ReadInfluenceCount: Integer;
  TempTexCoords: TTexPointList;
  MaxInfluences: Integer;
  TexCoord: TAffineVector;
  Transforms: array of TFrame;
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
  Stream.Read(Mesh.Vertices.Data^, Mesh.Vertices.DataSize);
  Stream.Read(Group.VertexIndices.Data^, Group.VertexIndices.DataSize);
  TempTexCoords := TTexPointList.Create;
  TempTexCoords.SetCount(TexCoordCount);
  Stream.Read(TempTexCoords.FList^, TempTexCoords.DataSize);
  for Index := 0 to TempTexCoords.Count - 1 do
  begin
    SetVector(TexCoord, TempTexCoords.Get(Index).S, -TempTexCoords.Get(Index).T, 0);
    Mesh.TexCoords.Put(Index, TexCoord);
  end;
  TempTexCoords.Free;
  Stream.Read(Group.TexCoordIndices.Data^, Group.TexCoordIndices.DataSize);
  Mesh.BuildNormals(Group.VertexIndices, momTriangles, nil);
  SetLength(WeightLists, VertexCount);
  MaxInfluences := 0;
  for Index := 0 to VertexCount - 1 do
  begin
    Stream.Read(ReadInfluenceCount, SizeOf(ReadInfluenceCount));
    SetLength(WeightLists[Index], ReadInfluenceCount);
    Stream.Read(Pointer(WeightLists[Index])^, SizeOf(TVertexBoneWeight) * ReadInfluenceCount);
    if MaxInfluences < ReadInfluenceCount then
      MaxInfluences := ReadInfluenceCount;
  end;
  Mesh.SetBonesPerVertex(MaxInfluences);
  Mesh.SetVerticeBoneWeightCount(VertexCount);
  for Index := 0 to Mesh.VertexBoneWeightCount - 1 do
  begin
    InfluenceCount := Length(WeightLists[Index]);
    for SubIndex := 0 to InfluenceCount - 1 do
      for Other := SubIndex + 1 to InfluenceCount - 1 do
        if WeightLists[Index][SubIndex].Weight < WeightLists[Index][Other].Weight then
        begin
          TempWeight := WeightLists[Index][SubIndex];
          WeightLists[Index][SubIndex] := WeightLists[Index][Other];
          WeightLists[Index][Other] := TempWeight;
        end;
    WeightSum := 0;
    for SubIndex := 0 to InfluenceCount - 1 do
      WeightSum := WeightSum + WeightLists[Index][SubIndex].Weight;
    WeightScale := 1 / WeightSum;
    for SubIndex := 0 to InfluenceCount - 1 do
      WeightLists[Index][SubIndex].Weight := WeightLists[Index][SubIndex].Weight * WeightScale;
    for SubIndex := 0 to Mesh.BonesPerVertex - 1 do
      if SubIndex < InfluenceCount then
        Mesh.SetWeightedBone(Index, SubIndex, WeightLists[Index][SubIndex].BoneID,
          WeightLists[Index][SubIndex].Weight)
      else
        Mesh.SetWeightedBone(Index, SubIndex, -1, 0);
    WeightLists[Index] := nil;
  end;
  WeightLists := nil;
  SetLength(Transforms, FrameCount div ScaleFrames);
  Mesh.FrameCount := FrameCount div ScaleFrames;
  Owner.GetMeshObjects.FCachedMorphTargetCount := FrameCount div ScaleFrames;
  for Index := 0 to BoneCount - 1 do
  begin
    Stream.Read(Pointer(Transforms)^, SizeOf(Transforms[0]) * FrameCount);
    TSkeletonFrame.CreateOwned(Mesh.BoneFrames);
    Mesh.BoneFrames[Index].TransformMode := sftQuaternion;
    Mesh.BoneFrames[Index].Positions.SetCount(FrameCount div ScaleFrames);
    Mesh.BoneFrames[Index].Quaternions.SetCount(FrameCount div ScaleFrames);
    for SubIndex := 0 to FrameCount - 1 do
      if SubIndex mod ScaleFrames = 0 then
      begin
        Mesh.BoneFrames[Index].Positions.Put(SubIndex div ScaleFrames, Transforms[SubIndex].Position);
        Transforms[SubIndex].Orientation.ImagPart[0] := -Transforms[SubIndex].Orientation.ImagPart[0];
        Transforms[SubIndex].Orientation.ImagPart[1] := -Transforms[SubIndex].Orientation.ImagPart[1];
        Transforms[SubIndex].Orientation.ImagPart[2] := -Transforms[SubIndex].Orientation.ImagPart[2];
        Orientation := Transforms[SubIndex].Orientation;
        Mesh.BoneFrames[Index].Quaternions.Put(SubIndex div ScaleFrames, Orientation);
      end;
  end;
  Transforms := nil;
end;
{ @end $55817C }

initialization
  RegisterVectorFileFormat('oss', 'OSS files', TOSWOSSVectorFile);
finalization
end.
