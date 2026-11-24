unit GB004A1944;
interface
type
TW004A1944_0 = class;
TV004A1944 = class;
TW004A1944_0 = class(TObject)

end;
TV004A1944 = class(TObject)
  F4: TW004A1944_0;
  destructor Destroy; override;
end;
implementation
destructor TV004A1944.Destroy;
begin
  F4.Free;
  inherited Destroy;
end;
end.
