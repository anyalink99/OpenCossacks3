unit GB0040AAFC;
interface
var
  dep_008F27D8: TMemoryManager;
  dep_008FF89C: Boolean;
  dep_008FF89D: Boolean;
procedure sub_0040AAFC;
implementation
procedure sub_0040AAFC;
begin
  if dep_008FF89D then ;
  SetMemoryManager(dep_008F27D8);
  dep_008FF89C := False;
end;
end.
