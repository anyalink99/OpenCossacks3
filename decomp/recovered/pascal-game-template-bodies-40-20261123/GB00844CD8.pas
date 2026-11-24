unit GB00844CD8;
interface
type
TW00844CD8_0 = class;
TV00844CD8 = class;
TW00844CD8_0 = class(TObject)

end;
TP00844CD8 = class(TObject) destructor Destroy; override; end;
TV00844CD8 = class(TP00844CD8)
  Pad0: array[0..19] of Byte;
  F18: TW00844CD8_0;
  destructor Destroy; override;
end;
implementation
destructor TP00844CD8.Destroy;
begin end;
destructor TV00844CD8.Destroy;
begin
  F18.Destroy;
  inherited Destroy;
end;
end.
