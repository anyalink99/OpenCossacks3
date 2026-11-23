unit GB00597F44;
interface
type
TV00597F44 = class;
TV00597F44 = class(TObject)  function dep_00597FBC: Integer; function sub_00597F44: Integer; end;
implementation
function TV00597F44.dep_00597FBC: Integer;
begin Result := 0; end;
function TV00597F44.sub_00597F44: Integer;
begin Result := dep_00597FBC - 1; end;
end.
