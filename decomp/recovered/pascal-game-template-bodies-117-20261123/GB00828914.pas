unit GB00828914;
interface
uses GC00828914;
procedure sub_00828914(V: TVec3; A, B: TQuad; S: Single; var R18, R14, R10: TVec3; var RC, R8: Single);
procedure dep_004A328C(var V: TVec3);
function dep_004A29D0(const A, B: TVec3): Single;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2A60(const A, B: TVec3): TVec3;
function dep_004A31FC(const V: TVec3): Single;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A27D0(const A, B: TVec3; S, T: Single): TVec3;
procedure dep_004A23F8(var A: TVec3; const B: TVec3);
procedure dep_0082943C(const A, B: TQuad; var C: TQuad);
function dep_0050E8C8(const A, B, C: TQuad): Boolean;
implementation
procedure dep_004A328C(var V: TVec3); begin end;
function dep_004A29D0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
function dep_004A31FC(const V: TVec3): Single; begin Result := 0; end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A27D0(const A, B: TVec3; S, T: Single): TVec3; begin end;
procedure dep_004A23F8(var A: TVec3; const B: TVec3); begin end;
procedure dep_0082943C(const A, B: TQuad; var C: TQuad); begin end;
function dep_0050E8C8(const A, B, C: TQuad): Boolean; begin Result := False; end;
procedure sub_00828914(V: TVec3; A, B: TQuad; S: Single; var R18, R14, R10: TVec3; var RC, R8: Single);
var
  I, Q0, Q1: Integer;
  C1, C2, D1, D2, Q, W: TQuad;
  U, E1, E2, G: TVec3;
begin
  G := dep_008F4A98;
  dep_004A328C(V);
  for I := 0 to 3 do begin
    C1[I] := dep_004A2504(A[I], dep_004A368C(V, dep_004A29D0(A[I], V)));
    C2[I] := dep_004A2504(B[I], dep_004A368C(V, dep_004A29D0(B[I], V)));
  end;
  R10 := dep_004A2504(C1[0], C1[1]);
  dep_004A328C(R10);
  U := dep_004A2A60(R10, V);
  dep_004A328C(U);
  for I := 0 to 3 do begin
    D1[I].X := dep_004A29D0(C1[I], U);
    D1[I].Z := dep_004A29D0(C1[I], R10);
    D2[I].X := dep_004A29D0(C2[I], U);
    D2[I].Z := dep_004A29D0(C2[I], R10);
  end;
  dep_0082943C(D1, D2, Q);
  if dep_0050E8C8(D1, D2, Q) then
    for I := 0 to 3 do
      W[I] := dep_004A2338(dep_004A368C(U, Q[I].X), dep_004A368C(R10, Q[I].Z))
  else
    for I := 0 to 3 do
      W[I] := dep_004A2338(dep_004A368C(U, Q[I].X), dep_004A368C(R10, Q[I].Z));
  E1 := dep_004A2504(Q[0], Q[1]);
  E2 := dep_004A2504(Q[1], Q[2]);
  R8 := dep_004A31FC(E1) / 2;
  R8 := Abs(dep_004A29D0(E1, E2)) / 2 / dep_004A31FC(E1) + R8;
  RC := dep_004A31FC(dep_004A2A60(E1, E2)) / 2 / dep_004A31FC(E1);
  for I := 0 to 3 do
    W[I] := dep_004A2338(dep_004A368C(U, Q[I].X), dep_004A368C(R10, Q[I].Z));
  if dep_0050E8C8(D1, D2, Q) then begin
    R14 := dep_004A27D0(W[0], W[2], 0.5, 0.5);
    dep_004A23F8(R14, dep_004A368C(V, dep_004A29D0(A[0], V)));
  end;
  R18 := dep_004A2338(R14, dep_004A368C(V, S / 2));
end;
end.
//EXTRA src/GC00828914b.pas
