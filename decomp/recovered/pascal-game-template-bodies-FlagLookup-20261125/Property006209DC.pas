unit Property006209DC;

interface

uses SysUtils;

type
  TXPhysicalFallBehaviourView = class
    Reserved4: array[0..67] of Byte;
    FlagRotate: Boolean;
    FlagEnabled: Boolean;
    FlagFreeWhenDone: Boolean;
    function ReadBoolean(const Name: AnsiString): Boolean;
  end;

implementation

function TXPhysicalFallBehaviourView.ReadBoolean(const Name: AnsiString): Boolean;
begin
  if SameText(Name, 'Rotate') then
    Result := FlagRotate
  else if SameText(Name, 'Enabled') then
    Result := FlagEnabled
  else if SameText(Name, 'FreeWhenDone') then
    Result := FlagFreeWhenDone
  else
    Result := False;
end;

end.
