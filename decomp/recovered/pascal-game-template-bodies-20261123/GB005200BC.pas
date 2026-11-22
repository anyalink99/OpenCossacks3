unit GB005200BC;
interface
type
RP20 = packed record Pad: array[0..31] of Byte; F: Pointer; end; PRP20 = ^RP20;
procedure sub_005200BC(A: Pointer);
procedure dep_0089DF38(A: Pointer);
implementation
procedure dep_0089DF38(A: Pointer);
begin end;
procedure sub_005200BC(A: Pointer);
begin dep_0089DF38(PRP20(A)^.F); end;
end.
