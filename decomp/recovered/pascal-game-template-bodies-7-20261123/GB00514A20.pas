unit GB00514A20;
interface
type
TV00514A20 = class;
TW00514A20 = class;
TV00514A20 = class(TObject)  function dep_004CC3E4: TW00514A20; function sub_00514A20: Integer; end;
TW00514A20 = class(TObject)  function dep_00514A10: Integer; end;
implementation
function TV00514A20.dep_004CC3E4: TW00514A20;
begin Result := nil; end;
function TW00514A20.dep_00514A10: Integer;
begin Result := 0; end;
function TV00514A20.sub_00514A20: Integer;
begin Result := dep_004CC3E4.dep_00514A10; end;
end.
