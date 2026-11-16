unit SoundFactors;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TSoundManagerView = class(TObject)
    procedure SetHeightFactor(Value: Single);
    function GetHeightFactor: Single;
    procedure SetScaleFactor(Value: Single);
    function GetScaleFactor: Single;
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
procedure SetSoundManagerHeightFactor(Value: Single); stdcall;
function GetSoundManagerHeightFactor: Single; stdcall;
procedure SetSoundManagerScaleFactor(Value: Single); stdcall;
function GetSoundManagerScaleFactor: Single; stdcall;

implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native boundary'); end;
procedure TSoundManagerView.SetHeightFactor(Value: Single);
begin raise Exception.Create('Retained native boundary'); end;
function TSoundManagerView.GetHeightFactor: Single;
begin raise Exception.Create('Retained native boundary'); end;
procedure TSoundManagerView.SetScaleFactor(Value: Single);
begin raise Exception.Create('Retained native boundary'); end;
function TSoundManagerView.GetScaleFactor: Single;
begin raise Exception.Create('Retained native boundary'); end;

procedure SetSoundManagerHeightFactor(Value: Single); stdcall;
begin GetDMScriptRoot.SubManager.SoundManager.SetHeightFactor(Value); end;
function GetSoundManagerHeightFactor: Single; stdcall;
begin Result:=GetDMScriptRoot.SubManager.SoundManager.GetHeightFactor; end;
procedure SetSoundManagerScaleFactor(Value: Single); stdcall;
begin GetDMScriptRoot.SubManager.SoundManager.SetScaleFactor(Value); end;
function GetSoundManagerScaleFactor: Single; stdcall;
begin Result:=GetDMScriptRoot.SubManager.SoundManager.GetScaleFactor; end;
end.
