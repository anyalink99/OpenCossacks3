unit Scalar00626CDC;

interface

uses SysUtils;

type
  TXThrowUpBehaviourView = class
    Reserved4: array[0..31] of Byte;
    FieldTime: Single;
    FieldSpeedFactor: Single;
    procedure WriteScalar(const Name: AnsiString; Value: Single);
  end;

implementation

procedure TXThrowUpBehaviourView.WriteScalar(const Name: AnsiString; Value: Single);
begin
  if SameText(Name, 'SpeedFactor') then
    FieldSpeedFactor := Value
  else if SameText(Name, 'Time') then
    FieldTime := Value;
end;

end.
