unit GB006ECBEC;
interface
type
TX = class(TObject)
  F4: Word;
  F6: Byte;
  function sub_006ECBEC: Integer;
end;
implementation
function TX.sub_006ECBEC: Integer;
begin
  Result := (F6 and $F) shl 16 + F4;
end;
end.
