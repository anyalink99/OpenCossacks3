unit GB008511D4;
interface
type
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
procedure sub_008511D4(A: Pointer);
procedure dep_00870AF4(A: Pointer);
implementation
procedure dep_00870AF4(A: Pointer);
begin end;
procedure sub_008511D4(A: Pointer);
begin dep_00870AF4(PRP1C(A)^.F); end;
end.
