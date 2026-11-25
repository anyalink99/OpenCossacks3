unit Property007FB160;

interface

uses SysUtils;

type
  TView_14 = class
    Reserved4: array[0..95] of Byte;
    FlagVisible: Boolean;
    Reserved65: array[0..86] of Byte;
    FlagMirrorU: Boolean;
    FlagMirrorV: Boolean;
    FlagNoZWrite: Boolean;
    FlagNoZTest: Boolean;
    FlagUseLifeColor: Boolean;
    FlagLerpScale: Boolean;
    FlagLerpRotation: Boolean;
    ReservedC3: array[0..68] of Byte;
    FlagTimeLoop: Boolean;
    FlagTimeLoopBackward: Boolean;
    FlagTimeBounceBackward: Boolean;
    Reserved10B: array[0..28] of Byte;
    FlagLerpPosition: Boolean;
    FlagLerpAround: Boolean;
    Reserved12A: array[0..73] of Byte;
    FlagAlphaReset: Boolean;
    FlagAlphaDisabled: Boolean;
    FlagAlphaInvisible: Boolean;
    FlagEnabled: Boolean;
  end;

  TOSWBSpriteFXView = class
    Reserved4: array[0..15] of Byte;
    View14: TView_14;
    FlagOnEndTimeFree: Boolean;
    FlagOnEndTimeHide: Boolean;
    FlagOnEndTimeDisable: Boolean;
    FlagOnEndTimeFreeOwner: Boolean;
    Reserved1C: array[0..3] of Byte;
    FlagUnscale: Boolean;
    FlagUnrotate: Boolean;
    FlagUnposition: Boolean;
    FlagUseTLF: Boolean;
    FlagUseAnim: Boolean;
    FlagAnimIgnoreBlend: Boolean;
    function ReadBoolean(const Name: AnsiString): Boolean;
  end;

implementation

function TOSWBSpriteFXView.ReadBoolean(const Name: AnsiString): Boolean;
begin
  if SameText(Name, 'NoZWrite') then
    Result := View14.FlagNoZWrite
  else if SameText(Name, 'NoZTest') then
    Result := View14.FlagNoZTest
  else if SameText(Name, 'MirrorU') then
    Result := View14.FlagMirrorU
  else if SameText(Name, 'MirrorV') then
    Result := View14.FlagMirrorV
  else if SameText(Name, 'UseLifeColor') then
    Result := View14.FlagUseLifeColor
  else if SameText(Name, 'OnEndTimeFree') then
    Result := FlagOnEndTimeFree
  else if SameText(Name, 'OnEndTimeHide') then
    Result := FlagOnEndTimeHide
  else if SameText(Name, 'OnEndTimeDisable') then
    Result := FlagOnEndTimeDisable
  else if SameText(Name, 'OnEndTimeFreeOwner') then
    Result := FlagOnEndTimeFreeOwner
  else if SameText(Name, 'TimeLoop') then
    Result := View14.FlagTimeLoop
  else if SameText(Name, 'TimeLoopBackward') then
    Result := View14.FlagTimeLoopBackward
  else if SameText(Name, 'TimeBounceBackward') then
    Result := View14.FlagTimeBounceBackward
  else if SameText(Name, 'Visible') then
    Result := View14.FlagVisible
  else if SameText(Name, 'LerpScale') then
    Result := View14.FlagLerpScale
  else if SameText(Name, 'LerpRotation') then
    Result := View14.FlagLerpRotation
  else if SameText(Name, 'LerpPosition') then
    Result := View14.FlagLerpPosition
  else if SameText(Name, 'LerpAround') then
    Result := View14.FlagLerpAround
  else if SameText(Name, 'AlphaReset') then
    Result := View14.FlagAlphaReset
  else if SameText(Name, 'AlphaDisabled') then
    Result := View14.FlagAlphaDisabled
  else if SameText(Name, 'AlphaInvisible') then
    Result := View14.FlagAlphaInvisible
  else if SameText(Name, 'Enabled') then
    Result := View14.FlagEnabled
  else if SameText(Name, 'Unscale') then
    Result := FlagUnscale
  else if SameText(Name, 'Unrotate') then
    Result := FlagUnrotate
  else if SameText(Name, 'Unposition') then
    Result := FlagUnposition
  else if SameText(Name, 'UseTLF') then
    Result := FlagUseTLF
  else if SameText(Name, 'UseAnim') then
    Result := FlagUseAnim
  else if SameText(Name, 'AnimIgnoreBlend') then
    Result := FlagAnimIgnoreBlend
  else
    Result := False;
end;

end.
