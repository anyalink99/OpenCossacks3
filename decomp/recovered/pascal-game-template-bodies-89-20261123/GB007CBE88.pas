unit GB007CBE88;
interface
type
TA = class(TObject)
  Pad0: array[0..$1D-5] of Byte;
  F1D: Byte;
end;
TC8 = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TA;
  function dep_00846754(A: TA): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TC8;
  function sub_007CBE88: Byte;
end;
implementation
function TC8.dep_00846754(A: TA): Boolean; begin Result := False; end;
function TX.sub_007CBE88: Byte;
begin
  if FC8.dep_00846754(FC8.F3C) then Result := FC8.F3C.F1D
  else Result := 0;
end;
end.
