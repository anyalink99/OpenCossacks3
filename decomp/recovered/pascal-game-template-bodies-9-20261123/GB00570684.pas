unit GB00570684;
interface
var dep_008F6F74: Pointer;
procedure dep_004081EC(P: Pointer); stdcall;
procedure sub_00570684;
implementation
procedure dep_004081EC(P: Pointer); stdcall;
begin end;
procedure sub_00570684;
begin if dep_008F6F74 <> nil then begin dep_004081EC(dep_008F6F74); dep_008F6F74 := nil; end; end;
end.
