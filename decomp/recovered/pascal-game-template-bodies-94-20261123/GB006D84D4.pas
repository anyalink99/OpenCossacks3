unit GB006D84D4;
interface
type
TW = class(TObject)
  procedure dep_008971C4(const N, V: AnsiString);
  procedure dep_00896E90(const N: AnsiString; V: Boolean);
end;
TX = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: AnsiString;
  Pad1: array[0..$18-$C-1] of Byte;
  F18: Boolean;
  function dep_006D7FBC: AnsiString;
  function sub_006D84D4(W: TW): Boolean;
end;
implementation
procedure TW.dep_008971C4(const N, V: AnsiString); begin end;
procedure TW.dep_00896E90(const N: AnsiString; V: Boolean); begin end;
function TX.dep_006D7FBC: AnsiString; begin end;
function TX.sub_006D84D4(W: TW): Boolean;
begin
  if W <> nil then begin
    W.dep_008971C4('ClassName', ClassName);
    W.dep_008971C4('Name', F8);
    W.dep_008971C4('MaterialName', dep_006D7FBC);
    W.dep_00896E90('Visible', F18);
    Result := True;
  end else Result := False;
end;
end.
