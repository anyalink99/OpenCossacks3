unit GB0077984C;
interface
type
PRec = ^TRec;
TRec = packed record
  F0: SmallInt;
  Pad0: array[0..3] of Byte;
  F6: Byte;
  F7, F8: Byte;
  F9: Byte;
  FA: Byte;
end;
TR = record
  A: Integer;
  B: Integer;
  F8: Byte;
  F9: Byte;
  Pad0: array[0..13] of Byte;
  F18: Byte;
  Pad1: Byte;
  F1A: SmallInt;
  Pad2: array[0..3] of Byte;
end;
TOb = class(TObject)
  procedure dep_0059C900(const R: TR; var B: Boolean);
end;
TW = class(TObject)
  Pad0: array[0..207] of Byte;
  FD4: Integer;
  FD8: Integer;
end;
TX = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8, FAC, FB0, FB4, FB8, FBC, FC0, FC4: TOb;
  Pad1: array[0..75] of Byte;
  F114: TW;
  F118: Single;
  procedure M(P1: PRec; P2: Boolean; X, Y: Single);
end;
function dep_004A698C(S: Single): Integer;
function dep_004A6AA0(S: Single): Integer;
implementation
procedure TOb.dep_0059C900(const R: TR; var B: Boolean); begin end;
function dep_004A698C(S: Single): Integer; begin Result := 0; end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;
procedure TX.M(P1: PRec; P2: Boolean; X, Y: Single);
var B: Boolean; R: TR; W: TW;
begin
  W := F114;
  if W <> nil then if P2 and (P1.F0 > -1) and (P1.F6 = 0) then begin
    R.F18 := 0;
    R.F1A := P1.F0;
    R.F8 := P1.F9;
    R.F9 := P1.FA;
    R.B := dep_004A6AA0(dep_004A698C(F118 * 2) + (X * 2 + W.FD4));
    R.A := dep_004A6AA0(Y * 2 - F114.FD8);
    FA8.dep_0059C900(R, B);
    R.B := dep_004A6AA0(X * 2 + F114.FD4);
    R.A := dep_004A6AA0(Y * 2 - F114.FD8);
    FAC.dep_0059C900(R, B);
    R.B := dep_004A6AA0(X * 2 - F114.FD4);
    R.A := dep_004A6AA0(Y * 2 - F114.FD8);
    FB0.dep_0059C900(R, B);
    R.B := dep_004A6AA0(dep_004A698C(F118 * 2) + (X * 2 + F114.FD4));
    R.A := dep_004A6AA0(Y * 2 + F114.FD8);
    FB4.dep_0059C900(R, B);
    R.B := dep_004A6AA0(X * 2 - F114.FD4);
    R.A := dep_004A6AA0(Y * 2 + F114.FD8);
    FB8.dep_0059C900(R, B);
    R.B := dep_004A6AA0(dep_004A698C(F118 * 2) + (X * 2 + F114.FD4));
    R.A := dep_004A6AA0(dep_004A698C(F118 * 2) + (Y * 2 + F114.FD8));
    FBC.dep_0059C900(R, B);
    R.B := dep_004A6AA0(X * 2 + F114.FD4);
    R.A := dep_004A6AA0(dep_004A698C(F118 * 2) + (Y * 2 + F114.FD8));
    FC0.dep_0059C900(R, B);
    R.B := dep_004A6AA0(X * 2 - F114.FD4);
    R.A := dep_004A6AA0(dep_004A698C(F118 * 2) + (Y * 2 + F114.FD8));
    FC4.dep_0059C900(R, B);
  end;
end;
end.
