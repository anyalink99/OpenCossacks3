unit GB0040AB18;
//SYM sub_0040AB18
interface
var dep_008FF89C: Boolean; dep_008FF89D: Boolean;
procedure dep_0040AAFC;
procedure dep_0040A478;
procedure sub_0040AB18;
implementation
procedure dep_0040AAFC; begin end;
procedure dep_0040A478; begin end;
procedure sub_0040AB18;
begin
  if dep_008FF89C then begin
    dep_0040AAFC;
    if dep_008FF89D then dep_0040A478;
  end;
end;
end.
