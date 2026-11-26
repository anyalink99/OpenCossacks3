unit GB0059B808;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TRec = record A, B: Integer; V: TVec4; end;
TRow = array[0..0] of TRec;
PRow = ^TRow;
TRows = array[0..0] of PRow;
PRows = ^TRows;
TG = class(TObject)
  F4: Integer;
  F8: TVec4;
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: PRows;
  function sub_0059B808(I, J: Integer): TVec4;
end;
var dep_008FC33C: TG;
implementation
function TX.sub_0059B808(I, J: Integer): TVec4;
begin
  if (I > -1) and (I < F4) and (J > -1) and (J < F8) then
    Result := F10^[I]^[J].V
  else
    Result := dep_008FC33C.F8;
end;
end.
