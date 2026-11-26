unit GB0079DCC4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TB = class(TObject)
  Pad0: array[0..$F4-4-1] of Byte;
  FF4: Single;
  FF8: TVec3;
end;
T34 = class(TObject)
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TB;
end;
TX = class(TObject)
  Pad0: array[0..$10-4-1] of Byte;
  F10: TVec3;
  Pad1: array[0..$34-$1C-1] of Byte;
  F34: T34;
  procedure sub_0079DCC4;
end;
function dep_005105F0(const V: TVec3): Single;
procedure dep_004A3A84(var V: TVec3; const A; Angle: Single);
var dep_008FC6BC: ^TVec3;
implementation
function T34.dep_0079AF6C: Integer; begin end;
function T34.dep_0079AF38(I: Integer): TB; begin end;
function dep_005105F0(const V: TVec3): Single; begin end;
procedure dep_004A3A84(var V: TVec3; const A; Angle: Single); begin end;
procedure TX.sub_0079DCC4;
var A: Single; V: TVec3; I: Integer; B: TB;
begin
  A := dep_005105F0(F10);
  for I := 0 to F34.dep_0079AF6C - 1 do
  begin
    B := F34.dep_0079AF38(I);
    B.FF4 := A - 180;
    V := F10;
    dep_004A3A84(V, dep_008FC6BC^, Pi / 2);
    B.FF8 := V;
  end;
end;
end.
