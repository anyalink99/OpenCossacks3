unit Scalar006219C0;

interface

uses SysUtils;

type
  TXTurnObjectBehaviourView = class
    Reserved4: array[0..7] of Byte;
    FieldTurnAngle: Single;
    FieldCurrentAngle: Single;
    FieldTimeInterval: Single;
    function ReadScalar(const Name: AnsiString): Single;
  end;

implementation

function TXTurnObjectBehaviourView.ReadScalar(const Name: AnsiString): Single;
begin
  if SameText(Name, 'TurnAngle') then
    Result := FieldTurnAngle
  else if SameText(Name, 'TimeInterval') then
    Result := FieldTimeInterval
  else if SameText(Name, 'CurrentAngle') then
    Result := FieldCurrentAngle
  else
    Result := 0;
end;

end.
