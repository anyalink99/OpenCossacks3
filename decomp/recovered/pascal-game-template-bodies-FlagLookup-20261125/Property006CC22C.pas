unit Property006CC22C;

interface

uses SysUtils;

type
  TXZBufferEffectView = class
    Reserved4: array[0..7] of Byte;
    FlagDeferred: Boolean;
    ReservedD: array[0..2] of Byte;
    FlagZWrite: Boolean;
    Reserved11: array[0..0] of Byte;
    FlagZTest: Boolean;
    Reserved13: array[0..0] of Byte;
    FlagColorBuffer: Boolean;
    FlagNoColorBuffer: Boolean;
    function ReadBoolean(const Name: AnsiString): Boolean;
  end;

implementation

function TXZBufferEffectView.ReadBoolean(const Name: AnsiString): Boolean;
begin
  if SameText(Name, 'ZWrite') then
    Result := FlagZWrite
  else if SameText(Name, 'ZTest') then
    Result := FlagZTest
  else if SameText(Name, 'ColorBuffer') then
    Result := FlagColorBuffer
  else if SameText(Name, 'NoColorBuffer') then
    Result := FlagNoColorBuffer
  else if SameText(Name, 'RenderDeferred') or SameText(Name, 'Deferred') then
    Result := FlagDeferred
  else
    Result := False;
end;

end.
