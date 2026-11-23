unit GB008644A0;
interface
type
RP18 = packed record Pad: array[0..23] of Byte; F: Pointer; end; PRP18 = ^RP18;
procedure sub_008644A0(A: Pointer);
procedure dep_00865508(A: Pointer);
implementation
procedure dep_00865508(A: Pointer);
begin end;
procedure sub_008644A0(A: Pointer);
begin dep_00865508(PRP18(A)^.F); end;
end.
