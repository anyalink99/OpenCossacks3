unit Scalar0061F510;

interface

uses SysUtils;

type
  TXTiltBehaviourView = class
    Reserved4: array[0..7] of Byte;
    FieldDeltaTime: Single;
    FieldProgressTime: Single;
    FieldMaxAngle: Single;
    FieldTiltKoef: Single;
    Reserved1C: array[0..15] of Byte;
    FieldHeight: Single;
    FieldReachHeightSpeed: Single;
    procedure WriteScalar(const Name: AnsiString; Value: Single);
  end;

implementation

procedure TXTiltBehaviourView.WriteScalar(const Name: AnsiString; Value: Single);
begin
  if SameText(Name, 'DeltaTime') then
    FieldDeltaTime := Value
  else if SameText(Name, 'ProgressTime') then
    FieldProgressTime := Value
  else if SameText(Name, 'MaxAngle') then
    FieldMaxAngle := Value
  else if SameText(Name, 'TiltKoef') then
    FieldTiltKoef := Value
  else if SameText(Name, 'Height') then
    FieldHeight := Value
  else if SameText(Name, 'ReachHeightSpeed') then
    FieldReachHeightSpeed := Value;
end;

end.
