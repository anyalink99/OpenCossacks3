unit GB0051348C;
interface
type
RP2C = packed record Pad: array[0..43] of Byte; F: Pointer; end; PRP2C = ^RP2C;
procedure sub_0051348C(A: Pointer);
procedure dep_00406B74(A: Pointer);
implementation
procedure dep_00406B74(A: Pointer);
begin end;
procedure sub_0051348C(A: Pointer);
begin dep_00406B74(PRP2C(A)^.F); end;
end.
