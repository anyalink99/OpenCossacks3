unit GB0057CA7C;
interface
type
TR = record X, Y, Z: Single; end;
TA = class(TObject)
  function dep_004D2B38: TR;
end;
TB = class(TObject)
  function dep_00579F50: TR;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TA;
  F34: TB;
  F38: TA;
  F3C: Byte;
  function M: TR;
end;
implementation
function TA.dep_004D2B38: TR; begin end;
function TB.dep_00579F50: TR; begin end;
function TX.M: TR;
begin
  if F3C = 2 then Result := F30.dep_004D2B38
  else if F3C = 1 then Result := F34.dep_00579F50
  else if F3C = 3 then Result := F38.dep_004D2B38;
end;
end.
