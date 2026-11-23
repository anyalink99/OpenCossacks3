unit GB005BC690;
interface
type
TP005BC690 = class(TObject) constructor Create; end;
TV005BC690 = class(TP005BC690) Pad0: array[0..55] of Byte; F3C: Byte; Pad1: array[0..14] of Byte; F4C: Byte; Pad2: array[0..2] of Byte; F50: Single;  constructor Create; end;
implementation
constructor TP005BC690.Create;
begin end;
constructor TV005BC690.Create;
begin inherited Create; F3C := 2; F4C := 1; F50 := 0.0038999998942017555; end;
end.
