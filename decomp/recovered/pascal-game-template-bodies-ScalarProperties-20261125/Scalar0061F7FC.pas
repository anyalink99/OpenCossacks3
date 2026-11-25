unit Scalar0061F7FC;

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
    function ReadScalar(const Name: AnsiString): Single;
  end;

implementation

function TXTiltBehaviourView.ReadScalar(const Name: AnsiString): Single;
begin
  if SameText(Name, 'DeltaTime') then
    Result := FieldDeltaTime
  else if SameText(Name, 'ProgressTime') then
    Result := FieldProgressTime
  else if SameText(Name, 'MaxAngle') then
    Result := FieldMaxAngle
  else if SameText(Name, 'TiltKoef') then
    Result := FieldTiltKoef
  else if SameText(Name, 'Height') then
    Result := FieldHeight
  else if SameText(Name, 'ReachHeightSpeed') then
    Result := FieldReachHeightSpeed
  else
    Result := 0;
end;

end.
