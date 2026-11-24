unit GB00545FB8;
interface
type
TV00545FB8 = class;
TW00545FB8_1 = class;
TV00545FB8 = class(TObject)
  F4: TW00545FB8_1;
  destructor Destroy; override;
end;
TW00545FB8_1 = class(TObject)
  procedure dep_0089E1B4;
end;
implementation
procedure TW00545FB8_1.dep_0089E1B4;
begin end;
destructor TV00545FB8.Destroy;
begin
  F4.dep_0089E1B4;
  inherited Destroy;
end;
end.
