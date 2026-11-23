unit GB0056FBF8;
interface
var dep_008F6F64: Pointer;
procedure dep_004081EC(P: Pointer); stdcall;
procedure sub_0056FBF8;
implementation
procedure dep_004081EC(P: Pointer); stdcall;
begin end;
procedure sub_0056FBF8;
begin if dep_008F6F64 <> nil then begin dep_004081EC(dep_008F6F64); dep_008F6F64 := nil; end; end;
end.
