unit GB008E63BC;
interface
type
TX = class(TObject)
  Pad0: array[0..$16C-5] of Byte;
  F16C: Integer;
  function sub_008E63BC: Integer;
end;
implementation

function TX.sub_008E63BC: Integer;
begin
  Result := F16C;
end;
end.
