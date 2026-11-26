unit TerrainScatter;
interface
type
TVec3 = record
  X, Y, Z: Single;
end;
TVec4 = record
  X, Y, Z, W: Single;
end;
TMat = record
  A: array[0..15] of Single;
end;
TIntArr = array[0..1023] of Integer;
PIntArr = ^TIntArr;
TList8 = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$24-$C-1] of Byte;
  F24: PIntArr;
end;
TQ = class(TObject)
  F4: TList8;
  F8: TList8;
  FC: TList8;
  Pad0: array[0..$20-$10-1] of Byte;
  F20: Single;
  Saved24: Single;
  Spread: Single;
  Pad1: array[0..$34-$2C-1] of Byte;
  F34: Single;
end;
THold = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  V: TVec4;
end;
T30 = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: THold;
  Pad1: array[0..$EC-$50-1] of Byte;
  FEC: Integer;
  Pad2: array[0..$F4-$F0-1] of Byte;
  FF4: Single;
  FF8: Boolean;
  function dep_005752B4(D: Single): Integer;
  procedure dep_0057588C(const A, B, C: TVec4; D: Single);
  procedure dep_005756B4(const A, B, C: TVec4);
  procedure dep_00575478(const A, B, C: TVec4; D: Single);
  procedure dep_00575308(const A, B, C: TVec4);
end;
TO24 = class(TObject)
  F4: Integer;
  R8: TVec4;
end;
T18 = class(TObject)
  function dep_00575C38(I: Integer): T30;
end;
T34 = class(TObject)
  procedure dep_004F0BE4(I: Integer);
end;
T4 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: T34;
end;
T17C = class(TObject)
  F4: T4;
  Pad0: array[0..$18-9] of Byte;
  F18: T18;
end;
TP = class(TObject)
  Pad0: array[0..$17C-5] of Byte;
  F17C: T17C;
  F180: Byte;
  F181: Boolean;
  procedure Outer;
end;
implementation
procedure dep_004A225C(var R: TVec4; A, B, C, D: Single); begin end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;
function dep_004CA134(P: TP): TMat; begin end;
function dep_004A4814(const V: TVec4; const M: TMat): TVec4; begin end;
function dep_004A396C(const A, B: TVec4): Single; begin Result := 0; end;
function dep_004AA7E0(L: TList8; I: Integer): Single; begin Result := 0; end;
function dep_004A2188(X, Y, Z: Single): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
function dep_004A3308(const A: TVec3): TVec3; begin end;
procedure dep_004A227C(var R: TVec4; const V: TVec3; W: Single); begin end;
function dep_004A2A94(const A, B: TVec4): TVec4; begin end;
procedure dep_004A3A48(var R: TVec4; const N: TVec3; S: Single); begin end;
procedure dep_004A3418(var R: TVec4); begin end;
function T30.dep_005752B4(D: Single): Integer; begin Result := 0; end;
procedure T30.dep_0057588C(const A, B, C: TVec4; D: Single); begin end;
procedure T30.dep_005756B4(const A, B, C: TVec4); begin end;
procedure T30.dep_00575478(const A, B, C: TVec4; D: Single); begin end;
procedure T30.dep_00575308(const A, B, C: TVec4); begin end;
function T18.dep_00575C38(I: Integer): T30; begin Result := nil; end;
procedure T34.dep_004F0BE4(I: Integer); begin end;
function dep_004A64E4(S: Single): Single; begin Result := S; end;
procedure TP.Outer;
var BX, BZ: Integer; V: TVec4; N: Integer; Q: TQ; O24: TO24; S2C, S30: Single;
  function dep_00815AC4(X, Y: Integer): Single;
  begin
    if F181 then Result := BX + BZ + V.X + N + Q.F20 + O24.F4 + S2C + S30 + Y else Result := 0;
  end;
  procedure PlaceSample(X, Z: PSingle);
  var D, A, F, B, T14, H0, H1, H2, H3: Single; L30: T30; K34: Integer; Row: record Index: Integer; end; IX, IZ: Integer; FX, FZ: Single;
    R54, R64: TVec4; N70, CA, CB, CC: TVec3; K, IA: Integer;
  begin
    X := X; Z := Z; X := X; Z := Z; Z := Z;
    A := (X^ + 100) * (-Z^ + 100);
    if X^ + Z^ <> -10 then
      A := A / (X^ + Z^ + 10) / 0.12
    else
      A := A / 10 / 0.12;
    B := (N + 1) * A;
    F := A - dep_004A6AA0(A / 1);
    X^ := F * Q.Spread * Sin(B) + X^;
    Z^ := Z^ - F * Q.Spread * Cos(B);
    dep_004A225C(V, X^, -Z^, 0, 1);
    IA := dep_004A6AA0(X^) + BX;
    Row.Index := dep_004A6AA0(-Z^) + BZ;
    FX := (BX + X^) - IA;
    FZ := (-Z^ + BZ) - Row.Index;
    H0 := dep_00815AC4(IA, Row.Index);
    H1 := dep_00815AC4(IA + 1, Row.Index);
    H2 := dep_00815AC4(IA + 1, Row.Index + 1);
    H3 := dep_00815AC4(IA, Row.Index + 1);
    if Abs(H0 - H1) > 1 then Exit;
    if Abs(H0 - H2) > 1 then Exit;
    if Abs(H0 - H3) > 1 then Exit;
    V.Z := (1 - FX) * H0 * (1 - FZ) + H1 * FX * (1 - FZ) + H2 * FX * FZ + (1 - FX) * H3 * FZ;
    D := dep_004A396C(O24.R8, dep_004A4814(V, dep_004CA134(Self)));
    K := Abs(dep_004A6AA0(A) mod Q.F4.F8);
    K34 := dep_004A6AA0(Sqr(X^ + 100) + Sqr(-Z^ + 100)) mod Q.FC.F8;
    L30 := F17C.F18.dep_00575C38(Q.F4.F24^[K]);
    if D > L30.FF4 then Exit;
    IA := dep_004A6AA0(X^);
    Row.Index := dep_004A6AA0(Z^);
    IX := BX + IA;
    IZ := dep_004A6AA0(-Z^) + BZ;
    CA := dep_004A2188(IA + 1, dep_00815AC4(IX + 1, IZ), Row.Index + 1);
    CB := dep_004A2188(IA, dep_00815AC4(IX, IZ + 1), Row.Index);
    if X^ - IA > Z^ - Row.Index then
    begin
      CC := dep_004A2188(IA + 1, dep_00815AC4(IX + 1, IZ + 1), Row.Index);
      N70 := dep_004A3308(dep_004A2A60(dep_004A2504(CA, CC), dep_004A2504(CB, CC)));
    end
    else
    begin
      CC := dep_004A2188(IA, dep_00815AC4(IX, IZ), Row.Index + 1);
      N70 := dep_004A3308(dep_004A2A60(dep_004A2504(CC, CA), dep_004A2504(CB, CA)));
    end;
    N70.X := -N70.X;
    T14 := N70.Z;
    N70.Z := -N70.Y;
    N70.Y := T14;
    F17C.F4.F34.dep_004F0BE4(Q.FC.F24^[K34]);
    B := dep_004A64E4(B);
    R64 := L30.F4C.V;
    dep_004A227C(R54, N70, 0);
    R64 := dep_004A2A94(R54, dep_004A2A94(R64, R54));
    dep_004A3A48(R64, N70, B);
    dep_004A3418(R64);
    dep_004A3A48(R54, N70, B);
    dep_004A3418(R54);
    L30.FEC := L30.dep_005752B4(D);
    if F181 then
    begin
      if L30.FF8 then
        L30.dep_0057588C(V, R54, R64, D)
      else
        L30.dep_005756B4(V, R54, R64);
    end
    else if L30.FF8 then
      L30.dep_00575478(V, R54, R64, D)
    else
      L30.dep_00575308(V, R54, R64);
  end;
var X, Z: Single;
begin
  BX := 0; BZ := 0; V.X := 0; N := 0; Q := nil; O24 := nil; S2C := 0; S30 := 0;
  PlaceSample(@X, @Z);
end;
end.
