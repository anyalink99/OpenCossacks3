unit GB00543394;
interface
type
TW00543394_0 = class;
TV00543394 = class;
TW00543394_2 = class;
TW00543394_0 = class(TObject)

end;
TV00543394 = class(TObject)
  F4: TW00543394_2;
  F8: TW00543394_0;
  destructor Destroy; override;
end;
TW00543394_2 = class(TObject)

end;
implementation
destructor TV00543394.Destroy;
begin
  F8.Destroy;
  F4.Destroy;
  inherited Destroy;
end;
end.
