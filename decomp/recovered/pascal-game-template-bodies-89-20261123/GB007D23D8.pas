unit GB007D23D8;
interface
type
TV3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TV3;
  procedure dep_007D223C;
  procedure sub_007D23D8(V: TV3);
end;
implementation
procedure TX.dep_007D223C; begin end;
procedure TX.sub_007D23D8(V: TV3);
begin
  F10 := V;
  dep_007D223C;
end;
end.
