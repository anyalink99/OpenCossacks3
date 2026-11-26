unit GB00706048;
interface
var dep_008624FC: TClass;
type TX = class(TObject)
  function sub_00706048(P: TObject): TObject;
end;
implementation
function TX.sub_00706048(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_008624FC) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
