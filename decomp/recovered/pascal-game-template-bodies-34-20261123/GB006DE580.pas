unit GB006DE580;
interface
type
TW006DE580_0 = class;
TW006DE580_0 = class(TObject)

end;
TV006DE580 = class(TObject) function sub_006DE580(A: Integer; B: Integer; S0: TW006DE580_0): Boolean; end;
function dep_006D887C(P0: TObject): Integer;
implementation
function dep_006D887C(P0: TObject): Integer;
begin Result := 0; end;
function TV006DE580.sub_006DE580(A: Integer; B: Integer; S0: TW006DE580_0): Boolean;
begin
  if (S0 = nil) or (dep_006D887C(S0) = 0) then begin
Result := False;
end else begin
Result := True;
end;
end;
end.
