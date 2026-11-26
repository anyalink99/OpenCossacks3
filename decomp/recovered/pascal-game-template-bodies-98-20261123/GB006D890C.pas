unit GB006D890C;
interface
var dep_004C6550: TClass;
function sub_006D890C(P: TObject): TObject;
implementation
function sub_006D890C(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_004C6550) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
