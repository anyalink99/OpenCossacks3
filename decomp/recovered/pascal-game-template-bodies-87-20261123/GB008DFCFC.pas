unit GB008DFCFC;
//sym Finalization
interface
var dep_008FB920: array[0..10] of Pointer;
  dep_00401124: Pointer;
procedure dep_00406270(var P; T: Pointer; N: Integer);
procedure sub_008DFCFC;
implementation
procedure dep_00406270(var P; T: Pointer; N: Integer); begin end;
procedure sub_008DFCFC;
begin end;
initialization
finalization
  dep_00406270(dep_008FB920, dep_00401124, 11);
end.
