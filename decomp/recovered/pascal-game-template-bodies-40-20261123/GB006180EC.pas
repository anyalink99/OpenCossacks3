unit GB006180EC;
interface
type
TW006180EC_0 = class;
TV006180EC = class;
TW006180EC_0 = class(TObject)

end;
TP006180EC = class(TObject) destructor Destroy; override; end;
TV006180EC = class(TP006180EC)
  Pad0: array[0..27] of Byte;
  F20: TW006180EC_0;
  destructor Destroy; override;
end;
implementation
destructor TP006180EC.Destroy;
begin end;
destructor TV006180EC.Destroy;
begin
  F20.Destroy;
  inherited Destroy;
end;
end.
