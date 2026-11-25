unit Property006D7200;

interface

uses SysUtils;

type
  TXAlphaFadeAroundEffectView = class
    Reserved4: array[0..15] of Byte;
    FlagEnable: Boolean;
    FlagDistXZ: Boolean;
    FlagDistBoundingObj: Boolean;
    Reserved17: array[0..4] of Byte;
    FlagDistBoundingOwn: Boolean;
    Reserved1D: array[0..34] of Byte;
    FlagFadeChildren: Boolean;
    FlagFilterVisible: Boolean;
    function GetDistXYZ: Boolean;
    function ReadBoolean(const Name: AnsiString): Boolean;
  end;

implementation

function TXAlphaFadeAroundEffectView.GetDistXYZ: Boolean;
begin
  Result := False;
end;

function TXAlphaFadeAroundEffectView.ReadBoolean(const Name: AnsiString): Boolean;
begin
  if SameText(Name, 'Enable') then
    Result := FlagEnable
  else if SameText(Name, 'FadeChildren') then
    Result := FlagFadeChildren
  else if SameText(Name, 'FilterVisible') then
    Result := FlagFilterVisible
  else if SameText(Name, 'DistXZ') then
    Result := FlagDistXZ
  else if SameText(Name, 'DistXYZ') then
    Result := GetDistXYZ
  else if SameText(Name, 'DistBoundingObj') then
    Result := FlagDistBoundingObj
  else if SameText(Name, 'DistBoundingOwn') then
    Result := FlagDistBoundingOwn
  else
    Result := False;
end;

end.
