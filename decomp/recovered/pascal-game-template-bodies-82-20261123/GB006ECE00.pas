unit GB006ECE00;
interface
var dep_008FA4E8: Integer; dep_00904940: Integer; dep_00904944: Integer; dep_00904948: Integer;
procedure dep_004081EC(H: Integer); stdcall;
procedure sub_006ECE00;
implementation
procedure dep_004081EC(H: Integer); stdcall; begin end;
procedure sub_006ECE00;
begin
  try
    if dep_008FA4E8 <> 0 then dep_004081EC(dep_008FA4E8);
  finally
    dep_00904940 := 0;
    dep_00904944 := 0;
    dep_00904948 := 0;
    dep_008FA4E8 := 0;
  end;
end;
end.
