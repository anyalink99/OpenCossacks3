unit Property00615864;

interface

uses SysUtils;

type
  TXMiniMapPrimitiveBehaviourView = class
    Reserved4: array[0..7] of Byte;
    FlagEnabled: Boolean;
    FlagAutoDestroy: Boolean;
    ReservedE: array[0..25] of Byte;
    FlagUpdateDirection: Boolean;
    FlagUseCustomDir: Boolean;
    function ReadBoolean(const Name: AnsiString): Boolean;
  end;

implementation

function TXMiniMapPrimitiveBehaviourView.ReadBoolean(const Name: AnsiString): Boolean;
begin
  if SameText(Name, 'Enabled') then
    Result := FlagEnabled
  else if SameText(Name, 'AutoDestroy') then
    Result := FlagAutoDestroy
  else if SameText(Name, 'UpdateDirection') then
    Result := FlagUpdateDirection
  else if SameText(Name, 'UseCustomDir') then
    Result := FlagUseCustomDir
  else
    Result := False;
end;

end.
