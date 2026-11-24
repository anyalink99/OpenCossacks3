unit GB005F6268;
interface
type
TV005F6268 = class;
TW005F6268_1 = class;
TP005F6268 = class(TObject) destructor Destroy; override; end;
TV005F6268 = class(TP005F6268)
  destructor Destroy; override;
end;
TW005F6268_1 = class(TObject)

end;
var dep_009043D4: TW005F6268_1;
implementation
destructor TP005F6268.Destroy;
begin end;
destructor TV005F6268.Destroy;
begin
  if Pointer(Self) = Pointer(dep_009043D4) then begin
dep_009043D4 := TW005F6268_1(0);
end;
  inherited Destroy;
end;
end.
