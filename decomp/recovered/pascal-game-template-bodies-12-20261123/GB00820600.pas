unit GB00820600;
interface
type
TP00820600 = class(TObject) constructor Create; end;
TV00820600 = class(TP00820600) Pad0: array[0..19] of Byte; F18: Byte; Pad1: array[0..2] of Byte; F1C: Pointer; Pad2: array[0..11] of Byte; F2C: Integer; Pad3: array[0..3] of Byte; F34: Integer; F38: Single; F3C: Single; F40: Single; F44: Single; F48: Single; F4C: Single; F50: Single; F54: Single; F58: Single; F5C: Single;  constructor Create(A: TObject); end;
implementation
constructor TP00820600.Create;
begin end;
constructor TV00820600.Create(A: TObject);
begin inherited Create; F1C := A; F2C := 0; F34 := 0; F18 := 0; F38 := 1048576.0; F3C := 1048576.0; F40 := 1048576.0; F44 := 1048576.0; F48 := 1048576.0; F4C := 1048576.0; F50 := 1048576.0; F54 := 1048576.0; F58 := 1048576.0; F5C := 1048576.0; end;
end.
