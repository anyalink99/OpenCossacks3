unit GB00856028;
interface
type
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: Single;
  F5C: Single;
  F60: Single;
  F64: Single;
  function sub_00856028(A: Single): Single;
end;
function dep_004A2B6C(A, B, C: Single): Single;
implementation
function dep_004A2B6C(A, B, C: Single): Single; begin Result := 0; end;
function TX.sub_00856028(A: Single): Single;
begin
  if A > F58 then
    A := F58
  else if A < F5C then
    A := F5C;
  Result := dep_004A2B6C(F64, F60, (A - F5C) / (F58 - F5C));
end;
end.
