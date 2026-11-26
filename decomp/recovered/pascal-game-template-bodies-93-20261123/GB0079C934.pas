unit GB0079C934;
interface
type
TVec3 = record
  X, Y, Z: Single;
end;
PVec3 = ^TVec3;
TS = class(TObject)
  F4: Single;
  F8: Single;
  FC: Single;
  F10: TVec3;
  Pad1: array[0..$1D-$1C-1] of Byte;
  F1D: Boolean;
  Pad2: array[0..$28-$1E-1] of Byte;
  F28: TVec3;
end;
TOb = class(TObject)
  Pad0: array[0..$E8-5] of Byte;
  FE8: TVec3;
end;
procedure Outer;
implementation
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
procedure Outer;
var V0: TVec3; S: TS; F14: Single; P: TVec3; Flag: Boolean; Saved: TVec3; O: TOb; B35: Boolean;
  Q: PVec3; F40: Single; V4C: TVec3; B4D: Boolean;
  procedure sub_0079C934;
  begin
    P := dep_004A2338(V0, dep_004A368C(S.F10, -F14 - S.F4));
    V0 := P;
    if not Flag then
    begin
      Flag := True;
      Saved := V0;
    end;
    if S.F1D and (dep_005103E0(Saved, P) > S.FC) then
    begin
      O.FE8 := S.F28;
      B35 := True;
    end;
    P := dep_004A2338(P, dep_004A368C(Q^, F40 / 2 + S.F4 / 2));
    V4C := P;
    P := dep_004A2504(P, dep_004A368C(Q^, F40 / 2));
    F14 := 0;
    B4D := True;
  end;
begin
  S := nil; F14 := 0; Flag := False; O := nil; B35 := False; Q := nil; F40 := 0; B4D := False;
  sub_0079C934;
  if (V0.X = P.X) and (Saved.X = V4C.X) then;
end;
end.
