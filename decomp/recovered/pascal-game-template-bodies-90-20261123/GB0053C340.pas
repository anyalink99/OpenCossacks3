unit GB0053C340;
interface
type
TR = record D: array[0..8] of Integer; end;
TA = array[0..1000] of TR;
PA = ^TA;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: PA;
  F44: Integer;
  function M(I: Integer): Integer;
end;
implementation
function TX.M(I: Integer): Integer;
begin
  if I < F44 then Result := F40[I].D[0] else Result := 0;
end;
end.
