unit GB00614938;
interface
type
TW00614938_0 = class;
TV00614938 = class;
TW00614938_0 = class(TObject)

end;
TP00614938 = class(TObject) destructor Destroy; override; end;
TV00614938 = class(TP00614938)
  Pad0: array[0..11] of Byte;
  F10: TW00614938_0;
  destructor Destroy; override;
end;
implementation
destructor TP00614938.Destroy;
begin end;
destructor TV00614938.Destroy;
begin
  F10.Free;
  inherited Destroy;
end;
end.
