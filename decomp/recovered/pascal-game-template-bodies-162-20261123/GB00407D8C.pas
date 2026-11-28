unit GB00407D8C;
interface
type
TModRec = record A: array[0..15] of Integer; end;
PModRec = ^TModRec;
var dep_008F20BC: TModRec;
procedure dep_00407588(M: PModRec);
procedure InitializeModule;
implementation
procedure dep_00407588(M: PModRec); begin end;
procedure InitializeModule;
begin
  dep_00407588(@dep_008F20BC);
end;
end.
