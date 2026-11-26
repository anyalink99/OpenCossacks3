unit GB007F4714;
interface
type
TA = class(TObject)
  function dep_007ED80C: Single;
end;
TList = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  function dep_004C49A8(I: Integer): TA;
end;
TB = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: TList;
  Pad1: array[0..$B4-$A4-1] of Byte;
  FB4: Single;
  Pad2: array[0..$E8-$B8-1] of Byte;
  FE8: Single;
  Pad3: array[0..$F0-$EC-1] of Byte;
  FF0: Single;
  Pad4: array[0..$F8-$F4-1] of Byte;
  FF8: Single;
  FFC: Single;
  F100: Single;
  Pad5: array[0..$114-$104-1] of Byte;
  F114: Single;
  F118: Single;
  F11C: Single;
  Pad6: array[0..$124-$120-1] of Byte;
  F124: Single;
  F128: Single;
  F12C: Single;
  F130: Single;
  F134: Single;
  Pad7: array[0..$154-$138-1] of Byte;
  F154: Single;
  F158: Single;
  F15C: Single;
  F160: Single;
  F164: Single;
  F168: Single;
  F16C: Single;
  Pad8: array[0..$1D4-$170-1] of Byte;
  F1D4: Single;
  F1D8: Single;
  function dep_007EF9DC: TA;
  function dep_007EF7DC: Single;
end;
TX = class(TObject)
  Pad0: array[0..$14-$4-1] of Byte;
  F14: TB;
  Pad1: array[0..$48-$18-1] of Byte;
  F48: Single;
  function dep_007F16C8(const Name: AnsiString; var S1, S2: AnsiString): Integer;
  function sub_007F4714(const Name: AnsiString): Single;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TA.dep_007ED80C: Single; begin Result := 0; end;
function TList.dep_004C49A8(I: Integer): TA; begin Result := nil; end;
function TB.dep_007EF9DC: TA; begin Result := nil; end;
function TB.dep_007EF7DC: Single; begin Result := 0; end;
function TX.dep_007F16C8(const Name: AnsiString; var S1, S2: AnsiString): Integer; begin Result := 0; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_007F4714(const Name: AnsiString): Single;
var S1, S2: AnsiString; I: Integer;
begin
  Result := 0;
  if dep_0040BE30(Name, 'Rotation') then
    Result := F14.FB4
  else if dep_0040BE30(Name, 'FrameRate') then begin
    if F14.dep_007EF9DC <> nil then
      Result := F14.dep_007EF9DC.dep_007ED80C
    else
      Result := F14.dep_007EF7DC;
  end
  else if dep_0040BE30(Name, 'StartTime') then
    Result := F14.FE8
  else if dep_0040BE30(Name, 'LifeTime') then
    Result := F14.FF0
  else if dep_0040BE30(Name, 'EndTime') then
    Result := F14.FF8
  else if dep_0040BE30(Name, 'BirthTime') then
    Result := F14.FFC
  else if dep_0040BE30(Name, 'CurrTime') then
    Result := F14.F100
  else if dep_0040BE30(Name, 'StartPower') then
    Result := F14.F114
  else if dep_0040BE30(Name, 'EndPower') then
    Result := F14.F118
  else if dep_0040BE30(Name, 'Turn') then
    Result := F14.F11C
  else if dep_0040BE30(Name, 'StartScale') then
    Result := F14.F124
  else if dep_0040BE30(Name, 'StartRotation') then
    Result := F14.F128
  else if dep_0040BE30(Name, 'EndScale') then
    Result := F14.F12C
  else if dep_0040BE30(Name, 'EndRotation') then
    Result := F14.F130
  else if dep_0040BE30(Name, 'SleepTime') then
    Result := F14.F134
  else if dep_0040BE30(Name, 'TurnTime') then
    Result := F14.F154
  else if dep_0040BE30(Name, 'TurnDelta') then
    Result := F14.F158
  else if dep_0040BE30(Name, 'AlphaStartFactor') then
    Result := F14.F15C
  else if dep_0040BE30(Name, 'AlphaEndFactor') then
    Result := F14.F160
  else if dep_0040BE30(Name, 'AlphaTime') then
    Result := F14.F164
  else if dep_0040BE30(Name, 'AlphaDelta') then
    Result := F14.F168
  else if dep_0040BE30(Name, 'AlphaPower') then
    Result := F14.F16C
  else if dep_0040BE30(Name, 'AnimFadeTime') then
    Result := F48
  else if dep_0040BE30(Name, 'PolygonOffsetFactor') then
    Result := F14.F1D4
  else if dep_0040BE30(Name, 'PolygonOffsetUnits') then
    Result := F14.F1D8
  else begin
    I := dep_007F16C8(Name, S1, S2);
    if dep_0040BE30(S1, 'AnimationsFrameRate') and (I >= 0) and (I < F14.FA0.FC) then
      Result := F14.FA0.dep_004C49A8(I).dep_007ED80C;
  end;
end;
end.
