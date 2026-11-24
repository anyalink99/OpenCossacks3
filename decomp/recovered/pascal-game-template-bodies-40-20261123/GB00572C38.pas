unit GB00572C38;
interface
type
TW00572C38_0 = class;
TV00572C38 = class;
TW00572C38_2 = class;
TW00572C38_3 = class;
TW00572C38_0 = class(TObject)

end;
TP00572C38 = class(TObject) destructor Destroy; override; end;
TV00572C38 = class(TP00572C38)
  Pad0: array[0..27] of Byte;
  F20: TW00572C38_0;
  F24: TW00572C38_2;
  Pad1: array[0..11] of Byte;
  F34: TW00572C38_3;
  destructor Destroy; override;
end;
TW00572C38_2 = class(TObject)

end;
TW00572C38_3 = class(TObject)

end;
implementation
destructor TP00572C38.Destroy;
begin end;
destructor TV00572C38.Destroy;
begin
  F20.Destroy;
  F24.Destroy;
  F34.Destroy;
  inherited Destroy;
end;
end.
