unit GB0086BF68;
interface
type
TX = class(TObject)
  Pad0: array[0..$1C4-5] of Byte;
  F1C4: WideString;
  F1C8: Boolean;
  procedure sub_0086BF68(const S: WideString);
end;
implementation
procedure TX.sub_0086BF68(const S: WideString);
begin
  F1C4 := S;
  F1C8 := True;
end;
end.
