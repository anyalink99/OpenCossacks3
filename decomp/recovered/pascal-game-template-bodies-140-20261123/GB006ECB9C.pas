unit GB006ECB9C;
//sym Finalization
interface
procedure sub_006ECB9C;
procedure dep_0089151C(var P: Pointer);
implementation
var dep_008FA4DC: Pointer = nil;
procedure dep_0089151C(var P: Pointer); begin end;
procedure sub_006ECB9C;
begin end;
initialization
finalization
  if dep_008FA4DC <> nil then dep_0089151C(dep_008FA4DC);
end.
