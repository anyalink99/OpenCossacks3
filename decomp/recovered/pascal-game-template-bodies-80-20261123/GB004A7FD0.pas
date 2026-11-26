unit GB004A7FD0;
interface
type
TVec = record X, Y, Z, W: Single; end;
TFr = array[0..5] of TVec;
function dep_004A5884(const P: TVec; const V: TVec): Single;
function sub_004A7FD0(const V: TVec; const F: TFr; T: Single): Boolean;
implementation
function dep_004A5884(const P: TVec; const V: TVec): Single; begin Result := 0; end;
function sub_004A7FD0(const V: TVec; const F: TFr; T: Single): Boolean;
begin
  if not (dep_004A5884(F[0], V) + T > 0) or not (dep_004A5884(F[2], V) + T > 0) or
     not (dep_004A5884(F[1], V) + T > 0) or not (dep_004A5884(F[3], V) + T > 0) or
     not (dep_004A5884(F[4], V) + T > 0) or not (dep_004A5884(F[5], V) + T > 0) then
    Result := False
  else
    Result := True;
end;
end.
