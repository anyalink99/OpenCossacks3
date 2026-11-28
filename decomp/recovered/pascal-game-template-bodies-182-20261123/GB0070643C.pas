unit GB0070643C;
interface
var dep_00894DBC: TClass;
type TX = class(TObject)
  function sub_0070643C(P: TObject): TObject;
end;
implementation
function TX.sub_0070643C(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_00894DBC) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
