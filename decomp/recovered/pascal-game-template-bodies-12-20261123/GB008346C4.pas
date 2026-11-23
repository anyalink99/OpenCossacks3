unit GB008346C4;
interface
type
TP008346C4 = class(TObject) constructor Create; end;
TV008346C4 = class(TP008346C4) Pad0: array[0..159] of Byte; FA4: Byte; FA5: Byte; FA6: Byte;  constructor Create; end;
implementation
constructor TP008346C4.Create;
begin end;
constructor TV008346C4.Create;
begin inherited Create; FA4 := 1; FA5 := 0; FA6 := 0; end;
end.
