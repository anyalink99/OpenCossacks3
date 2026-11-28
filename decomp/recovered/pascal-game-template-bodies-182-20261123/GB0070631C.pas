unit GB0070631C;
interface
var dep_007664A0: TClass;
type TX = class(TObject)
  function sub_0070631C(P: TObject): TObject;
end;
implementation
function TX.sub_0070631C(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_007664A0) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
