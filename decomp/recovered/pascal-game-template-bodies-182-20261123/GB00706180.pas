unit GB00706180;
interface
var dep_00789980: TClass;
type TX = class(TObject)
  function sub_00706180(P: TObject): TObject;
end;
implementation
function TX.sub_00706180(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_00789980) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
