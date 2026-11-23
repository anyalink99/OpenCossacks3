unit GB0053CF7C;
interface
type
RP3C = packed record Pad: array[0..59] of Byte; F: Pointer; end; PRP3C = ^RP3C;
procedure sub_0053CF7C(A: Pointer);
procedure dep_00424EEC(A: Pointer);
implementation
procedure dep_00424EEC(A: Pointer);
begin end;
procedure sub_0053CF7C(A: Pointer);
begin dep_00424EEC(PRP3C(A)^.F); end;
end.
