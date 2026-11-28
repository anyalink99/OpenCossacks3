unit GB006D88C4;
interface
var dep_00894DBC: TClass;
function sub_006D88C4(P: TObject): TObject;
implementation
function sub_006D88C4(P: TObject): TObject;
begin
  try
    Result := P;
    if not (Result is dep_00894DBC) then Result := nil;
  except
    Result := nil;
  end;
end;
end.
