unit GB00513708;
interface
type
RP10 = packed record Pad: array[0..15] of Byte; F: Pointer; end; PRP10 = ^RP10;
procedure sub_00513708(A: Pointer);
procedure dep_00406B74(A: Pointer);
implementation
procedure dep_00406B74(A: Pointer);
begin end;
procedure sub_00513708(A: Pointer);
begin dep_00406B74(PRP10(A)^.F); end;
end.
