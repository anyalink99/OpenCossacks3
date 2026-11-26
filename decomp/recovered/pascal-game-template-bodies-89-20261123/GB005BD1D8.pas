unit GB005BD1D8;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TP005BD1D8 = class(TObject)
  constructor Create;
end;
TXPHDRFilterShader = class(TP005BD1D8)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Byte;
  F3D, F3E, F3F: Byte;
  F40: Integer;
  F44: Integer;
  F48: Integer;
  F4C: Byte;
  F4D, F4E, F4F: Byte;
  F50: TV4;
  F60: Single;
  F64: Single;
  F68: Single;
  F6C: Single;
  S70: AnsiString;
  S74: AnsiString;
  S78: AnsiString;
  S7C: AnsiString;
  constructor Create;
end;
function dep_004A21E8(A, B, C, D: Single): TV4;
implementation
constructor TP005BD1D8.Create; begin end;
function dep_004A21E8(A, B, C, D: Single): TV4; begin end;
constructor TXPHDRFilterShader.Create;
begin
  inherited Create;
  F3C := 2;
  F4C := 1;
  F50 := dep_004A21E8(0.125, 0, 1, 1);
  F60 := 0;
  F64 := 1;
  F68 := 0.5;
  F6C := 1;
  S70 := '';
  S74 := '';
  S78 := '';
  S7C := '';
end;
end.
