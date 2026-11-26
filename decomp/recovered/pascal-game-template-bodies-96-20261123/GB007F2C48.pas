unit GB007F2C48;
interface
type
TE = class procedure dep_007ED7C0(V: Single); end;
TLst = class
  Pad4: Integer; Pad8: Integer; FC: Integer;
  function dep_004C49A8(I: Integer): TE;
end;
TF = class
  PadA0: array[0..$A0-5] of Byte;
  FA0: TLst;
  PadFE8: array[0..$44-1] of Byte;
  FE8: Single;
  PadFF0: array[0..$4-1] of Byte;
  FF0: Single;
  PadFF8: array[0..$4-1] of Byte;
  FF8: Single;
  FFC: Single;
  F100: Single;
  PadF114: array[0..$10-1] of Byte;
  F114: Single;
  F118: Single;
  F11C: Single;
  PadF124: array[0..$4-1] of Byte;
  F124: Single;
  F128: Single;
  F12C: Single;
  F130: Single;
  F134: Single;
  PadF154: array[0..$1C-1] of Byte;
  F154: Single;
  F158: Single;
  F15C: Single;
  F160: Single;
  F164: Single;
  F168: Single;
  F16C: Single;
  PadF1D4: array[0..$64-1] of Byte;
  F1D4: Single;
  F1D8: Single;
  procedure dep_007EF930(V: Single);
  function dep_007EF9DC: TE;
  procedure dep_007EF790(V: Single);
end;
TX = class
  Pad: array[0..$14-5] of Byte;
  F14: TF;
  Pad2: array[0..$48-$18-1] of Byte;
  F48: Single;
  function dep_007F16C8(const N: AnsiString; var A, B: AnsiString): Integer;
  procedure sub_007F2C48(const Name: AnsiString; V: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
procedure TE.dep_007ED7C0(V: Single); begin end;
function TLst.dep_004C49A8(I: Integer): TE; begin Result := nil; end;
procedure TF.dep_007EF930(V: Single); begin end;
function TF.dep_007EF9DC: TE; begin Result := nil; end;
procedure TF.dep_007EF790(V: Single); begin end;
function TX.dep_007F16C8(const N: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_007F2C48(const Name: AnsiString; V: Single);
var S1, S2: AnsiString; I: Integer;
begin
  if dep_0040BE30(Name, 'Rotation') then F14.dep_007EF930(V)
  else if dep_0040BE30(Name, 'FrameRate') then begin
    if F14.dep_007EF9DC <> nil then F14.dep_007EF9DC.dep_007ED7C0(V)
    else F14.dep_007EF790(V);
  end
  else if dep_0040BE30(Name, 'StartTime') then F14.FE8 := V
  else if dep_0040BE30(Name, 'LifeTime') then F14.FF0 := V
  else if dep_0040BE30(Name, 'EndTime') then F14.FF8 := V
  else if dep_0040BE30(Name, 'BirthTime') then F14.FFC := V
  else if dep_0040BE30(Name, 'CurrTime') then F14.F100 := V
  else if dep_0040BE30(Name, 'StartPower') then F14.F114 := V
  else if dep_0040BE30(Name, 'EndPower') then F14.F118 := V
  else if dep_0040BE30(Name, 'Turn') then F14.F11C := V
  else if dep_0040BE30(Name, 'StartScale') then F14.F124 := V
  else if dep_0040BE30(Name, 'StartRotation') then F14.F128 := V
  else if dep_0040BE30(Name, 'EndScale') then F14.F12C := V
  else if dep_0040BE30(Name, 'EndRotation') then F14.F130 := V
  else if dep_0040BE30(Name, 'SleepTime') then F14.F134 := V
  else if dep_0040BE30(Name, 'TurnTime') then F14.F154 := V
  else if dep_0040BE30(Name, 'TurnDelta') then F14.F158 := V
  else if dep_0040BE30(Name, 'AlphaStartFactor') then F14.F15C := V
  else if dep_0040BE30(Name, 'AlphaEndFactor') then F14.F160 := V
  else if dep_0040BE30(Name, 'AlphaTime') then F14.F164 := V
  else if dep_0040BE30(Name, 'AlphaDelta') then F14.F168 := V
  else if dep_0040BE30(Name, 'AlphaPower') then F14.F16C := V
  else if dep_0040BE30(Name, 'AnimFadeTime') then F48 := V
  else if dep_0040BE30(Name, 'PolygonOffsetFactor') then F14.F1D4 := V
  else if dep_0040BE30(Name, 'PolygonOffsetUnits') then F14.F1D8 := V
  else begin
    I := dep_007F16C8(Name, S1, S2);
    if dep_0040BE30(S1, 'AnimationsFrameRate') and (I >= 0) and (I < F14.FA0.FC) then
      F14.FA0.dep_004C49A8(I).dep_007ED7C0(V);
  end;
end;
end.
