unit GB006D87EC;
interface
var dep_004C66AC: TClass;
function sub_006D87EC(P: TObject): TObject;
implementation
function sub_006D87EC(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_004C66AC) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
