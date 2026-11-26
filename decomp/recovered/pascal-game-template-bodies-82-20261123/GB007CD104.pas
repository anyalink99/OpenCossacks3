unit GB007CD104;
interface
type
TQ = class(TObject)
  Pad0: array[0..$88-5] of Byte;
  F88: Single;
end;
TP = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TQ;
  function dep_00846754(Q: TQ): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TP;
  function sub_007CD104: Single;
end;
implementation
function TP.dep_00846754(Q: TQ): Boolean; begin Result := False; end;
function TX.sub_007CD104: Single;
begin
  if FC8.dep_00846754(FC8.F1C) then
    Result := FC8.F1C.F88
  else
    Result := 0;
end;
end.
