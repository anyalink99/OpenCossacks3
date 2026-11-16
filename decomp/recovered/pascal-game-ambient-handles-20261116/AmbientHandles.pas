unit AmbientHandles;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TSoundItemView = class(TObject) end;
  TThreadSoundsView = class(TObject)
    function HandleByName(const Name: String): TSoundItemView;
  end;
  TAmbientThreadView = class(TObject)
    Gap004: array[0..3] of Byte;
    Sounds: TThreadSoundsView;
    procedure SetActiveSound(Sound: TSoundItemView);
  end;
  TAmbientManagerView = class(TObject)
    function HandleByName(const Name: String): TAmbientThreadView;
  end;
  TSubManagerView = class(TObject)
    function GetAmbientManager: TAmbientManagerView;
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$47] of Byte;
    SubManager: TSubManagerView;
  end;

function GetDMScriptRoot: TScriptRootView;
function GetSndAmbientThreadHandleByName(const Name: String): TAmbientThreadView; stdcall;
function SetSndAmbientThreadActiveSoundByName(const Name: String; Thread: TAmbientThreadView): Boolean; stdcall;

implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native boundary'); end;
function TThreadSoundsView.HandleByName(const Name: String): TSoundItemView;
begin raise Exception.Create('Retained native boundary'); end;
procedure TAmbientThreadView.SetActiveSound(Sound: TSoundItemView);
begin raise Exception.Create('Retained native boundary'); end;
function TAmbientManagerView.HandleByName(const Name: String): TAmbientThreadView;
begin raise Exception.Create('Retained native boundary'); end;
function TSubManagerView.GetAmbientManager: TAmbientManagerView;
begin raise Exception.Create('Retained native boundary'); end;

function GetSndAmbientThreadHandleByName(const Name: String): TAmbientThreadView; stdcall;
begin
  if GetDMScriptRoot.SubManager=nil then Result:=nil
  else Result:=GetDMScriptRoot.SubManager.GetAmbientManager.HandleByName(Name);
end;

function SetSndAmbientThreadActiveSoundByName(const Name: String; Thread: TAmbientThreadView): Boolean; stdcall;
var Sound: TSoundItemView;
begin
  if Thread<>nil then begin
    Sound:=Thread.Sounds.HandleByName(Name);
    if Sound=nil then Result:=False
    else begin
      Result:=True;
      Thread.SetActiveSound(Sound);
    end;
  end else Result:=False;
end;
end.
