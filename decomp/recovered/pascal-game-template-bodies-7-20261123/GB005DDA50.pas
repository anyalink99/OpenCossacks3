unit GB005DDA50;
interface
type
RP4 = packed record Pad: array[0..3] of Byte; F: Pointer; end; PRP4 = ^RP4;
procedure sub_005DDA50(A: Pointer);
procedure dep_00865314(A: Pointer);
implementation
procedure dep_00865314(A: Pointer);
begin end;
procedure sub_005DDA50(A: Pointer);
begin dep_00865314(PRP4(A)^.F); end;
end.
