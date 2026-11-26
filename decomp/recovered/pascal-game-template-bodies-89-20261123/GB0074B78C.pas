unit GB0074B78C;
//SYM TX.sub_0074B78C
interface
type
TA = class(TObject) Pad0: array[0..$2C-5] of Byte; F2C: Integer; end;
TX = class(TObject)
  F4: Pointer;
  Pad0: array[0..$1C-9] of Byte;
  F1C: TA;
  procedure sub_0074B78C(V: Pointer);
end;
implementation
procedure TX.sub_0074B78C(V: Pointer);
begin
  if F4 <> nil then Dec(F1C.F2C);
  F4 := V;
  if F4 <> nil then Inc(F1C.F2C);
end;
end.
