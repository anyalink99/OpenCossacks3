unit GB007C73D0;
interface
type
TA = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TC8 = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TA;
  function dep_00846754(A: TA): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TC8;
  function sub_007C73D0: Integer;
end;
implementation
function TC8.dep_00846754(A: TA): Boolean; begin Result := False; end;
function TX.sub_007C73D0: Integer;
begin
  if FC8.dep_00846754(FC8.F5C) then Result := FC8.F5C.FC
  else Result := 0;
end;
end.
