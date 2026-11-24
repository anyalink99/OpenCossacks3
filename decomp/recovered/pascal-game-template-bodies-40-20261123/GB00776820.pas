unit GB00776820;
interface
type
TW00776820_0 = class;
TV00776820 = class;
TW00776820_0 = class(TObject)

end;
TP00776820 = class(TObject) destructor Destroy; override; end;
TV00776820 = class(TP00776820)
  Pad0: array[0..187] of Byte;
  FC0: TW00776820_0;
  destructor Destroy; override;
end;
implementation
destructor TP00776820.Destroy;
begin end;
destructor TV00776820.Destroy;
begin
  FC0.Free;
  inherited Destroy;
end;
end.
