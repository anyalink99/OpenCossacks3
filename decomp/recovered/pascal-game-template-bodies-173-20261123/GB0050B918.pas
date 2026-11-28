unit GB0050B918;
interface
type
  TVec = record
    X, Y, Z: Single;
  end;
  TX = class(TObject)
    FPerm: array[0..255] of Integer;
    FGrad: array[0..255] of TVec;
    procedure M(Seed: Integer);
  end;
var
  dep_008FCC0C: PInteger;
  dep_008FC790: PSingle;
procedure dep_004A6644(var A, B: Single; Angle, Radius: Single);
implementation
procedure dep_004A6644(var A, B: Single; Angle, Radius: Single); begin end;
procedure TX.M(Seed: Integer);
var
  OldSeed: Integer;
  Z, R: Single;
  I, J, T: Integer;
begin
  OldSeed := dep_008FCC0C^;
  dep_008FCC0C^ := Seed;
  for I := 0 to 255 do
  begin
    Z := 1 - Random * 2;
    R := Sqrt(1 - Z * Z);
    dep_004A6644(FGrad[I].X, FGrad[I].Y, Random * dep_008FC790^, R);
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
  dep_008FCC0C^ := OldSeed;
end;
end.