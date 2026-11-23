unit GB005D70D0;
interface
type
TV005D70D0 = class;
TV005D70D0 = class(TObject)  function dep_005D715C(const S: AnsiString): Integer; procedure dep_004260DC(I: Integer); procedure sub_005D70D0(const S: AnsiString); end;
implementation
function TV005D70D0.dep_005D715C(const S: AnsiString): Integer;
begin Result := 0; end;
procedure TV005D70D0.dep_004260DC(I: Integer);
begin end;
procedure TV005D70D0.sub_005D70D0(const S: AnsiString);
var I: Integer;
begin I := dep_005D715C(S); if I >= 0 then dep_004260DC(I); end;
end.
