unit GB0050B72C;
//SYM TX.sub_0050B72C
interface
type
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: Boolean;
  Pad1: array[0..$48-$41-1] of Byte;
  F48: Byte;
  procedure dep_0050A724;
  procedure dep_0050A7A0;
  procedure sub_0050B72C;
end;
implementation
procedure TX.dep_0050A724; begin end;
procedure TX.dep_0050A7A0; begin end;
procedure TX.sub_0050B72C;
begin
  if F40 and (F48 in [1..2]) then dep_0050A724 else dep_0050A7A0;
end;
end.
