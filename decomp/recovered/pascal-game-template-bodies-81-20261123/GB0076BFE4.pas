unit GB0076BFE4;
interface
type
TN = class(TObject)
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TN;
end;
TX = class(TObject)
  function sub_0076BFE4(P: TN; V: TN): Boolean;
end;
implementation
function TN.dep_004C9D90: Integer; begin Result := 0; end;
function TN.dep_004C9D70(I: Integer): TN; begin Result := nil; end;
function TX.sub_0076BFE4(P: TN; V: TN): Boolean;
var I: Integer;
begin
  Result := False;
  for I := 0 to P.dep_004C9D90 - 1 do
  begin
    if P.dep_004C9D70(I) = V then
      Result := True
    else
      Result := sub_0076BFE4(P.dep_004C9D70(I), V);
    if Result then Exit;
  end;
end;
end.
