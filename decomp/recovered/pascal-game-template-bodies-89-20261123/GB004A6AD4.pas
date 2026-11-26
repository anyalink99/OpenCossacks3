unit GB004A6AD4;
interface
function dep_004A6A5C(V: Single): Integer;
function sub_004A6AD4(V: Single): Integer;
implementation
function dep_004A6A5C(V: Single): Integer; begin Result := 0; end;
function sub_004A6AD4(V: Single): Integer;
begin
  Result := dep_004A6A5C(V);
  if Result > V then Dec(Result);
end;
end.
