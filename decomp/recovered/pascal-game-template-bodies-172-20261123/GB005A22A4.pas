unit GB005A22A4;
interface
type
TX = class(TObject)
  function sub_005A22A4(W: Word): Boolean;
end;
var dep_00903DCC: Byte;
dep_009038CC: array[0..255] of Byte;
implementation
function TX.sub_005A22A4(W: Word): Boolean;
begin
  case W of
    16: Result := dep_00903DCC and 1 <> 0;
    17: Result := dep_00903DCC and 4 <> 0;
    18: Result := dep_00903DCC and 2 <> 0;
    1: Result := dep_00903DCC and 8 <> 0;
    2: Result := dep_00903DCC and $10 <> 0;
    4: Result := dep_00903DCC and $20 <> 0;
  else
    Result := dep_009038CC[W and $FF] and $80 <> 0;
  end;
end;
end.
