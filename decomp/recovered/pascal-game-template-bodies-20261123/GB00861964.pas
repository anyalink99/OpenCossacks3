unit GB00861964;
interface
type
RP30 = packed record Pad: array[0..47] of Byte; F: Pointer; end; PRP30 = ^RP30;
procedure sub_00861964(A: Pointer);
procedure dep_00425DDC(A: Pointer);
implementation
procedure dep_00425DDC(A: Pointer);
begin end;
procedure sub_00861964(A: Pointer);
begin dep_00425DDC(PRP30(A)^.F); end;
end.
