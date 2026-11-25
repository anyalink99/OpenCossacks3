unit Scalar0087C424;

interface

uses SysUtils;

type
  TOSWBFountainFXView = class
    Reserved4: array[0..55] of Byte;
    FieldFloor: Single;
    FieldPositionDispersion: Single;
    Reserved44: array[0..67] of Byte;
    FieldFountainSizeMin: Single;
    FieldFountainSizeMax: Single;
    Reserved90: array[0..7] of Byte;
    FieldBoundingFactorMax: Single;
    FieldBoundingFactorMin: Single;
    FieldParticleMassMin: Single;
    FieldParticleMassMax: Single;
    FieldTimesFactorMin: Double;
    FieldTimesFactorMax: Double;
    FieldLifeFactorMin: Single;
    FieldLifeFactorMax: Single;
    ReservedC0: array[0..47] of Byte;
    FieldGravity: Single;
    FieldStartScale: Single;
    FieldStopScale: Single;
    FieldPowerScale: Single;
    FieldPowerColor: Single;
    Reserved104: array[0..3] of Byte;
    FieldNewTime: Double;
    FieldDeltaTime: Double;
    function ReadScalar(const Name: AnsiString): Single;
  end;

implementation

function TOSWBFountainFXView.ReadScalar(const Name: AnsiString): Single;
begin
  if SameText(Name, 'Floor') then
    Result := FieldFloor
  else if SameText(Name, 'PositionDispersion') then
    Result := FieldPositionDispersion
  else if SameText(Name, 'FountainSizeMin') then
    Result := FieldFountainSizeMin
  else if SameText(Name, 'FountainSizeMax') then
    Result := FieldFountainSizeMax
  else if SameText(Name, 'BoundingFactorMin') then
    Result := FieldBoundingFactorMin
  else if SameText(Name, 'BoundingFactorMax') then
    Result := FieldBoundingFactorMax
  else if SameText(Name, 'ParticleMassMin') then
    Result := FieldParticleMassMin
  else if SameText(Name, 'ParticleMassMax') then
    Result := FieldParticleMassMax
  else if SameText(Name, 'TimesFactorMin') then
    Result := FieldTimesFactorMin
  else if SameText(Name, 'TimesFactorMax') then
    Result := FieldTimesFactorMax
  else if SameText(Name, 'LifeFactorMin') then
    Result := FieldLifeFactorMin
  else if SameText(Name, 'LifeFactorMax') then
    Result := FieldLifeFactorMax
  else if SameText(Name, 'Gravity') then
    Result := FieldGravity
  else if SameText(Name, 'StartScale') then
    Result := FieldStartScale
  else if SameText(Name, 'StopScale') then
    Result := FieldStopScale
  else if SameText(Name, 'PowerScale') then
    Result := FieldPowerScale
  else if SameText(Name, 'PowerColor') then
    Result := FieldPowerColor
  else if SameText(Name, 'NewTime') then
    Result := FieldNewTime
  else if SameText(Name, 'DeltaTime') then
    Result := FieldDeltaTime;
end;

end.
