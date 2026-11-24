unit GB0086EE24;
interface
type
TV0086EE24 = class;
TV0086EE24 = class(TObject)
  F4: Byte;
  function sub_0086EE24: Boolean;
end;
implementation
function TV0086EE24.sub_0086EE24: Boolean;
begin
  Result := ((F4 and 1) <> 0);
end;
end.
