unit GB0050E24C;
interface
type
TVec = record X, Y, Z: Single; end;
function dep_004A2188(X, Y, Z: Single): TVec;
function dep_004A3858(const A, B: TVec): Boolean;
procedure dep_004A21B4(var D: TVec; const S: TVec);
function dep_0050DFE0(A, B, C, D: Single): Single;
function sub_0050E24C(var X, Y: Single; A1, A2, A3, A4, A5, A6, A7, A8: Single): Boolean;
implementation
function dep_004A2188(X, Y, Z: Single): TVec; begin end;
function dep_004A3858(const A, B: TVec): Boolean; begin Result := False; end;
procedure dep_004A21B4(var D: TVec; const S: TVec); begin end;
function dep_0050DFE0(A, B, C, D: Single): Single; begin Result := 0; end;
function sub_0050E24C(var X, Y: Single; A1, A2, A3, A4, A5, A6, A7, A8: Single): Boolean;
var D, T: Single; R, P1, P2, P3, P4: TVec;
begin
  P1 := dep_004A2188(A1, A2, 0);
  P2 := dep_004A2188(A3, A4, 0);
  P3 := dep_004A2188(A5, A6, 0);
  P4 := dep_004A2188(A7, A8, 0);
  R := dep_004A2188(3.4E38, 3.4E38, 3.4E38);
  if dep_004A3858(P1, P3) then dep_004A21B4(R, P1);
  if dep_004A3858(P1, P4) then dep_004A21B4(R, P1);
  if dep_004A3858(P2, P3) then dep_004A21B4(R, P2);
  if dep_004A3858(P2, P4) then dep_004A21B4(R, P2);
  if (1.7E38 > R.X) or (1.7E38 > R.Y) or (1.7E38 > R.Z) then begin
    X := R.X;
    Y := R.Y;
    Result := True;
  end else begin
    Result := False;
    D := dep_0050DFE0(A3 - A1, A4 - A2, A5 - A7, A6 - A8);
    if Abs(D) > 1E-5 then begin
      T := dep_0050DFE0(A3 - A1, A4 - A2, A5 - A1, A6 - A2) / D;
      X := (1 - T) * A5 + T * A7;
      Y := (1 - T) * A6 + T * A8;
      Result := True;
    end;
  end;
end;
end.
