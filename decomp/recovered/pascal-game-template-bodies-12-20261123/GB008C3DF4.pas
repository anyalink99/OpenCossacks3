unit GB008C3DF4;
interface
type
TP008C3DF4 = class(TObject) constructor Create; end;
TV008C3DF4 = class(TP008C3DF4) F4: Pointer; F8: Integer;  constructor Create(A: TObject); end;
implementation
constructor TP008C3DF4.Create;
begin end;
constructor TV008C3DF4.Create(A: TObject);
begin inherited Create; F8 := 0; F4 := A; end;
end.
