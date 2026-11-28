unit GB00716420;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TVec4 = record case Integer of 0: (X, Y, Z, W: Single); 1: (V3: TVec3); end;
TObj = class(TObject)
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
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25(const A, B, C: TVec4; D: Single); virtual;
end;
TC = class(TObject)
  Pad0: array[0..$F0-$4-1] of Byte;
  FF0: TVec4;
  function dep_004D1868: Integer;
  procedure dep_004D1B60(const V: TVec4; var R: TVec4);
end;
TM = class(TObject)
  function dep_0057C968: TC;
end;
TV00716420 = class(TObject)
  Pad0: array[0..$54-$4-1] of Byte;
  F54: TM;
  function dep_007101F8: TObj;
  procedure sub_00716420(X, Y: Integer; Out: PVec3);
end;
function dep_004A21E8(A, B, C, D: Single): TVec4;
function dep_004A257C(const A, B: TVec4): TVec4;
function dep_004A34A0(const A: TVec4): TVec4;
implementation
procedure TObj.V00; begin end;
procedure TObj.V01; begin end;
procedure TObj.V02; begin end;
procedure TObj.V03; begin end;
procedure TObj.V04; begin end;
procedure TObj.V05; begin end;
procedure TObj.V06; begin end;
procedure TObj.V07; begin end;
procedure TObj.V08; begin end;
procedure TObj.V09; begin end;
procedure TObj.V10; begin end;
procedure TObj.V11; begin end;
procedure TObj.V12; begin end;
procedure TObj.V13; begin end;
procedure TObj.V14; begin end;
procedure TObj.V15; begin end;
procedure TObj.V16; begin end;
procedure TObj.V17; begin end;
procedure TObj.V18; begin end;
procedure TObj.V19; begin end;
procedure TObj.V20; begin end;
procedure TObj.V21; begin end;
procedure TObj.V22; begin end;
procedure TObj.V23; begin end;
procedure TObj.V24; begin end;
procedure TObj.V25(const A, B, C: TVec4; D: Single); begin end;
function TC.dep_004D1868: Integer; begin Result := 0; end;
procedure TC.dep_004D1B60(const V: TVec4; var R: TVec4); begin end;
function TM.dep_0057C968: TC; begin Result := nil; end;
function TV00716420.dep_007101F8: TObj; begin Result := nil; end;
function dep_004A21E8(A, B, C, D: Single): TVec4; begin Result.X := 0; end;
function dep_004A257C(const A, B: TVec4): TVec4; begin Result.X := 0; end;
function dep_004A34A0(const A: TVec4): TVec4; begin Result.X := 0; end;
procedure TV00716420.sub_00716420(X, Y: Integer; Out: PVec3);
var R, Q: TVec4;
begin
  F54.dep_0057C968.dep_004D1B60(dep_004A21E8(X, F54.dep_0057C968.dep_004D1868 - Y, 0, 0), R);
  R.Z := -R.Z;
  Q := F54.dep_0057C968.FF0;
  Q.Z := -Q.Z;
  dep_007101F8.V25(R, dep_004A34A0(dep_004A257C(R, Q)), Q, 0);
  Out^.X := Q.X;
  Out^.Y := Q.Y;
  Out^.Z := Q.Z;
end;
end.
