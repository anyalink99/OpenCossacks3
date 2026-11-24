unit GB008C1A00;
interface
type
TV008C1A00 = class;
TW008C1A00_1 = class;
TP008C1A00 = class(TObject) destructor Destroy; override; end;
TV008C1A00 = class(TP008C1A00)
  destructor Destroy; override;
end;
TW008C1A00_1 = class(TObject)

end;
var dep_009059AC: TW008C1A00_1;
implementation
destructor TP008C1A00.Destroy;
begin end;
destructor TV008C1A00.Destroy;
begin
  if Pointer(Self) = Pointer(dep_009059AC) then begin
dep_009059AC := TW008C1A00_1(0);
end;
  inherited Destroy;
end;
end.
