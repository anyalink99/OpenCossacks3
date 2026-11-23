unit GB00604B7C;
interface
type
RP18 = packed record Pad: array[0..23] of Byte; F: Pointer; end; PRP18 = ^RP18;
procedure sub_00604B7C(A: Pointer);
procedure dep_00604EF8(A: Pointer);
implementation
procedure dep_00604EF8(A: Pointer);
begin end;
procedure sub_00604B7C(A: Pointer);
begin dep_00604EF8(PRP18(A)^.F); end;
end.
