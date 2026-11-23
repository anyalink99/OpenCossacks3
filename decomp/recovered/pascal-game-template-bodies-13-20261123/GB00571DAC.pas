unit GB00571DAC;
interface
type
TP00571DAC = class(TObject) constructor Create; end;
TV00571DAC = class(TP00571DAC) Pad0: array[0..804] of Byte; F329: Byte;  constructor Create; end;
implementation
constructor TP00571DAC.Create;
begin end;
constructor TV00571DAC.Create;
begin inherited Create; F329 := 1; end;
end.
