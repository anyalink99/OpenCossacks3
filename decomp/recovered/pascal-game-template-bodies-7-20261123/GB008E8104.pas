unit GB008E8104;
interface
type
RP4 = packed record Pad: array[0..3] of Byte; F: Pointer; end; PRP4 = ^RP4;
procedure sub_008E8104(A: Pointer);
procedure dep_008990CC(A: Pointer);
implementation
procedure dep_008990CC(A: Pointer);
begin end;
procedure sub_008E8104(A: Pointer);
begin dep_008990CC(PRP4(A)^.F); end;
end.
