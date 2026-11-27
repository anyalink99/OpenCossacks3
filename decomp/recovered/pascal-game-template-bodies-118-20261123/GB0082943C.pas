unit GB0082943C;
interface
{$G+}
uses GC0082943C;
procedure sub_0082943C(const A0, B0: TQuad; var R: TQuad);
function dep_004A2504(const A, B: TV3): TV3;
procedure dep_004A328C(var V: TV3);
procedure dep_004A3A84(var V: TV3; const Axis: TV3; Angle: Single);
function dep_004A29D0(const A, B: TV3): Single;
function dep_0050E688(const A, B, C: TV3): TV3;
function dep_0050E8C8(const A, B, Q: TQuad): Boolean;
function dep_0050EE6C(const A, B, C, D: TV3): Single;
implementation
function dep_004A2504(const A, B: TV3): TV3; begin end;
procedure dep_004A328C(var V: TV3); begin end;
procedure dep_004A3A84(var V: TV3; const Axis: TV3; Angle: Single); begin end;
function dep_004A29D0(const A, B: TV3): Single; begin Result := 0; end;
function dep_0050E688(const A, B, C: TV3): TV3; begin end;
function dep_0050E8C8(const A, B, Q: TQuad): Boolean; begin Result := False; end;
function dep_0050EE6C(const A, B, C, D: TV3): Single; begin Result := 0; end;
procedure sub_0082943C(const A0, B0: TQuad; var R: TQuad);
var I: Integer; Min1, Max1, Min2, Max2, Best: Single; P3, P4, P1, P2, D, E: TV3; A, B, Q: TQuad; J: Integer;
begin
  A := A0;
  B := B0;
  for I := 0 to 3 do R[I] := dep_008F4A98;
  Best := 3.4E38;
  for I := 0 to 3 do
  begin
    A[I].Y := 0;
    B[I].Y := 0;
  end;
  for I := 0 to 1 do
  begin
    D := dep_004A2504(A[I], A[I + 1]);
    dep_004A328C(D);
    E := D;
    dep_004A3A84(E, dep_008F4A74, Pi / 2);
    Min1 := 3.4E38;
    Max1 := -3.4E38;
    Min2 := 3.4E38;
    Max2 := -3.4E38;
    for J := 0 to 3 do
    begin
      if dep_004A29D0(D, A[J]) < Min1 then begin Min1 := dep_004A29D0(D, A[J]); P1 := A[J]; end;
      if dep_004A29D0(D, B[J]) < Min1 then begin Min1 := dep_004A29D0(D, B[J]); P1 := B[J]; end;
      if dep_004A29D0(D, A[J]) > Max1 then begin Max1 := dep_004A29D0(D, A[J]); P2 := A[J]; end;
      if dep_004A29D0(D, B[J]) > Max1 then begin Max1 := dep_004A29D0(D, B[J]); P2 := B[J]; end;
      if dep_004A29D0(E, A[J]) < Min2 then begin Min2 := dep_004A29D0(E, A[J]); P3 := A[J]; end;
      if dep_004A29D0(E, B[J]) < Min2 then begin Min2 := dep_004A29D0(E, B[J]); P3 := B[J]; end;
      if dep_004A29D0(E, A[J]) > Max2 then begin Max2 := dep_004A29D0(E, A[J]); P4 := A[J]; end;
      if dep_004A29D0(E, B[J]) > Max2 then begin Max2 := dep_004A29D0(E, B[J]); P4 := B[J]; end;
    end;
    Q[0] := dep_0050E688(P3, P1, E);
    Q[1] := dep_0050E688(P2, P3, D);
    Q[2] := dep_0050E688(P4, P2, E);
    Q[3] := dep_0050E688(P1, P4, D);
    if dep_0050E8C8(A, B, Q) then
      if dep_0050EE6C(Q[0], Q[1], Q[2], Q[3]) < Best then
      begin
        Best := dep_0050EE6C(Q[0], Q[1], Q[2], Q[3]);
        R := Q;
      end;
  end;
end;
end.
