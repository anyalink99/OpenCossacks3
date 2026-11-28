unit GB0081AF84A;
interface
type
TCacheCell = packed record
  D: array[0..11] of Integer;
end;
TCacheCellsLine = array of TCacheCell;
TX = class(TObject)
  F4: array of TCacheCellsLine;
  function sub_0081AF84(I: Integer): TCacheCellsLine;
end;
implementation
function TX.sub_0081AF84(I: Integer): TCacheCellsLine;
begin
  Result := F4[I];
end;
end.
