unit GB00600F28;
interface
function dep_004A6828(Y, X: Extended): Extended;
function dep_004A64F4(X: Extended): Single;
function sub_00600F28(A, B: Single): Single;
implementation
function dep_004A6828(Y, X: Extended): Extended; begin Result := 0; end;
function dep_004A64F4(X: Extended): Single; begin Result := 0; end;
function sub_00600F28(A, B: Single): Single;
begin
  if B = 0 then Result := 0
  else Result := dep_004A64F4(dep_004A6828(A * 0.5, B) * 2);
end;
end.
