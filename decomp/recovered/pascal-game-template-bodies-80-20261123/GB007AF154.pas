unit GB007AF154;
interface
type
TVec3 = record X, Y, Z: Single; end;
TS16 = set of 0..15;
TX = class(TObject)
  Pad0: array[0..$29C-4-1] of Byte;
  F29C: TS16;
  Pad1: array[0..$2F4-$29E-1] of Byte;
  F2F4: TVec3;
  function dep_007AC19C(A, B: Single): Single;
  procedure sub_007AF154(A: Single);
end;
function dep_004A3C30(P: Pointer; A: Single): TVec3;
function dep_004A31FC(const V: TVec3): Single;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
var dep_008FC834: Pointer;
implementation
function TX.dep_007AC19C(A, B: Single): Single; begin end;
function dep_004A3C30(P: Pointer; A: Single): TVec3; begin end;
function dep_004A31FC(const V: TVec3): Single; begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
procedure TX.sub_007AF154(A: Single);
var V1, V2: TVec3;
begin
  V1 := dep_004A3C30(dep_008FC834, A);
  F2F4.Y := 0;
  V2 := dep_004A368C(V1, dep_004A31FC(F2F4));
  F2F4 := V2;
  F2F4.Y := dep_007AC19C(F2F4.X, F2F4.Z);
  F29C := F29C + [8];
end;
end.
