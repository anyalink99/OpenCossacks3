unit GB006BE384;
interface
type
TV006BE384 = class(TObject) function sub_006BE384(A: Integer; B: Integer; S0: Integer): Integer; end;
implementation
function TV006BE384.sub_006BE384(A: Integer; B: Integer; S0: Integer): Integer;
begin
  Result := ((A and S0) or (B and (not S0)));
end;
end.
