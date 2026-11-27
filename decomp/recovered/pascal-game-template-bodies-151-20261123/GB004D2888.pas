unit GB004D2888;
interface
type
TY = class(TObject)
  function dep_004D0C4C: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..295] of Byte;
  F12C: TY;
  function sub_004D2888: Boolean;
end;
implementation
function TY.dep_004D0C4C: Boolean; begin Result := False; end;
function TX.sub_004D2888: Boolean;
begin
  Result := not F12C.dep_004D0C4C;
end;
end.
