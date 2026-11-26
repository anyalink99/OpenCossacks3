unit GB004D0C4C;
interface
type
TV = record X, Y, Z: Single; end;
TQ = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TV;
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TQ;
  F20: Single;
  F24: Single;
  F28: Boolean;
  F29: Boolean;
  function M: Boolean;
end;
function dep_004A3830(const A, B: TV): Boolean;
implementation
function dep_004A3830(const A, B: TV): Boolean; begin Result := False; end;
function TX.M: Boolean;
begin
  Result := dep_004A3830(F1C.F18, F1C.F18) and (F20 = 10) and (F24 = 1000) and not F28 and not F29;
end;
end.
