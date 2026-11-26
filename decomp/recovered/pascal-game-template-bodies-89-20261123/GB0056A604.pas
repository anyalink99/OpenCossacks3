unit GB0056A604;
interface
type
TX = class(TObject)
  Pad0: array[0..$AC-5] of Byte;
  FAC, FB0, FB4: Integer;
  function sub_0056A604: Single;
end;
implementation
function TX.sub_0056A604: Single;
begin
  Result := (FB4 - FAC) / (FB0 - FAC);
end;
end.
