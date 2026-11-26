unit GB0061408C;
interface
type
TW = class(TObject)
  procedure dep_008971C4(const N: AnsiString; const V: AnsiString);
  procedure dep_0089713C(const N: AnsiString; V: Single);
end;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Single;
  F10: AnsiString;
  F14: AnsiString;
  function sub_0061408C(W: TW): Boolean;
end;
implementation
procedure TW.dep_008971C4(const N: AnsiString; const V: AnsiString); begin end;
procedure TW.dep_0089713C(const N: AnsiString; V: Single); begin end;
function TX.sub_0061408C(W: TW): Boolean;
begin
  Result := False;
  if W <> nil then begin
    W.dep_008971C4('ClassName', ClassName);
    W.dep_008971C4('Name', F8);
    W.dep_008971C4('PlayerRace', F10);
    W.dep_008971C4('PlayerName', F14);
    W.dep_0089713C('TimeOut', FC);
    Result := True;
  end;
end;
end.
