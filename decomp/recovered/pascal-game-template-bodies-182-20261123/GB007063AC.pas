unit GB007063AC;
interface
var dep_007E4138: TClass;
type TX = class(TObject)
  function sub_007063AC(P: TObject): TObject;
end;
implementation
function TX.sub_007063AC(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_007E4138) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
