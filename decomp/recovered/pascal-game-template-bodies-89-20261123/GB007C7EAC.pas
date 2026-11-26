unit GB007C7EAC;
interface
type
TA = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Byte;
end;
TC8 = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TA;
  function dep_00846754(A: TA): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TC8;
  function sub_007C7EAC: Byte;
end;
implementation
function TC8.dep_00846754(A: TA): Boolean; begin Result := False; end;
function TX.sub_007C7EAC: Byte;
begin
  if FC8.dep_00846754(FC8.F8) then Result := FC8.F8.F24
  else Result := 0;
end;
end.
