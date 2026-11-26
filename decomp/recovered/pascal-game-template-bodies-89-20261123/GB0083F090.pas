unit GB0083F090;
interface
type
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL;
  procedure dep_0083F348;
  procedure sub_0083F090(N: Integer);
end;
implementation
procedure TX.dep_0083F348; begin end;
procedure TX.sub_0083F090(N: Integer);
var I: Integer;
begin
  for I := FC.FC to N - 1 do dep_0083F348;
end;
end.
