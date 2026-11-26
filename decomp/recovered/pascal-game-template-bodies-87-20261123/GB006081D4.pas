unit GB006081D4;
interface
var
  dep_008FA2EC: Integer;
  dep_008FA2F8: Integer;
  dep_008FA2FC: Integer;
procedure dep_004081EC(H: Integer); stdcall;
procedure sub_006081D4;
implementation
procedure dep_004081EC(H: Integer); stdcall; begin end;
procedure sub_006081D4;
begin end;
initialization
finalization
  if dep_008FA2EC <> 0 then begin
    dep_004081EC(dep_008FA2EC);
    dep_008FA2EC := 0;
    dep_008FA2F8 := 0;
    dep_008FA2FC := 0;
  end;
end.