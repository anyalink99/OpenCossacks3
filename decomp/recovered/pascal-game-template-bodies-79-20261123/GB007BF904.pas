unit GB007BF904;
interface
type
TVec3 = array[0..2] of Single;
TF14 = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: Integer;
  F40: Integer;
end;
TP = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TVec3;
end;
TV007BF904 = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TF14;
  Pad1: array[0..$48-$18-1] of Byte;
  F48: TVec3;
  F54: TVec3;
  Pad2: array[0..$88-$60-1] of Byte;
  F88: Single;
  function sub_007BF904(P: TP; A: Single): Byte;
end;
function dep_004A3308(const V: TVec3): TVec3;
function dep_004A3C30(const V: TVec3; Angle: Single): TVec3;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2338(const V1, V2: TVec3): TVec3;
function dep_004A2504(const V1, V2: TVec3): TVec3;
function dep_004A3528(const V1, V2: TVec3): Single;
function dep_00510414(const V1, V2, V3: TVec3; A: Single): Boolean;
implementation
function dep_004A3308(const V: TVec3): TVec3; begin end;
function dep_004A3C30(const V: TVec3; Angle: Single): TVec3; begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const V1, V2: TVec3): TVec3; begin end;
function dep_004A2504(const V1, V2: TVec3): TVec3; begin end;
function dep_004A3528(const V1, V2: TVec3): Single; begin Result := 0; end;
function dep_00510414(const V1, V2, V3: TVec3; A: Single): Boolean; begin Result := False; end;
function TV007BF904.sub_007BF904(P: TP; A: Single): Byte;
var H, H2: Single; I, J: Integer; V14, V20, V2C, V38, V44: TVec3;
begin
  if P <> nil then
  begin
  H2 := H2;
  with F14 do begin I := F3C; J := F40; H := (I + J) / 2; end;
  V44 := dep_004A3308(F54);
  V2C := dep_004A3308(dep_004A3C30(V44, 1.57079637050628662109375));
  V38 := dep_004A3308(dep_004A3C30(V44, -1.57079637050628662109375));
  V14 := dep_004A2338(F48, dep_004A368C(V38, H * F88));
  V20 := dep_004A2338(F48, dep_004A368C(V2C, H * F88));
  if dep_00510414(V14, V38, P.F48, A) then
    Result := 1
  else if dep_00510414(V20, V2C, P.F48, A) then
    Result := 3
  else if dep_004A3528(V44, dep_004A2504(P.F48, F48)) >= 0 then
    Result := 2
  else
    Result := 0;
  end
  else
    Result := 2;
end;
end.
