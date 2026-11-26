unit GB00534B78;
interface
type
TI = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TL = class(TObject)
  function dep_0089DFCC: TI;
end;
TM = class(TObject)
  F4: TL;
  function dep_0052F344(P: TI): TI;
end;
TN = class(TObject)
  function dep_0052C7C4(A: Integer; B: Integer): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TN;
  function dep_0052F5A8: Boolean;
  function dep_0052F588: TM;
  function dep_0052F560: Integer;
  function sub_00534B78(P: TI): Boolean;
end;
implementation
function TL.dep_0089DFCC: TI; begin Result := nil; end;
function TM.dep_0052F344(P: TI): TI; begin Result := nil; end;
function TN.dep_0052C7C4(A: Integer; B: Integer): Boolean; begin Result := False; end;
function TX.dep_0052F5A8: Boolean; begin Result := False; end;
function TX.dep_0052F588: TM; begin Result := nil; end;
function TX.dep_0052F560: Integer; begin Result := 0; end;
function TX.sub_00534B78(P: TI): Boolean;
begin
  Result := False;
  if dep_0052F5A8 then begin
    if P = nil then
      P := dep_0052F588.F4.dep_0089DFCC
    else
      P := dep_0052F588.dep_0052F344(P);
    if P <> nil then
      if F20.dep_0052C7C4(dep_0052F560, P.F8) then
        Result := True;
  end;
end;
end.
