unit GB0057C60C;
interface
type
TA = class(TObject)
  Pad0: array[0..$E8-5] of Byte;
  FE8: Word;
end;
TB = class(TObject)
  Pad0: array[0..$78-5] of Byte;
  F78: Word;
end;
TXViewer = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TA;
  F34: TB;
  Pad1: array[0..3] of Byte;
  F3C: Byte;
  function CursorGet: Word;
end;
implementation
function TXViewer.CursorGet: Word;
begin
  if F3C = 2 then
    Result := F30.FE8
  else if F3C = 1 then
    Result := F34.F78
  else
    Result := 0;
end;
end.
