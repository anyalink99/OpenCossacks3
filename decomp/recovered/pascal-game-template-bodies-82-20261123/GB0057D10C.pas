unit GB0057D10C;
interface
type
TC = class(TObject)
  Pad0: array[0..$144-5] of Byte;
  F144: Single;
end;
TB = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TC;
end;
TA = class(TObject)
  function dep_0057A2DC: Single;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TB;
  F34: TA;
  F38: TB;
  F3C: Byte;
  function sub_0057D10C: Single;
end;
implementation
function TA.dep_0057A2DC: Single; begin Result := 0; end;
function TX.sub_0057D10C: Single;
begin
  if F3C = 1 then Result := F34.dep_0057A2DC
  else if F3C = 2 then Result := F30.F30.F144
  else if F3C = 3 then Result := F38.F30.F144
  else Result := 0;
end;
end.
