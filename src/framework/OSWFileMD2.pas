unit OSWFileMD2;

// GLScene MD2 face and morph-target import, adapted to the OSW mesh classes.

interface

uses Classes, OSWApplicationFileIO, OSWVectorFileObjects;

type
  TOSWMD2VectorFile = class(TVectorFile) // @size $14
  public
    class function Capabilities: TDataFileCapabilities; override; // @addr $550058 @slot $10
    procedure LoadFromStream(Stream: TStream); override; // @addr $550064 @slot $20
  end;

implementation

uses FileMD2, TypesMD2, SysUtils;

{ @routine $550058 TOSWMD2VectorFile_Capabilities }
class function TOSWMD2VectorFile.Capabilities: TDataFileCapabilities;
begin
  Result := [dfcRead];
end;
{ @end $550058 }

{ @routine $550064 TOSWMD2VectorFile_LoadFromStream }
procedure TOSWMD2VectorFile.LoadFromStream(Stream: TStream);
var
  I, J: Integer;
  MD2File: TFileMD2;
  Mesh: TMorphableMeshObject;
  FaceGroup: TFGIndexTexCoordList;
  MorphTarget: TMeshMorphTarget;
begin
  MD2File := TFileMD2.Create;
  MD2File.LoadFromStream(Stream);
  try
    Mesh := TMorphableMeshObject.CreateOwned(Owner.GetMeshObjects);
    Mesh.Mode := momFaceGroups;
    FaceGroup := TFGIndexTexCoordList.CreateOwned(Mesh.FaceGroups);
    FaceGroup.MaterialName := '';
    FaceGroup.VertexIndices.SetCapacity(MD2File.FiTriangles * 3);
    FaceGroup.TexCoords.SetCapacity(MD2File.FiTriangles * 3);
    for I := 0 to MD2File.FiTriangles - 1 do
      with MD2IndexList(MD2File.FIndices)[I] do
      begin
        FaceGroup.Add(A, A_S, -A_T);
        FaceGroup.Add(B, B_S, -B_T);
        FaceGroup.Add(C, C_S, -C_T);
      end;
    for I := 0 to MD2File.FiFrames - 1 do
    begin
      MorphTarget := TMeshMorphTarget.CreateOwned(Mesh.MorphTargets);
      MorphTarget.Name := IntToStr(I);
      MorphTarget.Vertices.SetCapacity(MD2File.FiVertices);
      for J := 0 to MD2File.FiVertices - 1 do
        MorphTarget.Vertices.Add(MD2VertexList(MD2FrameList(MD2File.FFrames)[I])[J]);
      MorphTarget.BuildNormals(FaceGroup.VertexIndices, momTriangles, nil);
    end;
    if Mesh.MorphTargets.Count > 0 then Mesh.MorphTo(0);
  finally
    MD2File.Free;
  end;
end;
{ @end $550064 }

// @unit-initialization $5502AC
// @unit-finalization $55027C

initialization
  RegisterVectorFileFormat('md2', 'MD2 files', TOSWMD2VectorFile);
end.
