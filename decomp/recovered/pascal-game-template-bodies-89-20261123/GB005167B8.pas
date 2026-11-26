unit GB005167B8;
//SYM TX.sub_005167B8
interface
type
TS8 = set of 0..7;
TE = record S: TS8; Pad: array[0..6] of Byte; end;
TX = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: array[Byte] of TE;
  function sub_005167B8(A, B: Byte): Boolean;
end;
implementation
function TX.sub_005167B8(A, B: Byte): Boolean;
begin
  if B in F54[A].S then Result := True else Result := False;
end;
end.
