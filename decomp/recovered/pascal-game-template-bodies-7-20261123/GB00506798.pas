unit GB00506798;
interface
type
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
procedure sub_00506798(A: Pointer);
procedure dep_004AA56C(A: Pointer);
implementation
procedure dep_004AA56C(A: Pointer);
begin end;
procedure sub_00506798(A: Pointer);
begin dep_004AA56C(PRP1C(A)^.F); end;
end.
