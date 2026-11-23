unit GB0056E0D8;
interface
type
TP0056E0D8 = class(TObject) constructor Create; end;
TV0056E0D8 = class(TP0056E0D8) Pad0: array[0..3] of Byte; F8: Pointer; constructor Create; end;
implementation
constructor TP0056E0D8.Create; begin end;
constructor TV0056E0D8.Create;
begin inherited Create; F8 := nil; end;
end.
