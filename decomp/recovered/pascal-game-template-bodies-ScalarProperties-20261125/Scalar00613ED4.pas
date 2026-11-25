unit Scalar00613ED4;

interface

uses SysUtils;

type
  TXPoolBehaviourView = class
    Reserved4: array[0..7] of Byte;
    FieldTimeOut: Single;
    function ReadScalar(const Name: AnsiString): Single;
  end;

implementation

function TXPoolBehaviourView.ReadScalar(const Name: AnsiString): Single;
begin
  if SameText(Name, 'TimeOut') then
    Result := FieldTimeOut
  else
    Result := 0;
end;

end.
