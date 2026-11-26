//@sub_004BDB78
unit GB004BDB78;
interface
var dep_00902DFC: Integer;
var dep_00902E00: Integer;
procedure dep_004081EC(H: Integer); stdcall;
procedure sub_004BDB78;
implementation
procedure dep_004081EC(H: Integer); stdcall; begin end;
procedure sub_004BDB78;
begin
  if dep_00902DFC <> 0 then begin
    dep_004081EC(dep_00902DFC);
    dep_00902DFC := 0;
  end;
  if dep_00902E00 <> 0 then begin
    dep_004081EC(dep_00902E00);
    dep_00902E00 := 0;
  end;
end;
end.
