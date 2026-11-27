unit GB00626018;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TMat = array[0..15] of Single;
TF4 = class(TObject) function dep_007C772C: Integer; end;
T144 = class(TObject) function dep_004F8010: Integer; end;
TA0 = class(TObject)
  Pad0: array[0..$144-5] of Byte; F144: T144;
  function dep_00553104(I: Integer): TVec4;
  function dep_00553138(I: Integer): TMat;
end;
TA4 = class(TObject) Pad0: array[0..$A0-5] of Byte; FA0: TA0; end;
TF58 = class(TObject)
  function dep_004CA3B8: TVec4;
  function dep_004CA538(const V: TVec3): TVec3;
end;
TOb = class(TObject)
  F4: TF4; Pad0: array[0..$58-9] of Byte; F58: TF58; Pad1: array[0..$A4-$5C-1] of Byte; FA4: TA4;
  function dep_004CA428: TVec4;
  function dep_004CC268: TMat;
  procedure dep_004CC298(const M: TMat);
end;
TBh = class(TObject)
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04; virtual;
  procedure V05; virtual;
  procedure V06; virtual;
  procedure V07; virtual;
  procedure V08; virtual;
  procedure V09; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
end;
TXRollBehaviour = class(TBh)
  Pad0: array[0..$C-5] of Byte; FC: Single; F10, F1C, F28: TVec3; F34: Boolean; Pad1: array[0..2] of Byte; F38: Single;
  function dep_004CC5C8: TOb;
  procedure V13; override;
end;
function dep_004A215C(const Q: TVec4): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A29D0(const A, B: TVec3): Single;
function dep_004A6530(X: Single): Single;
function dep_004A3F34(const A: TVec3; S: Single): TMat;
function dep_004A405C(const A, B: TMat): TMat;
function dep_004A4FC8(const M: TMat): TVec4;
function dep_00510528(const A, B: TVec3): TVec3;
implementation
function TF4.dep_007C772C: Integer; begin Result := 0; end;
function T144.dep_004F8010: Integer; begin Result := 0; end;
function TA0.dep_00553104(I: Integer): TVec4; begin end;
function TA0.dep_00553138(I: Integer): TMat; begin end;
function TF58.dep_004CA3B8: TVec4; begin end;
function TF58.dep_004CA538(const V: TVec3): TVec3; begin end;
function TOb.dep_004CA428: TVec4; begin end;
function TOb.dep_004CC268: TMat; begin end;
procedure TOb.dep_004CC298(const M: TMat); begin end;
procedure TBh.V00; begin end;
procedure TBh.V01; begin end;
procedure TBh.V02; begin end;
procedure TBh.V03; begin end;
procedure TBh.V04; begin end;
procedure TBh.V05; begin end;
procedure TBh.V06; begin end;
procedure TBh.V07; begin end;
procedure TBh.V08; begin end;
procedure TBh.V09; begin end;
procedure TBh.V10; begin end;
procedure TBh.V11; begin end;
procedure TBh.V12; begin end;
procedure TBh.V13; begin end;
function TXRollBehaviour.dep_004CC5C8: TOb; begin Result := nil; end;
function dep_004A215C(const Q: TVec4): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A29D0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A6530(X: Single): Single; begin Result := 0; end;
function dep_004A3F34(const A: TVec3; S: Single): TMat; begin end;
function dep_004A405C(const A, B: TMat): TMat; begin end;
function dep_004A4FC8(const M: TMat): TVec4; begin end;
function dep_00510528(const A, B: TVec3): TVec3; begin end;
procedure TXRollBehaviour.V13;
var Old, D: TVec3; Q: TVec4; V: TVec3; M: TMat;
begin
  Old := F28;
  F28 := dep_004A215C(dep_004CC5C8.dep_004CA428);
  D := dep_004A2504(F28, Old);
  if F34 and (dep_004CC5C8 <> nil) and (dep_004CC5C8.FA4.FA0.F144.dep_004F8010 > 0) then begin
    Q := dep_004CC5C8.FA4.FA0.dep_00553104(dep_004CC5C8.F4.dep_007C772C);
    M := dep_004CC5C8.FA4.FA0.dep_00553138(dep_004CC5C8.F4.dep_007C772C);
    V := dep_004A215C(dep_004CC5C8.F58.dep_004CA3B8);
    F38 := dep_004A6530(dep_004A29D0(D, V) / FC + F38);
    M := dep_004A405C(dep_004A3F34(F1C, F38), M);
    Q := dep_004A4FC8(M);
    dep_004CC5C8.dep_004CC298(M);
  end else begin
    V := dep_00510528(dep_004A215C(dep_004CC5C8.dep_004CA428), dep_004CC5C8.F58.dep_004CA538(F10));
    F38 := dep_004A29D0(D, V) / FC;
    dep_004CC5C8.dep_004CC298(dep_004A405C(dep_004A3F34(F1C, F38), dep_004CC5C8.dep_004CC268));
  end;
end;
end.
