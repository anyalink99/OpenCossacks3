unit GB00877BAC;
interface
type
TX = class(TObject)
  Pad0: array[0..$EC-5] of Byte;
  FEC: Single;
  function IsS: Boolean;
end;
implementation
function TX.IsS: Boolean;
begin
  Result := FEC <> 1;
end;
end.
