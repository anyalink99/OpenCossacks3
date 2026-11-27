unit GB0055E98Ce;
interface
uses GC0055E98Ce;
type
TVec3 = record X, Y, Z: Single; end;
TRc = record L, T, R, B: Single; end;
TQ = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..3] of Byte;
  F14: Integer;
end;
TF = class(TObject)
end;
TOb = class(TObject)
  Pad0: array[0..$78-5] of Byte;
  F78: TF;
  Pad1: array[0..$88-$7C-1] of Byte;
  F88: Word;
  Pad2: array[0..$90-$8A-1] of Byte;
  F90: Single;
  F94: Single;
end;
TS = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TOb;
  procedure dep_0055CBD0(R: TRc; P2: Integer; A2: Single);
  procedure sub_0055E98C(P1, P2: Integer; const A1: TVec3; A2: Single);
end;
function dep_004A31C8(A, B: Single): Single;
function dep_0055E8FC(F: TF; S: Single): TQ;
function dep_004A6848(A, B: Single): Single;
function dep_004A6AA0(S: Single): Integer;
function dep_004A6A5C(S: Single): Integer;
procedure dep_004A6F88(I: Integer; F: Word; var C, R: Word);
implementation
procedure TS.dep_0055CBD0(R: TRc; P2: Integer; A2: Single); begin end;
function dep_004A31C8(A, B: Single): Single; begin Result := 0; end;
function dep_0055E8FC(F: TF; S: Single): TQ; begin Result := nil; end;
function dep_004A6848(A, B: Single): Single; begin Result := 0; end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
procedure dep_004A6F88(I: Integer; F: Word; var C, R: Word); begin end;
procedure TS.sub_0055E98C(P1, P2: Integer; const A1: TVec3; A2: Single);
var
  Rw, Cl: Word;
  W, H, A: Single;
  R: TRc;
  O: TOb;
  Q: TQ;
  I: Integer;
begin
  O := F8;
  Q := dep_0055E8FC(O.F78, A1.Y / dep_004A31C8(A1.X, A1.Z));
  A := dep_004A6848(A1.Z, A1.X) + dep_008F4BDC;
  A := A - dep_004A6AA0(A * dep_008F4BF8) * 2 * Pi;
  I := dep_004A6A5C(Q.FC * A * dep_008F4BF8);
  if I < 0 then
    I := 0
  else if I >= Q.FC then
    I := Q.FC - 1;
  Inc(I, Q.F14);
  W := O.F90;
  H := O.F94;
  dep_004A6F88(I, O.F88, Cl, Rw);
  R.L := Rw * W;
  R.T := Cl * H;
  R.R := R.L + W;
  R.B := R.T + H;
  dep_0055CBD0(R, P2, A2);
end;
end.
