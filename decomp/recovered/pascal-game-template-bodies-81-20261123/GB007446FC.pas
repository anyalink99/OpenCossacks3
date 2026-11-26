unit GB007446FC;
//sym TX.sub_007446FC
interface
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad0: array[0..$11C-5] of Byte;
  F11C: Single;
  Pad1: array[0..$134-$120-1] of Byte;
  F134: TVec3;
  F140: TVec3;
  function sub_007446FC(P: TObject; var V: TVec3): Boolean;
end;
function dep_004A597C(P: TObject; const A, B: TVec3): TVec3;
function dep_004A3910(P: TObject; const A: TVec3): Single;
implementation
function dep_004A597C(P: TObject; const A, B: TVec3): TVec3; begin end;
function dep_004A3910(P: TObject; const A: TVec3): Single; begin Result := 0; end;
function TX.sub_007446FC(P: TObject; var V: TVec3): Boolean;
var S: Single;
begin
  V := dep_004A597C(P, F134, F140);
  S := dep_004A3910(P, V);
  Result := 1.1 * F11C >= S;
end;
end.
