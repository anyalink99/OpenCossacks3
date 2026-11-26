unit GB004A1FC8;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TOSWZipReader = class(TP)
  F4: TObject;
  F8: TObject;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
destructor TOSWZipReader.Destroy;
begin
  if F4 <> nil then F4.Free;
  if F8 <> nil then F8.Free;
  inherited Destroy;
end;
end.
