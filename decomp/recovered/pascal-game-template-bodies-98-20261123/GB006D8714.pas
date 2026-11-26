unit GB006D8714;
interface
var dep_00887D14: TClass;
function sub_006D8714(P: TObject): TObject;
implementation
function sub_006D8714(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_00887D14) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
