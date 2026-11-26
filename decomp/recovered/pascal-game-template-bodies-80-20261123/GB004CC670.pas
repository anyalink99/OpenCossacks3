//4CC670 138 OSWScene.sub_004CC670 TX.sub_004CC670
unit GB004CC670;
interface
type
TP = class(TObject)
  procedure dep_008971C4(const N, V: AnsiString);
end;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  function sub_004CC670(P: TP): Boolean;
end;
implementation
procedure TP.dep_008971C4(const N, V: AnsiString); begin end;
function TX.sub_004CC670(P: TP): Boolean;
var S: AnsiString;
begin
  if P <> nil then
  begin
    S := ClassName;
    P.dep_008971C4('ClassName', S);
    P.dep_008971C4('Name', F8);
    Result := True;
  end
  else
    Result := False;
end;
end.
