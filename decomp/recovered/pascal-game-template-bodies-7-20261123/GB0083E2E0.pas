unit GB0083E2E0;
interface
type
RP18 = packed record Pad: array[0..23] of Byte; F: Pointer; end; PRP18 = ^RP18;
procedure sub_0083E2E0(A: Pointer);
procedure dep_00406B74(A: Pointer);
implementation
procedure dep_00406B74(A: Pointer);
begin end;
procedure sub_0083E2E0(A: Pointer);
begin dep_00406B74(PRP18(A)^.F); end;
end.
