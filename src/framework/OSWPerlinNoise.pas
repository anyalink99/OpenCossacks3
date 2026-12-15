unit OSWPerlinNoise;

interface

uses OSWGeometry;

const
  PerlinTableSize = 256;

type
  TOSWPerlin3DNoise = class(TObject) // @size $1004
  private
    FPermutations: packed array[0..255] of Integer; // @offset $004
    FGradients: packed array[0..767] of Single; // @offset $404

    function Lattice(X, Y: Integer; FX, FY: Single): Single; overload; // @addr $50B9EC
  public
    constructor Create(Seed: Integer); // @addr $50B8D4
    procedure Initialize(Seed: Integer); // @addr $50B918
    function Noise(const X, Y: Single): Single; overload; // @addr $50BA58
    function Lattice(X, Y, Z: Integer; FX, FY, FZ: Single): Single; overload; // @unbound
    function Noise(const V: TAffineVector): Single; overload; // @unbound
    function Noise(const X, Y, Z: Single): Single; overload; // @unbound
    function Noise(const V: TVector): Single; overload; // @unbound
  end;

implementation

{ @routine $50B8D4 TOSWPerlin3DNoise_Create }
constructor TOSWPerlin3DNoise.Create(Seed: Integer);
begin
  inherited Create;
  Initialize(Seed);
end;
{ @end $50B8D4 }

{ @routine $50B918 TOSWPerlin3DNoise_Initialize }
procedure TOSWPerlin3DNoise.Initialize(Seed: Integer);
var
  SavedSeed, I, Item, J: Integer;
  Z, Radius: Single;
begin
  SavedSeed := RandSeed;
  RandSeed := Seed;
  for I := 0 to PerlinTableSize - 1 do
  begin
    Z := 1 - 2 * Random;
    Radius := Sqrt(1 - Z * Z);
    OSWGeometry.SinCos(c2PI * Random, Radius, FGradients[I * 3], FGradients[I * 3 + 1]);
    FGradients[I * 3 + 2] := Z;
  end;
  for I := 0 to PerlinTableSize - 1 do
    FPermutations[I] := I;
  for I := 0 to PerlinTableSize - 1 do
  begin
    J := Random(PerlinTableSize);
    Item := FPermutations[I];
    FPermutations[I] := FPermutations[J];
    FPermutations[J] := Item;
  end;
  RandSeed := SavedSeed;
end;
{ @end $50B918 }

function TOSWPerlin3DNoise.Lattice(X, Y, Z: Integer; FX, FY, FZ: Single): Single;
const
  Mask = PerlinTableSize - 1;
var
  I: Integer;
begin
  I := FPermutations[(X + FPermutations[(Y + FPermutations[Z and Mask]) and Mask]) and Mask] * 3;
  Result := FGradients[I] * FX + FGradients[I + 1] * FY + FGradients[I + 2] * FZ;
end;

{ @routine $50B9EC TOSWPerlin3DNoise_Lattice }
function TOSWPerlin3DNoise.Lattice(X, Y: Integer; FX, FY: Single): Single;
const
  Mask = PerlinTableSize - 1;
var
  GradientIndex: Integer;
begin
  GradientIndex := FPermutations[(X + FPermutations[(Y + FPermutations[0]) and Mask]) and Mask] * 3;
  Result := FGradients[GradientIndex] * FX + FGradients[GradientIndex + 1] * FY;
end;
{ @end $50B9EC }

function TOSWPerlin3DNoise.Noise(const V: TAffineVector): Single;

  function Smooth(var X: Single): Single;
  begin
    Result := X * X * (3 - 2 * X);
  end;

var
  IX, IY, IZ: Integer;
  FX0, FX1, FY0, FY1, FZ0, FZ1: Single;
  WX, WY, WZ: Single;
  VY0, VY1, VZ0, VZ1: Single;
begin
  IX := OSWGeometry.Floor(V[0]);
  FX0 := V[0] - IX;
  FX1 := FX0 - 1;
  WX := Smooth(FX0);

  IY := OSWGeometry.Floor(V[1]);
  FY0 := V[1] - IY;
  FY1 := FY0 - 1;
  WY := Smooth(FY0);

  IZ := OSWGeometry.Floor(V[2]);
  FZ0 := V[2] - IZ;
  FZ1 := FZ0 - 1;
  WZ := Smooth(FZ0);

  VY0 := OSWGeometry.Lerp(Lattice(IX, IY, IZ, FX0, FY0, FZ0),
    Lattice(IX + 1, IY, IZ, FX1, FY0, FZ0), WX);
  VY1 := OSWGeometry.Lerp(Lattice(IX, IY + 1, IZ, FX0, FY1, FZ0),
    Lattice(IX + 1, IY + 1, IZ, FX1, FY1, FZ0), WX);
  VZ0 := OSWGeometry.Lerp(VY0, VY1, WY);

  VY0 := OSWGeometry.Lerp(Lattice(IX, IY, IZ + 1, FX0, FY0, FZ1),
    Lattice(IX + 1, IY, IZ + 1, FX1, FY0, FZ1), WX);
  VY1 := OSWGeometry.Lerp(Lattice(IX, IY + 1, IZ + 1, FX0, FY1, FZ1),
    Lattice(IX + 1, IY + 1, IZ + 1, FX1, FY1, FZ1), WX);
  VZ1 := OSWGeometry.Lerp(VY0, VY1, WY);

  Result := OSWGeometry.Lerp(VZ0, VZ1, WZ);
end;

{ @routine $50BA58 TOSWPerlin3DNoise_Noise }
function TOSWPerlin3DNoise.Noise(const X, Y: Single): Single;

  // @nested $50BA2C Smooth
  function Smooth(var Value: Single): Single; // @addr $50BA2C
  begin
    Result := Value * Value * (3 - 2 * Value);
  end;

var
  IX, IY: Integer;
  FX0, FX1, FY0, FY1: Single;
  WX, WY, Lower, Upper: Single;
begin
  IX := OSWGeometry.Floor(X);
  FX0 := X - IX;
  FX1 := FX0 - 1;
  WX := Smooth(FX0);
  IY := OSWGeometry.Floor(Y);
  FY0 := Y - IY;
  FY1 := FY0 - 1;
  WY := Smooth(FY0);
  Lower := OSWGeometry.Lerp(Lattice(IX, IY, FX0, FY0), Lattice(IX + 1, IY, FX1, FY0), WX);
  Upper := OSWGeometry.Lerp(Lattice(IX, IY + 1, FX0, FY1), Lattice(IX + 1, IY + 1, FX1, FY1), WX);
  Result := OSWGeometry.Lerp(Lower, Upper, WY);
end;
{ @end $50BA58 }

function TOSWPerlin3DNoise.Noise(const X, Y, Z: Single): Single;
begin
  Result := Noise(AffineVectorMake(X, Y, Z));
end;

function TOSWPerlin3DNoise.Noise(const V: TVector): Single;
begin
  Result := Noise(PAffineVector(@V)^);
end;

// @unit-initialization $50BB94
// @unit-finalization $50BB64
initialization
finalization
end.
