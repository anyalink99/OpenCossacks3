unit GB007ED124;
interface
type
TP007ED124 = class(TObject) constructor Create; end;
TV007ED124 = class(TP007ED124) F4: Pointer;  constructor Create(A: TObject); end;
implementation
constructor TP007ED124.Create;
begin end;
constructor TV007ED124.Create(A: TObject);
begin inherited Create; F4 := A; end;
end.
