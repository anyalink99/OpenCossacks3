unit GB00626320;
interface
type
TVec3 = record X, Y, Z: Single; end;
TS = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TVec3;
  F1C: TVec3;
  procedure sub_00626320(const N: AnsiString; X, Y, Z: Single);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_004A2144(X, Y, Z: Single): TVec3;
function dep_004A3308(const V: TVec3): TVec3;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function dep_004A3308(const V: TVec3): TVec3; begin end;
procedure TS.sub_00626320(const N: AnsiString; X, Y, Z: Single);
begin
  if dep_0040BE30('MoveDir', N) then F10 := dep_004A3308(dep_004A2144(X, Y, Z))
  else if dep_0040BE30('RollDir', N) then F1C := dep_004A3308(dep_004A2144(X, Y, Z));
end;
end.
