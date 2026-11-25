unit GB007D1618;
interface
type
TVec3 = record X, Y, Z: Single; end;
TPair = record A, B: Single; end;
PVec3 = ^TVec3;
T44 = class(TObject)
  function dep_00890C98: TVec3;
  procedure dep_00890C7C(const V: TVec3);
end;
TA4 = class(TObject)
  Pad0: array[0..$F8-$4-1] of Byte;
  FF8: Single;
end;
T100 = class(TObject)
  Pad0: array[0..$100-$4-1] of Byte;
  F100: Integer;
end;
T8 = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: T44;
  Pad1: array[0..$A4-$48-1] of Byte;
  FA4: TA4;
  function dep_007C770C: Integer;
  function dep_007C76EC: Integer;
  function dep_007C76A8: T100;
end;
TEC = class(TObject)
  Pad0: array[0..$14-$4-1] of Byte;
  F14: Single;
end;
TR = class(TObject)
  function dep_00872DBC: Single;
end;
{$A1}
TX = class(TObject)
  F4: Integer;
  F8: T8;
  Pad0: array[0..$20-$C-1] of Byte;
  F20: TVec3;
  F2C: Integer;
  Pad1: array[0..$EC-$30-1] of Byte;
  FEC: TEC;
  FF0: Single;
  FF4: Single;
  Pad2: array[0..$FE-$F8-1] of Byte;
  FFE: Boolean;
  Pad3: array[0..$108-$FF-1] of Byte;
  F108: Boolean;
  procedure sub_007D1618(var D: Double);
end;
{$A8}
function dep_00872CE4: TR;
var
  dep_008FC308: PVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A3214(const V: TVec3): Single;
function dep_004A3308(const V: TVec3): TVec3;
function dep_0050FD4C(const V: TVec3; const W): Boolean;
function dep_004A27A4(const A, B: TVec3; S: Single): TVec3;
function dep_004A698C(S: Single): Integer;
implementation
function T44.dep_00890C98: TVec3; begin end;
procedure T44.dep_00890C7C(const V: TVec3); begin end;
function T8.dep_007C770C: Integer; begin end;
function T8.dep_007C76EC: Integer; begin end;
function T8.dep_007C76A8: T100; begin end;
function TR.dep_00872DBC: Single; begin end;
function dep_00872CE4: TR; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A3214(const V: TVec3): Single; begin end;
function dep_004A3308(const V: TVec3): TVec3; begin end;
function dep_0050FD4C(const V: TVec3; const W): Boolean; begin end;
function dep_004A27A4(const A, B: TVec3; S: Single): TVec3; begin end;
function dep_004A698C(S: Single): Integer; begin end;
procedure TX.sub_007D1618(var D: Double);
var
  A: Single;
  Rate, Step: Double;
  S18: Single;
  R1, R3: TPair;
  T2, Dist, Total: Single;
  V: TVec3;
begin
  Rate := dep_00872CE4.dep_00872DBC * 1000 / F2C * D;
  R1.A := 0;
  R3.A := 0;
  Dist := FF4;
  T2 := Dist / FEC.F14;
  Total := R1.A + T2 + R3.A;
  FF0 := FEC.F14;
  A := FF0 * Rate;
  Step := Rate / (dep_00872CE4.dep_00872DBC * 1000 / F2C);
  D := D - Step;
  V := dep_004A2504(F20, F8.F44.dep_00890C98);
  V.Y := 0;
  if A > FF4 then
    A := FF4;
  if (dep_004A3214(V) <= A) or dep_0050FD4C(V, dep_008FC308^) then
  begin
    FFE := False;
    F8.F44.dep_00890C7C(F20);
  end
  else
  begin
    V := dep_004A3308(V);
    F8.F44.dep_00890C7C(dep_004A27A4(F8.F44.dep_00890C98, V, A));
  end;
  if F108 then
  begin
    S18 := F8.dep_007C770C - F8.dep_007C76EC;
    S18 := F8.dep_007C76A8.F100 * S18 / 1000;
    F8.FA4.FF8 := (dep_004A698C(Total / (S18 * 1.5)) + 1) * (S18 / Total);
    F108 := False;
  end;
end;
end.
