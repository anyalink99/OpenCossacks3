unit GB006D87A4;
interface
var dep_005F13DC: TClass;
function sub_006D87A4(P: TObject): TObject;
implementation
function sub_006D87A4(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_005F13DC) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
