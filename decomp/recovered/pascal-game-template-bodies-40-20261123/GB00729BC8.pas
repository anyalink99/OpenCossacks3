unit GB00729BC8;
interface
type
TW00729BC8_0 = class;
TV00729BC8 = class;
TW00729BC8_0 = class(TObject)

end;
TP00729BC8 = class(TObject) destructor Destroy; override; end;
TV00729BC8 = class(TP00729BC8)
  Pad0: array[0..11] of Byte;
  F10: TW00729BC8_0;
  destructor Destroy; override;
end;
implementation
destructor TP00729BC8.Destroy;
begin end;
destructor TV00729BC8.Destroy;
begin
  F10.Free;
  inherited Destroy;
end;
end.
