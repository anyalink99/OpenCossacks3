unit GB00705EE0;
interface
var dep_005E06F0: TClass;
type TX = class(TObject)
  function sub_00705EE0(P: TObject): TObject;
end;
implementation
function TX.sub_00705EE0(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_005E06F0) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
