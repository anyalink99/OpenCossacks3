unit GB0059B808;
interface
uses GC0059B808;
type
TRow = array[0..0] of TRec;
PRow = ^TRow;
TRows = array[0..0] of PRow;
PRows = ^TRows;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: PRows;
  function sub_0059B808(I, J: Integer): TVec4;
end;
implementation
function TX.sub_0059B808(I, J: Integer): TVec4;
begin
  if (I > -1) and (I < F4) and (J > -1) and (J < F8) then
    Result := F10^[I]^[J].V
  else
    Result := DefaultTerrainCell.V;
end;
end.
