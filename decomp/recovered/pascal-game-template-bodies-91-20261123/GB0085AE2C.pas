unit GB0085AE2C;
//SYM TX.sub_0085AE2C
interface
type
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
TMat = array[0..15] of Single;
PMat = ^TMat;
TR = class(TObject)
  Pad4: array[4..$13] of Byte;
  F14: TVec4; F24: TMat; F64: Boolean; F65: Byte; Pad66: Word; F68: Integer; F6C: Integer; Pad70: Integer; F74: Integer;
end;
TQ2 = class(TObject) Pad: array[4..$27] of Byte; F28: Byte; end;
TQ = class(TObject) Pad: array[4..$12B] of Byte; F12C: TQ2; end;
TQ3 = class(TObject) Pad: array[4..$8B] of Byte; F8C: Byte; Pad2: array[$8D..$BB] of Byte; FBC: Integer; end;
PP = ^TP;
TP = record F0: Pointer; F4: TQ; Pad: array[8..$37] of Byte; F38: PMat; Pad2: array[$3C..$63] of Byte; F64: TQ3; end;
TOb = class(TObject) procedure dep_0085A160(const P: TP; R: TR); end;
TX = class(TObject)
  Pad: array[4..$80] of Byte; F81: Byte; Pad2: array[$82..$83] of Byte; F84: Integer; Pad3: array[$88..$8B] of Byte;
  F8C: Boolean; Pad4: array[$8D..$8F] of Byte; F90: TOb; F94: Byte; Pad5: array[$95..$97] of Byte; F98: Integer;
  Pad6: array[$9C..$BF] of Byte; FC0: TR;
  procedure dep_0085AD44;
  function dep_0085AC30: TOb;
  procedure sub_0085AE2C(P: PP);
end;
procedure dep_004A4C3C(var M: TMat);
var dep_008FBD00: PVec4;
implementation
procedure TOb.dep_0085A160(const P: TP; R: TR); begin end;
procedure TX.dep_0085AD44; begin end;
function TX.dep_0085AC30: TOb; begin Result := nil; end;
procedure dep_004A4C3C(var M: TMat); begin end;
procedure TX.sub_0085AE2C(P: PP);
var M: TMat; R: TOb;
begin
  if not F8C then dep_0085AD44;
  M := P.F38^;
  dep_004A4C3C(M);
  FC0.F14 := dep_008FBD00^;
  FC0.F24 := M;
  FC0.F64 := (P.F64.F8C and $80) <> 0;
  if P.F4 <> nil then FC0.F65 := P.F4.F12C.F28;
  with FC0 do
  begin
    F68 := 0;
    F6C := 3;
    F74 := P.F64.FBC;
  end;
  R := dep_0085AC30;
  if R <> nil then
  begin
    R.dep_0085A160(P^, FC0);
    F90 := R;
    F94 := F81;
    F98 := F84;
  end;
end;
end.
