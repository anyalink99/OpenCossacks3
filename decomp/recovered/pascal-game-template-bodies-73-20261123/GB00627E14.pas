unit GB00627E14;
interface
type
TVec = record X, Y, Z: Single; end;
TR = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00896B1C(const Name: AnsiString; Def: Single): Single;
  function dep_008974F4(const Name: AnsiString; const Def: TVec; N: Integer): TVec;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
end;
TV = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Single;
  F10: TVec;
  F1C, F20, F24, F28: Single;
  F2C: TVec;
  F38, F3C, F40, F44: Single;
  F48: TVec;
  F54, F58, F5C, F60, F64: Single;
  F68, F69: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const S: AnsiString); virtual;
  function sub_00627E14(R: TR): Boolean;
end;
implementation
function TR.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TR.dep_00896B1C(const Name: AnsiString; Def: Single): Single; begin Result := 0; end;
function TR.dep_008974F4(const Name: AnsiString; const Def: TVec; N: Integer): TVec; begin end;
function TR.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3(const S: AnsiString); begin end;
function TV.sub_00627E14(R: TR): Boolean;
begin
  Result := False;
  if R <> nil then begin
    V3(R.dep_00896BAC('Name', F8));
    FC := R.dep_00896B1C('StartTime', FC);
    F10 := R.dep_008974F4('StartScale', F10, 3);
    F1C := R.dep_00896B1C('StartWidth', F1C);
    F20 := R.dep_00896B1C('StartHeight', F20);
    F24 := R.dep_00896B1C('StartTexRoll', F24);
    F28 := R.dep_00896B1C('LifeTime', F28);
    F2C := R.dep_008974F4('LifeScale', F2C, 3);
    F38 := R.dep_00896B1C('LifeWidth', F38);
    F3C := R.dep_00896B1C('LifeHeight', F3C);
    F40 := R.dep_00896B1C('LifeTexRoll', F40);
    F44 := R.dep_00896B1C('EndTime', F44);
    F48 := R.dep_008974F4('EndScale', F48, 3);
    F54 := R.dep_00896B1C('EndWidth', F54);
    F58 := R.dep_00896B1C('EndHeight', F58);
    F5C := R.dep_00896B1C('EndTexRoll', F5C);
    F60 := R.dep_00896B1C('TimeBegin', F60);
    F64 := R.dep_00896B1C('TimeCurr', F64);
    F68 := R.dep_008967B4('Loop', F68);
    F69 := R.dep_008967B4('DestroyOnEnd', F69);
    Result := True;
  end;
end;

end.
