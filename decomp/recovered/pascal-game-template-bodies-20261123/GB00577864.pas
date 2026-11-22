unit GB00577864;
interface
type
TP00577864 = class(TObject) constructor Create; end;
TV00577864 = class(TP00577864) Pad0: array[0..15] of Byte; F14: Pointer; constructor Create; end;
implementation
constructor TP00577864.Create; begin end;
constructor TV00577864.Create;
begin inherited Create; F14 := nil; end;
end.
