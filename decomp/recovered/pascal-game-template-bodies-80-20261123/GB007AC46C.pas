unit GB007AC46C;
//M TX.sub_007AC46C
interface
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad0: array[0..$1A8-$4-1] of Byte;
  F1A8: TVec3;
  Pad1: array[0..$300-$1B4-1] of Byte;
  F300: TVec3;
  Pad2: array[0..$324-$30C-1] of Byte;
  F324: Single;
  F328: Single;
  F32C: Single;
  procedure sub_007AC46C;
end;
function dep_004A64B8(X: Extended): Extended;
procedure dep_004A3A84(var A: TVec3; const B: TVec3; S: Single);
implementation
function dep_004A64B8(X: Extended): Extended; begin Result := 0; end;
procedure dep_004A3A84(var A: TVec3; const B: TVec3; S: Single); begin end;
procedure TX.sub_007AC46C;
var T: Single;
begin
  if F324 > F32C then begin
    T := dep_004A64B8(F324 - F32C);
    dep_004A3A84(F300, F1A8, -T);
    F324 := F32C;
  end else if F324 < F328 then begin
    T := dep_004A64B8(F328 - F324);
    dep_004A3A84(F300, F1A8, T);
    F324 := F328;
  end;
end;
end.
