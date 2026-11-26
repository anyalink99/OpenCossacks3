unit GB007C7E80;
interface
type
TB = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TObject;
end;
TA = class(TObject)
  F4: Integer;
  F8: TB;
  function dep_00846754(P: TB): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TA;
  function sub_007C7E80: TObject;
end;
implementation
function TA.dep_00846754(P: TB): Boolean; begin Result := False; end;
function TX.sub_007C7E80: TObject;
begin
  if FC8.dep_00846754(FC8.F8) then Result := FC8.F8.F20
  else Result := nil;
end;
end.
