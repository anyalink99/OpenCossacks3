unit OSWPerlinNoise;
{$I oc3.inc}

{ 2D gradient (Perlin) noise of the native unit OSWPerlinNoise (code 0x50B8D4..0x50BB9C). The tables are built from
  the Delphi 7 generator seeded with the given seed; the global RandSeed is saved and restored around it. Ported
  from the disassembly of decomp/game-g/cossacks.exe. }

interface

uses OC3Random, OSWGeometry;

type
  TOSWPerlinGradient = packed record
    X, Y, Z: Single;
  end;

  { TOSWPerlin3DNoise (instance size $1004) }
  TOSWPerlin3DNoise = class(TObject)
  public
    FPerm: array[0..255] of Integer;                  { 004 }
    FGrad: array[0..255] of TOSWPerlinGradient;       { 404 }
    constructor Create(Seed: Integer);                { 0x50B8D4 }
    procedure Sub_0050B918(Seed: Integer);            { build the tables }
    function Sub_0050B9EC(A, B: Integer; X, Y: Single): Single;   { gradient dot product at lattice point }
    function Sub_0050BA58(X, Y: Single): Single;      { noise at (X, Y) }
  end;

function Sub_0050BA2C(var T: Single): Single;          { T*T*(3 - 2*T) }

implementation

{ 0x50B8D4 }
constructor TOSWPerlin3DNoise.Create(Seed: Integer);
begin
  inherited Create;
  Sub_0050B918(Seed);
end;

{ 0x50B918 }
procedure TOSWPerlin3DNoise.Sub_0050B918(Seed: Integer);
var
  Saved, I, J, T: Integer;
  Z, R: Single;
begin
  Saved := RandSeed;
  RandSeed := Seed;
  for I := 0 to 255 do
  begin
    Z := 1.0 - Random * 2.0;
    R := Sqrt(1.0 - Z * Z);
    Sub_004A6644(Random * c2PI, R, FGrad[I].X, FGrad[I].Y);
    FGrad[I].Z := Z;
  end;
  for I := 0 to 255 do
    FPerm[I] := I;
  for I := 0 to 255 do
  begin
    J := Random(256);
    T := FPerm[I];
    FPerm[I] := FPerm[J];
    FPerm[J] := T;
  end;
  RandSeed := Saved;
end;

{ 0x50B9EC: the inner lookup uses Perm[0], as in the original }
function TOSWPerlin3DNoise.Sub_0050B9EC(A, B: Integer; X, Y: Single): Single;
var
  K: Integer;
begin
  K := FPerm[(A + FPerm[(B + FPerm[0]) and $FF]) and $FF];
  Result := FGrad[K].X * X + FGrad[K].Y * Y;
end;

{ 0x50BA2C }
function Sub_0050BA2C(var T: Single): Single;
begin
  Result := T * T * (3.0 - 2.0 * T);
end;

{ 0x50BA58 }
function TOSWPerlin3DNoise.Sub_0050BA58(X, Y: Single): Single;
var
  I, J: Integer;
  FX, FX1, FY, FY1, WX, WY, A, B: Single;
begin
  I := Sub_004A6AA0(X);
  FX := X - I;
  FX1 := FX - 1.0;
  WX := Sub_0050BA2C(FX);
  J := Sub_004A6AA0(Y);
  FY := Y - J;
  FY1 := FY - 1.0;
  WY := Sub_0050BA2C(FY);
  A := Sub_004A2B6C(Sub_0050B9EC(I, J, FX, FY), Sub_0050B9EC(I + 1, J, FX1, FY), WX);
  B := Sub_004A2B6C(Sub_0050B9EC(I, J + 1, FX, FY1), Sub_0050B9EC(I + 1, J + 1, FX1, FY1), WX);
  Result := Sub_004A2B6C(A, B, WY);
end;

end.
