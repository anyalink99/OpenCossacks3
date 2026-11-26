unit GB005794BC;
//sym Finalization
interface
var dep_00903858: Pointer;
  dep_0090385C: Pointer;
  dep_00903868: Pointer;
  dep_00577B84: Pointer;
  dep_00577B5C: Pointer;
procedure dep_00405400(var S: Pointer);
procedure dep_00406E7C(var A: Pointer; T: Pointer);
procedure sub_005794BC;
implementation
procedure dep_00405400(var S: Pointer); begin end;
procedure dep_00406E7C(var A: Pointer; T: Pointer); begin end;
procedure sub_005794BC;
begin end;
initialization
finalization
  dep_00405400(dep_00903868);
  dep_00406E7C(dep_0090385C, dep_00577B84);
  dep_00406E7C(dep_00903858, dep_00577B5C);
end.
