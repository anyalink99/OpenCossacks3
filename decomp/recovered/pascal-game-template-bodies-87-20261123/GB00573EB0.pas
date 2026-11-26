unit GB00573EB0;
//keep ["TC00573764"]
interface
type
TC00573764 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Integer;
  function dep_00573DD8: Integer;
end;
TP = class(TObject)
  procedure dep_00425C8C(Source: TObject);
end;
TXObjectCollection = class(TP)
  Pad0: array[0..$28-5] of Byte;
  F28: Boolean;
  procedure dep_00573DDC(V: Integer);
  procedure dep_00573D38(V: Integer);
  procedure sub_00573EB0(Source: TObject);
end;
implementation
function TC00573764.dep_00573DD8: Integer; begin Result := 0; end;
procedure TP.dep_00425C8C(Source: TObject); begin end;
procedure TXObjectCollection.dep_00573DDC(V: Integer); begin end;
procedure TXObjectCollection.dep_00573D38(V: Integer); begin end;
procedure TXObjectCollection.sub_00573EB0(Source: TObject);
begin
  if (Source <> nil) and (Source is TC00573764) then begin
    dep_00573DDC(TC00573764(Source).dep_00573DD8);
    dep_00573D38(TC00573764(Source).F18);
    F28 := True;
    dep_00425C8C(Source);
  end;
end;
end.