unit Scalar0061EEDC;

interface

uses SysUtils;

type
  TXRotationBehaviourView = class
    Reserved4: array[0..83] of Byte;
    FieldReachedEpsilon: Single;
    function ReadScalar(const Name: AnsiString): Single;
  end;

implementation

function TXRotationBehaviourView.ReadScalar(const Name: AnsiString): Single;
begin
  if SameText(Name, 'ReachedEpsilon') then
    Result := FieldReachedEpsilon
  else
    Result := 0;
end;

end.
