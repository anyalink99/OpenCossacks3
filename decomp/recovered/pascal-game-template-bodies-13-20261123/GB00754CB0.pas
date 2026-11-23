unit GB00754CB0;
interface
type
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP00754CB0 = class(TObject) constructor Create; end;
TV00754CB0 = class(TP00754CB0) F4: Integer; F8: TD0089DD0C; FC: TD0089DD0C; F10: TD0089DD0C; Pad0: array[0..3] of Byte; F18: Byte; F19: Byte; F1A: Byte; Pad1: array[0..28] of Byte; F38: Byte; F39: Byte; F3A: Byte; F3B: Byte; Pad2: array[0..3] of Byte; F40: Single; F44: Single; F48: Single; F4C: Byte; Pad3: array[0..2] of Byte; F50: Integer; F54: Integer; F58: Integer; Pad4: array[0..11] of Byte; F68: Single; F6C: Single; F70: Integer; Pad5: array[0..7] of Byte; F7C: Byte; F7D: Byte; F7E: Byte; F7F: Byte; F80: Byte; Pad6: array[0..0] of Byte; F82: Byte; F83: Byte; F84: Byte; F85: Byte; F86: Byte; F87: Byte; F88: Byte; F89: Byte; F8A: Byte; F8B: Byte; F8C: Byte;  constructor Create; end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP00754CB0.Create;
begin end;
constructor TV00754CB0.Create;
begin inherited Create; F8 := dep_0089D1DC.dep_0089DD0C; FC := dep_0089D1DC.dep_0089DD0C; F10 := dep_0089D1DC.dep_0089DD0C; F18 := 1; F19 := 1; F1A := 1; F39 := 1; F3A := 0; F3B := 0; F4C := 1; F50 := 3; F54 := 4; F58 := 2; F40 := 1.0; F44 := 1.0; F48 := 1.0; F68 := 1.0; F6C := 1.0; F70 := 0; F80 := 0; F82 := 1; F7C := 0; F7D := 0; F7E := 0; F7F := 0; F38 := 0; F83 := 1; F84 := 0; F85 := 1; F86 := 1; F87 := 1; F88 := 1; F89 := 0; F8A := 0; F8B := 0; F8C := 0; F4 := 0; end;
end.
