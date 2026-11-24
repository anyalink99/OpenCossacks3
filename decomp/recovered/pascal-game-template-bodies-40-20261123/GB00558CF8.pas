unit GB00558CF8;
interface
type
TW00558CF8_0 = class;
TV00558CF8 = class;
TW00558CF8_0 = class(TObject)

end;
TP00558CF8 = class(TObject) destructor Destroy; override; end;
TV00558CF8 = class(TP00558CF8)
  Pad0: array[0..47] of Byte;
  F34: TW00558CF8_0;
  destructor Destroy; override;
end;
implementation
destructor TP00558CF8.Destroy;
begin end;
destructor TV00558CF8.Destroy;
begin
  F34.Free;
  inherited Destroy;
end;
end.
