unit GB00614ED8;
interface
type
RP10 = packed record Pad: array[0..15] of Byte; F: Pointer; end; PRP10 = ^RP10;
procedure sub_00614ED8(A: Pointer);
procedure dep_0089DF38(A: Pointer);
implementation
procedure dep_0089DF38(A: Pointer);
begin end;
procedure sub_00614ED8(A: Pointer);
begin dep_0089DF38(PRP10(A)^.F); end;
end.
