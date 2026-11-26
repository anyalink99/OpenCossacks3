unit GB004D0BB0;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TY = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TV4;
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TY;
  procedure SetFogColor(P: TY);
end;
implementation
procedure TX.SetFogColor(P: TY);
begin
  if P <> nil then F1C.F18 := P.F18;
end;
end.
