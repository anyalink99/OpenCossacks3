unit GB0072D588;
interface
type
TP0072D588 = class(TObject) constructor Create; end;
TV0072D588 = class(TP0072D588) Pad0: array[0..23] of Byte; F1C: Pointer; constructor Create; end;
implementation
constructor TP0072D588.Create; begin end;
constructor TV0072D588.Create;
begin inherited Create; F1C := nil; end;
end.
