unit GB006D875C;
interface
var dep_00885104: TClass;
function sub_006D875C(P: TObject): TObject;
implementation
function sub_006D875C(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_00885104) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
