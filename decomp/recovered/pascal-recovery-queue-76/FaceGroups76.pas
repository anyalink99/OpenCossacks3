unit FaceGroups76;
{$C-}{$R-}{$Q-}{$B-}
interface
type TListView=class end;
 TMeshView=class
  R0:array[4..11]of Byte;Vertices,Normals:TListView;R1:array[20..51]of Byte;TexCoords:TListView;
 end;
 TGroupsView=class
  R0:array[4..27]of Byte;Owner:TMeshView;
 end;
 TFaceView=class
  R0:array[4..7]of Byte;Owner:TGroupsView;R1:array[12..27]of Byte;VertexIndices:TListView;
  Mode:Byte;R2:array[33..35]of Byte;NormalIndices,TexCoordIndices:TListView;
  procedure AddToList(Source,Destination,Indices:TListView);
  procedure AddToTriangles(AList,ATexCoords,ANormals:TListView);
 end;
implementation
uses SysUtils;
procedure TFaceView.AddToList(Source,Destination,Indices:TListView);begin raise Exception.Create('Uninstalled native face list conversion');end;
procedure TFaceView.AddToTriangles(AList,ATexCoords,ANormals:TListView);
begin
 AddToList(Owner.Owner.Vertices,AList,VertexIndices);
 AddToList(Owner.Owner.TexCoords,ATexCoords,TexCoordIndices);
 AddToList(Owner.Owner.Normals,ANormals,NormalIndices);
end;
end.
