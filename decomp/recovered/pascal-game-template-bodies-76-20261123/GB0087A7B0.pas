unit GB0087A7B0;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TPart = record
  F0: Integer;
  F4, F8, FC, F10, F14, F18, F1C: Single;
  F20: Double;
  F28: Single;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38, F48, F58: TVec4;
  F68, F6C: Single;
  F70: Double;
  F78: Single;
  F7C: Integer;
end;
PPart = ^TPart;
T118 = class(TObject)
  function dep_00879BB8(var R: TPart): Boolean;
  procedure dep_00879A7C(var R: TPart);
  function dep_00879BE8(var R: TPart): Boolean;
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: Boolean;
  Pad1: array[0..$F0-$19-1] of Byte;
  FF0: Single;
  Pad2: array[0..$100-$F4-1] of Byte;
  F100: Single;
  Pad3: array[0..$118-$104-1] of Byte;
  F118: T118;
  function dep_0087B1C0(var R: TPart): Single;
  procedure sub_0087A7B0;
end;
{$A8}
function dep_004A6E64(X, Lo, Hi: Single): Single;
function dep_004A6410(A, B: Single): Single;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4;
implementation
function T118.dep_00879BB8(var R: TPart): Boolean; begin end;
procedure T118.dep_00879A7C(var R: TPart); begin end;
function T118.dep_00879BE8(var R: TPart): Boolean; begin end;
function TX.dep_0087B1C0(var R: TPart): Single; begin end;
function dep_004A6E64(X, Lo, Hi: Single): Single; begin end;
function dep_004A6410(A, B: Single): Single; begin end;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4; begin end;
procedure TX.sub_0087A7B0;
var D, L: Single; R: TPart;
begin
  with R do
  begin
  if Self.F18 then
    if Self.F118.dep_00879BB8(R) then
      repeat
        L := dep_0087B1C0(R);
        if F8 < L then
        begin
          if F28 > 0 then
          begin
            F20 := 0;
            D := F1C * F6C * 0.01;
            F1C := F1C - D;
            F4 := F4 + F10 - D;
            FC := FC + F18 - D;
            F8 := L;
            Inc(F30);
          end;
        end
        else
        begin
          if F30 > 0 then F28 := F28 - F78;
          F4 := F4 + F10;
          F8 := F8 + F20 + F1C - Sqr(F20) * (Self.FF0 + F68);
          FC := FC + F18;
        end;
        F38 := dep_004A2DB0(F48, F58, dep_004A6410(dep_004A6E64(1 - F28, 0, 1), Self.F100));
        F20 := F20 + F70;
        Self.F118.dep_00879A7C(R);
      until not Self.F118.dep_00879BE8(R);
  end;
end;
end.
