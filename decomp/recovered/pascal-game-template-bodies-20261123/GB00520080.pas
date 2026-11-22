unit GB00520080;
interface
type
RP18 = packed record Pad: array[0..23] of Byte; F: Pointer; end; PRP18 = ^RP18;
procedure sub_00520080(A: Pointer);
procedure dep_0089DF38(A: Pointer);
implementation
procedure dep_0089DF38(A: Pointer);
begin end;
procedure sub_00520080(A: Pointer);
begin dep_0089DF38(PRP18(A)^.F); end;
end.
