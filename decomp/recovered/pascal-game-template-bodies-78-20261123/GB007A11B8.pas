unit GB007A11B8;
interface
type
TVec3 = array[0..2] of Single;
T14 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  F14: Integer;
  F18: Integer;
end;
TOb = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: T14;
  Pad1: array[0..$88-$18-1] of Byte;
  F88: Single;
  F8C: Single;
  Pad2: array[0..$E8-$90-1] of Byte;
  FE8: TVec3;
  FF4: Single;
  FF8: TVec3;
  Pad3: array[0..$108-$104-1] of Byte;
  F108: Integer;
end;
T34 = class(TObject)
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TOb;
end;
TV007A11B8 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: T34;
  Pad1: array[0..$78-$38-1] of Byte;
  F78: Single;
  function dep_00792458(const V: TVec3): Single;
  procedure sub_007A11B8(A, B, C: TVec3; I1, I2: Integer; MaxD: Single; var H: Single);
end;
function dep_004A3C30(const V: TVec3; Angle: Single): TVec3;
function dep_004A6E54(V, Lo, Hi: Integer): Integer;
function dep_005103E0(const V1, V2: TVec3): Single;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2338(const V1, V2: TVec3): TVec3;
implementation
function T34.dep_0079AF6C: Integer; begin Result := 0; end;
function T34.dep_0079AF38(I: Integer): TOb; begin Result := nil; end;
function TV007A11B8.dep_00792458(const V: TVec3): Single; begin Result := 0; end;
function dep_004A3C30(const V: TVec3; Angle: Single): TVec3; begin end;
function dep_004A6E54(V, Lo, Hi: Integer): Integer; begin Result := 0; end;
function dep_005103E0(const V1, V2: TVec3): Single; begin Result := 0; end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const V1, V2: TVec3): TVec3; begin end;
procedure TV007A11B8.sub_007A11B8(A, B, C: TVec3; I1, I2: Integer; MaxD: Single; var H: Single);
var L8, LC, L10, L14: Single; R, P: TVec3; S, I: Integer; O: TOb;
begin
  R := dep_004A3C30(C, 1.57079637050628662109375);
  L10 := dep_00792458(R);
  P := A;
  I1 := dep_004A6E54(I1, 0, F34.dep_0079AF6C - 1);
  I2 := dep_004A6E54(I2, 0, F34.dep_0079AF6C - 1);
  if I1 < I2 then
    S := 1
  else if I1 > I2 then
    S := -1
  else
    S := 0;
  I := I1;
  repeat
    O := F34.dep_0079AF38(I);
    if O.F108 = 0 then
    begin
      L8 := O.F14.F10 * O.F88;
      LC := O.F14.F18 * O.F8C;
      L14 := dep_005103E0(P, A) + L8;
      if L14 > MaxD then
        Exit;
      R := dep_004A2338(P, dep_004A368C(B, L8 / 2));
      O.FE8 := R;
      O.FF4 := L10;
      O.FF8 := C;
      O.F108 := 1;
      P := dep_004A2338(P, dep_004A368C(B, L8 + F78));
      if LC > H then
        H := LC;
    end;
    I := I + S;
    if S = 0 then
      Exit;
  until (I - I2) * S > 0;
end;
end.
