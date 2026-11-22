unit GB0061899C;
interface
type
RP20 = packed record Pad: array[0..31] of Byte; F: Pointer; end; PRP20 = ^RP20;
procedure sub_0061899C(A: Pointer);
procedure dep_00617D90(A: Pointer);
implementation
procedure dep_00617D90(A: Pointer);
begin end;
procedure sub_0061899C(A: Pointer);
begin dep_00617D90(PRP20(A)^.F); end;
end.
