unit GB006D76B0;
interface
type
TN = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00896B1C(const Name: AnsiString; Def: Single): Single;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
  procedure dep_008979F4(const Name: AnsiString; L: TObject);
  procedure dep_008978C0(const Name: AnsiString; L: TObject; B: Integer);
end;
TV = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Integer;
  F10: AnsiString;
  F14, F15, F16: Boolean;
  F18: Single;
  F1C: Boolean;
  F20, F24, F28, F2C, F30, F34, F38, F3C: Single;
  F40, F41: Boolean;
  F44: TObject;
  F48: Byte;
  F4C: TObject;
  F50: Byte;
  F54: TObject;
  F58: Byte;
  F5C: Integer;
  F60, F64: Single;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const S: AnsiString); virtual;
  function sub_006D76B0(X: TN): Boolean;
end;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; D: Integer): Byte;
var dep_008FA4D4: array[0..1] of AnsiString;
implementation
function TN.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
function TN.dep_00896B1C(const Name: AnsiString; Def: Single): Single; begin Result := 0; end;
function TN.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
procedure TN.dep_008979F4(const Name: AnsiString; L: TObject); begin end;
procedure TN.dep_008978C0(const Name: AnsiString; L: TObject; B: Integer); begin end;
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3(const S: AnsiString); begin end;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; D: Integer): Byte; begin Result := 0; end;
function TV.sub_006D76B0(X: TN): Boolean;
begin
  if X <> nil then begin
    V3(X.dep_00896BAC('Name', F8));
    F10 := X.dep_00896BAC('KeyEff', F10);
    F14 := X.dep_008967B4('Enable', F14);
    F15 := X.dep_008967B4('DistXZ', F15);
    F16 := X.dep_008967B4('DistBoundingObj', F16);
    F18 := X.dep_00896B1C('ScaleBoundingObj', F18);
    F1C := X.dep_008967B4('DistBoundingOwn', F1C);
    F20 := X.dep_00896B1C('ScaleBoundingOwn', F20);
    F24 := X.dep_00896B1C('LerpTime', F24);
    F28 := X.dep_00896B1C('StartAlpha', F28);
    F2C := X.dep_00896B1C('MinAlpha', F2C);
    F30 := X.dep_00896B1C('MaxAlpha', F30);
    F34 := X.dep_00896B1C('MinDist', F34);
    F38 := X.dep_00896B1C('MaxDist', F38);
    F3C := X.dep_00896B1C('Radius', F3C);
    F40 := X.dep_008967B4('FadeChildren', F40);
    F41 := X.dep_008967B4('FilterVisible', F41);
    X.dep_008979F4('FilterRaceTag', F44);
    F48 := dep_00895358(dep_008FA4D4, X.dep_00896BAC('ConditRaceTag', ''), F48);
    X.dep_008978C0('FilterPlrName', F4C, 0);
    F50 := dep_00895358(dep_008FA4D4, X.dep_00896BAC('ConditPlrName', ''), F50);
    X.dep_008978C0('FilterBasName', F54, 0);
    F58 := dep_00895358(dep_008FA4D4, X.dep_00896BAC('ConditBasName', ''), F58);
    F60 := X.dep_00896B1C('FilterBoundMin', F60);
    F64 := X.dep_00896B1C('FilterBoundMax', F64);
    Result := True;
  end else
    Result := False;
end;

end.
