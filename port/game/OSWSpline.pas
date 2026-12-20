unit OSWSpline;
{$I oc3.inc}

{ Cubic spline interpolation (native unit OSWSpline, IDR _Unit96; the OSW fork of GLScene Spline):
  TCubicSpline (VMT fields 04 MatX, 08 MatY, 0C MatZ, 10 MatW, 14 Nb). Ported from this repository's decomp/
  recovery and the disassembly of decomp/game-g/cossacks.exe. }

interface

uses
  OSWVectorTypes;

type
  TSplineFloatArray = array[0..MaxInt shr 3] of Single;
  PSplineFloatArray = ^TSplineFloatArray;

  TCubicSpline = class(TObject)
  public
    FMatX, FMatY, FMatZ, FMatW: Pointer;       { 04..10 }
    FNb: Integer;                              { 14 }
    constructor Create(const X, Y, Z, W: PSplineFloatArray; const Nb: Integer);   { 0x4AF938 }
    destructor Destroy; override;                                                 { 0x4AF9E4 }
    procedure Sub_004AFA44(const T: Single; var X, Y, Z: Single);                 { SplineXYZ }
    procedure Sub_004AFA90(const T: Single; var Vector: TAffineVector);           { SplineAffineVector }
    procedure SplineXYZ(const T: Single; var X, Y, Z: Single); inline;
    procedure SplineAffineVector(const T: Single; var Vector: TAffineVector); inline;
  end;

function Sub_004AF500(const B: PSplineFloatArray; const Nb: Integer): PSplineFloatArray;   { VECCholeskyTriDiagResol }
function Sub_004AF6CC(const Ordonnees: PSplineFloatArray; const Nb: Integer): Pointer;     { MATInterpolationHermite }
function Sub_004AF8C0(const Spline: Pointer; const Nb: Integer; const X: Single): Single;   { MATValeurSpline }

implementation

uses
  OSWGeometry;

type
  TSplineRows = array[0..MaxInt div SizeOf(Pointer) - 1] of PSplineFloatArray;
  PSplineRows = ^TSplineRows;

{ 0x4AF500 }
function Sub_004AF500(const B: PSplineFloatArray; const Nb: Integer): PSplineFloatArray;
var
  Y, LDiag, LssDiag: PSplineFloatArray;
  I, K, Debut, Fin: Integer;
begin
  Debut := 0;
  Fin := Nb - 1;
  GetMem(LDiag, Nb * SizeOf(Single));
  GetMem(LssDiag, (Nb - 1) * SizeOf(Single));
  try
    LDiag^[Debut] := 1.4142135;
    LssDiag^[Debut] := 0.7071068;
    for K := Debut + 1 to Fin - 1 do
    begin
      LDiag^[K] := Sqrt(4 - LssDiag^[K - 1] * LssDiag^[K - 1]);
      LssDiag^[K] := 1 / LDiag^[K];
    end;
    LDiag^[Fin] := Sqrt(2 - LssDiag^[Fin - 1] * LssDiag^[Fin - 1]);
    GetMem(Y, Nb * SizeOf(Single));
    try
      Y^[Debut] := B^[Debut] / LDiag^[Debut];
      for I := Debut + 1 to Fin do
        Y^[I] := (B^[I] - Y^[I - 1] * LssDiag^[I - 1]) / LDiag^[I];
      GetMem(Result, Nb * SizeOf(Single));
      Result^[Fin] := Y^[Fin] / LDiag^[Fin];
      for I := Fin - 1 downto Debut do
        Result^[I] := (Y^[I] - Result^[I + 1] * LssDiag^[I]) / LDiag^[I];
    finally
      FreeMem(Y);
    end;
  finally
    FreeMem(LDiag);
    FreeMem(LssDiag);
  end;
end;

{ 0x4AF6CC }
function Sub_004AF6CC(const Ordonnees: PSplineFloatArray; const Nb: Integer): Pointer;
var
  A, B, C, D: Single;
  M: PSplineRows;
  I, N: Integer;
  BB, Deriv, Fa: PSplineFloatArray;
begin
  Result := nil;
  if Assigned(Ordonnees) and (Nb > 0) then
  begin
    N := Nb - 1;
    GetMem(BB, Nb * SizeOf(Single));
    try
      BB^[0] := 3 * (Ordonnees^[1] - Ordonnees^[0]);
      BB^[N] := 3 * (Ordonnees^[N] - Ordonnees^[N - 1]);
      for I := 1 to N - 1 do
        BB^[I] := 3 * (Ordonnees^[I + 1] - Ordonnees^[I - 1]);
      Deriv := Sub_004AF500(BB, Nb);
      try
        GetMem(M, N * SizeOf(PSplineFloatArray));
        for I := 0 to N - 1 do
        begin
          GetMem(M^[I], 4 * SizeOf(Single));
          A := Ordonnees^[I];
          B := Deriv^[I];
          C := 3 * (Ordonnees^[I + 1] - Ordonnees^[I]) - 2 * Deriv^[I] - Deriv^[I + 1];
          D := -2 * (Ordonnees^[I + 1] - Ordonnees^[I]) + Deriv^[I] + Deriv^[I + 1];
          Fa := M^[I];
          Fa^[3] := A + I * (I * (C - I * D) - B);
          Fa^[2] := B + I * (3 * I * D - 2 * C);
          Fa^[1] := C - 3 * I * D;
          Fa^[0] := D;
        end;
      finally
        FreeMem(Deriv);
      end;
    finally
      FreeMem(BB);
    end;
    Result := M;
  end;
end;

{ 0x4AF8C0 (the index is clamped one below Nb-1, as in the game) }
function Sub_004AF8C0(const Spline: Pointer; const Nb: Integer; const X: Single): Single;
var
  I: Integer;
  Sa: PSplineFloatArray;
begin
  if Assigned(Spline) then
  begin
    if X <= 0 then
      I := 0
    else if X > Nb - 1 then
      I := Nb - 1
    else
      I := OSWGeometry.Sub_004A698C(X);
    if I = Nb - 1 then
      Dec(I);
    Sa := PSplineRows(Spline)^[I];
    Result := ((Sa^[0] * X + Sa^[1]) * X + Sa^[2]) * X + Sa^[3];
  end
  else
    Result := 0;
end;

{ 0x4AF9AC: nested FreeMatrix of the destructor }
procedure FreeMatrix(Spline: TCubicSpline; Matrix: Pointer);
var
  I: Integer;
begin
  if Assigned(Matrix) then
  begin
    for I := 0 to Spline.FNb - 2 do
      FreeMem(PSplineRows(Matrix)^[I]);
    FreeMem(Matrix);
  end;
end;

{ 0x4AF938 }
constructor TCubicSpline.Create(const X, Y, Z, W: PSplineFloatArray; const Nb: Integer);
begin
  inherited Create;
  FMatX := Sub_004AF6CC(X, Nb);
  FMatY := Sub_004AF6CC(Y, Nb);
  FMatZ := Sub_004AF6CC(Z, Nb);
  FMatW := Sub_004AF6CC(W, Nb);
  FNb := Nb;
end;

{ 0x4AF9E4 }
destructor TCubicSpline.Destroy;
begin
  FreeMatrix(Self, FMatX);
  FreeMatrix(Self, FMatY);
  FreeMatrix(Self, FMatZ);
  FreeMatrix(Self, FMatW);
  inherited Destroy;
end;

{ 0x4AFA44 }
procedure TCubicSpline.Sub_004AFA44(const T: Single; var X, Y, Z: Single);
begin
  X := Sub_004AF8C0(FMatX, FNb, T);
  Y := Sub_004AF8C0(FMatY, FNb, T);
  Z := Sub_004AF8C0(FMatZ, FNb, T);
end;

{ 0x4AFA90 }
procedure TCubicSpline.Sub_004AFA90(const T: Single; var Vector: TAffineVector);
begin
  Vector[0] := Sub_004AF8C0(FMatX, FNb, T);
  Vector[1] := Sub_004AF8C0(FMatY, FNb, T);
  Vector[2] := Sub_004AF8C0(FMatZ, FNb, T);
end;

procedure TCubicSpline.SplineXYZ(const T: Single; var X, Y, Z: Single);
begin
  Sub_004AFA44(T, X, Y, Z);
end;

procedure TCubicSpline.SplineAffineVector(const T: Single; var Vector: TAffineVector);
begin
  Sub_004AFA90(T, Vector);
end;

{ 0x4AFB04 / 0x4AFAD4: only the unit init counter }

end.
