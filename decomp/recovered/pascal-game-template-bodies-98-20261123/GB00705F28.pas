unit GB00705F28;
interface
var dep_005E0800: TClass;
type TX = class(TObject)
  function sub_00705F28(P: TObject): TObject;
end;
implementation
function TX.sub_00705F28(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_005E0800) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
