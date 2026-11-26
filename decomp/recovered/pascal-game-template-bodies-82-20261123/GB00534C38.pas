unit GB00534C38;
interface
type
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_0089E560: TObject;
end;
TA = class(TObject)
  F4: TL;
end;
TX = class(TObject)
  function dep_0052F5A8: Boolean;
  function dep_00534CB4: Boolean;
  function dep_0052F588: TA;
  function sub_00534C38: Boolean;
end;
implementation
function TL.dep_0089E560: TObject; begin Result := nil; end;
function TX.dep_0052F5A8: Boolean; begin Result := False; end;
function TX.dep_00534CB4: Boolean; begin Result := False; end;
function TX.dep_0052F588: TA; begin Result := nil; end;
function TX.sub_00534C38: Boolean;
begin
  Result := False;
  if dep_0052F5A8 and dep_00534CB4 and (dep_0052F588.F4.FC > 0) then begin
    dep_0052F588.F4.dep_0089E560.Free;
    Result := True;
  end;
end;
end.
