unit GB004EA80C;
interface
type
TV004EA80C = class;
TW004EA80C = class;
TV004EA80C = class(TObject)  function dep_004EA8F4: TW004EA80C; function sub_004EA80C: Integer; end;
TW004EA80C = class(TObject)  function dep_004354FC: Integer; end;
implementation
function TV004EA80C.dep_004EA8F4: TW004EA80C;
begin Result := nil; end;
function TW004EA80C.dep_004354FC: Integer;
begin Result := 0; end;
function TV004EA80C.sub_004EA80C: Integer;
begin Result := dep_004EA8F4.dep_004354FC; end;
end.
