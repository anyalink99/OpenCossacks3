unit GB00534CB4;
interface
type
TB = class(TObject)
  function dep_0051D504: Pointer;
end;
TA = class(TObject)
  function dep_0052D2B4: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TA;
  function dep_0052F5A8: Boolean;
  function dep_0052F560: TB;
  function sub_00534CB4: Boolean;
end;
implementation
function TB.dep_0051D504: Pointer; begin Result := nil; end;
function TA.dep_0052D2B4: Boolean; begin Result := False; end;
function TX.dep_0052F5A8: Boolean; begin Result := False; end;
function TX.dep_0052F560: TB; begin Result := nil; end;
function TX.sub_00534CB4: Boolean;
begin
  Result := False;
  if dep_0052F5A8 and (dep_0052F560 <> nil) and F20.dep_0052D2B4 and (dep_0052F560.dep_0051D504 <> nil) then
    Result := True;
end;
end.
