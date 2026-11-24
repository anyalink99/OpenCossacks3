unit GB008E906C;
interface
type
TV008E906C = class;
TW008E906C_1 = class;
TV008E906C = class(TObject)
  F4: TW008E906C_1;
  function sub_008E906C: Integer;
end;
TW008E906C_1 = class(TObject)
  function dep_0089909C: Integer;
  function dep_008990A4(P0: Integer): Integer;
end;
function dep_008959F8(P0: Integer; const P1: AnsiString): Integer;
implementation
function TW008E906C_1.dep_0089909C: Integer;
begin Result := 0; end;
function TW008E906C_1.dep_008990A4(P0: Integer): Integer;
begin Result := 0; end;
function dep_008959F8(P0: Integer; const P1: AnsiString): Integer;
begin Result := 0; end;
function TV008E906C.sub_008E906C: Integer;
var L0: Integer;
begin
  L0 := 0;
  if F4.dep_0089909C <> 0 then begin
L0 := dep_008959F8(F4.dep_008990A4(0), 'engine.static');
end;
  Result := L0;
end;
end.
