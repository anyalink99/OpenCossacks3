unit GB00717620;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TOv = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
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
  function V25(const A, B: TVec4; var V: TVec4; X: Integer): Boolean; virtual;
end;
T4C = class(TObject)
  function dep_007101F8: TOv;
end;
TG = class(TObject)
  Pad0: array[0..$4C-$4-1] of Byte;
  F4C: T4C;
end;
TD = class(TObject)
  function dep_004CA428: TVec4;
end;
TX = class(TObject)
  Pad0: array[0..$94-$4-1] of Byte;
  F94: Integer;
  F98: Integer;
  function dep_00710280: TD;
  function dep_00716420(A, B: Integer): TVec3;
  procedure sub_00717620(var V: TVec4);
end;
function dep_00705944: TG;
function dep_004A21C8(const V: TVec3; W: Single): TVec4;
function dep_004A257C(const A, B: TVec4): TVec4;
procedure dep_004A3418(var V: TVec4);
function dep_004A215C(const V: TVec4): TVec3;
function dep_005103E0(const A, B: TVec3): Single;
function dep_004A29E8(const A, B: TVec4): Single;
function dep_004A36CC(const V: TVec4; S: Single): TVec4;
function dep_004A238C(const A, B: TVec4): TVec4;
implementation
procedure TOv.V0; begin end;
procedure TOv.V1; begin end;
procedure TOv.V2; begin end;
procedure TOv.V3; begin end;
procedure TOv.V4; begin end;
procedure TOv.V5; begin end;
procedure TOv.V6; begin end;
procedure TOv.V7; begin end;
procedure TOv.V8; begin end;
procedure TOv.V9; begin end;
procedure TOv.V10; begin end;
procedure TOv.V11; begin end;
procedure TOv.V12; begin end;
procedure TOv.V13; begin end;
procedure TOv.V14; begin end;
procedure TOv.V15; begin end;
procedure TOv.V16; begin end;
procedure TOv.V17; begin end;
procedure TOv.V18; begin end;
procedure TOv.V19; begin end;
procedure TOv.V20; begin end;
procedure TOv.V21; begin end;
procedure TOv.V22; begin end;
procedure TOv.V23; begin end;
procedure TOv.V24; begin end;
function TOv.V25(const A, B: TVec4; var V: TVec4; X: Integer): Boolean; begin end;
function T4C.dep_007101F8: TOv; begin end;
function TD.dep_004CA428: TVec4; begin end;
function TX.dep_00710280: TD; begin end;
function TX.dep_00716420(A, B: Integer): TVec3; begin end;
function dep_00705944: TG; begin end;
function dep_004A21C8(const V: TVec3; W: Single): TVec4; begin end;
function dep_004A257C(const A, B: TVec4): TVec4; begin end;
procedure dep_004A3418(var V: TVec4); begin end;
function dep_004A215C(const V: TVec4): TVec3; begin end;
function dep_005103E0(const A, B: TVec3): Single; begin end;
function dep_004A29E8(const A, B: TVec4): Single; begin end;
function dep_004A36CC(const V: TVec4; S: Single): TVec4; begin end;
function dep_004A238C(const A, B: TVec4): TVec4; begin end;
procedure TX.sub_00717620(var V: TVec4);
var
  T: Single;
  R1: TVec3;
  A, N1, N2: TVec4;
  D: TD;
begin
  D := dep_00710280;
  R1 := dep_00716420(F94, F98);
  A := D.dep_004CA428;
  A.Z := -A.Z;
  N1 := dep_004A257C(dep_004A21C8(R1, 0), A);
  dep_004A3418(N1);
  if not dep_00705944.F4C.dep_007101F8.V25(A, N1, V, 0) then
  begin
    V.Z := -V.Z;
    N2 := dep_004A257C(V, D.dep_004CA428);
    N2.Y := 0;
    dep_004A3418(N2);
    T := dep_005103E0(dep_004A215C(D.dep_004CA428), dep_004A215C(V));
    T := T / dep_004A29E8(N1, N2);
    V := dep_004A238C(D.dep_004CA428, dep_004A36CC(N1, T));
  end
  else
    V.Z := -V.Z;
end;
end.
