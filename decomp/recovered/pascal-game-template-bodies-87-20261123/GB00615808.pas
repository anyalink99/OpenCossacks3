unit GB00615808;
interface
type
TVec3 = record X, Y, Z: Single; end;
TXMiniMapPrimitiveBehaviour = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: TVec3;
  procedure sub_00615808(const Name: AnsiString; A, B, C: Single);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_004A2144(X, Y, Z: Single): TVec3;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure TXMiniMapPrimitiveBehaviour.sub_00615808(const Name: AnsiString; A, B, C: Single);
begin
  if dep_0040BE30(Name, 'CustomDir') then F2C := dep_004A2144(A, B, C);
end;
end.