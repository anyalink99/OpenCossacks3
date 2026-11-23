unit GB00834AF0;
interface
type
TP00834AF0 = class(TObject) constructor Create; end;
TV00834AF0 = class(TP00834AF0) Pad0: array[0..11] of Byte; F10: AnsiString; F14: Single; F18: Single; F1C: Integer;  constructor Create; end;
implementation
constructor TP00834AF0.Create;
begin end;
constructor TV00834AF0.Create;
begin inherited Create; F10 := ''; F14 := 0; F18 := 1.0; F1C := -1; end;
end.
