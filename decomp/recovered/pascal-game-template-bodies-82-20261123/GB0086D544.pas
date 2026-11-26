unit GB0086D544;
interface
type
TB = array[0..1000] of Byte;
PB = ^TB;
TPA = array[0..1000] of PB;
PPA = ^TPA;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: PPA;
  function sub_0086D544(X, Y: Cardinal): Byte;
end;
implementation
function TX.sub_0086D544(X, Y: Cardinal): Byte;
begin
  if (X < F4) and (Y < F8) then Result := FC^[X]^[Y]
  else Result := 0;
end;
end.
