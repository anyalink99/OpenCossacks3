unit GB0057020C;
interface
var dep_008F6F6C: Pointer;
procedure dep_004081EC(P: Pointer); stdcall;
procedure sub_0057020C;
implementation
procedure dep_004081EC(P: Pointer); stdcall;
begin end;
procedure sub_0057020C;
begin if dep_008F6F6C <> nil then begin dep_004081EC(dep_008F6F6C); dep_008F6F6C := nil; end; end;
end.
