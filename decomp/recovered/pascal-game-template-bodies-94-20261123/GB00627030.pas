unit GB00627030;
interface
type
TV = record X, Y, Z: Single; end;
TW = class(TObject)
  procedure dep_008971C4(const N, V: AnsiString);
  procedure dep_00897600(const N: AnsiString; const V: TV; C: Integer);
  procedure dep_0089713C(const N: AnsiString; V: Single);
end;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: TV;
  F18: TV;
  F24: Single;
  F28: Single;
  function sub_00627030(P: TW): Boolean;
end;
implementation
procedure TW.dep_008971C4(const N, V: AnsiString); begin end;
procedure TW.dep_00897600(const N: AnsiString; const V: TV; C: Integer); begin end;
procedure TW.dep_0089713C(const N: AnsiString; V: Single); begin end;
function TX.sub_00627030(P: TW): Boolean;
begin
  Result := False;
  if P <> nil then begin
    P.dep_008971C4('ClassName', ClassName);
    P.dep_008971C4('Name', F8);
    P.dep_00897600('Velocity', FC, 3);
    P.dep_00897600('Gravity', F18, 3);
    P.dep_0089713C('Time', F24);
    P.dep_0089713C('SpeedFactor', F28);
    Result := True;
  end;
end;
end.
