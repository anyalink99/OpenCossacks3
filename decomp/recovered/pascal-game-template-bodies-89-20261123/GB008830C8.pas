unit GB008830C8;
//SYM TX.sub_008830C8
interface
type
TX = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: Single;
  procedure sub_008830C8(A: Single);
end;
function dep_004A6E64(A, B, C: Single): Single;
implementation
function dep_004A6E64(A, B, C: Single): Single; begin Result := 0; end;
procedure TX.sub_008830C8(A: Single);
begin
  F98 := dep_004A6E64(A, 0, 1);
end;
end.
