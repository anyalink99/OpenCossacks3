unit C3MD2Import;
{$C-}{$R-}
interface
uses Classes,SysUtils,C3MD2Types,C3MD2Reader,C3MeshNative,C3MeshGeometry,C3ImportNative,C3MD2MeshABI,C3MorphFrames;
type TMD2VectorFile=class(TImportVectorFile)
 public
  class function Capabilities:TDataFileCapabilities;override;
  procedure LoadFromStream(aStream:TStream);override;
 end;
implementation
class function TMD2VectorFile.Capabilities:TDataFileCapabilities;
begin Result:=[dfcRead];end;
procedure TMD2VectorFile.LoadFromStream(aStream : TStream);
var
   i, j : Integer;
   MD2File : TFileMD2;
   mesh : TMorphableMeshObject;
   faceGroup : TMD2FaceGroup;
   morphTarget : TMeshMorphTarget;
begin
   MD2File:=TFileMD2.Create;
   MD2File.LoadFromStream(aStream);
   try
      // retrieve mesh data
      mesh:=TMorphableMeshObject.CreateOwned(Owner.MeshObjects);
      with mesh, MD2File do begin
         Mode:=momFaceGroups;
         faceGroup:=TMD2FaceGroup.CreateOwned(FaceGroups);
         with faceGroup do begin
            MaterialName:='';
            TMD2Indices(VertexIndices).Capacity:=iTriangles*3;
            TexCoords.Capacity:=iTriangles*3;
            // copy the face list
            for i:=0 to iTriangles-1 do with IndexList(m_index_list)[i] do begin
               Add(a, a_s, -a_t);
               Add(b, b_s, -b_t);
               Add(c, c_s, -c_t);
            end;
         end;
         // retrieve frames data (morph targets)
         for i:=0 to iFrames-1 do begin
            morphTarget:=TMeshMorphTarget.CreateOwned(MorphTargets);
            with morphTarget do begin
               Name:=IntToStr(i);
               Vertices.Capacity:=iVertices;
               for j:=0 to iVertices-1 do
                  Vertices.Add(VertexList(frameList(m_frame_list)[i])[j]);
               BuildNormals(faceGroup.VertexIndices, momTriangles);
            end;
         end;
      end;
      if mesh.MorphTargets.Count>0 then
         mesh.MorphTo(0);
   finally
      MD2File.Free;
   end;
end;
end.
