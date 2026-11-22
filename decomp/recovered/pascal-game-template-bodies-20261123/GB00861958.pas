unit GB00861958;
interface
type
RP30 = packed record Pad: array[0..47] of Byte; F: Pointer; end; PRP30 = ^RP30;
procedure sub_00861958(A: Pointer);
procedure dep_00425D38(A: Pointer);
implementation
procedure dep_00425D38(A: Pointer);
begin end;
procedure sub_00861958(A: Pointer);
begin dep_00425D38(PRP30(A)^.F); end;
end.
