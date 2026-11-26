unit GB008D3E18;
//sym Finalization
interface
var dep_008FB91C: Integer;
  dep_00905C74: WideString;
procedure dep_004081EC(H: Integer); stdcall;
procedure sub_008D3E18;
implementation
procedure dep_004081EC(H: Integer); stdcall; begin end;
procedure sub_008D3E18;
begin end;
initialization
finalization
  if dep_008FB91C <> 0 then dep_004081EC(dep_008FB91C);
end.
