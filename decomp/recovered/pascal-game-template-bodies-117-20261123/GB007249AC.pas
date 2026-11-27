unit GB007249AC;
interface
type
TV3 = record X, Y, Z: Single; end;
TP2 = record X, Z: Single; end;
TBytes = array[0..0] of Byte; PBytes = ^TBytes;
TRows = array[0..0] of PBytes; PRows = ^TRows;
TFE8 = class(TObject) Pad: array[0..$118-5] of Byte; F118: Single; end;
TMap = class(TObject) Pad: array[0..$D4-5] of Byte; FD4, FD8: Integer; Pad2: array[0..$E8-$DC-1] of Byte; FE8: TFE8; end;
TX = class(TObject)
  Pad: array[0..$B4-5] of Byte; FB4, FB8: PRows;
  function dep_0071D89C: TMap;
  procedure sub_007249AC(R: Integer; X0, Z0, X1, Z1: Single);
end;
function dep_00439FEC(X: Extended): Integer;
procedure dep_004A2144(var V: TV3; X, Y, Z: Single);
function dep_004A2504(const A, B: TV3): TV3;
function dep_004A3308(const A: TV3): TV3;
function dep_004A368C(const V: TV3; S: Single): TV3;
function dep_004A2338(const A, B: TV3): TV3;
function dep_0072497C(S: Single): Single;
function dep_004A6A5C(S: Single): Integer;
function dep_0050E43C(var X, Y: Single; AX, AZ, BX, BZ, CX, CZ, DX, DZ: Single): Boolean;
function dep_004A3988(const A, B: TV3): Single;
function dep_004A3910(const A, B: TV3): Single;
implementation
function TX.dep_0071D89C: TMap; begin Result := nil; end;
function dep_00439FEC(X: Extended): Integer; begin Result := 0; end;
procedure dep_004A2144(var V: TV3; X, Y, Z: Single); begin end;
function dep_004A2504(const A, B: TV3): TV3; begin end;
function dep_004A3308(const A: TV3): TV3; begin end;
function dep_004A368C(const V: TV3; S: Single): TV3; begin end;
function dep_004A2338(const A, B: TV3): TV3; begin end;
function dep_0072497C(S: Single): Single; begin Result := 0; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function dep_0050E43C(var X, Y: Single; AX, AZ, BX, BZ, CX, CZ, DX, DZ: Single): Boolean; begin Result := False; end;
function dep_004A3988(const A, B: TV3): Single; begin Result := 0; end;
function dep_004A3910(const A, B: TV3): Single; begin Result := 0; end;
procedure TX.sub_007249AC(R: Integer; X0, Z0, X1, Z1: Single);
var C1, C2, C3, O1, O2, O3, Q1, Q2, Q3: TP2; S: Single; CX, CZ, W, H, K: Integer; SX, SZ: Single;
  P, Best, Cur, Step, Dir, Start, Goal: TV3; B: Boolean; I, J: Integer;
begin
  W := dep_0071D89C.FD4;
  H := dep_0071D89C.FD8;
  K := dep_00439FEC(dep_0071D89C.FE8.F118);
  dep_004A2144(Start, X0, 0, Z0);
  dep_004A2144(Goal, X1, 0, Z1);

  Dir := dep_004A3308(dep_004A2504(Goal, Start));
  Cur := Start;
  Best := Start;
  Step := dep_004A368C(Dir, 0.05);
  SX := dep_0072497C(Dir.X);
  SZ := dep_0072497C(Dir.Z);
  O1.X := -SX * 0.5;
  O1.Z := 0.5 * SZ;
  O2.X := 0.5 * SX;
  O2.Z := 0.5 * SZ;
  O3.X := 0.5 * SX;
  O3.Z := -SZ * 0.5;
  Q1 := O1;
  Q2 := O2;
  Q3 := O3;
  while dep_004A3910(Best, Start) < dep_004A3910(Goal, Start) do begin
    P := Cur;
    S := Cur.X;
    if Abs(dep_004A6A5C(S) - S) < 1E-6 then
      if Dir.X < 0 then P.X := P.X - 0.05 else P.X := P.X + 0.05;
    S := Cur.Z;
    if Abs(dep_004A6A5C(S) - S) < 1E-6 then
      if Dir.Z < 0 then P.Z := P.Z - 0.05 else P.Z := P.Z + 0.05;
    C1.X := P.X + O1.X;
    C1.Z := P.Z + O1.Z;
    C2.X := P.X + O2.X;
    C2.Z := P.Z + O2.Z;
    C3.X := P.X + O3.X;
    C3.Z := P.Z + O3.Z;
    B := not dep_0050E43C(Best.X, Best.Z, C1.X, C1.Z, C2.X, C2.Z, Start.X, Start.Z, Goal.X, Goal.Z);
    if dep_0050E43C(P.X, P.Z, C2.X, C2.Z, C3.X, C3.Z, Start.X, Start.Z, Goal.X, Goal.Z) then
      if B or (dep_004A3988(P, Start) < dep_004A3988(Best, Start)) then Best := P;
    Cur := dep_004A2338(Best, Step);
    CX := dep_00439FEC(Cur.X) + W div 2;
    CZ := dep_00439FEC(Cur.Z) + H div 2;
    for I := CX - R to CX + R do
      for J := CZ - R to CZ + R do
        if Sqr(I - CX) + Sqr(J - CZ) <= Sqr(R) then begin
          FB8^[K + I]^[K + J] := 1;
          FB4^[K + I]^[K + J] := 1;
        end;
  end;
end;
end.
