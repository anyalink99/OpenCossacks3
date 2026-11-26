unit GB008CB8CC;
interface
type
TQ = class(TObject)
  procedure dep_00479174;
  procedure dep_008CA088(D: Double);
  procedure dep_008CA0C8(D: Double);
end;
TX = class(TObject)
  function dep_008CB514: Boolean;
  procedure dep_008CB844(B: Boolean);
  procedure ActionEvaluateScriptExecute(Sender: TObject);
end;
function dep_008C9798: TQ;
implementation
procedure TQ.dep_00479174; begin end;
procedure TQ.dep_008CA088(D: Double); begin end;
procedure TQ.dep_008CA0C8(D: Double); begin end;
function TX.dep_008CB514: Boolean; begin Result := False; end;
procedure TX.dep_008CB844(B: Boolean); begin end;
function dep_008C9798: TQ; begin Result := nil; end;
procedure TX.ActionEvaluateScriptExecute(Sender: TObject);
begin
  if not dep_008CB514 then begin
    dep_008CB844(False);
    dep_008C9798.dep_00479174;
    dep_008C9798.dep_008CA088(0);
    dep_008C9798.dep_008CA0C8(0);
    dep_008CB844(True);
  end;
end;
end.
