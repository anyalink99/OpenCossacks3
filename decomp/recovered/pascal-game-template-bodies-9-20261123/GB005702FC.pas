unit GB005702FC;
interface
var dep_008F6F70: Pointer;
procedure dep_004081EC(P: Pointer); stdcall;
procedure sub_005702FC;
implementation
procedure dep_004081EC(P: Pointer); stdcall;
begin end;
procedure sub_005702FC;
begin if dep_008F6F70 <> nil then begin dep_004081EC(dep_008F6F70); dep_008F6F70 := nil; end; end;
end.
