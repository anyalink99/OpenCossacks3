unit GB005415A8;
interface
type
TV005415A8 = class;
TW005415A8_1 = class;
TV005415A8 = class(TObject)
  F4: TW005415A8_1;
  destructor Destroy; override;
end;
TW005415A8_1 = class(TObject)
  procedure dep_0089E1B4;
end;
implementation
procedure TW005415A8_1.dep_0089E1B4;
begin end;
destructor TV005415A8.Destroy;
begin
  F4.dep_0089E1B4;
  inherited Destroy;
end;
end.
