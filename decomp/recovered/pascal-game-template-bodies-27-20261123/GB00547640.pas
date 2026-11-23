unit GB00547640;
interface
type
TV00547640 = class;
TW00547640_1 = class;
TV00547640 = class(TObject)
  F4: TW00547640_1;
  procedure sub_00547640(A: Integer; B: Integer; S0: Single);
end;
TW00547640_1 = class(TObject)
  procedure dep_00546BDC(P0: Single);
end;
implementation
procedure TW00547640_1.dep_00546BDC(P0: Single);
begin end;
procedure TV00547640.sub_00547640(A: Integer; B: Integer; S0: Single);
begin
  F4.dep_00546BDC(S0);
end;
end.
