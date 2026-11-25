unit Scalar00626DB0;

interface

uses SysUtils;

type
  TXThrowUpBehaviourView = class
    Reserved4: array[0..31] of Byte;
    FieldTime: Single;
    FieldSpeedFactor: Single;
    function ReadScalar(const Name: AnsiString): Single;
  end;

implementation

function TXThrowUpBehaviourView.ReadScalar(const Name: AnsiString): Single;
begin
  if SameText(Name, 'SpeedFactor') then
    Result := FieldSpeedFactor
  else if SameText(Name, 'Time') then
    Result := FieldTime
  else
    Result := 0;
end;

end.
