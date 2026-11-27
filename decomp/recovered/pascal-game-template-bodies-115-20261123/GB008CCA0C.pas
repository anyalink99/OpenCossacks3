unit GB008CCA0C;
//sym Finalization
interface
var dep_009059D0: TObject;
procedure dep_0051B69C(P: Pointer);
procedure dep_00412B18(var O);
procedure sub_008CCA0C;
implementation
procedure dep_0051B69C(P: Pointer); begin end;
procedure dep_00412B18(var O); begin end;
procedure sub_008CCA0C;
begin end;
initialization
finalization
  dep_0051B69C(nil);
  if dep_009059D0 <> nil then dep_00412B18(dep_009059D0);
end.
