unit GB008644AC;
interface
type
RP18 = packed record Pad: array[0..23] of Byte; F: Pointer; end; PRP18 = ^RP18;
procedure sub_008644AC(A: Pointer);
procedure dep_00865328(A: Pointer);
implementation
procedure dep_00865328(A: Pointer);
begin end;
procedure sub_008644AC(A: Pointer);
begin dep_00865328(PRP18(A)^.F); end;
end.
