unit GB008687A4;
//SYM TX.sub_008687A4
interface
type
TS8 = set of 0..7;
TX = class(TObject)
  Pad0: array[0..$D4-5] of Byte;
  FD4: TS8;
  function sub_008687A4: Boolean;
end;
implementation
function TX.sub_008687A4: Boolean;
begin
  if 0 in FD4 then Result := False
  else if 1 in FD4 then Result := True
  else Result := False;
end;
end.
