unit GB00552E8C;
{$G+}
interface
uses GC00552E8C;
type
TTrk = class(TObject)
  function dep_004A9D98(A: Integer): TVec3;
  function dep_004AA9D0(A: Integer): TQuat;
end;
TAnim = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10, F14, F18: TTrk;
  Pad1: array[0..3] of Byte;
  F20: Byte;
end;
TV = class(TObject)
  Pad0: array[0..$144-5] of Byte;
  F144: TAnim;
  procedure sub_00552E8C(A, B: Integer; T: Single; var M: TMat);
end;
function dep_004A2C00(const A, B: TVec3; T: Single): TVec3;
function dep_004A2E78(const A, B: TVec3; T: Single): TVec3;
procedure dep_004A6634(Theta: Single; var S, C: Single);
procedure dep_004A3E68(S, C: Single; var M: TMat);
function dep_004A3EAC(S, C: Single): TMat;
function dep_004A3EF0(S, C: Single): TMat;
function dep_004A405C(const A, B: TMat): TMat;
function dep_004A6FA4(const A, B: TQuat; T: Single): TQuat;
procedure dep_004A5F08(const Q: TQuat; var M: TMat);
implementation
function TTrk.dep_004A9D98(A: Integer): TVec3; begin end;
function TTrk.dep_004AA9D0(A: Integer): TQuat; begin end;
function dep_004A2C00(const A, B: TVec3; T: Single): TVec3; begin end;
function dep_004A2E78(const A, B: TVec3; T: Single): TVec3; begin end;
procedure dep_004A6634(Theta: Single; var S, C: Single); begin end;
procedure dep_004A3E68(S, C: Single; var M: TMat); begin end;
function dep_004A3EAC(S, C: Single): TMat; begin end;
function dep_004A3EF0(S, C: Single): TMat; begin end;
function dep_004A405C(const A, B: TMat): TMat; begin end;
function dep_004A6FA4(const A, B: TQuat; T: Single): TQuat; begin end;
procedure dep_004A5F08(const Q: TQuat; var M: TMat); begin end;
procedure TV.sub_00552E8C(A, B: Integer; T: Single; var M: TMat);
var S, C: Single; V, R: TVec3; Q: TQuat; Rot: TMat;
begin
  case F144.F20 of
    0: begin
      V := dep_004A2C00(F144.F10.dep_004A9D98(A), F144.F10.dep_004A9D98(B), T);
      R := dep_004A2E78(F144.F14.dep_004A9D98(A), F144.F14.dep_004A9D98(B), T);
      if R.X <> 0 then begin
        dep_004A6634(R.X, S, C);
        dep_004A3E68(S, C, M);
      end else
        M := dep_008F4B44;
      if R.Y <> 0 then begin
        dep_004A6634(R.Y, S, C);
        Rot := dep_004A3EAC(S, C);
        M := dep_004A405C(M, Rot);
      end;
      if R.Z <> 0 then begin
        dep_004A6634(R.Z, S, C);
        Rot := dep_004A3EF0(S, C);
        M := dep_004A405C(M, Rot);
      end;
      M.T := V;
    end;
    1: begin
      V := dep_004A2C00(F144.F10.dep_004A9D98(A), F144.F10.dep_004A9D98(B), T);
      Q := dep_004A6FA4(F144.F18.dep_004AA9D0(A), F144.F18.dep_004AA9D0(B), T);
      dep_004A5F08(Q, M);
      M.T := V;
      M.W := 1;
    end;
  end;
end;
end.
