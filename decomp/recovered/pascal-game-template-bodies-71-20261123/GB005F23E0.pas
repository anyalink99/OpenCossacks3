//sym TV005F23E0.sub_005F23E0
unit GB005F23E0;
interface
type
TVec = record X, Y, Z: Single; end;
TW = class(TObject)
  procedure dep_008971C4(const Name, S: AnsiString);
  procedure dep_00896E90(const Name: AnsiString; B: Boolean);
  procedure dep_0089713C(const Name: AnsiString; F: Single);
  procedure dep_008972DC(const Name: AnsiString; const V: TVec; N: Integer);
end;
TD = class(TObject)
  Pad0: array[0..19] of Byte;
  F18, F1C, F20: Single;
end;
TT = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TVec;
end;
TV005F23E0 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Single;
  F10: TT;
  F14, F18, F1C: Single;
  F20: TD;
  F24: TD;
  F28: Boolean;
  function sub_005F23E0(W: TW): Boolean;
end;
implementation
procedure TW.dep_008971C4(const Name, S: AnsiString); begin end;
procedure TW.dep_00896E90(const Name: AnsiString; B: Boolean); begin end;
procedure TW.dep_0089713C(const Name: AnsiString; F: Single); begin end;
procedure TW.dep_008972DC(const Name: AnsiString; const V: TVec; N: Integer); begin end;
function TV005F23E0.sub_005F23E0(W: TW): Boolean;
begin
  if W <> nil then begin
    W.dep_008971C4('ClassName', ClassName);
    W.dep_008971C4('Name', F8);
    W.dep_00896E90('DampingEnabled', F28);
    W.dep_0089713C('Mass', FC);
    W.dep_0089713C('TurnSpeed', F14);
    W.dep_0089713C('RollSpeed', F18);
    W.dep_0089713C('PitchSpeed', F1C);
    W.dep_0089713C('TranslationDampingConstant', F20.F18);
    W.dep_0089713C('TranslationDampingLinear', F20.F1C);
    W.dep_0089713C('TranslationDampingQuadratic', F20.F20);
    W.dep_0089713C('RotationDampingConstant', F24.F18);
    W.dep_0089713C('RotationDampingLinear', F24.F1C);
    W.dep_0089713C('RotationDampingQuadratic', F24.F20);
    W.dep_008972DC('TranslationSpeed', F10.F1C, 4);
    Result := True;
  end else
    Result := False;
end;
end.
