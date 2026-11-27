unit GB0041494C;
{$G+}
interface
uses GC0041494C;
var
  dep_008FF9E4: Pointer;
  dep_008FF9EC: Integer;
procedure dep_00414834;
procedure dep_004147FC;
procedure dep_004147C4;
procedure dep_0041478C;
procedure dep_00414754;
procedure dep_0041486C;
procedure sub_0041494C;
implementation
procedure dep_00414834; begin end;
procedure dep_004147FC; begin end;
procedure dep_004147C4; begin end;
procedure dep_0041478C; begin end;
procedure dep_00414754; begin end;
procedure dep_0041486C; begin end;
procedure sub_0041494C;
begin end;
initialization
  if 9 in dep_008FF9C4.Features then
    dep_008FF9E4 := @dep_00414834
  else if 8 in dep_008FF9C4.Features then
    dep_008FF9E4 := @dep_004147FC
  else if 7 in dep_008FF9C4.Features then
    dep_008FF9E4 := @dep_004147C4
  else if 5 in dep_008FF9C4.Features then
    dep_008FF9E4 := @dep_0041478C
  else
    dep_008FF9E4 := @dep_00414754;
  dep_008FF9EC := Integer(dep_008FF9C4.W10) * -512;
  dep_0041486C;
end.
