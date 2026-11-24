unit GB0052F30C;
interface
type
TV0052F30C = class;
TW0052F30C_1 = class;
TW0052F30C_2 = class;
TV0052F30C = class(TObject)
  F4: TW0052F30C_1;
  F8: TW0052F30C_2;
  destructor Destroy; override;
end;
TW0052F30C_1 = class(TObject)
  procedure dep_0089E1B4;
end;
TW0052F30C_2 = class(TObject)
  procedure dep_0089E1B4;
end;
implementation
procedure TW0052F30C_1.dep_0089E1B4;
begin end;
procedure TW0052F30C_2.dep_0089E1B4;
begin end;
destructor TV0052F30C.Destroy;
begin
  F4.dep_0089E1B4;
  F8.dep_0089E1B4;
  inherited Destroy;
end;
end.
