unit Scalar006CA6FC;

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
    function ReadScalar(const Name: AnsiString): Single;
  end;

implementation

function TXAlphaFadeAnimationEffectView.ReadScalar(const Name: AnsiString): Single;
begin
  if SameText(Name, 'InStartTime') then
    Result := FieldInStartTime
  else if SameText(Name, 'InEndTime') then
    Result := FieldInEndTime
  else if SameText(Name, 'InStartAlpha') then
    Result := FieldInStartAlpha
  else if SameText(Name, 'InEndAlpha') then
    Result := FieldInEndAlpha
  else if SameText(Name, 'OutStartTime') then
    Result := FieldOutStartTime
  else if SameText(Name, 'OutEndTime') then
    Result := FieldOutEndTime
  else if SameText(Name, 'OutStartAlpha') then
    Result := FieldOutStartAlpha
  else if SameText(Name, 'OutEndAlpha') then
    Result := FieldOutEndAlpha;
end;

end.
