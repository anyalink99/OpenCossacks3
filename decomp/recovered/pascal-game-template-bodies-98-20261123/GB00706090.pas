unit GB00706090;
interface
var dep_007C3160: TClass;
type TX = class(TObject)
  function sub_00706090(P: TObject): TObject;
end;
implementation
function TX.sub_00706090(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_007C3160) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
