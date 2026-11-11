unit CliffMeshResources88;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,CliffBlocks83;
type
 TCliffVertexEditorView=class(TObject)
  procedure SetItem(Index:Integer;const Value:TCliffVector3);
 end;
 TCliffMeshResourceView=class(TObject)
  Reserved004:array[0..159]of Byte;Model:TCliffSceneObjectView;
  Reserved0A8:array[0..87]of Byte;MarginX,MarginY,MarginZ:Single;
  procedure ApplyMargins;
 end;
implementation
procedure TCliffVertexEditorView.SetItem(Index:Integer;const Value:TCliffVector3);begin raise Exception.Create('Native cliff mesh vertex writer');end;
procedure TCliffMeshResourceView.ApplyMargins;
var I,J:Integer;Minimum,Maximum,Size,Vertex:TCliffVector3;
begin
 Model.GetExtents(Minimum,Maximum);CopyCliffPoint(Size,SubtractCliffPoint(Maximum,Minimum));
 for I:=0 to Model.Meshes.Count-1 do for J:=0 to Model.Meshes.Item(I).Vertices.Count-1 do begin
  Vertex:=Model.Meshes.Item(I).Vertices.Item(J);
  Vertex.X:=(2*MarginZ/100+1)*Vertex.X;Vertex.Y:=(2*MarginX/100+1)*Vertex.Y;Vertex.Z:=(2*MarginY/100+1)*Vertex.Z;
  Vertex.X:=Vertex.X+Size.X*MarginZ/100;Vertex.Y:=Vertex.Y-Size.Y*MarginX/100;Vertex.Z:=Vertex.Z-Size.Z*MarginY/100;
  TCliffVertexEditorView(Model.Meshes.Item(I).Vertices).SetItem(J,Vertex);
 end;
end;
end.
