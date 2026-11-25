unit Scalar00621880;

interface

uses SysUtils;

type
  TXTurnObjectBehaviourView = class
    Reserved4: array[0..7] of Byte;
    FieldTurnAngle: Single;
    FieldCurrentAngle: Single;
    FieldTimeInterval: Single;
    procedure WriteScalar(const Name: AnsiString; Value: Single);
  end;

implementation

procedure TXTurnObjectBehaviourView.WriteScalar(const Name: AnsiString; Value: Single);
begin
  if SameText(Name, 'TurnAngle') then
    FieldTurnAngle := Value
  else if SameText(Name, 'TimeInterval') then
    FieldTimeInterval := Value
  else if SameText(Name, 'CurrentAngle') then
    FieldCurrentAngle := Value;
end;

end.
