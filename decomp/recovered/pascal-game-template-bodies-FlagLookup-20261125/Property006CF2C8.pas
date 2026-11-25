unit Property006CF2C8;

interface

uses SysUtils;

type
  TXLifeColorEffectView = class
    Reserved4: array[0..7] of Byte;
    FlagDeferred: Boolean;
    ReservedD: array[0..30] of Byte;
    FlagEnable: Boolean;
    FlagLoop: Boolean;
    FlagLoopBackward: Boolean;
    FlagBounceBackward: Boolean;
    FlagZWrite: Boolean;
    FlagZTest: Boolean;
    Reserved32: array[0..41] of Byte;
    FlagOnEndReachedDisable: Boolean;
    FlagOnEndReachedFreeEffect: Boolean;
    FlagOnEndReachedFreeOwner: Boolean;
    FlagOnEndReachedInvisible: Boolean;
    Reserved60: array[0..223] of Byte;
    FlagUseOwnerAlpha: Boolean;
    function GetUseAmbient: Boolean;
    function GetUseDiffuse: Boolean;
    function GetUseEmission: Boolean;
    function GetUseSpecular: Boolean;
    function GetUseAlphaChannel: Boolean;
    function GetUseShininess: Boolean;
    function GetUseTexOffset: Boolean;
    function GetUseTexScale: Boolean;
    function GetUseShaderID: Boolean;
    function GetUseBlendMode: Boolean;
    function GetUseColor: Boolean;
    function GetUseJustColorIfNoLight: Boolean;
    function GetUseFrontFace: Boolean;
    function GetUseBackFace: Boolean;
    function GetUseIgnoreFog: Boolean;
    function GetUseNoLighting: Boolean;
    function GetUseCullFace: Boolean;
    function ReadBoolean(const Name: AnsiString): Boolean;
  end;

implementation

function TXLifeColorEffectView.GetUseAmbient: Boolean;
begin
  Result := False;
end;

function TXLifeColorEffectView.GetUseDiffuse: Boolean;
begin
  Result := False;
end;

function TXLifeColorEffectView.GetUseEmission: Boolean;
begin
  Result := False;
end;

function TXLifeColorEffectView.GetUseSpecular: Boolean;
begin
  Result := False;
end;

function TXLifeColorEffectView.GetUseAlphaChannel: Boolean;
begin
  Result := False;
end;

function TXLifeColorEffectView.GetUseShininess: Boolean;
begin
  Result := False;
end;

function TXLifeColorEffectView.GetUseTexOffset: Boolean;
begin
  Result := False;
end;

function TXLifeColorEffectView.GetUseTexScale: Boolean;
begin
  Result := False;
end;

function TXLifeColorEffectView.GetUseShaderID: Boolean;
begin
  Result := False;
end;

function TXLifeColorEffectView.GetUseBlendMode: Boolean;
begin
  Result := False;
end;

function TXLifeColorEffectView.GetUseColor: Boolean;
begin
  Result := False;
end;

function TXLifeColorEffectView.GetUseJustColorIfNoLight: Boolean;
begin
  Result := False;
end;

function TXLifeColorEffectView.GetUseFrontFace: Boolean;
begin
  Result := False;
end;

function TXLifeColorEffectView.GetUseBackFace: Boolean;
begin
  Result := False;
end;

function TXLifeColorEffectView.GetUseIgnoreFog: Boolean;
begin
  Result := False;
end;

function TXLifeColorEffectView.GetUseNoLighting: Boolean;
begin
  Result := False;
end;

function TXLifeColorEffectView.GetUseCullFace: Boolean;
begin
  Result := False;
end;

function TXLifeColorEffectView.ReadBoolean(const Name: AnsiString): Boolean;
begin
  if SameText(Name, 'UseAmbient') then
    Result := GetUseAmbient
  else if SameText(Name, 'UseDiffuse') then
    Result := GetUseDiffuse
  else if SameText(Name, 'UseEmission') then
    Result := GetUseEmission
  else if SameText(Name, 'UseSpecular') then
    Result := GetUseSpecular
  else if SameText(Name, 'UseAlphaChannel') then
    Result := GetUseAlphaChannel
  else if SameText(Name, 'UseShininess') then
    Result := GetUseShininess
  else if SameText(Name, 'UseTexOffset') then
    Result := GetUseTexOffset
  else if SameText(Name, 'UseTexScale') then
    Result := GetUseTexScale
  else if SameText(Name, 'UseShaderID') then
    Result := GetUseShaderID
  else if SameText(Name, 'UseBlendMode') then
    Result := GetUseBlendMode
  else if SameText(Name, 'UseColor') then
    Result := GetUseColor
  else if SameText(Name, 'UseJustColorIfNoLight') then
    Result := GetUseJustColorIfNoLight
  else if SameText(Name, 'UseFrontFace') then
    Result := GetUseFrontFace
  else if SameText(Name, 'UseBackFace') then
    Result := GetUseBackFace
  else if SameText(Name, 'UseIgnoreFog') then
    Result := GetUseIgnoreFog
  else if SameText(Name, 'UseNoLighting') then
    Result := GetUseNoLighting
  else if SameText(Name, 'UseCullFace') then
    Result := GetUseCullFace
  else if SameText(Name, 'Enable') then
    Result := FlagEnable
  else if SameText(Name, 'Loop') then
    Result := FlagLoop
  else if SameText(Name, 'LoopBackward') then
    Result := FlagLoopBackward
  else if SameText(Name, 'BounceBackward') then
    Result := FlagBounceBackward
  else if SameText(Name, 'ZWrite') then
    Result := FlagZWrite
  else if SameText(Name, 'ZTest') then
    Result := FlagZTest
  else if SameText(Name, 'RenderDeferred') or SameText(Name, 'Deferred') then
    Result := FlagDeferred
  else if SameText(Name, 'OnEndReachedDisable') then
    Result := FlagOnEndReachedDisable
  else if SameText(Name, 'OnEndReachedFreeEffect') then
    Result := FlagOnEndReachedFreeEffect
  else if SameText(Name, 'OnEndReachedFreeOwner') then
    Result := FlagOnEndReachedFreeOwner
  else if SameText(Name, 'OnEndReachedInvisible') then
    Result := FlagOnEndReachedInvisible
  else if SameText(Name, 'UseOwnerAlpha') then
    Result := FlagUseOwnerAlpha
  else
    Result := False;
end;

end.
