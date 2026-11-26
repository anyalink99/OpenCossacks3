unit GB007AF120;
interface
type
TVec3 = record X, Y, Z: Single; end;
T44 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: T44;
  function sub_007AF120: Single;
end;
function dep_004A2144(X, Y, Z: Single): TVec3;
function dep_004A31FC(const V: TVec3): Single;
implementation
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function dep_004A31FC(const V: TVec3): Single; begin Result := 0; end;
function TX.sub_007AF120: Single;
begin
  Result := dep_004A31FC(dep_004A2144(F44.F1C, 0, F44.F24));
end;
end.
