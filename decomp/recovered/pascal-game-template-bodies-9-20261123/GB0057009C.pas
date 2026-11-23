unit GB0057009C;
interface
var dep_008F6F68: Pointer;
procedure dep_004081EC(P: Pointer); stdcall;
procedure sub_0057009C;
implementation
procedure dep_004081EC(P: Pointer); stdcall;
begin end;
procedure sub_0057009C;
begin if dep_008F6F68 <> nil then begin dep_004081EC(dep_008F6F68); dep_008F6F68 := nil; end; end;
end.
