unit GB006DE55C;
interface
type
TW006DE55C_0 = class;
TW006DE55C_0 = class(TObject)

end;
TV006DE55C = class(TObject) function sub_006DE55C(A: Integer; B: Integer; S0: TW006DE55C_0): Boolean; end;
function dep_006D8834(P0: TObject): Integer;
implementation
function dep_006D8834(P0: TObject): Integer;
begin Result := 0; end;
function TV006DE55C.sub_006DE55C(A: Integer; B: Integer; S0: TW006DE55C_0): Boolean;
begin
  if (S0 = nil) or (dep_006D8834(S0) = 0) then begin
Result := False;
end else begin
Result := True;
end;
end;
end.
