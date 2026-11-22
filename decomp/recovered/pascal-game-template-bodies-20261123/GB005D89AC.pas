unit GB005D89AC;
interface
type
RP4 = packed record Pad: array[0..3] of Byte; F: Pointer; end; PRP4 = ^RP4;
procedure sub_005D89AC(A: Pointer);
procedure dep_0089DF38(A: Pointer);
implementation
procedure dep_0089DF38(A: Pointer);
begin end;
procedure sub_005D89AC(A: Pointer);
begin dep_0089DF38(PRP4(A)^.F); end;
end.
