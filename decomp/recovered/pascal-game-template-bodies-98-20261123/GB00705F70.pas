unit GB00705F70;
interface
var dep_005E05F8: TClass;
type TX = class(TObject)
  function sub_00705F70(P: TObject): TObject;
end;
implementation
function TX.sub_00705F70(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_005E05F8) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
