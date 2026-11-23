unit GB007406D0;
interface
type
RP4 = packed record Pad: array[0..3] of Byte; F: Pointer; end; PRP4 = ^RP4;
procedure sub_007406D0(A: Pointer);
procedure dep_00710248(A: Pointer);
implementation
procedure dep_00710248(A: Pointer);
begin end;
procedure sub_007406D0(A: Pointer);
begin dep_00710248(PRP4(A)^.F); end;
end.
