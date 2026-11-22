unit GB00760260;
interface
type
RP4 = packed record Pad: array[0..3] of Byte; F: Pointer; end; PRP4 = ^RP4;
procedure sub_00760260(A: Pointer);
procedure dep_00760DE4(A: Pointer);
implementation
procedure dep_00760DE4(A: Pointer);
begin end;
procedure sub_00760260(A: Pointer);
begin dep_00760DE4(PRP4(A)^.F); end;
end.
