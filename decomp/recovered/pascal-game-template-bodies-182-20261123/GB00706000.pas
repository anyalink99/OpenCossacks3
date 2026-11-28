unit GB00706000;
interface
var dep_0086245C: TClass;
type TX = class(TObject)
  function sub_00706000(P: TObject): TObject;
end;
implementation
function TX.sub_00706000(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_0086245C) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
