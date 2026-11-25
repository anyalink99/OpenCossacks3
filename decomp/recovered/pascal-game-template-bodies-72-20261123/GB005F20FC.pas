unit GB005F20FC;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TR = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
  function dep_00896B1C(const Name: AnsiString; Def: Single): Single;
  function dep_00896CD4(const Name: AnsiString; const Def: TVec4; N: Integer): TVec4;
end;
TWD = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Single;
  F1C: Single;
  F20: Single;
end;
TW10 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TVec4;
end;
TV005F20FC = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Single;
  F10: TW10;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: TWD;
  F24: TWD;
  F28: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure SetName(const S: AnsiString); virtual;
  function sub_005F20FC(R: TR): Boolean;
end;
implementation
function TR.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TR.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
function TR.dep_00896B1C(const Name: AnsiString; Def: Single): Single; begin Result := 0; end;
function TR.dep_00896CD4(const Name: AnsiString; const Def: TVec4; N: Integer): TVec4; begin Result.X := 0; end;
procedure TV005F20FC.V0; begin end;
procedure TV005F20FC.V1; begin end;
procedure TV005F20FC.V2; begin end;
procedure TV005F20FC.SetName(const S: AnsiString); begin end;
function TV005F20FC.sub_005F20FC(R: TR): Boolean;
begin
  if R <> nil then begin
    SetName(R.dep_00896BAC('Name', F8));
    F28 := R.dep_008967B4('DampingEnabled', F28);
    FC := R.dep_00896B1C('Mass', FC);
    F14 := R.dep_00896B1C('TurnSpeed', F14);
    F18 := R.dep_00896B1C('RollSpeed', F18);
    F1C := R.dep_00896B1C('PitchSpeed', F1C);
    F20.F18 := R.dep_00896B1C('TranslationDampingConstant', F20.F18);
    F20.F1C := R.dep_00896B1C('TranslationDampingLinear', F20.F1C);
    F20.F20 := R.dep_00896B1C('TranslationDampingQuadratic', F20.F20);
    F24.F18 := R.dep_00896B1C('RotationDampingConstant', F24.F18);
    F24.F1C := R.dep_00896B1C('RotationDampingLinear', F24.F1C);
    F24.F20 := R.dep_00896B1C('RotationDampingQuadratic', F24.F20);
    F10.F1C := R.dep_00896CD4('TranslationSpeed', F10.F1C, 4);
    Result := True;
  end else
    Result := False;
end;
end.
