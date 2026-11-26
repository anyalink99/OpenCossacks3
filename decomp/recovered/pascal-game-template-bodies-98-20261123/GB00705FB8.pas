unit GB00705FB8;
interface
var dep_005E0748: TClass;
type TX = class(TObject)
  function sub_00705FB8(P: TObject): TObject;
end;
implementation
function TX.sub_00705FB8(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_005E0748) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
