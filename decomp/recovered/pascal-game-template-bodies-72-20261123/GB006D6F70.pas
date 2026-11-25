unit GB006D6F70;
interface
type
TL = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
  procedure VA0; virtual;
  procedure VA1; virtual;
  procedure VA2; virtual;
  procedure VA3; virtual;
  procedure VA4; virtual;
  procedure VA5; virtual;
  procedure VA6; virtual;
  procedure VA7; virtual;
  function V14(const S: AnsiString): Integer; virtual;
  procedure VB0; virtual;
  procedure VB1; virtual;
  procedure VB2; virtual;
  procedure V18(I: Integer); virtual;
  procedure VC0; virtual;
  procedure VC1; virtual;
  function V21(const S: AnsiString): Integer; virtual;
end;
TV006D6F70 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: AnsiString;
  Pad1: array[0..$48-$14-1] of Byte;
  F48: Byte;
  F4C: TL;
  F50: Byte;
  F54: TL;
  F58: Byte;
  procedure sub_006D6F70(const Name: AnsiString; Value: AnsiString);
end;
var dep_008FA4D4: array[0..1] of AnsiString;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; Def: Integer): Byte;
implementation
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2; begin end;
procedure TL.V3; begin end;
procedure TL.V4; begin end;
function TL.V5: Integer; begin Result := 0; end;
procedure TL.VA0; begin end;
procedure TL.VA1; begin end;
procedure TL.VA2; begin end;
procedure TL.VA3; begin end;
procedure TL.VA4; begin end;
procedure TL.VA5; begin end;
procedure TL.VA6; begin end;
procedure TL.VA7; begin end;
function TL.V14(const S: AnsiString): Integer; begin Result := 0; end;
procedure TL.VB0; begin end;
procedure TL.VB1; begin end;
procedure TL.VB2; begin end;
procedure TL.V18(I: Integer); begin end;
procedure TL.VC0; begin end;
procedure TL.VC1; begin end;
function TL.V21(const S: AnsiString): Integer; begin Result := 0; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; Def: Integer): Byte; begin Result := 0; end;
procedure TV006D6F70.sub_006D6F70(const Name: AnsiString; Value: AnsiString);
var I: Integer;
begin
  if dep_0040BE30(Name, 'KeyEff') then F10 := Value
  else if dep_0040BE30(Name, 'ConditRaceTag') then F48 := dep_00895358(dep_008FA4D4, Value, F48)
  else if (dep_0040BE30(Name, 'FilterPlrNameAdd')) and (F4C.V21(Value) = -1) then
    F4C.V14(Value)
  else if dep_0040BE30(Name, 'FilterPlrNameRemove') then begin
    I := F4C.V21(Value);
    if (I >= 0) and (I < F4C.V5) then F4C.V18(I);
  end else if dep_0040BE30(Name, 'ConditPlrName') then F50 := dep_00895358(dep_008FA4D4, Value, F50)
  else if (dep_0040BE30(Name, 'FilterBasNameAdd')) and (F54.V21(Value) = -1) then
    F54.V14(Value)
  else if dep_0040BE30(Name, 'FilterBasNameRemove') then begin
    I := F54.V21(Value);
    if (I >= 0) and (I < F54.V5) then F54.V18(I);
  end else if dep_0040BE30(Name, 'ConditBasName') then F58 := dep_00895358(dep_008FA4D4, Value, F58);
end;
end.
