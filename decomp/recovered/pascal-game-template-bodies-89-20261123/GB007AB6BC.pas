unit GB007AB6BC;
interface
type
TA = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TA;
  Pad1: array[0..$1EC-$48-1] of Byte;
  F1EC: Boolean;
  Pad2: array[0..$28C-$1ED-1] of Byte;
  F28C: Single;
  F290: Single;
  F294: Single;
  procedure sub_007AB6BC;
end;
function dep_004A31C8(A, B: Single): Single;
implementation
function dep_004A31C8(A, B: Single): Single; begin Result := 0; end;
procedure TX.sub_007AB6BC;
begin
  F1EC := False;
  F28C := 0;
  F290 := 0;
  F294 := dep_004A31C8(F44.F1C, F44.F24);
end;
end.
