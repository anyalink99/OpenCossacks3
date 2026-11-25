unit Scalar0062A064;

interface

uses SysUtils;

type
  TXDelayDestroyBehaviourView = class
    Reserved4: array[0..7] of Byte;
    FieldDelayTime: Single;
    function ReadScalar(const Name: AnsiString): Single;
  end;

implementation

function TXDelayDestroyBehaviourView.ReadScalar(const Name: AnsiString): Single;
begin
  if SameText(Name, 'DelayTime') then
    Result := FieldDelayTime
  else
    Result := 0;
end;

end.
