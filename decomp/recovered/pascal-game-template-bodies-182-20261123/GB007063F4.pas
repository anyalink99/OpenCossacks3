unit GB007063F4;
interface
var dep_005603CC: TClass;
type TX = class(TObject)
  function sub_007063F4(P: TObject): TObject;
end;
implementation
function TX.sub_007063F4(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_005603CC) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
