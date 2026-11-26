unit GB0050E164;
interface
type
TVec3 = record X, Y, Z: Single; end;
PSingle = ^Single;
function dep_0050E24C(P0, P1: PSingle; A1, A2, A3, A4, A5, A6, A7, A8: Single): Boolean;
function dep_004A2188(X, Y, Z: Single): TVec3;
function dep_0050FD4C(const A, B: TVec3): Boolean;
function dep_004A3528(const A, B: TVec3): Single;
function sub_0050E164(P0, P1: PSingle; A1, A2, A3, A4, A5, A6, A7, A8: Single): Boolean;
implementation
function dep_0050E24C(P0, P1: PSingle; A1, A2, A3, A4, A5, A6, A7, A8: Single): Boolean; begin Result := False; end;
function dep_004A2188(X, Y, Z: Single): TVec3; begin end;
function dep_0050FD4C(const A, B: TVec3): Boolean; begin Result := False; end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function sub_0050E164(P0, P1: PSingle; A1, A2, A3, A4, A5, A6, A7, A8: Single): Boolean;
var D: Single; V1, V2, Z: TVec3;
begin
  P0 := P0;
  Result := True;
  if not dep_0050E24C(P0, P1, A1, A2, A3, A4, A5, A6, A7, A8) then Exit;
  V1 := dep_004A2188(P0^ - A5, 0, P1^ - A6);
  V2 := dep_004A2188(P0^ - A7, 0, P1^ - A8);
  Z := dep_004A2188(0, 0, 0);
  if dep_0050FD4C(V1, Z) or dep_0050FD4C(V2, Z) then
    Result := True
  else begin
    D := dep_004A3528(V1, V2);
    if D > 0.0001 then Result := True else Result := False;
  end;
end;
end.
