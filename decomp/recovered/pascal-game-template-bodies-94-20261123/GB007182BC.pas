unit GB007182BC;
//sym Finalization
interface
var dep_008FA510, dep_00905140, dep_008FA504: Pointer;
procedure dep_00405400(var S: Pointer);
procedure sub_007182BC;
implementation
procedure dep_00405400(var S: Pointer); begin end;
procedure sub_007182BC;
begin end;
initialization
finalization
  dep_00405400(dep_008FA510);
  dep_00405400(dep_00905140);
  dep_00405400(dep_008FA504);
end.
