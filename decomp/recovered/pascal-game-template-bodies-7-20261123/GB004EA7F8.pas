unit GB004EA7F8;
interface
type
TV004EA7F8 = class;
TW004EA7F8 = class;
TV004EA7F8 = class(TObject)  function dep_004EA8F4: TW004EA7F8; function sub_004EA7F8: Integer; end;
TW004EA7F8 = class(TObject)  function dep_00435514: Integer; end;
implementation
function TV004EA7F8.dep_004EA8F4: TW004EA7F8;
begin Result := nil; end;
function TW004EA7F8.dep_00435514: Integer;
begin Result := 0; end;
function TV004EA7F8.sub_004EA7F8: Integer;
begin Result := dep_004EA8F4.dep_00435514; end;
end.
