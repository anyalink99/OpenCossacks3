unit GB008E913C;
interface
type
TV008E913C = class;
TW008E913C_1 = class;
TV008E913C = class(TObject)
  F4: TW008E913C_1;
  function sub_008E913C: Integer;
end;
TW008E913C_1 = class(TObject)
  function dep_0089909C: Integer;
  function dep_008990A4(P0: Integer): Integer;
end;
function dep_008959F8(P0: Integer; const P1: AnsiString): Integer;
implementation
function TW008E913C_1.dep_0089909C: Integer;
begin Result := 0; end;
function TW008E913C_1.dep_008990A4(P0: Integer): Integer;
begin Result := 0; end;
function dep_008959F8(P0: Integer; const P1: AnsiString): Integer;
begin Result := 0; end;
function TV008E913C.sub_008E913C: Integer;
var L0: Integer;
begin
  L0 := 0;
  if F4.dep_0089909C <> 0 then begin
L0 := dep_008959F8(F4.dep_008990A4(0), 'resource.static');
end;
  Result := L0;
end;
end.
