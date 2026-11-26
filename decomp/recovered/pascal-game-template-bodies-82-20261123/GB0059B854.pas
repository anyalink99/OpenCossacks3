unit GB0059B854;
interface
type
TR = record A: array[0..5] of Integer end;
PR = ^TR;
TRA = array[0..1000] of TR;
PRA = ^TRA;
TPA = array[0..1000] of PRA;
PPA = ^TPA;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: PPA;
  function sub_0059B854(X, Y: Integer): TR;
end;
var dep_008FC33C: PR;
implementation
function TX.sub_0059B854(X, Y: Integer): TR;
begin
  if (X > -1) and (X < F4) and (Y > -1) and (Y < F8) then Result := F10^[X]^[Y]
  else Result := dep_008FC33C^;
end;
end.
