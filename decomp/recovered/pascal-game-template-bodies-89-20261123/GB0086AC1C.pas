unit GB0086AC1C;
interface
type
TX = class(TObject)
  Pad0: array[0..$189-5] of Byte;
  F189: Byte;
  function sub_0086AC1C: Byte;
end;
implementation
function TX.sub_0086AC1C: Byte;
begin
  if F189 = 2 then begin Result := 2; Exit; end
  else if F189 = 1 then Result := 1
  else Result := 0;
end;
end.
