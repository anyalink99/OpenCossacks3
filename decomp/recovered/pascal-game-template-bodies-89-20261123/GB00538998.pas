unit GB00538998;
interface
type
TC = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Byte;
  Pad1: array[0..$20-$15-1] of Byte;
  F20: Byte;
end;
TB = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TC;
  function dep_00517DB4(K: Byte): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TB;
  function sub_00538998: Boolean;
end;
implementation
function TB.dep_00517DB4(K: Byte): Boolean; begin Result := False; end;
function TX.sub_00538998: Boolean;
begin
  Result := F3C.dep_00517DB4($13);
  if not Result then Result := (F3C.F28.F20 in [$13, $1B]) or (F3C.F28.F14 = 1);
end;
end.
