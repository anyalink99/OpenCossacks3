unit GB004EF140;
//SYM TX.SetMaterialOptions
interface
type
TS8 = set of 0..7;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: TS8;
  procedure SetMaterialOptions(V: TS8);
end;
implementation
procedure TX.SetMaterialOptions(V: TS8);
begin
  if V <> F40 then F40 := V;
end;
end.
