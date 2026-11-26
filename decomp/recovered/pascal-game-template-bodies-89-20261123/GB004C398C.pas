unit GB004C398C;
interface
type
TL = class(TObject)
  function dep_0089CE80(A: Integer; X: Byte): Integer;
end;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TL;
  function sub_004C398C(A: Integer; F: Byte; X: Byte): Integer;
end;
implementation
function TL.dep_0089CE80(A: Integer; X: Byte): Integer; begin Result := 0; end;
function TX.sub_004C398C(A: Integer; F: Byte; X: Byte): Integer;
begin
  if F and 3 = 0 then Result := F38.dep_0089CE80(A, X) else Result := 0;
end;
end.
