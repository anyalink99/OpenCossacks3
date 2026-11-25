unit GB0050EA00;
interface
type
TVec3 = record X, Y, Z: Single; end;
procedure sub_0050EA00(var A, B, C, D: TVec3);
procedure dep_004A21B4(var A: TVec3; const B: TVec3);
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A31FC(const V: TVec3): Single;
function dep_0050E24C(var U, W: Single; X1, Z1, X2, Z2, X3, Z3, X4, Z4: Single): Boolean;
implementation
procedure dep_004A21B4(var A: TVec3; const B: TVec3); begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A31FC(const V: TVec3): Single; begin end;
function dep_0050E24C(var U, W: Single; X1, Z1, X2, Z2, X3, Z3, X4, Z4: Single): Boolean; begin end;
procedure sub_0050EA00(var A, B, C, D: TVec3);
var U, W: Single; Ok: Boolean; P0, P1, P2, P3: TVec3;
begin
  dep_004A21B4(P0, A);
  dep_004A21B4(P1, B);
  dep_004A21B4(P2, C);
  dep_004A21B4(P3, D);
  Ok := dep_0050E24C(U, W, A.X, A.Z, B.X, B.Z, C.X, C.Z, D.X, D.Z);
  if not Ok or (Abs(U) > 1000) or (Abs(W) > 1000) then
  begin
    if dep_004A31FC(dep_004A2504(A, B)) < dep_004A31FC(dep_004A2504(C, D)) then
    begin
      dep_004A21B4(P0, D);
      dep_004A21B4(P1, C);
      dep_004A21B4(P2, B);
      dep_004A21B4(P3, A);
    end;
  end
  else if (Abs(U) < 1000) and (Abs(W) < 1000) then
  begin
    if dep_004A31FC(dep_004A2504(A, D)) < dep_004A31FC(dep_004A2504(B, C)) then
    begin
      dep_004A21B4(P0, B);
      dep_004A21B4(P1, C);
      dep_004A21B4(P2, D);
      dep_004A21B4(P3, A);
    end
    else
    begin
      dep_004A21B4(P0, A);
      dep_004A21B4(P1, D);
      dep_004A21B4(P2, C);
      dep_004A21B4(P3, B);
    end;
  end
  else
  begin
    if dep_004A31FC(dep_004A2504(A, B)) < dep_004A31FC(dep_004A2504(C, D)) then
    begin
      dep_004A21B4(P0, D);
      dep_004A21B4(P1, C);
      dep_004A21B4(P2, B);
      dep_004A21B4(P3, A);
    end;
  end;
  dep_004A21B4(A, P0);
  dep_004A21B4(B, P1);
  dep_004A21B4(C, P2);
  dep_004A21B4(D, P3);
end;
end.
