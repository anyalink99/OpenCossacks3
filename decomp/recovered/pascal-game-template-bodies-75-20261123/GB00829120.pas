unit GB00829120;
interface
type
TVec3 = record X, Y, Z: Single; end;
TQuad = array[0..3] of TVec3;
procedure dep_004A2188(X, Y, Z: Single; var V: TVec3);
function dep_00828FC0(const P0, P1, P2, P3: TVec3; X, Z: Single): Boolean;
function dep_0050DFF8(var U, V: Single; A, B, C, D, E, F, G, H: Single): Boolean;
function sub_00829120(const Q: TQuad; var Res: Boolean; A, B, C, D: Single): Boolean;
implementation
procedure dep_004A2188(X, Y, Z: Single; var V: TVec3); begin end;
function dep_00828FC0(const P0, P1, P2, P3: TVec3; X, Z: Single): Boolean; begin Result := False; end;
function dep_0050DFF8(var U, V: Single; A, B, C, D, E, F, G, H: Single): Boolean; begin Result := False; end;
function sub_00829120(const Q: TQuad; var Res: Boolean; A, B, C, D: Single): Boolean;
var U, V: Single; Pts: TQuad; I: Byte;
begin
  Result := False;
  dep_004A2188(A, 0, C, Pts[0]);
  dep_004A2188(A, 0, D, Pts[1]);
  dep_004A2188(B, 0, D, Pts[2]);
  dep_004A2188(B, 0, C, Pts[3]);
  if dep_00828FC0(Q[0], Q[1], Q[2], Q[3], A, C) and dep_00828FC0(Q[0], Q[1], Q[2], Q[3], B, C) and
     dep_00828FC0(Q[0], Q[1], Q[2], Q[3], B, D) and dep_00828FC0(Q[0], Q[1], Q[2], Q[3], A, D) then begin
    Res := True;
    Result := True;
    Exit;
  end;
  Res := False;
  if dep_00828FC0(Pts[0], Pts[1], Pts[2], Pts[3], Q[0].X, Q[0].Z) then begin Result := True; Exit; end;
  if dep_00828FC0(Pts[0], Pts[1], Pts[2], Pts[3], Q[1].X, Q[1].Z) then begin Result := True; Exit; end;
  if dep_00828FC0(Pts[0], Pts[1], Pts[2], Pts[3], Q[2].X, Q[2].Z) then begin Result := True; Exit; end;
  if dep_00828FC0(Pts[0], Pts[1], Pts[2], Pts[3], Q[3].X, Q[3].Z) then begin Result := True; Exit; end;
  if dep_00828FC0(Q[0], Q[1], Q[2], Q[3], A, C) then begin Result := True; Exit; end;
  if dep_00828FC0(Q[0], Q[1], Q[2], Q[3], A, D) then begin Result := True; Exit; end;
  if dep_00828FC0(Q[0], Q[1], Q[2], Q[3], B, C) then begin Result := True; Exit; end;
  if dep_00828FC0(Q[0], Q[1], Q[2], Q[3], B, D) then begin Result := True; Exit; end;
  for I := 0 to 3 do begin
    if dep_0050DFF8(U, V, Q[I].X, Q[I].Z, Q[(I + 1) and 3].X, Q[(I + 1) and 3].Z, A, C, B, C) then begin Result := True; Exit; end;
    if dep_0050DFF8(U, V, Q[I].X, Q[I].Z, Q[(I + 1) and 3].X, Q[(I + 1) and 3].Z, B, C, B, D) then begin Result := True; Exit; end;
    if dep_0050DFF8(U, V, Q[I].X, Q[I].Z, Q[(I + 1) and 3].X, Q[(I + 1) and 3].Z, B, D, A, D) then begin Result := True; Exit; end;
    if dep_0050DFF8(U, V, Q[I].X, Q[I].Z, Q[(I + 1) and 3].X, Q[(I + 1) and 3].Z, A, D, A, C) then begin Result := True; Exit; end;
  end;
end;
end.
