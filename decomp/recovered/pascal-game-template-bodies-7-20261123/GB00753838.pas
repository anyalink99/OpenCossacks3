unit GB00753838;
interface
type
RP14 = packed record Pad: array[0..19] of Byte; F: Pointer; end; PRP14 = ^RP14;
procedure sub_00753838(A: Pointer);
procedure dep_00710220(A: Pointer);
implementation
procedure dep_00710220(A: Pointer);
begin end;
procedure sub_00753838(A: Pointer);
begin dep_00710220(PRP14(A)^.F); end;
end.
