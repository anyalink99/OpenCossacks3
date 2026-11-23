unit GB0050FCBC;
interface
type
TW0050FCBC_0 = class;
TW0050FCBC_0 = class(TObject)
  procedure dep_0050FC34(P0: TObject);
  procedure dep_0050FCA0(P0: Single);
end;
TV0050FCBC = class(TObject) procedure sub_0050FCBC(A: TW0050FCBC_0; B: Integer; S0: Single); end;
implementation
procedure TW0050FCBC_0.dep_0050FC34(P0: TObject);
begin end;
procedure TW0050FCBC_0.dep_0050FCA0(P0: Single);
begin end;
procedure TV0050FCBC.sub_0050FCBC(A: TW0050FCBC_0; B: Integer; S0: Single);
begin
  A.dep_0050FC34(Self);
  A.dep_0050FCA0(S0);
end;
end.
