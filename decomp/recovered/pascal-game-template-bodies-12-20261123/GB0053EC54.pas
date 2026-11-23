unit GB0053EC54;
interface
type
TP0053EC54 = class(TObject) constructor Create; end;
TV0053EC54 = class(TP0053EC54) F4: Byte; F5: Byte;  constructor Create; end;
implementation
constructor TP0053EC54.Create;
begin end;
constructor TV0053EC54.Create;
begin inherited Create; F4 := 0; F5 := 0; end;
end.
