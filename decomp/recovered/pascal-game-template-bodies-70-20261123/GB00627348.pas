unit GB00627348;
interface
type
TVec = record X, Y, Z: Single; end;
TP00627348 = class(TObject)
  constructor Create;
end;
TV00627348 = class(TP00627348)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: TVec;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Single;
  F2C: TVec;
  F38: Single;
  F3C: Single;
  F40: Single;
  F44: Single;
  F48: TVec;
  F54: Single;
  F58: Single;
  F5C: Single;
  F60: Single;
  F64: Single;
  F68: Boolean;
  F69: Boolean;
  constructor Create;
end;
function dep_004A2144(X, Y, Z: Single): TVec;
implementation
function dep_004A2144(X, Y, Z: Single): TVec;
begin end;
constructor TP00627348.Create;
begin end;
constructor TV00627348.Create;
begin
  inherited Create;
  FC := 0;
  F10 := dep_004A2144(1.0, 1.0, 1.0);
  F1C := 1.0;
  F20 := 1.0;
  F24 := 0;
  F28 := 0;
  F2C := dep_004A2144(1.0, 1.0, 1.0);
  F38 := 1.0;
  F3C := 1.0;
  F40 := 0;
  F44 := 0;
  F48 := dep_004A2144(1.0, 1.0, 1.0);
  F54 := 1.0;
  F58 := 1.0;
  F5C := 0;
  F60 := 0;
  F64 := 0;
  F68 := False;
  F69 := False;
end;
end.
