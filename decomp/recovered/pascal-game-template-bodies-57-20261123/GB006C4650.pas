unit GB006C4650;
interface
type
TV006C4650 = class(TObject) function sub_006C4650(A: Integer; B: Integer; S0: Integer): Boolean; end;
implementation
function TV006C4650.sub_006C4650(A: Integer; B: Integer; S0: Integer): Boolean;
begin
  Result := (S0 <> 0);
end;
end.
