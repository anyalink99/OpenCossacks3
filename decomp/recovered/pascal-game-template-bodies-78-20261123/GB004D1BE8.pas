unit GB004D1BE8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TX = class(TObject)
  Pad0: array[0..$28-$4-1] of Byte;
  F28: Single;
  F2C: Single;
  F30: Single;
  F34: Single;
  F38: Single;
  F3C: Single;
  F40: Single;
  F44: Single;
  F48: Single;
  F4C: Single;
  F50: Single;
  F54: Single;
  F58: Single;
  F5C: Single;
  F60: Single;
  F64: Single;
  F68: Single;
  F6C: Single;
  F70: Single;
  F74: Single;
  F78: Single;
  F7C: Single;
  F80: Single;
  F84: Single;
  F88: Single;
  F8C: Single;
  F90: Single;
  F94: Single;
  F98: Single;
  F9C: Single;
  FA0: Single;
  FA4: Single;
  Pad1: array[0..$100-$A8-1] of Byte;
  F100: Integer;
  F104: Integer;
  F108: Integer;
  F10C: Integer;
  Pad2: array[0..$13C-$110-1] of Byte;
  F13C: Pointer;
  procedure sub_004D1BE8(const P: TVec3; var Q: TVec3);
end;
implementation
procedure TX.sub_004D1BE8(const P: TVec3; var Q: TVec3);
var
  V, R: TVec4;
begin
  if F13C <> nil then
  begin
    V.X := F68 * P.X + F78 * P.Y + F88 * P.Z + F98;
    V.Y := F6C * P.X + F7C * P.Y + F8C * P.Z + F9C;
    V.Z := F70 * P.X + F80 * P.Y + F90 * P.Z + FA0;
    V.W := F74 * P.X + F84 * P.Y + F94 * P.Z + FA4;
    R.X := F28 * V.X + F38 * V.Y + F48 * V.Z + F58 * V.W;
    R.Y := F2C * V.X + F3C * V.Y + F4C * V.Z + F5C * V.W;
    R.Z := F30 * V.X + F40 * V.Y + F50 * V.Z + F60 * V.W;
    R.W := F34 * V.X + F44 * V.Y + F54 * V.Z + F64 * V.W;
    if R.W <> 0 then
    begin
      R.X := R.X / R.W;
      R.Y := R.Y / R.W;
      R.Z := R.Z / R.W;
    end;
    Q.X := (R.X * 0.5 + 0.5) * F108 + F100;
    Q.Y := (R.Y * 0.5 + 0.5) * F10C + F104;
    Q.Z := (1 + R.Z) * 0.5;
  end
  else
    Q := P;
end;
end.
