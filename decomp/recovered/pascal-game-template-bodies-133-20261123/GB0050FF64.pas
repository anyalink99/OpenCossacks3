unit GB0050FF64;
{$G+}
interface
uses GC0050FF64;
type
TRectF = record L, T, R, B: Single; end;
function dep_0050EF78(const A, B, C, D: TV3; X, Z: Single): Integer;
procedure dep_004A21B4(var D: TV3; const S: TV3);
function dep_004A5AD4(const P, A, B: TV3): Single;
function sub_0050FF64(const R: TRectF; X, Z, Radius: Single): Boolean;
implementation
function dep_0050EF78(const A, B, C, D: TV3; X, Z: Single): Integer; begin Result := 0; end;
procedure dep_004A21B4(var D: TV3; const S: TV3); begin end;
function dep_004A5AD4(const P, A, B: TV3): Single; begin Result := 0; end;
function sub_0050FF64(const R: TRectF; X, Z, Radius: Single): Boolean;
var D: Single; P: TV3; Q: array[0..3] of TV3; I: Integer;
begin
  Result := False;
  dep_004A21B4(P, dep_008F4A98);
  P.X := X;
  P.Z := Z;
  for I := 0 to 3 do
    dep_004A21B4(Q[I], dep_008F4A98);
  Q[0].X := R.L; Q[0].Z := R.T;
  Q[1].X := R.R; Q[1].Z := R.T;
  Q[2].X := R.R; Q[2].Z := R.B;
  Q[3].X := R.L; Q[3].Z := R.B;
  if dep_0050EF78(Q[0], Q[1], Q[2], Q[3], X, Z) = 1 then
    Result := True;
  if not Result then
    for I := 0 to 3 do
    begin
      D := dep_004A5AD4(P, Q[I], Q[(I + 1) mod 4]);
      if D < Radius then
      begin
        Result := True;
        Break;
      end;
    end;
end;
end.
