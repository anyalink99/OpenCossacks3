unit GB0068A144;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TPt = record X, Y: Integer; end;
T904900 = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: Integer;
  FC: Integer;
end;
TFC = class(TObject)
  procedure dep_0085C838(A, B, C, D: Integer);
end;
T54 = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TFC;
end;
TF4 = class(TObject)
  Pad0: array[0..$54-$4-1] of Byte;
  F54: T54;
  function dep_007D9374(const V: TVec3): TPt;
  procedure dep_007D788C(O: T904900; X, Y: Integer; A: Single; B: Integer);
end;
T5C = class(TObject)
  F4: TF4;
end;
T4C = class(TObject)
  Pad0: array[0..$5C-$4-1] of Byte;
  F5C: T5C;
end;
T44 = class(TObject)
  function dep_00890D28: TVec3;
end;
TU = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: T44;
  function dep_007CC45C: TVec3;
end;
TG = class(TObject)
  Pad0: array[0..$4C-$4-1] of Byte;
  F4C: T4C;
  function dep_00706090(I: Integer): TU;
end;
var dep_008FC834: PVec3;
var dep_00904900: T904900;
function dep_00705944: TG;
function dep_004A3528(const A: TVec3; var B: TVec3): Single;
function dep_004A67B8(X: Single): Single;
function dep_004A6520(X: Single): Single;
function dep_004A6A5C(X: Single): Integer;
function dep_004A2A60(const A: TVec3; var B: TVec3): TVec3;
function dep_004A64E4(X: Single): Single;
function dep_004A6D18(A, B: Integer): Integer;
procedure sub_0068A144(A2, A1: Integer); stdcall;
implementation
procedure TFC.dep_0085C838(A, B, C, D: Integer); begin end;
function TF4.dep_007D9374(const V: TVec3): TPt; begin end;
procedure TF4.dep_007D788C(O: T904900; X, Y: Integer; A: Single; B: Integer); begin end;
function T44.dep_00890D28: TVec3; begin end;
function TU.dep_007CC45C: TVec3; begin end;
function TG.dep_00706090(I: Integer): TU; begin end;
function dep_00705944: TG; begin end;
function dep_004A3528(const A: TVec3; var B: TVec3): Single; begin end;
function dep_004A67B8(X: Single): Single; begin end;
function dep_004A6520(X: Single): Single; begin end;
function dep_004A6A5C(X: Single): Integer; begin end;
function dep_004A2A60(const A: TVec3; var B: TVec3): TVec3; begin end;
function dep_004A64E4(X: Single): Single; begin end;
function dep_004A6D18(A, B: Integer): Integer; begin end;
procedure sub_0068A144(A2, A1: Integer); stdcall;
var
  P: TPt;
  V: TVec3;
  U: TU;
  Ang, H: Integer;
begin
  U := dep_00705944.dep_00706090(A2);
  if U <> nil then
  begin
    P := dep_00705944.F4C.F5C.F4.dep_007D9374(U.F44.dep_00890D28);
    V := U.dep_007CC45C;
    Ang := dep_004A6A5C(dep_004A6520(dep_004A67B8(dep_004A3528(V, dep_008FC834^))));
    if dep_004A2A60(V, dep_008FC834^).Y < 0 then
      Ang := 360 - Ang;
    dep_00705944.F4C.F5C.F4.dep_007D788C(dep_00904900, P.X, P.Y, dep_004A64E4(Ang), A1);
    H := dep_004A6D18(dep_00904900.F8, dep_00904900.FC) div 2 + 1;
    with dep_00705944.F4C.F5C.F4 do
      F54.FC.dep_0085C838(P.Y - H, P.X - H, P.Y + H, P.X + H);
  end;
end;
end.
