unit GB006D8834_P1;
interface
var dep_004C6958: TClass;
function sub_006D8834(P: TObject): TObject;
implementation
function sub_006D8834(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_004C6958) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
