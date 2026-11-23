unit GB006BE398;
interface
type
TV006BE398 = class(TObject) function sub_006BE398(A: Integer; B: Integer; S0: Integer): Integer; end;
implementation
function TV006BE398.sub_006BE398(A: Integer; B: Integer; S0: Integer): Integer;
begin
  Result := (((not S0) or A) xor B);
end;
end.
