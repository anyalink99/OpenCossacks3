unit Property0087F058;

interface

uses SysUtils;

type
  TOSWBThorFXView = class
    Reserved4: array[0..55] of Byte;
    FlagCore: Boolean;
    FlagGlow: Boolean;
    FlagZWrite: Boolean;
    FlagZTest: Boolean;
    function ReadBoolean(const Name: AnsiString): Boolean;
  end;

implementation

function TOSWBThorFXView.ReadBoolean(const Name: AnsiString): Boolean;
begin
  if SameText(Name, 'Core') then
    Result := FlagCore
  else if SameText(Name, 'Glow') then
    Result := FlagGlow
  else if SameText(Name, 'ZWrite') then
    Result := FlagZWrite
  else if SameText(Name, 'ZTest') then
    Result := FlagZTest
  else
    Result := False;
end;

end.
