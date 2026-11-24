unit GB004A18F8;
interface
type
TV004A18F8 = class;
TP004A18F8 = class(TObject) constructor Create; end;
TV004A18F8 = class(TP004A18F8)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  constructor Create(A: Integer; S0: Integer; S1: Integer);
end;
implementation
constructor TP004A18F8.Create;
begin end;
constructor TV004A18F8.Create(A: Integer; S0: Integer; S1: Integer);
begin
  F4 := A;
  F8 := S1;
  FC := S0;
  inherited Create;
end;
end.
