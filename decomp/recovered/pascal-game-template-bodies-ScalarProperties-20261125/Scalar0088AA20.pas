unit Scalar0088AA20;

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
    procedure WriteScalar(const Name: AnsiString; Value: Single);
  end;

implementation

procedure TOSWSourcePFXEffectView.WriteScalar(const Name: AnsiString; Value: Single);
begin
  if SameText(Name, 'VelocityDispersion') then
    FieldVelocityDispersion := Value
  else if SameText(Name, 'PositionDispersion') then
    FieldPositionDispersion := Value
  else if SameText(Name, 'ParticleInterval') then
    FieldParticleInterval := Value
  else if SameText(Name, 'RotationDispersion') then
    FieldRotationDispersion := Value
  else if SameText(Name, 'EffectScale') then
    FieldEffectScale := Value
  else if SameText(Name, 'LifeTime') then
    FieldLifeTime := Value
  else if SameText(Name, 'MinExpInitSpeed') then
    FieldMinExpInitSpeed := Value
  else if SameText(Name, 'MaxExpInitSpeed') then
    FieldMaxExpInitSpeed := Value
  else if SameText(Name, 'SleepTime') then
    FieldSleepTime := Value;
end;

end.
