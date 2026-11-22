unit GB00731AE0;
interface
type
TP00731AE0 = class(TObject) constructor Create; end;
TV00731AE0 = class(TP00731AE0) Pad0: array[0..23] of Byte; F1C: Pointer; constructor Create; end;
implementation
constructor TP00731AE0.Create; begin end;
constructor TV00731AE0.Create;
begin inherited Create; F1C := nil; end;
end.
