unit GB00573A88;
interface
type
TV00573A88 = class;
TW00573A88 = class;
TV00573A88 = class(TObject)  function dep_00573968: TW00573A88; procedure sub_00573A88(Value: Boolean); end;
TW00573A88 = class(TObject)  procedure dep_00567A88(Value: Boolean); end;
implementation
function TV00573A88.dep_00573968: TW00573A88;
begin Result := nil; end;
procedure TW00573A88.dep_00567A88(Value: Boolean);
begin end;
procedure TV00573A88.sub_00573A88(Value: Boolean);
begin if dep_00573968 <> nil then dep_00573968.dep_00567A88(Value); end;
end.
