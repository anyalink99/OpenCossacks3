unit GB005E26DC;
interface
type
RP4 = packed record Pad: array[0..3] of Byte; F: Pointer; end; PRP4 = ^RP4;
procedure sub_005E26DC(A: Pointer);
procedure dep_0089E150(A: Pointer);
implementation
procedure dep_0089E150(A: Pointer);
begin end;
procedure sub_005E26DC(A: Pointer);
begin dep_0089E150(PRP4(A)^.F); end;
end.
