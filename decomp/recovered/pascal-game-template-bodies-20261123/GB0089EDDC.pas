unit GB0089EDDC;
interface
type
RP300 = packed record Pad: array[0..767] of Byte; F: Pointer; end; PRP300 = ^RP300;
procedure sub_0089EDDC(A: Pointer);
procedure dep_0048BB64(A: Pointer);
implementation
procedure dep_0048BB64(A: Pointer);
begin end;
procedure sub_0089EDDC(A: Pointer);
begin dep_0048BB64(PRP300(A)^.F); end;
end.
