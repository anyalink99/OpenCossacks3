unit GB00545F44;
interface
type
TW00545F44_0 = class;
TV00545F44 = class;
TW00545F44_0 = class(TObject)

end;
TV00545F44 = class(TObject)
  F4: TW00545F44_0;
  destructor Destroy; override;
end;
implementation
destructor TV00545F44.Destroy;
begin
  F4.Free;
  inherited Destroy;
end;
end.
