unit GB00597E10;
interface
type
TV00597E10 = class(TObject)
  function dep_00597E0C: Integer;
  function dep_00597FBC: Integer;
  function dep_00597F88: Byte;
  function dep_00597F44: Integer;
  function dep_00597F2C: Integer;
  function sub_00597E10: Integer;
end;
implementation
function TV00597E10.dep_00597E0C: Integer;
begin Result := 0; end;
function TV00597E10.dep_00597FBC: Integer;
begin Result := 0; end;
function TV00597E10.dep_00597F88: Byte;
begin Result := 0; end;
function TV00597E10.dep_00597F44: Integer;
begin Result := 0; end;
function TV00597E10.dep_00597F2C: Integer;
begin Result := 0; end;
function TV00597E10.sub_00597E10: Integer;
var R: Integer;
begin
  if (dep_00597E0C >= 0) and (dep_00597E0C < dep_00597FBC) then begin
    case dep_00597F88 of
      0, 1: begin
        R := dep_00597E0C + 1;
        if R >= dep_00597FBC then R := dep_00597F44;
      end;
      2: begin
        R := dep_00597E0C + 1;
        if R > dep_00597F44 then R := dep_00597F2C;
      end;
      3: begin
        R := dep_00597E0C + 1;
        if R > dep_00597F44 then R := dep_00597F44 - 1;
        if R < dep_00597F2C then R := dep_00597F2C;
      end;
      4: begin
        R := dep_00597E0C - 1;
        if R < dep_00597F2C then R := dep_00597F2C + 1;
        if R > dep_00597F44 then R := dep_00597F44;
      end;
    end;
  end else
    R := 0;
  Result := R;
end;
end.
