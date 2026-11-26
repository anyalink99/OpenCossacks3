unit GB00722C5C;
//M TX.sub_00722C5C
interface
type
T4 = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: Integer;
end;
TX = class(TObject)
  F4: T4;
  Pad0: array[0..$2C-$8-1] of Byte;
  F2C: Boolean;
  function sub_00722C5C(A, B: Integer): Boolean;
end;
function dep_004A6B30(V, Lo, Hi: Single): Boolean;
implementation
function dep_004A6B30(V, Lo, Hi: Single): Boolean; begin Result := False; end;
function TX.sub_00722C5C(A, B: Integer): Boolean;
begin
  if not F2C then Result := True
  else Result := dep_004A6B30(A, F4.F1C, F4.F1C * 2 - 1) and dep_004A6B30(B, F4.F1C, F4.F1C * 2 - 1);
end;
end.
