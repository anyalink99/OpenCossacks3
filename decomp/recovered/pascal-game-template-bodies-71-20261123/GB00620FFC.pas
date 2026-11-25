unit GB00620FFC;
interface
type
TN = class(TObject)
  procedure dep_008971C4(const Name, V: AnsiString);
  procedure dep_0089713C(const Name: AnsiString; V: Single);
  procedure dep_008970B0(const Name: AnsiString; V: Integer);
  procedure dep_00896E90(const Name: AnsiString; V: Boolean);
end;
TV00620FFC = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Integer;
  F1C: Single;
  F20: Single;
  F24: Integer;
  Pad0: array[0..7] of Byte;
  F30: Integer;
  F34: Single;
  F38: Single;
  F3C: Single;
  F40: Single;
  F44: Single;
  F48: Boolean;
  F49: Boolean;
  F4A: Boolean;
  function sub_00620FFC(N: TN): Boolean;
end;
implementation
procedure TN.dep_008971C4(const Name, V: AnsiString); begin end;
procedure TN.dep_0089713C(const Name: AnsiString; V: Single); begin end;
procedure TN.dep_008970B0(const Name: AnsiString; V: Integer); begin end;
procedure TN.dep_00896E90(const Name: AnsiString; V: Boolean); begin end;
function TV00620FFC.sub_00620FFC(N: TN): Boolean;
begin
  Result := False;
  if N <> nil then begin
    N.dep_008971C4('ClassName', ClassName);
    N.dep_008971C4('Name', F8);
    N.dep_0089713C('Speed', FC);
    N.dep_0089713C('Deceleration', F10);
    N.dep_0089713C('VSpeed', F14);
    N.dep_008970B0('VSpeedSign', F18);
    N.dep_0089713C('VDeceleration', F1C);
    N.dep_0089713C('Height', F20);
    N.dep_008970B0('HSign', F24);
    N.dep_0089713C('ProgressDeltaTime', F38);
    N.dep_0089713C('Gravity', F3C);
    N.dep_0089713C('EnergyLoss', F40);
    N.dep_0089713C('RotationSpeed', F44);
    N.dep_00896E90('Rotate', F48);
    N.dep_00896E90('Enabled', F49);
    N.dep_00896E90('FreeWhenDone', F4A);
    N.dep_0089713C('DeltaTime', F34);
    Result := True;
  end;
end;
end.
