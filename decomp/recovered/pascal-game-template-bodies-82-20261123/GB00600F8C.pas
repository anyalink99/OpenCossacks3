unit GB00600F8C;
interface
function dep_004A64B8(X: Extended): Extended;
function dep_004A6914(X: Extended): Extended;
function sub_00600F8C(B, A: Single): Single;
implementation
function dep_004A64B8(X: Extended): Extended; begin Result := 0; end;
function dep_004A6914(X: Extended): Extended; begin Result := 0; end;
function sub_00600F8C(B, A: Single): Single;
begin
  Result := B / (dep_004A6914(dep_004A64B8(A / 2)) * 2);
end;
end.
