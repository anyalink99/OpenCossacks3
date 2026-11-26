unit GB0057CA10;
interface
type
TR8 = record A, B: Integer; end;
TY = class(TObject)
  function dep_004D2B04: TR8;
end;
TZ = class(TObject)
  function dep_00579F18: TR8;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TY;
  F34: TZ;
  F38: TY;
  F3C: Byte;
  function sub_0057CA10: TR8;
end;
implementation
function TY.dep_004D2B04: TR8; begin end;
function TZ.dep_00579F18: TR8; begin end;
function TX.sub_0057CA10: TR8;
begin
  if F3C = 2 then Result := F30.dep_004D2B04
  else if F3C = 1 then Result := F34.dep_00579F18
  else if F3C = 3 then Result := F38.dep_004D2B04
  else begin
    Result.A := 0;
    Result.B := Result.A;
  end;
end;
end.
