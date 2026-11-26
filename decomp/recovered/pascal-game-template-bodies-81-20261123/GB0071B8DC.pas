unit GB0071B8DC;
interface
type
TIArr = array[0..0] of Integer;
PIArr = ^TIArr;
TPArr = array[0..0] of PIArr;
PPArr = ^TPArr;
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: Integer;
  F5C: Integer;
  Pad1: array[0..$128-$60-1] of Byte;
  F128: PPArr;
  function sub_0071B8DC(X, Y: Integer): Integer;
end;
function dep_004A6B30(V, Lo, Hi: Single): Boolean;
implementation
function dep_004A6B30(V, Lo, Hi: Single): Boolean; begin Result := False; end;
function TX.sub_0071B8DC(X, Y: Integer): Integer;
begin
  if dep_004A6B30(X, 0, F58 - 1) and dep_004A6B30(Y, 0, F5C - 1) then
    Result := F128^[X]^[Y]
  else
    Result := -1;
end;
end.
