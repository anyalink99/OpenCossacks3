unit SndAmbient;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TSoundThreadView = class(TObject)
  end;
  TSoundHandleView = class(TObject)
    procedure SetFadePlaying(FadeIn, FadeEnabled: Boolean; Time: Single);
  end;
  TAmbientManagerView = class(TObject)
    function FindThreadByName(Name: Pointer): TSoundThreadView;
    function CreateThreadByName(Name: Pointer): TSoundThreadView;
  end;
  TSubManagerView = class(TObject)
    function GetAmbientManager: TAmbientManagerView;
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..71] of Byte;
    SubManager: TSubManagerView;
  end;
function GetDMScriptRoot: TScriptRootView;
function SndGetOrCreateAmbientThread(const Name: AnsiString): TSoundThreadView; stdcall;
procedure SetSndSoundFadePlaying(FadeIn: Boolean; FadeTime: Single; Sound: TSoundHandleView); stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native script root'); end;
procedure TSoundHandleView.SetFadePlaying(FadeIn, FadeEnabled: Boolean; Time: Single);
begin raise Exception.Create('Retained native sound fade'); end;
function TAmbientManagerView.FindThreadByName(Name: Pointer): TSoundThreadView;
begin raise Exception.Create('Retained native ambient lookup'); end;
function TAmbientManagerView.CreateThreadByName(Name: Pointer): TSoundThreadView;
begin raise Exception.Create('Retained native ambient create'); end;
function TSubManagerView.GetAmbientManager: TAmbientManagerView;
begin raise Exception.Create('Retained native ambient manager'); end;

function SndGetOrCreateAmbientThread(const Name: AnsiString): TSoundThreadView; stdcall;
var Key: Pointer;
begin
  Key:=Pointer(Name);
  if GetDMScriptRoot.SubManager=nil then Result:=nil
  else begin
    Result:=GetDMScriptRoot.SubManager.GetAmbientManager.FindThreadByName(Key);
    if Result=nil then Result:=GetDMScriptRoot.SubManager.GetAmbientManager.CreateThreadByName(Key);
  end;
end;

procedure SetSndSoundFadePlaying(FadeIn: Boolean; FadeTime: Single; Sound: TSoundHandleView); stdcall;
begin
  if Sound<>nil then
    if FadeIn then Sound.SetFadePlaying(True,True,FadeTime)
    else Sound.SetFadePlaying(False,True,FadeTime);
end;
end.
