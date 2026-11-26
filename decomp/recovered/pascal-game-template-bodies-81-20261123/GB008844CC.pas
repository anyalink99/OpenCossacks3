unit GB008844CC;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TX = class(TObject)
  F4: TVec4;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: Single;
  F24: Single;
  procedure sub_008844CC;
end;
function dep_004A36CC(const V: TVec4; F: Single): TVec4;
implementation
function dep_004A36CC(const V: TVec4; F: Single): TVec4; begin end;
procedure TX.sub_008844CC;
begin
  F4 := dep_004A36CC(F4, Random);
  F14 := Random * F14;
  F18 := Random * F18;
  F1C := Random * F1C;
  F20 := Random * F20;
  F24 := Random * F24;
end;
end.
