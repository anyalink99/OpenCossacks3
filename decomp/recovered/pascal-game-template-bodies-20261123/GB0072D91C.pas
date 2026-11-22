unit GB0072D91C;
interface
type
TP0072D91C = class(TObject) constructor Create; end;
TV0072D91C = class(TP0072D91C) Pad0: array[0..23] of Byte; F1C: Pointer; constructor Create; end;
implementation
constructor TP0072D91C.Create; begin end;
constructor TV0072D91C.Create;
begin inherited Create; F1C := nil; end;
end.
