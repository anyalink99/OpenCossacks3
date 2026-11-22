unit GB008078D4;
interface
type
TP008078D4 = class(TObject) constructor Create; end;
TV008078D4 = class(TP008078D4) Pad0: array[0..23] of Byte; F1C: Pointer; constructor Create; end;
implementation
constructor TP008078D4.Create; begin end;
constructor TV008078D4.Create;
begin inherited Create; F1C := nil; end;
end.
