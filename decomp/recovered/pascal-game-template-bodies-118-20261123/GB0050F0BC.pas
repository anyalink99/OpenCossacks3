unit GB0050F0BC;
interface
type
TV3 = record X, Y, Z: Single; end;
TQuad = array[0..3] of TV3;
TTri = array[0..2] of TV3;
procedure sub_0050F0BC(var Q: TQuad; const P: TTri);
function dep_004A368C(const V: TV3; S: Single): TV3;
procedure dep_004A21B4(var D: TV3; const S: TV3);
function dep_004A2504(const A, B: TV3): TV3;
function dep_004A2A60(const A, B: TV3): TV3;
function dep_004A3528(const A, B: TV3): Extended;
function dep_004A597C(const A, B, C: TV3): TV3;
implementation
function dep_004A368C(const V: TV3; S: Single): TV3; begin end;
procedure dep_004A21B4(var D: TV3; const S: TV3); begin end;
function dep_004A2504(const A, B: TV3): TV3; begin end;
function dep_004A2A60(const A, B: TV3): TV3; begin end;
function dep_004A3528(const A, B: TV3): Extended; begin Result := 0; end;
function dep_004A597C(const A, B, C: TV3): TV3; begin end;
procedure sub_0050F0BC(var Q: TQuad; const P: TTri);
var T, W: TQuad; I: Integer;
begin
  for I := 0 to 3 do
    dep_004A21B4(W[I], dep_004A368C(Q[I], 10000));
  if dep_004A3528(dep_004A2A60(dep_004A2504(P[0], P[1]), dep_004A2504(P[0], P[2])), dep_004A2A60(dep_004A2504(W[0], W[1]), dep_004A2504(W[0], W[2]))) < 0 then
  begin
    T := Q;
    Q[0] := T[0];
    Q[1] := T[3];
    Q[2] := T[2];
    Q[3] := T[1];
    T := W;
    W[0] := T[0];
    W[1] := T[3];
    W[2] := T[2];
    W[3] := T[1];
  end;
  if Abs(dep_004A3528(dep_004A2504(P[0], P[1]), dep_004A2504(W[0], W[1])) - 1) > 0.01 then
  begin
    T := Q;
    Q[0] := T[1];
    Q[1] := T[2];
    Q[2] := T[3];
    Q[3] := T[0];
    T := W;
    W[0] := T[1];
    W[1] := T[2];
    W[2] := T[3];
    W[3] := T[0];
  end;
  if dep_004A3528(dep_004A2504(P[2], dep_004A597C(P[2], P[0], dep_004A2504(P[0], P[1]))), dep_004A2504(W[2], dep_004A597C(W[2], W[0], dep_004A2504(W[0], W[1])))) < 0 then
  begin
    T := Q;
    Q[0] := T[2];
    Q[1] := T[3];
    Q[2] := T[0];
    Q[3] := T[1];
    T := W;
    W[0] := T[2];
    W[1] := T[3];
    W[2] := T[0];
    W[3] := T[1];
  end;
end;
end.
