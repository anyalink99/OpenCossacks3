unit GB008CE400;
interface
type
TW008CE400_0 = class;
TW008CE400_0 = class(TObject)

end;
var dep_00905C38: Byte;
var dep_00905C31: Byte;
var dep_00905C18: TW008CE400_0;
procedure dep_0047916C(P0: TObject);
procedure dep_00479174(P0: TObject);
procedure sub_008CE400(A: Byte);
implementation
procedure dep_0047916C(P0: TObject);
begin end;
procedure dep_00479174(P0: TObject);
begin end;
procedure sub_008CE400(A: Byte);
begin
  dep_00905C31 := A;
  dep_00905C38 := 0;
  if Pointer(dep_00905C18) = nil then Exit;
  if dep_00905C31 <> 0 then begin
dep_0047916C(dep_00905C18);
end else begin
dep_00479174(dep_00905C18);
end;
end;
end.
