unit Scalar0088AEC0;

interface

uses SysUtils;

type
  TOSWSourcePFXEffectView = class
    Reserved4: array[0..15] of Byte;
    FieldEffectScale: Single;
    Reserved18: array[0..11] of Byte;
    FieldVelocityDispersion: Single;
    FieldPositionDispersion: Single;
    FieldParticleInterval: Single;
    Reserved30: array[0..15] of Byte;
    FieldRotationDispersion: Single;
    FieldLifeTime: Single;
    Reserved48: array[0..3] of Byte;
    FieldMinExpInitSpeed: Single;
    FieldMaxExpInitSpeed: Single;
    Reserved54: array[0..3] of Byte;
    FieldSleepTime: Single;
    function ReadScalar(const Name: AnsiString): Single;
  end;

implementation

function TOSWSourcePFXEffectView.ReadScalar(const Name: AnsiString): Single;
begin
  if SameText(Name, 'VelocityDispersion') then
    Result := FieldVelocityDispersion
  else if SameText(Name, 'PositionDispersion') then
    Result := FieldPositionDispersion
  else if SameText(Name, 'ParticleInterval') then
    Result := FieldParticleInterval
  else if SameText(Name, 'RotationDispersion') then
    Result := FieldRotationDispersion
  else if SameText(Name, 'EffectScale') then
    Result := FieldEffectScale
  else if SameText(Name, 'LifeTime') then
    Result := FieldLifeTime
  else if SameText(Name, 'MinExpInitSpeed') then
    Result := FieldMinExpInitSpeed
  else if SameText(Name, 'MaxExpInitSpeed') then
    Result := FieldMaxExpInitSpeed
  else if SameText(Name, 'SleepTime') then
    Result := FieldSleepTime
  else
    Result := 0;
end;

end.
