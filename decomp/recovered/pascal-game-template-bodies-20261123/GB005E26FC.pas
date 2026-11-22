unit GB005E26FC;
interface
type
RP4 = packed record Pad: array[0..3] of Byte; F: Pointer; end; PRP4 = ^RP4;
procedure sub_005E26FC(A: Pointer);
procedure dep_0089DF38(A: Pointer);
implementation
procedure dep_0089DF38(A: Pointer);
begin end;
procedure sub_005E26FC(A: Pointer);
begin dep_0089DF38(PRP4(A)^.F); end;
end.
