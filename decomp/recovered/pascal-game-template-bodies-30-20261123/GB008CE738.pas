unit GB008CE738;
interface
type TD008CF208 = class(TObject) constructor dep_008CF208(P0: TObject); end; TD008CF208C = class of TD008CF208;
type
TW008CE738_0 = class;
TV008CE738 = class;
TW008CE738_0 = class(TObject)

end;
TV008CE738 = class(TObject)
  procedure sub_008CE738;
end;
var dep_008CDA4C: TD008CF208C;
var dep_00905C31: Byte;
var dep_00905C18: TW008CE738_0;
procedure dep_0047916C(P0: TObject);
procedure dep_00479174(P0: TObject);
implementation
constructor TD008CF208.dep_008CF208(P0: TObject);
begin end;
procedure dep_0047916C(P0: TObject);
begin end;
procedure dep_00479174(P0: TObject);
begin end;
procedure TV008CE738.sub_008CE738;
begin
  if Pointer(dep_00905C18) <> nil then Exit;
  dep_00905C18 := TW008CE738_0(dep_008CDA4C.dep_008CF208(Self));
  if dep_00905C31 <> 0 then begin
dep_0047916C(dep_00905C18);
end else begin
dep_00479174(dep_00905C18);
end;
end;
end.
