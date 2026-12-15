unit OSWSpline;

// Cubic spline interpolation from the GLScene Project, Spline.pas.

interface

uses OSWGeometry;

type
  TCubicSpline = class(TObject) // @size $18
  protected
    FX: Pointer; // @offset $04
    FY: Pointer; // @offset $08
    FZ: Pointer; // @offset $0C
    FW: Pointer; // @offset $10
    FCount: Integer; // @offset $14
  public
    constructor Create(const X, Y, Z, W: PFloatVector; const Count: Integer); // @addr $4AF938
    destructor Destroy; override; // @addr $4AF9E4
    procedure SplineXYZ(const T: Single; var X, Y, Z: Single); // @addr $4AFA44
    function SplineAffineVector(const T: Single): TAffineVector; overload; // @addr $4AFA90 @ida "void __userpurge $name(void *Self@<eax>, float *Result@<edx>, float T@<^0>);"
    procedure SplineAffineVector(const T: Single; var V: TAffineVector); overload; // @unbound @identity SplineAffineVectorTo
    function SplineX(const T: Single): Single; // @unbound
    function SplineY(const T: Single): Single; // @unbound
    function SplineZ(const T: Single): Single; // @unbound
    function SplineW(const T: Single): Single; // @unbound
    procedure SplineXY(const T: Single; var X, Y: Single); // @unbound
    procedure SplineXYZW(const T: Single; var X, Y, Z, W: Single); // @unbound
    function SplineVector(const T: Single): TVector; overload; // @unbound
    procedure SplineVector(const T: Single; var V: TVector); overload; // @unbound
    function SplineSlopeX(const T: Single): Single; // @unbound
    function SplineSlopeY(const T: Single): Single; // @unbound
    function SplineSlopeZ(const T: Single): Single; // @unbound
    function SplineSlopeW(const T: Single): Single; // @unbound
    function SplineSlopeVector(const T: Single): TAffineVector; // @unbound
    function SplineIntersecYZ(X: Single; var Y, Z: Single): Boolean; // @unbound
    function SplineIntersecXZ(Y: Single; var X, Z: Single): Boolean; // @unbound
    function SplineIntersecXY(Z: Single; var X, Y: Single): Boolean; // @unbound
  end;

function VECCholeskyTriDiagResol(const B: PFloatVector; const NB: Integer): PFloatVector; // @addr $4AF500
function MATInterpolationHermite(const Ordinates: PFloatVector; const NB: Integer): Pointer; // @addr $4AF6CC
function MATValeurSpline(const Spline: Pointer; const X: Single; const NB: Integer): Single; // @addr $4AF8C0

function MATValeurSplineSlope(const Spline: Pointer; const X: Single; const NB: Integer): Single; // @unbound

implementation

uses OSWVectorTypes;

type
  TSingleMatrix = array of PFloatVector;


// @unit-initialization $4AFB04
// @unit-finalization $4AFAD4

{ @routine $4AF500 VECCholeskyTriDiagResol }
function VECCholeskyTriDiagResol(const B: PFloatVector; const NB: Integer): PFloatVector;
var
  Y, LDiag, LssDiag: PFloatVector;
  I, K, Debut, Fin: Integer;
begin
  Debut := 0;
  Fin := NB - 1;
  GetMem(LDiag, SizeOf(Single) * NB);
  GetMem(LssDiag, SizeOf(Single) * (NB - 1));
  try
    LDiag[Debut] := 1.4142135;
    LssDiag[Debut] := 1.0 / 1.4142135;
    for K := Debut + 1 to Fin - 1 do
    begin
      LDiag[K] := Sqrt(4 - LssDiag[K - 1] * LssDiag[K - 1]);
      LssDiag[K] := 1.0 / LDiag[K];
    end;
    LDiag[Fin] := Sqrt(2 - LssDiag[Fin - 1] * LssDiag[Fin - 1]);
    GetMem(Y, SizeOf(Single) * NB);
    try
      Y[Debut] := B[Debut] / LDiag[Debut];
      for I := Debut + 1 to Fin do
        Y[I] := (B[I] - Y[I - 1] * LssDiag[I - 1]) / LDiag[I];
      GetMem(Result, SizeOf(Single) * NB);
      Result[Fin] := Y[Fin] / LDiag[Fin];
      for I := Fin - 1 downto Debut do
        Result[I] := (Y[I] - Result[I + 1] * LssDiag[I]) / LDiag[I];
    finally
      FreeMem(Y);
    end;
  finally
    FreeMem(LDiag);
    FreeMem(LssDiag);
  end;
end;
{ @end $4AF500 }

{ @routine $4AF6CC MATInterpolationHermite }
function MATInterpolationHermite(const Ordinates: PFloatVector; const NB: Integer): Pointer;
var
  A, B, C, D: Single;
  Mat: Pointer;
  I, N: Integer;
  BB, Deriv: PFloatVector;
  Row: PFloatVector;
begin
  Result := nil;
  if Assigned(Ordinates) and (NB > 0) then
  begin
    N := NB - 1;
    GetMem(BB, SizeOf(Single) * NB);
    try
      PFloatVector(BB)[0] := 3 * (Ordinates[1] - Ordinates[0]);
      PFloatVector(BB)[N] := 3 * (Ordinates[N] - Ordinates[N - 1]);
      for I := 1 to N - 1 do
        BB[I] := 3 * (Ordinates[I + 1] - Ordinates[I - 1]);
      Deriv := VECCholeskyTriDiagResol(BB, NB);
      try
        GetMem(Mat, SizeOf(Pointer) * N);
        for I := 0 to N - 1 do
        begin
          GetMem(TSingleMatrix(Mat)[I], 4 * SizeOf(Single));
          A := Ordinates[I];
          B := Deriv[I];
          C := 3 * (Ordinates[I + 1] - Ordinates[I]) - 2 * Deriv[I] - Deriv[I + 1];
          D := -2 * (Ordinates[I + 1] - Ordinates[I]) + Deriv[I] + Deriv[I + 1];
          Row := TSingleMatrix(Mat)[I];
          Row[3] := A + I * (I * (C - I * D) - B);
          Row[2] := B + I * (3 * I * D - 2 * C);
          Row[1] := C - 3 * I * D;
          Row[0] := D;
        end;
      finally
        FreeMem(Deriv);
      end;
    finally
      FreeMem(BB);
    end;
    Result := Mat;
  end;
end;
{ @end $4AF6CC }

{ @routine $4AF8C0 MATValeurSpline }
function MATValeurSpline(const Spline: Pointer; const X: Single; const NB: Integer): Single;
var
  I: Integer;
  Row: PFloatVector;
begin
  if Assigned(Spline) then
  begin
    if X <= 0 then I := 0
    else if X > NB - 1 then I := NB - 1
    else I := OSWGeometry.Trunc(X);
    if I = NB - 1 then Dec(I);
    Row := TSingleMatrix(Spline)[I];
    Result := ((Row[0] * X + Row[1]) * X + Row[2]) * X + Row[3];
  end
  else Result := 0;
end;
{ @end $4AF8C0 }

function MATValeurSplineSlope(const Spline: Pointer; const X: Single; const NB: Integer): Single;
var
  I: Integer;
  Row: PFloatVector;
begin
  if Assigned(Spline) then
  begin
    if X <= 0 then I := 0
    else if X > NB - 1 then I := NB - 1
    else I := OSWGeometry.Trunc(X);
    if I = NB - 1 then Dec(I);
    Row := TSingleMatrix(Spline)[I];
    Result := (3 * Row[0] * X + 2 * Row[1]) * X + Row[2];
  end
  else Result := 0;
end;

{ @routine $4AF938 TCubicSpline_Create }
constructor TCubicSpline.Create(const X, Y, Z, W: PFloatVector; const Count: Integer);
begin
  FX := MATInterpolationHermite(X, Count);
  FY := MATInterpolationHermite(Y, Count);
  FZ := MATInterpolationHermite(Z, Count);
  FW := MATInterpolationHermite(W, Count);
  FCount := Count;
end;
{ @end $4AF938 }

{ @routine $4AF9E4 TCubicSpline_Destroy }
destructor TCubicSpline.Destroy;
  // @nested $4AF9AC FreeMatrix
  procedure FreeMatrix(Matrix: Pointer); // @addr $4AF9AC
  var
    I: Integer;
  begin
    if Assigned(Matrix) then
    begin
      for I := 0 to FCount - 2 do FreeMem(TSingleMatrix(Matrix)[I]);
      FreeMem(Matrix);
    end;
  end;
begin
  FreeMatrix(FX);
  FreeMatrix(FY);
  FreeMatrix(FZ);
  FreeMatrix(FW);
  inherited Destroy;
end;
{ @end $4AF9E4 }

function TCubicSpline.SplineX(const T: Single): Single;
begin
  Result := MATValeurSpline(FX, T, FCount);
end;

function TCubicSpline.SplineY(const T: Single): Single;
begin
  Result := MATValeurSpline(FY, T, FCount);
end;

function TCubicSpline.SplineZ(const T: Single): Single;
begin
  Result := MATValeurSpline(FZ, T, FCount);
end;

function TCubicSpline.SplineW(const T: Single): Single;
begin
  Result := MATValeurSpline(FW, T, FCount);
end;

procedure TCubicSpline.SplineXY(const T: Single; var X, Y: Single);
begin
  X := MATValeurSpline(FX, T, FCount);
  Y := MATValeurSpline(FY, T, FCount);
end;

{ @routine $4AFA44 TCubicSpline_SplineXYZ }
procedure TCubicSpline.SplineXYZ(const T: Single; var X, Y, Z: Single);
begin
  X := MATValeurSpline(FX, T, FCount);
  Y := MATValeurSpline(FY, T, FCount);
  Z := MATValeurSpline(FZ, T, FCount);
end;
{ @end $4AFA44 }

procedure TCubicSpline.SplineXYZW(const T: Single; var X, Y, Z, W: Single);
begin
  X := MATValeurSpline(FX, T, FCount);
  Y := MATValeurSpline(FY, T, FCount);
  Z := MATValeurSpline(FZ, T, FCount);
  W := MATValeurSpline(FW, T, FCount);
end;

{ @routine $4AFA90 TCubicSpline_SplineAffineVector }
function TCubicSpline.SplineAffineVector(const T: Single): TAffineVector;
begin
  Result[0] := MATValeurSpline(FX, T, FCount);
  Result[1] := MATValeurSpline(FY, T, FCount);
  Result[2] := MATValeurSpline(FZ, T, FCount);
end;
{ @end $4AFA90 }

procedure TCubicSpline.SplineAffineVector(const T: Single; var V: TAffineVector); // @identity SplineAffineVectorTo
begin
  V[0] := MATValeurSpline(FX, T, FCount);
  V[1] := MATValeurSpline(FY, T, FCount);
  V[2] := MATValeurSpline(FZ, T, FCount);
end;

function TCubicSpline.SplineVector(const T: Single): TVector;
begin
  Result[0] := MATValeurSpline(FX, T, FCount);
  Result[1] := MATValeurSpline(FY, T, FCount);
  Result[2] := MATValeurSpline(FZ, T, FCount);
  Result[3] := MATValeurSpline(FW, T, FCount);
end;

procedure TCubicSpline.SplineVector(const T: Single; var V: TVector);
begin
  V[0] := MATValeurSpline(FX, T, FCount);
  V[1] := MATValeurSpline(FY, T, FCount);
  V[2] := MATValeurSpline(FZ, T, FCount);
  V[3] := MATValeurSpline(FW, T, FCount);
end;

function TCubicSpline.SplineSlopeX(const T: Single): Single;
begin
  Result := MATValeurSplineSlope(FX, T, FCount);
end;

function TCubicSpline.SplineSlopeY(const T: Single): Single;
begin
  Result := MATValeurSplineSlope(FY, T, FCount);
end;

function TCubicSpline.SplineSlopeZ(const T: Single): Single;
begin
  Result := MATValeurSplineSlope(FZ, T, FCount);
end;

function TCubicSpline.SplineSlopeW(const T: Single): Single;
begin
  Result := MATValeurSplineSlope(FW, T, FCount);
end;

function TCubicSpline.SplineSlopeVector(const T: Single): TAffineVector;
begin
  Result[0] := MATValeurSplineSlope(FX, T, FCount);
  Result[1] := MATValeurSplineSlope(FY, T, FCount);
  Result[2] := MATValeurSplineSlope(FZ, T, FCount);
end;

function TCubicSpline.SplineIntersecYZ(X: Single; var Y, Z: Single): Boolean;
var
  Upper, Lower, Middle: Double;
  UpperValue, LowerValue, MiddleValue: Single;
begin
  Result := False;

  Upper := FCount;
  Lower := 0;

  UpperValue := SplineX(Upper);
  LowerValue := SplineX(Lower);
  if UpperValue > LowerValue then begin
    if (UpperValue < X) or (LowerValue > X) then Exit;
    while Abs(UpperValue - LowerValue) > 1e-4 do begin
      Middle := (Upper + Lower) * 0.5;
      MiddleValue := SplineX(Middle);
      if X < MiddleValue then begin
        UpperValue := MiddleValue;
        Upper := Middle;
      end else begin
        LowerValue := MiddleValue;
        Lower := Middle;
      end;
    end;
    Y := SplineY((Upper + Lower) * 0.5);
    Z := SplineZ((Upper + Lower) * 0.5);
  end else begin
    if (LowerValue < X) or (UpperValue > X) then Exit;
    while Abs(UpperValue - LowerValue) > 1e-4 do begin
      Middle := (Upper + Lower) * 0.5;
      MiddleValue := SplineX(Middle);
      if X < MiddleValue then begin
        LowerValue := MiddleValue;
        Lower := Middle;
      end else begin
        UpperValue := MiddleValue;
        Upper := Middle;
      end;
    end;
    Y := SplineY((Upper + Lower) * 0.5);
    Z := SplineZ((Upper + Lower) * 0.5);
  end;
  Result := True;
end;

function TCubicSpline.SplineIntersecXZ(Y: Single; var X, Z: Single): Boolean;
var
  Upper, Lower, Middle: Double;
  UpperValue, LowerValue, MiddleValue: Single;
begin
  Result := False;

  Upper := FCount;
  Lower := 0;

  UpperValue := SplineY(Upper);
  LowerValue := SplineY(Lower);
  if UpperValue > LowerValue then begin
    if (UpperValue < Y) or (LowerValue > Y) then Exit;
    while Abs(UpperValue - LowerValue) > 1e-4 do begin
      Middle := (Upper + Lower) * 0.5;
      MiddleValue := SplineY(Middle);
      if Y < MiddleValue then begin
        UpperValue := MiddleValue;
        Upper := Middle;
      end else begin
        LowerValue := MiddleValue;
        Lower := Middle;
      end;
    end;
    X := SplineX((Upper + Lower) * 0.5);
    Z := SplineZ((Upper + Lower) * 0.5);
  end else begin
    if (LowerValue < Y) or (UpperValue > Y) then Exit;
    while Abs(UpperValue - LowerValue) > 1e-4 do begin
      Middle := (Upper + Lower) * 0.5;
      MiddleValue := SplineY(Middle);
      if Y < MiddleValue then begin
        LowerValue := MiddleValue;
        Lower := Middle;
      end else begin
        UpperValue := MiddleValue;
        Upper := Middle;
      end;
    end;
    X := SplineX((Upper + Lower) * 0.5);
    Z := SplineZ((Upper + Lower) * 0.5);
  end;
  Result := True;
end;

function TCubicSpline.SplineIntersecXY(Z: Single; var X, Y: Single): Boolean;
var
  Upper, Lower, Middle: Double;
  UpperValue, LowerValue, MiddleValue: Single;
begin
  Result := False;

  Upper := FCount;
  Lower := 0;

  UpperValue := SplineZ(Upper);
  LowerValue := SplineZ(Lower);
  if UpperValue > LowerValue then begin
    if (UpperValue < Z) or (LowerValue > Z) then Exit;
    while Abs(UpperValue - LowerValue) > 1e-4 do begin
      Middle := (Upper + Lower) * 0.5;
      MiddleValue := SplineZ(Middle);
      if Z < MiddleValue then begin
        UpperValue := MiddleValue;
        Upper := Middle;
      end else begin
        LowerValue := MiddleValue;
        Lower := Middle;
      end;
    end;
    X := SplineX((Upper + Lower) * 0.5);
    Y := SplineY((Upper + Lower) * 0.5);
  end else begin
    if (LowerValue < Z) or (UpperValue > Z) then Exit;
    while Abs(UpperValue - LowerValue) > 1e-4 do begin
      Middle := (Upper + Lower) * 0.5;
      MiddleValue := SplineZ(Middle);
      if Z < MiddleValue then begin
        LowerValue := MiddleValue;
        Lower := Middle;
      end else begin
        UpperValue := MiddleValue;
        Upper := Middle;
      end;
    end;
    X := SplineX((Upper + Lower) * 0.5);
    Y := SplineY((Upper + Lower) * 0.5);
  end;
  Result := True;
end;

initialization
finalization
end.
