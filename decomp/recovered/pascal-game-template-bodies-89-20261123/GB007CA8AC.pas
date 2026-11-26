unit GB007CA8AC;
interface
type
TB = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
end;
TA = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TB;
end;
TX = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TA;
  function dep_007CA870: Boolean;
  function sub_007CA8AC: Single;
end;
implementation
function TX.dep_007CA870: Boolean; begin Result := False; end;
function TX.sub_007CA8AC: Single;
begin
  if dep_007CA870 then Result := FC8.F4C.F1C
  else Result := 0;
end;
end.
