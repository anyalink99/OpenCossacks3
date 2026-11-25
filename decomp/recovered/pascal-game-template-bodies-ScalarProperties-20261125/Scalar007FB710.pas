unit Scalar007FB710;

interface

uses SysUtils;

type
  TView_14 = class
    Reserved4: array[0..163] of Byte;
    FieldWidth: Single;
    FieldHeight: Single;
    FieldRotation: Single;
    FieldTurn: Single;
    FieldAlphaChannel: Single;
    ReservedBC: array[0..7] of Byte;
    FieldStartScale: Single;
    FieldStartRotation: Single;
    ReservedCC: array[0..3] of Byte;
    FieldStartTime: Single;
    FieldStartPower: Single;
    ReservedD8: array[0..3] of Byte;
    FieldLifeTime: Single;
    FieldEndScale: Single;
    FieldEndRotation: Single;
    ReservedE8: array[0..3] of Byte;
    FieldEndTime: Single;
    FieldEndPower: Single;
    FieldBirthTime: Single;
    FieldCurrTime: Single;
    ReservedFC: array[0..15] of Byte;
    FieldSleepTime: Single;
    Reserved110: array[0..63] of Byte;
    FieldTurnTime: Single;
    FieldTurnDelta: Single;
    FieldScrollTime: Single;
    FieldScrollDelta: Single;
    FieldAlphaStartFactor: Single;
    FieldAlphaEndFactor: Single;
    FieldAlphaTime: Single;
    FieldAlphaDelta: Single;
    FieldAlphaPower: Single;
    function GetCurrTimeScale: Single;
    function GetCurrTimeRotation: Single;
  end;

  TOSWBSpriteFXView = class
    Reserved4: array[0..15] of Byte;
    View14: TView_14;
    Reserved18: array[0..31] of Byte;
    FieldAnimFadeTime: Single;
    function ReadScalar(const Name: AnsiString): Single;
  end;

implementation

function TView_14.GetCurrTimeScale: Single;
begin
  Result := 0;
end;

function TView_14.GetCurrTimeRotation: Single;
begin
  Result := 0;
end;

function TOSWBSpriteFXView.ReadScalar(const Name: AnsiString): Single;
begin
  if SameText(Name, 'Width') then
    Result := View14.FieldWidth
  else if SameText(Name, 'Height') then
    Result := View14.FieldHeight
  else if SameText(Name, 'Rotation') then
    Result := View14.FieldRotation
  else if SameText(Name, 'AlphaChannel') then
    Result := View14.FieldAlphaChannel
  else if SameText(Name, 'StartTime') then
    Result := View14.FieldStartTime
  else if SameText(Name, 'StartPower') then
    Result := View14.FieldStartPower
  else if SameText(Name, 'LifeTime') then
    Result := View14.FieldLifeTime
  else if SameText(Name, 'EndTime') then
    Result := View14.FieldEndTime
  else if SameText(Name, 'EndPower') then
    Result := View14.FieldEndPower
  else if SameText(Name, 'BirthTime') then
    Result := View14.FieldBirthTime
  else if SameText(Name, 'CurrTime') then
    Result := View14.FieldCurrTime
  else if SameText(Name, 'Turn') then
    Result := View14.FieldTurn
  else if SameText(Name, 'StartScale') then
    Result := View14.FieldStartScale
  else if SameText(Name, 'StartRotation') then
    Result := View14.FieldStartRotation
  else if SameText(Name, 'EndScale') then
    Result := View14.FieldEndScale
  else if SameText(Name, 'EndRotation') then
    Result := View14.FieldEndRotation
  else if SameText(Name, 'SleepTime') then
    Result := View14.FieldSleepTime
  else if SameText(Name, 'TurnTime') then
    Result := View14.FieldTurnTime
  else if SameText(Name, 'TurnDelta') then
    Result := View14.FieldTurnDelta
  else if SameText(Name, 'ScrollTime') then
    Result := View14.FieldScrollTime
  else if SameText(Name, 'ScrollDelta') then
    Result := View14.FieldScrollDelta
  else if SameText(Name, 'AlphaStartFactor') then
    Result := View14.FieldAlphaStartFactor
  else if SameText(Name, 'AlphaEndFactor') then
    Result := View14.FieldAlphaEndFactor
  else if SameText(Name, 'AlphaTime') then
    Result := View14.FieldAlphaTime
  else if SameText(Name, 'AlphaDelta') then
    Result := View14.FieldAlphaDelta
  else if SameText(Name, 'AlphaPower') then
    Result := View14.FieldAlphaPower
  else if SameText(Name, 'CurrTimeScale') then
    Result := View14.GetCurrTimeScale
  else if SameText(Name, 'CurrTimeRotation') then
    Result := View14.GetCurrTimeRotation
  else if SameText(Name, 'AnimFadeTime') then
    Result := FieldAnimFadeTime
  else
    Result := 0;
end;

end.
