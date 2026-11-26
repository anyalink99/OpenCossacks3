unit GB00567E5C;
interface
type
TX = class(TObject)
  function dep_00568070(const S: AnsiString): Integer;
  function dep_00567E34(I: Integer): TObject;
  function sub_00567E5C(S: AnsiString): TObject;
end;
implementation
function TX.dep_00568070(const S: AnsiString): Integer; begin Result := 0; end;
function TX.dep_00567E34(I: Integer): TObject; begin Result := nil; end;
function TX.sub_00567E5C(S: AnsiString): TObject;
var I: Integer;
begin
  I := dep_00568070(S);
  if I >= 0 then Result := dep_00567E34(I) else Result := nil;
end;
end.
