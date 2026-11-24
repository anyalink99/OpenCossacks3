unit GB00545C58;
interface
type
TV00545C58 = class;
TW00545C58_1 = class;
TV00545C58 = class(TObject)
  F4: TW00545C58_1;
  destructor Destroy; override;
end;
TW00545C58_1 = class(TObject)
  procedure dep_0089E1B4;
end;
implementation
procedure TW00545C58_1.dep_0089E1B4;
begin end;
destructor TV00545C58.Destroy;
begin
  F4.dep_0089E1B4;
  inherited Destroy;
end;
end.
