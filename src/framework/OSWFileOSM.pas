unit OSWFileOSM;

interface

uses Classes, OSWApplicationFileIO, OSWVectorFileObjects;

type
  TOSWOSMVectorFile = class(TVectorFile) // @size $14
  public
    class function Capabilities: TDataFileCapabilities; override; // @addr $553A8C @slot $10
    procedure LoadFromStream(Stream: TStream); override; // @addr $553A98 @slot $20
    procedure AddFromStream(Stream: TStream); override; // @addr $553D2C @slot $24
    procedure SaveToStream(Stream: TStream); override; // @addr $553F4C @slot $28
  end;


function GetExtOSMFileEnable: Boolean; // @addr $553A60
procedure SetExtOSMFileEnable(Value: Boolean); // @addr $553A68
procedure FreeExtOSMFile; // @addr $553A70

implementation
// @unit-initialization $5543BC
// @unit-finalization $554384

uses FileOSM, OSWGeometry, OSWVectorLists, XBaseActor, SysUtils, TypesOSM, OSWVectorTypes;

type
  TOSMVertexIndexArray = array[0..$01FFFFFF] of TOSMVertexIndex;
  POSMVertexIndexArray = ^TOSMVertexIndexArray;
  TOSMFramePointerArray = array[0..$03FFFFFF] of POSMVertex;
  POSMFramePointerArray = ^TOSMFramePointerArray;
  TOSMVertexRawArray = array[0..$03FFFFFF] of TVector3f;
  POSMVertexRawArray = ^TOSMVertexRawArray;

var
  ModelLoadCache: TFileOSM = nil; // @addr $8F620C
  ExtOSMFileEnabled: Boolean = False; // @addr $8F6210

const
  OSMFrameName: array[0..15] of Char = 'FRAME 000.......'; // @addr $8F6214

{ @routine $553A60 GetExtOSMFileEnable }
function GetExtOSMFileEnable: Boolean;
begin
  Result := ExtOSMFileEnabled;
end;
{ @end $553A60 }

{ @routine $553A68 SetExtOSMFileEnable }
procedure SetExtOSMFileEnable(Value: Boolean);
begin
  ExtOSMFileEnabled := Value;
end;
{ @end $553A68 }

{ @routine $553A70 FreeExtOSMFile }
procedure FreeExtOSMFile;
begin
  if ModelLoadCache <> nil then
  begin
    ModelLoadCache.Free;
    ModelLoadCache := nil;
  end;
end;
{ @end $553A70 }

{ @routine $553A8C TOSWOSMVectorFile_Capabilities }
class function TOSWOSMVectorFile.Capabilities: TDataFileCapabilities;
begin
  Result := [dfcRead, dfcWrite];
end;
{ @end $553A8C }

{ @routine $553A98 TOSWOSMVectorFile_LoadFromStream }
procedure TOSWOSMVectorFile.LoadFromStream(Stream: TStream);
var
  Frame, StepFrames, OutIdx: Integer;
  Loader: TFileOSM;
  Mesh: TMorphableMeshObject;
  FaceGroup: TFGIndexTexCoordList;
  MorphTarget: TMeshMorphTarget;
  Animations: TXAnimations;
  Animation: TXAnimation;
  FrameIndex: Integer;
  TriArray: POSMVertexIndexArray;
  FrameArray: POSMFramePointerArray;
  VertIndices: PListIntegers;
  TexCoords: PAffineVectorArray;
begin
  if ExtOSMFileEnabled then
  begin
    if ModelLoadCache = nil then ModelLoadCache := TFileOSM.Create;
    Loader := ModelLoadCache;
  end
  else
    Loader := TFileOSM.Create;
  try
    Loader.LoadFromStream(Stream);
    Mesh := TMorphableMeshObject.CreateOwned(Owner.GetMeshObjects);
    Mesh.SetColors(Loader.Colors);
    Animations := nil;
    Animation := nil;
    if Owner is TXBaseActor then Animations := TXBaseActor(Owner).Animations;
    Mesh.Mode := momFaceGroups;
    FaceGroup := TFGIndexTexCoordList.CreateOwned(Mesh.FaceGroups);
    FaceGroup.MaterialName := '';
    FaceGroup.VertexIndices.SetCount(Loader.TriangleCount * 3);
    FaceGroup.TexCoords.SetCount(Loader.TriangleCount * 3);
    TriArray := POSMVertexIndexArray(Loader.Triangles);
    VertIndices := FaceGroup.VertexIndices.Data;
    TexCoords := FaceGroup.TexCoords.Data;
    OutIdx := 0;
    for Frame := 0 to Loader.TriangleCount - 1 do
    begin
      with TriArray^[Frame] do
      begin
        VertIndices^[OutIdx] := A;
        TexCoords^[OutIdx][0] := A_S;
        TexCoords^[OutIdx][1] := -A_T;
        TexCoords^[OutIdx][2] := 0;
        Inc(OutIdx);
        VertIndices^[OutIdx] := B;
        TexCoords^[OutIdx][0] := B_S;
        TexCoords^[OutIdx][1] := -B_T;
        TexCoords^[OutIdx][2] := 0;
        Inc(OutIdx);
        VertIndices^[OutIdx] := C;
        TexCoords^[OutIdx][0] := C_S;
        TexCoords^[OutIdx][1] := -C_T;
        TexCoords^[OutIdx][2] := 0;
        Inc(OutIdx);
      end;
    end;
    StepFrames := ScaleFrames;
    if StepFrames < 1 then
      StepFrames := 1;
    FrameArray := POSMFramePointerArray(Loader.Frames);
    Frame := 0;
    while Frame < Loader.FrameCount do
    begin
      MorphTarget := TMeshMorphTarget.CreateOwned(Mesh.MorphTargets);
      MorphTarget.Name := IntToStr(Frame);
      MorphTarget.Vertices.SetCount(Loader.VertexCount);
      if Loader.VertexCount > 0 then
        Move(FrameArray^[Frame]^, MorphTarget.Vertices.Data^, Loader.VertexCount * SizeOf(TAffineVector));
      MorphTarget.BuildNormals(FaceGroup.VertexIndices, momTriangles, nil);
      Inc(Frame, StepFrames);
    end;
    if Mesh.MorphTargets.Count > 0 then Mesh.MorphTo(0);
  finally
    if not ExtOSMFileEnabled then Loader.Free;
  end;
end;
{ @end $553A98 }

{ @routine $553D2C TOSWOSMVectorFile_AddFromStream }
procedure TOSWOSMVectorFile.AddFromStream(Stream: TStream);
var
  Loader: TFileOSM;
  GroupIndex, MeshIndex, Frame, StepFrames: Integer;
  MeshObj: TMorphableMeshObject;
  MorphTarget: TMeshMorphTarget;
  FaceGroup: TFGVertexIndexList;
  FrameArray: POSMFramePointerArray;
begin
  if ExtOSMFileEnabled then
  begin
    if ModelLoadCache = nil then ModelLoadCache := TFileOSM.Create;
    Loader := ModelLoadCache;
  end
  else
    Loader := TFileOSM.Create;
  try
    Loader.LoadFromStream(Stream);
    StepFrames := ScaleFrames;
    if StepFrames < 1 then
      StepFrames := 1;
    FrameArray := POSMFramePointerArray(Loader.Frames);
    for MeshIndex := 0 to Owner.GetMeshObjects.Count - 1 do
      if Owner.GetMeshObjects.GetMeshObject(MeshIndex) is TMorphableMeshObject then
      begin
        MeshObj := TMorphableMeshObject(Owner.GetMeshObjects.GetMeshObject(MeshIndex));
        Frame := 0;
        while Frame < Loader.FrameCount do
        begin
          MorphTarget := TMeshMorphTarget.CreateOwned(MeshObj.MorphTargets);
          MorphTarget.Name := IntToStr(Owner.GetMeshObjects.MorphTargetCount);
          MorphTarget.Vertices.SetCount(Loader.VertexCount);
          if Loader.VertexCount > 0 then
            Move(FrameArray^[Frame]^, MorphTarget.Vertices.Data^, Loader.VertexCount * SizeOf(TAffineVector));
          for GroupIndex := 0 to MeshObj.FaceGroups.Count - 1 do
          begin
            FaceGroup := TFGVertexIndexList(MeshObj.FaceGroups.GetFaceGroup(GroupIndex));
            MorphTarget.BuildNormals(FaceGroup.VertexIndices, momTriangles, nil);
          end;
          Inc(Frame, StepFrames);
        end;
      end;
  finally
    if not ExtOSMFileEnabled then Loader.Free;
  end;
end;
{ @end $553D2C }

{ @routine $553F4C TOSWOSMVectorFile_SaveToStream }
procedure TOSWOSMVectorFile.SaveToStream(Stream: TStream);
var
  Mesh: TMorphableMeshObject;
  Frame: TMeshMorphTarget;
  FaceGroup: TFGIndexTexCoordList;
  Color: TAffineVector;
  Header: TOSMHeader;
  ScanIndex, Index, Vertex: Integer;
  Triangle: TOSMTriangle;
  FrameVertex: TOSMTriangleVertex;
  Skins: array[0..31, 0..63] of Char;
  TexCoords: array[0..81919] of TVector2f;
begin
  Mesh := nil;
  FaceGroup := nil;
  Frame := nil;
  for ScanIndex := 0 to Owner.GetMeshObjects.Count - 1 do
    if (Owner.GetMeshObjects.GetMeshObject(ScanIndex) is TMorphableMeshObject) and
      (TMorphableMeshObject(Owner.GetMeshObjects.GetMeshObject(ScanIndex)).MorphTargets.Count > 0) then
    begin
      Mesh := TMorphableMeshObject(Owner.GetMeshObjects.GetMeshObject(ScanIndex));
      Frame := Mesh.MorphTargets.GetMeshMorphTarget(0);
      Break;
    end;
  if Mesh <> nil then
    for ScanIndex := 0 to Mesh.FaceGroups.Count - 1 do
      if Mesh.FaceGroups.GetFaceGroup(ScanIndex) is TFGIndexTexCoordList then
      begin
        FaceGroup := TFGIndexTexCoordList(Mesh.FaceGroups.GetFaceGroup(ScanIndex));
        Break;
      end;
  if FaceGroup <> nil then
  begin
    Header.Ident := $32504449;
    Header.Version := 8;
    Header.SkinWidth := 256;
    Header.SkinHeight := 256;
    Header.FrameSize := Frame.Vertices.Count * SizeOf(TOSMTriangleVertex) + SizeOf(OSMFrameName);
    Header.NumSkins := 1;
    Header.NumVertices := Frame.Vertices.Count;
    Header.NumTexCoords := FaceGroup.TexCoords.Count;
    Header.NumTriangles := FaceGroup.TriangleCount;
    Header.NumGLCommands := 0;
    Header.NumFrames := Mesh.MorphTargets.Count * ScaleFrames;
    Header.OffsetSkins := SizeOf(Header);
    Header.OffsetTexCoords := Header.OffsetSkins + Header.NumSkins * 64;
    Header.OffsetTriangles := Header.OffsetTexCoords + Header.NumTexCoords * SizeOf(TVector2f);
    Header.OffsetFrames := Header.OffsetTriangles + Header.NumTriangles * SizeOf(TOSMTriangle);
    Header.OffsetGLCommands := Header.NumFrames * Header.FrameSize + Header.OffsetFrames;
    Header.OffsetEnd := Header.NumGLCommands * SizeOf(Integer) + Header.OffsetGLCommands;
    Stream.Write(Header, SizeOf(Header));
    for Index := 0 to Header.NumSkins - 1 do
      for Vertex := 0 to 63 do Skins[Index, Vertex] := ':';
    Stream.Write(Skins, Header.NumSkins * 64);
    for Index := 0 to FaceGroup.TexCoords.Count - 1 do
    begin
      TexCoords[Index][0] := FaceGroup.TexCoords.Get(Index)[0];
      TexCoords[Index][1] := -FaceGroup.TexCoords.Get(Index)[1];
    end;
    Stream.Write(TexCoords, Header.NumTexCoords * SizeOf(TVector2f));
    for Index := 0 to Header.NumTriangles - 1 do
    begin
      Triangle.VertexIndex[2] := FaceGroup.VertexIndices.Get(3 * Index);
      Triangle.VertexIndex[1] := FaceGroup.VertexIndices.Get(3 * Index + 1);
      Triangle.VertexIndex[0] := FaceGroup.VertexIndices.Get(3 * Index + 2);
      Triangle.TexCoordIndex[2] := 3 * Index;
      Triangle.TexCoordIndex[1] := 3 * Index + 1;
      Triangle.TexCoordIndex[0] := 3 * Index + 2;
      Stream.Write(Triangle, SizeOf(Triangle));
    end;
    for Index := 0 to Header.NumFrames - 1 do
    begin
      Stream.Write(OSMFrameName, SizeOf(OSMFrameName));
      for Vertex := 0 to Mesh.MorphTargets.GetMeshMorphTarget(Index div ScaleFrames).Vertices.Count - 1 do
      begin
        SetVector(FrameVertex.Position, Mesh.MorphTargets.GetMeshMorphTarget(Index div ScaleFrames).Vertices.Get(Vertex));
        FrameVertex.Index := Vertex;
        Stream.Write(FrameVertex, SizeOf(FrameVertex));
      end;
    end;
    if Mesh.Colors.Count = Mesh.Vertices.Count then
      for Index := 0 to Mesh.Colors.Count - 1 do
      begin
        SetVector(Color, Mesh.Colors.Get(Index));
        Stream.Write(Color, SizeOf(Color));
      end;
  end;
end;
{ @end $553F4C }

initialization
  RegisterVectorFileFormat('osm', 'OSM files', TOSWOSMVectorFile);
finalization
  FreeExtOSMFile;
end.
