unit GB00545CCC;
interface
type
TV00545CCC = class;
TW00545CCC_1 = class;
TV00545CCC = class(TObject)
  F4: TW00545CCC_1;
  destructor Destroy; override;
end;
TW00545CCC_1 = class(TObject)
  procedure dep_0089E1B4;
end;
implementation
procedure TW00545CCC_1.dep_0089E1B4;
begin end;
destructor TV00545CCC.Destroy;
begin
  F4.dep_0089E1B4;
  inherited Destroy;
end;
end.
