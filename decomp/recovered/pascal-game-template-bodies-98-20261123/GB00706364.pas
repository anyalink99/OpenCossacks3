unit GB00706364;
interface
var dep_0080973C: TClass;
type TX = class(TObject)
  function sub_00706364(P: TObject): TObject;
end;
implementation
function TX.sub_00706364(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_0080973C) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
