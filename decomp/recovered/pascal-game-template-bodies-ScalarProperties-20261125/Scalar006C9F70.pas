unit Scalar006C9F70;

interface

uses SysUtils;

type
  TXAlphaFadeAnimationEffectView = class
    Reserved4: array[0..39] of Byte;
    FieldInStartTime: Single;
    FieldInEndTime: Single;
    FieldInStartAlpha: Single;
    FieldInEndAlpha: Single;
    FieldOutStartTime: Single;
    FieldOutEndTime: Single;
    FieldOutStartAlpha: Single;
    FieldOutEndAlpha: Single;
    procedure WriteScalar(const Name: AnsiString; Value: Single);
  end;

implementation

procedure TXAlphaFadeAnimationEffectView.WriteScalar(const Name: AnsiString; Value: Single);
begin
  if SameText(Name, 'InStartTime') then
    FieldInStartTime := Value
  else if SameText(Name, 'InEndTime') then
    FieldInEndTime := Value
  else if SameText(Name, 'InStartAlpha') then
    FieldInStartAlpha := Value
  else if SameText(Name, 'InEndAlpha') then
    FieldInEndAlpha := Value
  else if SameText(Name, 'OutStartTime') then
    FieldOutStartTime := Value
  else if SameText(Name, 'OutEndTime') then
    FieldOutEndTime := Value
  else if SameText(Name, 'OutStartAlpha') then
    FieldOutStartAlpha := Value
  else if SameText(Name, 'OutEndAlpha') then
    FieldOutEndAlpha := Value;
end;

end.
