unit FaceFilers76;
{$C-}{$R-}{$Q-}{$B-}
interface
uses C3MeshNative;
type TFaceFilerView=class(TPersistentObject)
 public
 Owner:Pointer;MaterialName:AnsiString;MaterialCache:Pointer;RenderGroupID,Unknown18:Integer;
 procedure WriteToFiler(Writer:TVirtualWriter);override;
 procedure ReadFromFiler(Reader:TVirtualReader);override;
 end;
 TIndexFaceFilerView=class(TFaceFilerView)
 public VertexIndices:TIntegerList;Mode:Byte;R021:array[33..35]of Byte;
 procedure WriteToFiler(Writer:TVirtualWriter);override;
 procedure ReadFromFiler(Reader:TVirtualReader);override;
 end;
implementation
procedure TFaceFilerView.WriteToFiler(Writer:TVirtualWriter);
begin inherited;if RenderGroupID<0 then begin Writer.WriteInteger(0);Writer.WriteString(MaterialName);end
else begin Writer.WriteInteger(1);Writer.WriteString(MaterialName);Writer.WriteInteger(RenderGroupID);end;end;
procedure TFaceFilerView.ReadFromFiler(Reader:TVirtualReader);
var Version:Integer;
begin inherited;Version:=Reader.ReadInteger;
case Version of 0..1:begin MaterialName:=Reader.ReadString;if Version>=1 then RenderGroupID:=Reader.ReadInteger else RenderGroupID:=-1;end;
else RaiseFilerException(Version);end;end;
procedure TIndexFaceFilerView.WriteToFiler(Writer:TVirtualWriter);
begin inherited;Writer.WriteInteger(0);VertexIndices.WriteToFiler(Writer);Writer.WriteInteger(Ord(Mode));end;
procedure TIndexFaceFilerView.ReadFromFiler(Reader:TVirtualReader);
var Version:Integer;
begin inherited;Version:=Reader.ReadInteger;if Version=0 then begin VertexIndices.ReadFromFiler(Reader);Mode:=Byte(Reader.ReadInteger);end else RaiseFilerException(Version);end;
end.
