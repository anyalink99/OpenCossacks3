unit GB005F29B0;
interface
type
RP10 = packed record Pad: array[0..15] of Byte; F: Pointer; end; PRP10 = ^RP10;
procedure sub_005F29B0(A: Pointer);
procedure dep_00890BA4(A: Pointer);
implementation
procedure dep_00890BA4(A: Pointer);
begin end;
procedure sub_005F29B0(A: Pointer);
begin dep_00890BA4(PRP10(A)^.F); end;
end.
