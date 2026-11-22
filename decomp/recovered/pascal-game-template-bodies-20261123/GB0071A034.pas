unit GB0071A034;
interface
type
TP0071A034 = class(TObject) constructor Create; end;
TV0071A034 = class(TP0071A034) Pad0: array[0..23] of Byte; F1C: Pointer; constructor Create; end;
implementation
constructor TP0071A034.Create; begin end;
constructor TV0071A034.Create;
begin inherited Create; F1C := nil; end;
end.
