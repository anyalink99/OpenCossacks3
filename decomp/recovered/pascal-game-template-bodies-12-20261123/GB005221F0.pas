unit GB005221F0;
interface
type
TP005221F0 = class(TObject) constructor Create; end;
TV005221F0 = class(TP005221F0) F4: Pointer;  constructor Create(A: TObject); end;
implementation
constructor TP005221F0.Create;
begin end;
constructor TV005221F0.Create(A: TObject);
begin F4 := A; inherited Create; end;
end.
