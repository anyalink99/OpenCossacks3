unit GB0050BA58;
interface
type
TV0050BA58 = class(TObject)
  function dep_0050B9EC(I, J: Integer; FX, FY: Single): Single;
  function sub_0050BA58(X, Y: Single): Single;
end;
function dep_004A6AA0(S: Single): Integer;
function dep_0050BA2C(var S: Single): Single;
function dep_004A2B6C(A, B, T: Single): Single;
implementation
function TV0050BA58.dep_0050B9EC(I, J: Integer; FX, FY: Single): Single; begin Result := 0; end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;
function dep_0050BA2C(var S: Single): Single; begin Result := 0; end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
function TV0050BA58.sub_0050BA58(X, Y: Single): Single;
var FX, FX1, FY, FY1, WX, WY, A, B: Single; I, J: Integer;
begin
  I := dep_004A6AA0(X);
  FX := X - I;
  FX1 := FX - 1;
  WX := dep_0050BA2C(FX);
  J := dep_004A6AA0(Y);
  FY := Y - J;
  FY1 := FY - 1;
  WY := dep_0050BA2C(FY);
  A := dep_004A2B6C(dep_0050B9EC(I, J, FX, FY), dep_0050B9EC(I + 1, J, FX1, FY), WX);
  B := dep_004A2B6C(dep_0050B9EC(I, J + 1, FX, FY1), dep_0050B9EC(I + 1, J + 1, FX1, FY1), WX);
  Result := dep_004A2B6C(A, B, WY);
end;
end.
