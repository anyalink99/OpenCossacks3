unit SoundModes;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TSoundEngineView = class(TObject)
    function GetMode(GroupIndex, Mode: Byte): Boolean;
  end;
  TSoundManagerView = class(TObject)
    function GetEngine: TSoundEngineView;
  end;
  TSubManagerView = class(TObject)
    Gap004: array[0..$83] of Byte;
    SoundManager: TSoundManagerView;
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$47] of Byte;
    SubManager: TSubManagerView;
  end;

function GetDMScriptRoot: TScriptRootView;
function NativeLStrEqual(const Left, Right: String): Boolean;
function GetSoundManagerMuteMode(const GroupName: String): Boolean; stdcall;
function GetSoundManagerPauseMode(const GroupName: String): Boolean; stdcall;

implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native boundary'); end;
function NativeLStrEqual(const Left, Right: String): Boolean;
begin raise Exception.Create('Retained native RTL boundary'); end;
function TSoundManagerView.GetEngine: TSoundEngineView;
begin raise Exception.Create('Retained native boundary'); end;
function TSoundEngineView.GetMode(GroupIndex, Mode: Byte): Boolean;
begin raise Exception.Create('Retained native boundary'); end;

function GetSoundManagerMuteMode(const GroupName: String): Boolean; stdcall;
begin
  if GetDMScriptRoot.SubManager.SoundManager.GetEngine=nil then Result:=False
  else if NativeLStrEqual(GroupName,'svgMusic') then
    Result:=GetDMScriptRoot.SubManager.SoundManager.GetEngine.GetMode(2,0)
  else if NativeLStrEqual(GroupName,'svgAmbient') then
    Result:=GetDMScriptRoot.SubManager.SoundManager.GetEngine.GetMode(1,0)
  else if NativeLStrEqual(GroupName,'svgSFX') then
    Result:=GetDMScriptRoot.SubManager.SoundManager.GetEngine.GetMode(0,0)
  else if NativeLStrEqual(GroupName,'svgVoice') then
    Result:=GetDMScriptRoot.SubManager.SoundManager.GetEngine.GetMode(4,0)
  else if NativeLStrEqual(GroupName,'svgInterface') then
    Result:=GetDMScriptRoot.SubManager.SoundManager.GetEngine.GetMode(3,0);
end;

function GetSoundManagerPauseMode(const GroupName: String): Boolean; stdcall;
begin
  if GetDMScriptRoot.SubManager.SoundManager.GetEngine=nil then Result:=False
  else if NativeLStrEqual(GroupName,'svgMusic') then
    Result:=GetDMScriptRoot.SubManager.SoundManager.GetEngine.GetMode(2,1)
  else if NativeLStrEqual(GroupName,'svgAmbient') then
    Result:=GetDMScriptRoot.SubManager.SoundManager.GetEngine.GetMode(1,1)
  else if NativeLStrEqual(GroupName,'svgSFX') then
    Result:=GetDMScriptRoot.SubManager.SoundManager.GetEngine.GetMode(0,1)
  else if NativeLStrEqual(GroupName,'svgVoice') then
    Result:=GetDMScriptRoot.SubManager.SoundManager.GetEngine.GetMode(4,1)
  else if NativeLStrEqual(GroupName,'svgInterface') then
    Result:=GetDMScriptRoot.SubManager.SoundManager.GetEngine.GetMode(3,1)
  else Result:=False;
end;

end.
