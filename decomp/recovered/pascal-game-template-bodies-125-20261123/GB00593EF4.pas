unit GB00593EF4;
interface
type
TX = class(TObject)
  Pad0: array[0..$3C-$4-1] of Byte;
  F3C: Single;
  function sub_00593EF4(X, Y: Single): Single;
end;
function dep_004A6AA0(S: Single): Integer;
function dep_00593E1C(T: Single): Single;
function dep_00593ED8(T, A, B: Single): Single;
implementation
function dep_004A6AA0(S: Single): Integer; begin end;
function dep_00593E1C(T: Single): Single; begin end;
function dep_00593ED8(T, A, B: Single): Single; begin end;
function TX.sub_00593EF4(X, Y: Single): Single;
var FX, FX1, FY, FY1, FZ, FZ1, U, V, W, N0, N1, L1, L2, M1, M2: Single; IX, IY, IZ: Integer;
  function dep_00593E80(A, B, C: Integer; PX, PY, PZ: Single): Single;
  begin
    Result := PX * A + PY * B + PZ * C + F3C;
  end;
begin
  IX := dep_004A6AA0(X);
  FX := X - IX;
  FX1 := FX - 1;
  U := dep_00593E1C(FX);
  IY := dep_004A6AA0(Y);
  FY := Y - IY;
  FY1 := FY - 1;
  V := dep_00593E1C(FY);
  IZ := dep_004A6AA0(F3C);
  FZ := F3C - IZ;
  FZ1 := FZ - 1;
  W := dep_00593E1C(FZ);
  N0 := dep_00593E80(IX, IY, IZ, FX, FY, FZ);
  N1 := dep_00593E80(IX + 1, IY, IZ, FX1, FY, FZ);
  L1 := dep_00593ED8(U, N0, N1);
  N0 := dep_00593E80(IX, IY + 1, IZ, FX, FY1, FZ);
  N1 := dep_00593E80(IX + 1, IY + 1, IZ, FX1, FY1, FZ);
  L2 := dep_00593ED8(U, N0, N1);
  M1 := dep_00593ED8(V, L1, L2);
  N0 := dep_00593E80(IX, IY, IZ + 1, FX, FY, FZ1);
  N1 := dep_00593E80(IX + 1, IY, IZ + 1, FX1, FY, FZ1);
  L1 := dep_00593ED8(U, N0, N1);
  N0 := dep_00593E80(IX, IY + 1, IZ + 1, FX, FY1, FZ1);
  N1 := dep_00593E80(IX + 1, IY + 1, IZ + 1, FX1, FY1, FZ1);
  L2 := dep_00593ED8(U, N0, N1);
  M2 := dep_00593ED8(V, L1, L2);
  Result := dep_00593ED8(W, M1, M2);
end;
end.
