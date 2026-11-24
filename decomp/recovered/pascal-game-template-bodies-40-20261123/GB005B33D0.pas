unit GB005B33D0;
interface
type
TV005B33D0 = class;
TW005B33D0_1 = class;
TW005B33D0_2 = class;
TV005B33D0 = class(TObject)
  F4: TW005B33D0_1;
  F8: TW005B33D0_2;
  destructor Destroy; override;
end;
TW005B33D0_1 = class(TObject)
  procedure dep_0089E1B4;
end;
TW005B33D0_2 = class(TObject)
  procedure dep_0089E1B4;
end;
implementation
procedure TW005B33D0_1.dep_0089E1B4;
begin end;
procedure TW005B33D0_2.dep_0089E1B4;
begin end;
destructor TV005B33D0.Destroy;
begin
  F4.dep_0089E1B4;
  F8.dep_0089E1B4;
  inherited Destroy;
end;
end.
