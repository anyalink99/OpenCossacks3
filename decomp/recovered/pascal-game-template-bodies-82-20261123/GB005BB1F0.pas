unit GB005BB1F0;
interface
type
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: TL;
  F44: Integer;
  F48: Integer;
  function dep_0042E098: Byte;
  procedure dep_0042E0D4(B: Byte);
  procedure sub_005BB1F0;
end;
implementation
function TX.dep_0042E098: Byte; begin Result := 0; end;
procedure TX.dep_0042E0D4(B: Byte); begin end;
procedure TX.sub_005BB1F0;
var N: Integer;
begin
  N := F40.FC div F48 + 3;
  if N > 5 then
    N := 5;
  if dep_0042E098 <> Byte(N) then
    dep_0042E0D4(Byte(N));
end;
end.
