unit GB004A862C;
interface
function dep_004A6A5C(S: Single): Integer;
function sub_004A862C(A, B, C: Single): Integer;
implementation
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function sub_004A862C(A, B, C: Single): Integer;
var T: Single;
begin
  T := (A - B) / (C - B);
  if T > 1.0 then
    T := 1.0
  else if T < 0 then
    T := 0;
  Result := dep_004A6A5C(T * 65535.0);
end;
end.
