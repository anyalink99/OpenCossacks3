unit Serializers76;
{$C-}{$R-}{$Q-}{$B-}
interface
uses C3MeshNative;
type TListFilerView=class(TPersistentObject)
public
 Count,Capacity,Growth,Unknown14,Unknown18:Integer;Data:Pointer;ItemSize:Integer;
 procedure SetCapacity(Value:Integer);virtual;abstract;
 procedure ReadFromFiler(Reader:TVirtualReader);override;
end;
implementation
procedure TListFilerView.ReadFromFiler(Reader:TVirtualReader);
var Version:Integer;
begin
 inherited;
 Version:=Reader.ReadInteger;
 if Version=0 then begin
  Count:=Reader.ReadInteger;
  ItemSize:=Reader.ReadInteger;
  SetCapacity(Count);
  if Count>0 then Reader.Read(Data^,Count*ItemSize);
 end else RaiseFilerException(Version);
end;
end.
