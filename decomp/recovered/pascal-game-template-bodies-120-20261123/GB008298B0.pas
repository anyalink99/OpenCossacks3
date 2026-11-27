unit GB008298B0;
interface
type
PV3 = ^TV3;
TV3 = record X, Y, Z: Single; end;
PQuad = ^TQuad;
TQuad = array[0..3] of TV3;
function dep_0050E164(var X, Z: Single; A1, A2, B1, B2, C1, C2, D1, D2: Single): Boolean;
function dep_0050EF78(const P0, P1, P2, P3: TV3; X, Z: Single): Integer;
function sub_008298B0(Check: Boolean; const Q1, Q2: TQuad; A, B: PV3): Boolean;
implementation
function dep_0050E164(var X, Z: Single; A1, A2, B1, B2, C1, C2, D1, D2: Single): Boolean; begin Result := False; end;
function dep_0050EF78(const P0, P1, P2, P3: TV3; X, Z: Single): Integer; begin Result := 0; end;
function sub_008298B0(Check: Boolean; const Q1, Q2: TQuad; A, B: PV3): Boolean;
var CA: Boolean absolute Check; Ok: Boolean; I, J, Cnt: Integer; Hit: Boolean; X, Z: Single;
begin
  Cnt := 0;
  Hit := False;
  Ok := True;
  if Check then
    for I := 0 to 3 do
      for J := 0 to 3 do begin
        A := A; B := B;
        if not dep_0050E164(X, Z, A^.X, A^.Z, B^.X, B^.Z, Q1[I].X, Q1[I].Z, Q2[J].X, Q2[J].Z) then
          if ((Abs(X - A^.X) > 0.0001) or (Abs(Z - A^.Z) > 0.0001)) and ((Abs(X - B^.X) > 0.0001) or (Abs(Z - B^.Z) > 0.0001)) then Ok := False;
      end;
  for I := 0 to 3 do begin
    J := (I + 1) mod 4;
    if not dep_0050E164(X, Z, A^.X, A^.Z, B^.X, B^.Z, Q1[I].X, Q1[I].Z, Q1[J].X, Q1[J].Z) then
      if ((Abs(X - A^.X) > 0.0001) or (Abs(Z - A^.Z) > 0.0001)) and ((Abs(X - B^.X) > 0.0001) or (Abs(Z - B^.Z) > 0.0001)) then Hit := True;
  end;
  for I := 0 to 3 do begin
    J := (I + 1) mod 4;
    if not dep_0050E164(X, Z, A^.X, A^.Z, B^.X, B^.Z, Q2[I].X, Q2[I].Z, Q2[J].X, Q2[J].Z) then
      if ((Abs(X - A^.X) > 0.0001) or (Abs(Z - A^.Z) > 0.0001)) and ((Abs(X - B^.X) > 0.0001) or (Abs(Z - B^.Z) > 0.0001)) then Hit := True;
  end;
  if Hit then Ok := False;
  if dep_0050EF78(Q1[0], Q1[1], Q1[2], Q1[3], A^.X, A^.Z) = 1 then Inc(Cnt);
  if dep_0050EF78(Q2[0], Q2[1], Q2[2], Q2[3], A^.X, A^.Z) = 1 then Inc(Cnt);
  if dep_0050EF78(Q1[0], Q1[1], Q1[2], Q1[3], B^.X, B^.Z) = 1 then Inc(Cnt);
  if dep_0050EF78(Q2[0], Q2[1], Q2[2], Q2[3], B^.X, B^.Z) = 1 then Inc(Cnt);
  if Cnt > 0 then Ok := False;
  Result := Ok;
end;
end.
