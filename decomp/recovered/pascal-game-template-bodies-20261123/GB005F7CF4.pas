unit GB005F7CF4;
interface
type
RP1A0 = packed record Pad: array[0..415] of Byte; F: Pointer; end; PRP1A0 = ^RP1A0;
procedure sub_005F7CF4(A: Pointer);
procedure dep_004EF2C0(A: Pointer);
implementation
procedure dep_004EF2C0(A: Pointer);
begin end;
procedure sub_005F7CF4(A: Pointer);
begin dep_004EF2C0(PRP1A0(A)^.F); end;
end.
