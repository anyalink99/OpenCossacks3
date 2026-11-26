unit GB006D5B34;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Integer;
  F10: Boolean;
  function sub_006D5B34(P: TObject): Boolean;
end;
procedure dep_008971C4(P: TObject; const N, V: AnsiString);
procedure dep_00896E90(P: TObject; const N: AnsiString; V: Boolean);
implementation
procedure dep_008971C4(P: TObject; const N, V: AnsiString); begin end;
procedure dep_00896E90(P: TObject; const N: AnsiString; V: Boolean); begin end;
function TX.sub_006D5B34(P: TObject): Boolean;
var S: AnsiString;
begin
  if P <> nil then begin
    S := ClassName;
    dep_008971C4(P, 'ClassName', S);
    dep_008971C4(P, 'Name', F8);
    dep_00896E90(P, 'FullHierarchy', F10);
    Result := True;
  end else
    Result := False;
end;
end.
