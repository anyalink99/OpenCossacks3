unit AmbientSoundCallbacks;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TPriorityOrDelay = record
    case Integer of
      0: (Priority: Integer);
      1: (Delay: Single);
  end;
  TAmbientThreadView = class(TObject)
    Gap004: array[0..11] of Byte;
    Playing, Muted, Paused, Looped: Boolean;
    PriorityOrDelay: TPriorityOrDelay;
    Volume: Single;
    Frequency: Integer;
    Gap020: array[0..15] of Byte;
    RangeStart, RangeEnd: Integer;
    UseRanges: Boolean;
    CurrentRange: Byte;
    procedure SetLoopNative(Value: Boolean);
    procedure SetMuteNative(Value: Boolean);
    procedure SetPauseNative(Value: Boolean);
    procedure SetPriorityNative(Value: Integer);
    procedure ResetCurrentDelay;
    procedure SetPlayingNative(Value: Boolean; Mode, Fade: Integer);
    procedure SetDelayNative(Value: Single);
    procedure SetFrequencyNative(Value: Integer);
    procedure SetVolumeNative(Value: Single);
    procedure SetUseRangesNative(Value: Boolean);
  end;

function GetSndAmbientThreadCurrentRange(Thread: Integer): Integer; stdcall;
function GetSndAmbientThreadLoop(Thread: Integer): Boolean; stdcall;
function GetSndAmbientThreadMute(Thread: Integer): Boolean; stdcall;
function GetSndAmbientThreadPause(Thread: Integer): Boolean; stdcall;
function GetSndAmbientThreadPriority(Thread: Integer): Integer; stdcall;
procedure GetSndAmbientThreadRanges(Thread: TAmbientThreadView; var StartRange, EndRange: Integer); stdcall;
function GetSndAmbientThreadSetPlaying(Thread: Integer): Boolean; stdcall;
function GetSndAmbientThreadSoundDelay(Thread: Integer): Single; stdcall;
function GetSndAmbientThreadSoundFrequency(Thread: Integer): Integer; stdcall;
function GetSndAmbientThreadSoundVolume(Thread: Integer): Single; stdcall;
function GetSndAmbientThreadUseRanges(Thread: Integer): Boolean; stdcall;
procedure SetSndAmbientThreadCurrentRange(Thread: Integer; Value: Byte); stdcall;
procedure SetSndAmbientThreadLoop(Value: Boolean; Thread: Integer); stdcall;
procedure SetSndAmbientThreadMute(Value: Boolean; Thread: Integer); stdcall;
procedure SetSndAmbientThreadPause(Value: Boolean; Thread: Integer); stdcall;
procedure SetSndAmbientThreadPriority(Value: Integer; Thread: Integer); stdcall;
procedure SetSndAmbientThreadRanges(Thread: TAmbientThreadView; StartRange, EndRange: Integer); stdcall;
procedure SetSndAmbientThreadResetCurrentDelay(Thread: Integer); stdcall;
procedure SetSndAmbientThreadSetPlaying(Value: Boolean; Thread: Integer); stdcall;
procedure SetSndAmbientThreadSoundDelay(Value: Single; Thread: Integer); stdcall;
procedure SetSndAmbientThreadSoundFrequency(Value, Thread: Integer); stdcall;
procedure SetSndAmbientThreadSoundVolume(Value: Single; Thread: Integer); stdcall;
procedure SetSndAmbientThreadUseRanges(Thread: Integer; Value: Boolean); stdcall;

implementation
uses SysUtils;
procedure TAmbientThreadView.SetLoopNative(Value: Boolean);
begin raise Exception.Create('Retained native boundary'); end;
procedure TAmbientThreadView.SetMuteNative(Value: Boolean);
begin raise Exception.Create('Retained native boundary'); end;
procedure TAmbientThreadView.SetPauseNative(Value: Boolean);
begin raise Exception.Create('Retained native boundary'); end;
procedure TAmbientThreadView.SetPriorityNative(Value: Integer);
begin raise Exception.Create('Retained native boundary'); end;
procedure TAmbientThreadView.ResetCurrentDelay;
begin raise Exception.Create('Retained native boundary'); end;
procedure TAmbientThreadView.SetPlayingNative(Value: Boolean; Mode, Fade: Integer);
begin raise Exception.Create('Retained native boundary'); end;
procedure TAmbientThreadView.SetDelayNative(Value: Single);
begin raise Exception.Create('Retained native boundary'); end;
procedure TAmbientThreadView.SetFrequencyNative(Value: Integer);
begin raise Exception.Create('Retained native boundary'); end;
procedure TAmbientThreadView.SetVolumeNative(Value: Single);
begin raise Exception.Create('Retained native boundary'); end;
procedure TAmbientThreadView.SetUseRangesNative(Value: Boolean);
begin raise Exception.Create('Retained native boundary'); end;

function GetSndAmbientThreadCurrentRange(Thread: Integer): Integer; stdcall;
begin
  if Thread <> 0 then Result := TAmbientThreadView(Thread).CurrentRange
  else Result := 255;
end;
function GetSndAmbientThreadLoop(Thread: Integer): Boolean; stdcall;
begin
  if Thread <> 0 then Result := TAmbientThreadView(Thread).Looped
  else Result := False;
end;
function GetSndAmbientThreadMute(Thread: Integer): Boolean; stdcall;
begin
  if Thread <> 0 then Result := TAmbientThreadView(Thread).Muted
  else Result := False;
end;
function GetSndAmbientThreadPause(Thread: Integer): Boolean; stdcall;
begin
  if Thread <> 0 then Result := TAmbientThreadView(Thread).Paused
  else Result := False;
end;
function GetSndAmbientThreadPriority(Thread: Integer): Integer; stdcall;
begin
  if Thread <> 0 then Result := TAmbientThreadView(Thread).PriorityOrDelay.Priority
  else Result := 0;
end;
procedure GetSndAmbientThreadRanges(Thread: TAmbientThreadView; var StartRange, EndRange: Integer); stdcall;
begin
  if Thread <> nil then begin
    StartRange := Thread.RangeStart;
    EndRange := Thread.RangeEnd;
  end;
end;
function GetSndAmbientThreadSetPlaying(Thread: Integer): Boolean; stdcall;
begin
  if Thread <> 0 then Result := TAmbientThreadView(Thread).Playing;
end;
function GetSndAmbientThreadSoundDelay(Thread: Integer): Single; stdcall;
begin
  if Thread <> 0 then Result := TAmbientThreadView(Thread).PriorityOrDelay.Delay
  else Result := 0.0;
end;
function GetSndAmbientThreadSoundFrequency(Thread: Integer): Integer; stdcall;
begin
  if Thread <> 0 then Result := TAmbientThreadView(Thread).Frequency
  else Result := 0;
end;
function GetSndAmbientThreadSoundVolume(Thread: Integer): Single; stdcall;
begin
  if Thread <> 0 then Result := TAmbientThreadView(Thread).Volume
  else Result := 0.0;
end;
function GetSndAmbientThreadUseRanges(Thread: Integer): Boolean; stdcall;
begin
  if Thread <> 0 then Result := TAmbientThreadView(Thread).UseRanges
  else Result := False;
end;
procedure SetSndAmbientThreadCurrentRange(Thread: Integer; Value: Byte); stdcall;
begin
  if Thread <> 0 then TAmbientThreadView(Thread).CurrentRange := Value;
end;
procedure SetSndAmbientThreadLoop(Value: Boolean; Thread: Integer); stdcall;
begin
  if Thread <> 0 then TAmbientThreadView(Thread).SetLoopNative(Value);
end;
procedure SetSndAmbientThreadMute(Value: Boolean; Thread: Integer); stdcall;
begin
  if Thread <> 0 then TAmbientThreadView(Thread).SetMuteNative(Value);
end;
procedure SetSndAmbientThreadPause(Value: Boolean; Thread: Integer); stdcall;
begin
  if Thread <> 0 then TAmbientThreadView(Thread).SetPauseNative(Value);
end;
procedure SetSndAmbientThreadPriority(Value: Integer; Thread: Integer); stdcall;
begin
  if Thread <> 0 then TAmbientThreadView(Thread).SetPriorityNative(Value);
end;
procedure SetSndAmbientThreadRanges(Thread: TAmbientThreadView; StartRange, EndRange: Integer); stdcall;
begin
  if Thread <> nil then begin
    Thread.RangeStart := StartRange;
    Thread.RangeEnd := EndRange;
  end;
end;
procedure SetSndAmbientThreadResetCurrentDelay(Thread: Integer); stdcall;
begin
  if Thread <> 0 then TAmbientThreadView(Thread).ResetCurrentDelay;
end;
procedure SetSndAmbientThreadSetPlaying(Value: Boolean; Thread: Integer); stdcall;
begin
  if Thread <> 0 then TAmbientThreadView(Thread).SetPlayingNative(Value,0,0);
end;
procedure SetSndAmbientThreadSoundDelay(Value: Single; Thread: Integer); stdcall;
begin
  if Thread <> 0 then TAmbientThreadView(Thread).SetDelayNative(Value);
end;
procedure SetSndAmbientThreadSoundFrequency(Value, Thread: Integer); stdcall;
begin
  if Thread <> 0 then TAmbientThreadView(Thread).SetFrequencyNative(Value);
end;
procedure SetSndAmbientThreadSoundVolume(Value: Single; Thread: Integer); stdcall;
begin
  if Thread <> 0 then TAmbientThreadView(Thread).SetVolumeNative(Value);
end;
procedure SetSndAmbientThreadUseRanges(Thread: Integer; Value: Boolean); stdcall;
begin
  if Thread <> 0 then TAmbientThreadView(Thread).SetUseRangesNative(Value);
end;
end.
