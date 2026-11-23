unit GB00863FD0;
interface
type
RP18 = packed record Pad: array[0..23] of Byte; F: Pointer; end; PRP18 = ^RP18;
procedure sub_00863FD0(A: Pointer);
procedure dep_00865458(A: Pointer);
implementation
procedure dep_00865458(A: Pointer);
begin end;
procedure sub_00863FD0(A: Pointer);
begin dep_00865458(PRP18(A)^.F); end;
end.
