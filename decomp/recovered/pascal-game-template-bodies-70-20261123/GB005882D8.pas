unit GB005882D8;
interface
type
TRGBA = packed record R, G, B, A: Byte; end;
TVec4 = record X, Y, Z, W: Single; end;
TV005882D8 = class(TObject)
  function sub_005882D8(C1, C2: TRGBA; T: Single): TVec4;
end;
function dep_004A2B6C(A, B, T: Single): Single;
implementation
function dep_004A2B6C(A, B, T: Single): Single;
begin Result := 0; end;
function TV005882D8.sub_005882D8(C1, C2: TRGBA; T: Single): TVec4;
begin
  Result.X := dep_004A2B6C(C1.R / 255, C2.R / 255, T);
  Result.Y := dep_004A2B6C(C1.G / 255, C2.G / 255, T);
  Result.Z := dep_004A2B6C(C1.B / 255, C2.B / 255, T);
  Result.W := dep_004A2B6C(C1.A / 255, C2.A / 255, T);
end;
end.
