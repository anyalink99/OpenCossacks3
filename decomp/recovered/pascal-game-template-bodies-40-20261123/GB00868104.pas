unit GB00868104;
interface
type
TV00868104 = class;
TW00868104_1 = class;
TP00868104 = class(TObject) destructor Destroy; override; end;
TV00868104 = class(TP00868104)
  destructor Destroy; override;
end;
TW00868104_1 = class(TObject)

end;
var dep_0090527C: TW00868104_1;
implementation
destructor TP00868104.Destroy;
begin end;
destructor TV00868104.Destroy;
begin
  if Pointer(Self) = Pointer(dep_0090527C) then begin
dep_0090527C := TW00868104_1(0);
end;
  inherited Destroy;
end;
end.
