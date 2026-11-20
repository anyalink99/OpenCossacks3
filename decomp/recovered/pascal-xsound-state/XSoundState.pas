unit XSoundState;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
type
 TSourceView=class(TObject)
  Gap4:array[0..7] of Byte;
  KillOutOfRad:Boolean;
  Gap0D:array[0..70] of Byte;
  RandomOffset:Integer;
  procedure SetKillOutOfRad(Value:Boolean);
  procedure SetRandomOffset(Value:Integer);
 end;
 TEmitterView=class(TObject)
  Gap4:array[0..19] of Byte;
  Source:TSourceView;
  Gap1C:array[0..20] of Byte;
  Mute,Pause:Boolean;
  function Playing:Boolean;
 end;
 TVolumeView=class(TObject)
  function GetEmitter:TEmitterView;
  function GetPlaying:Boolean;
  function GetMute:Boolean;
  function GetKillSndOutOfRad:Boolean;
  procedure SetKillSndOutOfRad(Value:Boolean);
  function GetPause:Boolean;
  function GetRandomOffset:Integer;
  procedure SetRandomOffset(Value:Integer);
 end;
implementation
procedure TSourceView.SetKillOutOfRad(Value:Boolean);begin end;
procedure TSourceView.SetRandomOffset(Value:Integer);begin end;
function TEmitterView.Playing:Boolean;begin Result:=False;end;
function TVolumeView.GetEmitter:TEmitterView;begin Result:=nil;end;
function TVolumeView.GetPlaying:Boolean;begin Result:=GetEmitter.Playing;end;
function TVolumeView.GetMute:Boolean;begin Result:=GetEmitter.Mute;end;
function TVolumeView.GetKillSndOutOfRad:Boolean;begin Result:=GetEmitter.Source.KillOutOfRad;end;
procedure TVolumeView.SetKillSndOutOfRad(Value:Boolean);begin GetEmitter.Source.SetKillOutOfRad(Value);end;
function TVolumeView.GetPause:Boolean;begin Result:=GetEmitter.Pause;end;
function TVolumeView.GetRandomOffset:Integer;begin Result:=GetEmitter.Source.RandomOffset;end;
procedure TVolumeView.SetRandomOffset(Value:Integer);begin GetEmitter.Source.SetRandomOffset(Value);end;
end.
