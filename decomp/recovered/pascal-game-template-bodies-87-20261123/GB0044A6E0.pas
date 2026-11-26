unit GB0044A6E0;
//sym Finalization
interface
var dep_008F3880: AnsiString;
  dep_008F3884: Integer;
procedure dep_004081EC(H: Integer); stdcall;
procedure sub_0044A6E0;
implementation
procedure dep_004081EC(H: Integer); stdcall; begin end;
procedure sub_0044A6E0;
begin end;
initialization
finalization
  if dep_008F3884 <> 0 then dep_004081EC(dep_008F3884);
end.
