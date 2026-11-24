unit GB005460BC;
interface
type
TW005460BC_0 = class;
TV005460BC = class;
TW005460BC_2 = class;
TW005460BC_3 = class;
TW005460BC_0 = class(TObject)

end;
TV005460BC = class(TObject)
  F4: TW005460BC_0;
  F8: TW005460BC_2;
  FC: TW005460BC_3;
  destructor Destroy; override;
end;
TW005460BC_2 = class(TObject)

end;
TW005460BC_3 = class(TObject)
  procedure dep_0089E1B4;
end;
implementation
procedure TW005460BC_3.dep_0089E1B4;
begin end;
destructor TV005460BC.Destroy;
begin
  F4.Destroy;
  F8.Destroy;
  FC.dep_0089E1B4;
  inherited Destroy;
end;
end.
