unit GB00742A48;
interface
type
TX = class(TObject)
  Pad0: array[0..$94-5] of Byte;
  F94: Integer;
  F98: Integer;
  F9C: Integer;
  FA0: Integer;
  function sub_00742A48: Boolean;
end;
function dep_004A323C(A, B: Single): Single;
implementation
function dep_004A323C(A, B: Single): Single; begin Result := 0; end;
function TX.sub_00742A48: Boolean;
begin
  Result := not (dep_004A323C(F94 - F9C, F98 - FA0) < 25);
end;
end.
