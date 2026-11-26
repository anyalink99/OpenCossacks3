unit GB00626C3C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TS = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TVec3;
  F18: TVec3;
  procedure sub_00626C3C(const N: AnsiString; X, Y, Z: Single);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_004A2144(X, Y, Z: Single): TVec3;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure TS.sub_00626C3C(const N: AnsiString; X, Y, Z: Single);
begin
  if dep_0040BE30(N, 'Velocity') then FC := dep_004A2144(X, Y, Z)
  else if dep_0040BE30(N, 'Gravity') then F18 := dep_004A2144(X, Y, Z);
end;
end.
