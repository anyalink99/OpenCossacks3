unit GB00534BD8;
interface
type
TP = class(TObject) public
  F4: Integer;
end;
TQ = class(TObject) public
  F4: Integer;
  function dep_0052F344(P: TP): TP;
end;
TR = class(TObject)
  function dep_0052C7C4(A: TObject; B: Integer): Boolean;
end;
TS = class(TObject) public
  FPad: array[0..$1B] of Byte; F20: TR;
  function dep_0052F5A8: Boolean;
  function dep_0052F588: TQ;
  function dep_0052F560: TObject;
  function sub_00534BD8(P: TP): Boolean;
end;
function dep_0089DFCC(I: Integer): TP;
implementation
function TQ.dep_0052F344(P: TP): TP; begin Result := nil; end;
function TR.dep_0052C7C4(A: TObject; B: Integer): Boolean; begin Result := False; end;
function TS.dep_0052F5A8: Boolean; begin Result := False; end;
function TS.dep_0052F588: TQ; begin Result := nil; end;
function TS.dep_0052F560: TObject; begin Result := nil; end;
function dep_0089DFCC(I: Integer): TP; begin Result := nil; end;
function TS.sub_00534BD8(P: TP): Boolean;
begin
  Result := False;
  if dep_0052F5A8 then begin
    if P = nil then P := dep_0089DFCC(dep_0052F588.F4)
    else P := dep_0052F588.dep_0052F344(P);
    if P <> nil then
      if F20.dep_0052C7C4(dep_0052F560, P.F4) then Result := True;
  end;
end;
end.
