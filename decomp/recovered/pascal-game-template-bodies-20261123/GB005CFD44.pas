unit GB005CFD44;
interface
type
RP80 = packed record Pad: array[0..127] of Byte; F: Pointer; end; PRP80 = ^RP80;
procedure sub_005CFD44(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005CFD44(A: Pointer);
begin dep_005CF6A4(A, @PRP80(A)^.F); end;
end.
