unit GB00534328;
interface
type
TR = class(TObject)
  function dep_00529EA4(A: TObject; B: TObject): Boolean;
  function dep_00529F3C(A: TObject; B: Integer): Boolean;
end;
TA = class(TObject)
  function dep_0051F254: Boolean;
end;
TS = class(TObject) public
  FPad: array[0..$1B] of Byte; F20: TR; F24: Integer; F28: Integer;
  function dep_0052F5A8: Boolean;
  function dep_0052F560: TObject;
  function dep_00530D0C(B: TObject; A: TA): Boolean;
  function sub_00534328(A: TA; B: TObject): Boolean;
end;
implementation
function TR.dep_00529EA4(A: TObject; B: TObject): Boolean; begin Result := False; end;
function TR.dep_00529F3C(A: TObject; B: Integer): Boolean; begin Result := False; end;
function TA.dep_0051F254: Boolean; begin Result := False; end;
function TS.dep_0052F5A8: Boolean; begin Result := False; end;
function TS.dep_0052F560: TObject; begin Result := nil; end;
function TS.dep_00530D0C(B: TObject; A: TA): Boolean; begin Result := False; end;
function TS.sub_00534328(A: TA; B: TObject): Boolean;
begin
  Result := False;
  if dep_0052F5A8 and A.dep_0051F254 and (B <> nil) and F20.dep_00529EA4(dep_0052F560, A)
    and dep_00530D0C(B, A) and F20.dep_00529F3C(dep_0052F560, F28) then Result := True;
end;
end.
