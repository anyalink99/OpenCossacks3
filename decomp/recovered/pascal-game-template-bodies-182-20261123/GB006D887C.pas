unit GB006D887C;
interface
var dep_004C67B0: TClass;
function sub_006D887C(P: TObject): TObject;
implementation
function sub_006D887C(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_004C67B0) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
