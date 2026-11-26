unit GB004BEFD4;
//sym Finalization
interface
var dep_00902E54, dep_00902E50, dep_004BDE60, dep_004BDE3C, dep_00401118: Pointer;
  dep_008F4CE8: array[0..5] of Pointer;
procedure dep_00406E7C(var A: Pointer; T: Pointer);
procedure dep_00406270(var P; T: Pointer; N: Integer);
procedure sub_004BEFD4;
implementation
procedure dep_00406E7C(var A: Pointer; T: Pointer); begin end;
procedure dep_00406270(var P; T: Pointer; N: Integer); begin end;
procedure sub_004BEFD4;
begin end;
initialization
finalization
  dep_00406E7C(dep_00902E54, dep_004BDE60);
  dep_00406E7C(dep_00902E50, dep_004BDE3C);
  dep_00406270(dep_008F4CE8, dep_00401118, 6);
end.
