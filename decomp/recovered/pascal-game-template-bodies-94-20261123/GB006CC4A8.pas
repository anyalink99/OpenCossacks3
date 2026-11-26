unit GB006CC4A8;
interface
type
TW = class(TObject)
  procedure dep_008971C4(const N: AnsiString; const V: AnsiString);
  procedure dep_00896E90(const N: AnsiString; V: Boolean);
end;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Boolean;
  Pad0: array[0..2] of Byte;
  F10: Boolean;
  F11: Boolean;
  F12: Boolean;
  F13: Boolean;
  F14: Boolean;
  F15: Boolean;
  function sub_006CC4A8(W: TW): Boolean;
end;
implementation
procedure TW.dep_008971C4(const N: AnsiString; const V: AnsiString); begin end;
procedure TW.dep_00896E90(const N: AnsiString; V: Boolean); begin end;
function TX.sub_006CC4A8(W: TW): Boolean;
begin
  if W <> nil then begin
    W.dep_008971C4('ClassName', ClassName);
    W.dep_008971C4('Name', F8);
    W.dep_00896E90('ZWrite', F10);
    W.dep_00896E90('ZTest', F12);
    W.dep_00896E90('ColorBuffer', F14);
    W.dep_00896E90('NoColorBuffer', F15);
    W.dep_00896E90('Deferred', FC);
    Result := True;
  end else
    Result := False;
end;
end.
