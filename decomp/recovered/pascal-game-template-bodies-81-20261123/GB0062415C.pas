unit GB0062415C;
{$G+}
interface
uses GC0062415C;
type
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  Pad1: array[0..3] of Byte;
  F1C: Single;
  Pad2: array[0..$28-$20-1] of Byte;
  F28: TVec3;
  Pad3: array[0..$50-$34-1] of Byte;
  F50: Single;
  F54: Single;
  procedure sub_0062415C;
end;
function dep_004A3308(const A: TVec3): TVec3;
function dep_004A29D0(const A, B: TVec3): Single;
function dep_004A67B8(S: Single): Single;
implementation
function dep_004A3308(const A: TVec3): TVec3; begin end;
function dep_004A29D0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A67B8(S: Single): Single; begin Result := 0; end;
procedure TX.sub_0062415C;
var A: Single; V: TVec3;
begin
  V := dep_004A3308(F28);
  A := dep_004A67B8(dep_004A29D0(dep_008F4A74, V));
  A := Pi / 2 - A;
  F50 := Cos(A) * FC;
  F14 := Sin(A) * FC;
  F54 := Cos(A) * F10;
  F1C := Abs(Sin(A) * F10);
end;
end.
