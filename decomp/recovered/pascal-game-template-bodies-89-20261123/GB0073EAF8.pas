unit GB0073EAF8;
interface
type
TV3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: Single;
  F58: Single;
  F5C: Single;
  procedure dep_0073DBDC(K: Byte);
  procedure sub_0073EAF8(V: TV3);
end;
implementation
procedure TX.dep_0073DBDC(K: Byte); begin end;
procedure TX.sub_0073EAF8(V: TV3);
begin
  dep_0073DBDC(3);
  F54 := V.X;
  F5C := V.Z;
end;
end.
