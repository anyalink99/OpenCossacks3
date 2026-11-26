unit GB007EF7DC;
interface
type
TX = class(TObject)
  Pad0: array[0..$AC-5] of Byte;
  FAC: Integer;
  function GetFrameRate: Single;
end;
implementation
function TX.GetFrameRate: Single;
begin
  if FAC > 0 then Result := 1000 / FAC else Result := 0;
end;
end.
