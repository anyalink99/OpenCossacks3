unit GB0071CD00;
interface
type
TP0071CD00 = class(TObject) constructor Create; end;
TV0071CD00 = class(TP0071CD00) Pad0: array[0..3] of Byte; F8: Integer; FC: Single; F10: Integer; F14: Integer; F18: Single; F1C: Integer; F20: Integer; F24: Integer; F28: Integer; F2C: AnsiString; F30: AnsiString; F34: AnsiString; F38: AnsiString; F3C: AnsiString; F40: AnsiString; F44: AnsiString; F48: AnsiString; F4C: Byte; Pad1: array[0..2] of Byte; F50: Single; F54: AnsiString; F58: Integer; F5C: Integer; F60: Integer;  constructor Create; end;
implementation
constructor TP0071CD00.Create;
begin end;
constructor TV0071CD00.Create;
begin inherited Create; F8 := 128; FC := 5.0; F10 := 1060320051; F14 := 1050253722; F18 := 1.0; F1C := 5; F20 := 20; F24 := 256; F28 := 0; F2C := ''; F30 := ''; F34 := ''; F38 := ''; F3C := ''; F40 := ''; F44 := ''; F48 := ''; F4C := 0; F50 := 1.0; F54 := ''; F58 := 0; F5C := 0; F60 := 0; end;
end.
