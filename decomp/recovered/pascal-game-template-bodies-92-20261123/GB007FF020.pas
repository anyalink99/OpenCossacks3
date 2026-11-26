unit GB007FF020;
interface
type
TVec3 = record
  X, Y, Z: Single;
end;
PVec3 = ^TVec3;
TV16 = record
  X, Y, Z, Pad: Single;
end;
TVec4 = record
  X, Y, Z, W: Single;
end;
PVec4 = ^TVec4;
TOV = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TVec3;
end;
TP = class(TObject)
  Pad0: array[0..$B8-5] of Byte;
  FB8: Single;
  FBC: Single;
  FC0: Single;
  FC4: TOV;
  FC8: TOV;
  FCC: Integer;
  FD0: Integer;
  FD4: Single;
  procedure Outer;
end;
var dep_008FCC94: PVec4; dep_008FA624: array[0..10] of Single;
function dep_004A3930(const A, B: TVec3): Single;
function dep_004A6A5C(X: Single): Integer;
function dep_004A2DF4(const A, B: TVec3; T: Single): TV16;
function dep_004A34A0(const A: TV16): TV16;
function dep_004A29E8(const A, B: TV16): Single;
function dep_004A3224(const A: TV16): Single;
implementation
function dep_004A3930(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
function dep_004A2DF4(const A, B: TVec3; T: Single): TV16; begin end;
function dep_004A34A0(const A: TV16): TV16; begin end;
function dep_004A29E8(const A, B: TV16): Single; begin Result := 0; end;
function dep_004A3224(const A: TV16): Single; begin Result := 0; end;
procedure TP.Outer;
var Scale: Single; PV: TV16;
  function sub_007FF020(const A, B: TVec3): TVec4;
  var AA: Pointer absolute A; BA: Pointer absolute B;
    H, D, K, F, Wt, S: Single; N, I: Integer; V, T, U: TV16;
  begin
    Result := dep_008FCC94^;
    D := dep_004A3930(A, B);
    N := dep_004A6A5C(3 * D * Scale) + 2;
    if N > 10 then N := 10;
    S := dep_008FA624[N];
    K := D * S * FC0;
    F := 1 - K * 0.5;
    K := (1 / 1.1) * K;
    for I := N - 1 downto 0 do
    begin
      V := dep_004A2DF4(A, B, I * S);
      T := dep_004A34A0(V);
      Wt := dep_004A29E8(T, PV) + 0.1;
      if PInteger(@Wt)^ > 0 then
      begin
        Wt := Wt * K;
        H := (dep_004A3224(V) - FB8) * Scale;
        U := dep_004A2DF4(FC4.F18, FC8.F18, H);
        Result.X := Result.X * F + U.X * Wt;
        Result.Y := Result.Y * F + U.Y * Wt;
        Result.Z := Result.Z * F + U.Z * Wt;
      end
      else
      begin
        Result.X := Result.X * F;
        Result.Y := Result.Y * F;
        Result.Z := Result.Z * F;
      end;
    end;
    Result.W := N * K * FC0 * 0.1 * FD4;
  end;
begin
  Scale := 0; PV.X := 0;
  sub_007FF020(TVec3(nil^), TVec3(nil^));
end;
end.
