unit GB00621BC0;
interface
type
TW = class(TObject)
  procedure dep_008971C4(const N: AnsiString; const V: AnsiString);
  procedure dep_0089713C(const N: AnsiString; V: Single);
  procedure dep_00896E90(const N: AnsiString; V: Boolean);
end;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Boolean;
  function sub_00621BC0(W: TW): Boolean;
end;
implementation
procedure TW.dep_008971C4(const N: AnsiString; const V: AnsiString); begin end;
procedure TW.dep_0089713C(const N: AnsiString; V: Single); begin end;
procedure TW.dep_00896E90(const N: AnsiString; V: Boolean); begin end;
function TX.sub_00621BC0(W: TW): Boolean;
begin
  Result := False;
  if W <> nil then begin
    W.dep_008971C4('ClassName', ClassName);
    W.dep_008971C4('Name', F8);
    W.dep_0089713C('TurnAngle', FC);
    W.dep_0089713C('CurrentAngle', F10);
    W.dep_0089713C('TimeInterval', F14);
    W.dep_00896E90('Enabled', F18);
    Result := True;
  end;
end;
end.
