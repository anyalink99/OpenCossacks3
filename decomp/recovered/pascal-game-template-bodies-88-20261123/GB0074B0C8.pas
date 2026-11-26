unit GB0074B0C8;
//sym TX.sub_0074B0C8
interface
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  F4: Single;
  Pad: array[0..$14-9] of Byte;
  F14: TVec3;
  F20: TVec3;
  function dep_0074B05C: Integer;
  function sub_0074B0C8(P: TVec3): Integer;
end;
function dep_00510528(const A, B: TVec3): TVec3;
function dep_0050E688(const P, A, B: TVec3): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A29D0(const A, B: TVec3): Single;
function dep_004A3910(const A, B: TVec3): Single;
function dep_004A698C(X: Single): Integer;
function dep_004A6E54(V, Lo, Hi: Integer): Integer;
implementation
function TX.dep_0074B05C: Integer; begin Result := 0; end;
function dep_00510528(const A, B: TVec3): TVec3; begin end;
function dep_0050E688(const P, A, B: TVec3): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A29D0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A698C(X: Single): Integer; begin Result := 0; end;
function dep_004A6E54(V, Lo, Hi: Integer): Integer; begin Result := 0; end;
function TX.sub_0074B0C8(P: TVec3): Integer;
var C, D: TVec3;
begin
  C := dep_00510528(F14, F20);
  D := dep_0050E688(P, F14, C);
  if dep_004A29D0(dep_004A2504(D, F14), dep_004A2504(D, F20)) > 0 then begin
    if dep_004A29D0(dep_004A2504(D, F14), C) < 0 then
      Result := 0
    else
      Result := dep_0074B05C - 1;
  end else
    Result := dep_004A6E54(dep_004A698C(dep_004A3910(D, F14) / F4), 0, dep_0074B05C - 1);
end;
end.
