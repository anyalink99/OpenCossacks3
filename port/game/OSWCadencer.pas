unit OSWCadencer;

{$I oc3.inc}

{ The cadencer of the native unit OSWCadencer (RTTI unit name): TOSWCadencer drives the scene and the subscribed
  cadenceable components from the real-time clock, the performance counter or an external time; the ASAP mode
  ticks through a hidden window (TASAPHandler), the application-idle mode through Application.OnIdle.
  Ported from the recovered routines of the unit (decomp/recovered) and, where the recovered body differs, from the
  disassembly of the game binary. Field order and types follow port/decl/OSWCadencer.pas; offsets in braces are
  those of the 32-bit game. Routines without a recovered name are Sub_<VA>. }

interface

uses Windows, Classes, SysUtils, Forms, LCLIntf, LMessages, OSWMisc, OSWScene, OSWCrossPlatform;

type
  { the cadencer mode (native TypeInfo 0x50A154) }
  TOSWCadencerMode = (cmManual, cmASAP, cmApplicationIdle);
  { the cadencer time reference (native TypeInfo 0x50A1A8) }
  TOSWCadencerTimeReference = (cmRTC, cmPerformanceCounter, cmExternal);

  TOSWCadencer = class(TComponent)
  private
    FSubscribedCadenceableComponents: TList;     { 30 }
    FScene: TOSWScene;                           { 34 }
    FTimeMultiplier: Double;                     { 38 }
    FEnabled: Boolean;                           { 40 }
    FSleepLength: Integer;                       { 44 }
    FMode: TOSWCadencerMode;                     { 48 }
    FTimeReference: TOSWCadencerTimeReference;   { 49 }
    FCurrentTime: Double;                        { 50 }
    FOriginTime: Double;                         { 58 }
    FMaxDeltaTime: Double;                       { 60 }
    FMinDeltaTime: Double;                       { 68 }
    FFixedDeltaTime: Double;                     { 70 }
    FOnProgress: TOSWProgressEvent;              { 78 }
    FOnProgressBegin: TOSWProgressEvent;         { 80 }
    FOnProgressEnd: TOSWProgressEvent;           { 88 }
    FProgressing: Integer;                       { 90 }
    FTooFastCounter: Integer;                    { 94 }
    FPaused: Boolean;                            { 98 }
    FFrames: Int64;                              { A0 }
    lastTime: Double;                            { A8 }
    downTime: Double;                            { B0 }
    lastMultiplier: Double;                      { B8 }
    FDeltaTime: Double;                          { C0 }
    FNewTime: Double;                            { C8 }
    FFPS: Integer;                               { D0 }
    procedure SetScene(Value: TOSWScene);                          { 50AD04 }
    procedure SetEnabled(Value: Boolean);                          { 50ACA8 }
    procedure SetTimeReference(Value: TOSWCadencerTimeReference);  { 50AE48 }
    procedure SetTimeMultiplier(Value: Double);                    { 50AD44 }
    function IsStoredTimeMultiplier: Boolean;                      { 50AE08 }
    procedure SetMode(Value: TOSWCadencerMode);                    { 50AE20 }
    { 50AC68: Application.OnIdle handler of the application-idle mode }
    procedure Sub_0050AC68(Sender: TObject; var Done: Boolean);
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;  { 50AC1C }
    procedure Loaded; override;                                    { 50AC54 }
  public
    constructor Create(AOwner: TComponent); override;              { 50AAE0 }
    destructor Destroy; override;                                  { 50AB70 }
    procedure Sub_0050A724;            { register the cadencer for its mode (ASAP list / OnIdle) }
    procedure Sub_0050A7A0;            { unregister the cadencer }
    procedure Sub_0050ABAC(AComponent: TComponent);  { subscribe a cadenceable component }
    procedure Sub_0050ABEC(AComponent: TComponent);  { unsubscribe a cadenceable component }
    procedure Sub_0050AC78;            { register or unregister after a state change }
    procedure Sub_0050AE4C;            { advance the time without progressing anything }
    procedure Sub_0050B090;            { progress: one cadencer tick }
    function Sub_0050B644: Double;     { the raw reference time of the time reference }
    function Sub_0050B6A8: Double;     { the current (multiplied) time, also stored in FCurrentTime }
    function Sub_0050B6D4: TProgressTimes;  { FDeltaTime and FNewTime }
    procedure Sub_0050B6F8;            { reset the time origin }
    procedure Sub_0050B72C;            { register or unregister by Enabled and mode }
    property CurrentTime: Double read FCurrentTime write FCurrentTime;
  published
    property Scene: TOSWScene read FScene write SetScene;
    property Enabled: Boolean read FEnabled write SetEnabled default True;
    property TimeReference: TOSWCadencerTimeReference read FTimeReference write SetTimeReference default cmPerformanceCounter;
    property TimeMultiplier: Double read FTimeMultiplier write SetTimeMultiplier stored IsStoredTimeMultiplier;
    property MaxDeltaTime: Double read FMaxDeltaTime write FMaxDeltaTime;
    property MinDeltaTime: Double read FMinDeltaTime write FMinDeltaTime;
    property FixedDeltaTime: Double read FFixedDeltaTime write FFixedDeltaTime;
    property Mode: TOSWCadencerMode read FMode write SetMode default cmASAP;
    property SleepLength: Integer read FSleepLength write FSleepLength default -1;
    property OnProgress: TOSWProgressEvent read FOnProgress write FOnProgress;
    property OnProgressBegin: TOSWProgressEvent read FOnProgressBegin write FOnProgressBegin;
    property OnProgressEnd: TOSWProgressEvent read FOnProgressEnd write FOnProgressEnd;
    property Paused: Boolean read FPaused write FPaused default False;
    property FPS: Integer read FFPS write FFPS;
    property Frames: Int64 read FFrames write FFrames;
  end;

  TOSWCustomCadencedComponent = class(TOSWUpdateAbleComponent)
  private
    FCadencer: TOSWCadencer;                     { 30 }
    procedure SetCadencer(Value: TOSWCadencer);  { 50B7A4 }
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;  { 50B778 }
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
  public
    destructor Destroy; override;                { 50B748 }
  end;

  TOSWCadencedComponent = class(TOSWCustomCadencedComponent)
  published
    property Cadencer;
  end;

{ 0x50A70C: number of cadencers registered for the ASAP mode (0 while the list does not exist) }
function Sub_0050A70C: Integer;

{ PORT: Application.ProcessMessages of the VCL: every message already in the queue, WM_PAINT included.
  The LCL's one (TWin32WidgetSet.AppProcessMessages) first asks MsgWaitForMultipleObjects whether input
  arrived since the queue was last looked at; inside a tick of the ASAP mode it never has (the main loop has just
  taken the tick message), so the paint of the frame invalidated by the last tick waited behind the endless
  tick messages: the game drew ~25 frames a second while the cadencer ticked ~9000 times (the original: one frame
  per tick). Then the LCL's own work (its queue of asynchronous calls). }
procedure ProcessQueuedMessages;

{ PORT: the state of the ASAP machinery, for the hang watchdog (OC3Hang) }
function PortCadencerState: string;

implementation

uses OC3Hang;

procedure ProcessQueuedMessages;
var
  Msg: Windows.TMsg;
begin
  while PeekMessageW(Msg, 0, 0, 0, PM_REMOVE) do
  begin
    if Msg.message = WM_QUIT then
    begin
      ExitCode := Msg.wParam;
      Application.Terminate;
      Exit;
    end;
    TranslateMessage(Msg);
    DispatchMessageW(Msg);
  end;
  Application.ProcessMessages;
end;

type
  { the hidden window of the ASAP mode (native class 0x50A6B0, instance size $10) }
  TASAPHandler = class(TObject)
  private
    FWindowHandle: HWND;                         { 4 }
    FTooFastCounter: Integer;                    { 8 }
    FTimer: UINT_PTR;                            { C }
    procedure WndProc(var Msg: TLMessage);       { 50A884 }
  public
    constructor Create;                          { 50A7EC }
    destructor Destroy; override;                { 50A844 }
  end;

var
  vWMTickCadencer: Cardinal;                     { 902EF4 }
  vASAPCadencerList: TList;                      { 902EF8 }
  vHandler: TASAPHandler;                        { 902EFC }
  vCounterFrequency: Int64;                      { 902F00 }
  vWndProcInLoop: Boolean;                       { 902F08 }

{ TASAPHandler }

constructor TASAPHandler.Create;
begin
  inherited Create;
  FWindowHandle := LCLIntf.AllocateHWnd(WndProc);
  PostMessage(FWindowHandle, vWMTickCadencer, 0, 0);
end;

destructor TASAPHandler.Destroy;
begin
  if FTimer <> 0 then
    KillTimer(FWindowHandle, FTimer);
  LCLIntf.DeallocateHWnd(FWindowHandle);
  inherited Destroy;
end;

procedure TASAPHandler.WndProc(var Msg: TLMessage);
var
  I: Integer;
  Cad: TOSWCadencer;
begin
  if Msg.Msg = WM_TIMER then begin
    KillTimer(FWindowHandle, FTimer);
    FTimer := 0;
  end;
  if (Msg.Msg <> WM_TIMER) and (GetMessageTime = LongInt(GetTickCount)) then begin
    Inc(FTooFastCounter);
    if FTooFastCounter > 5000 then begin
      if FTimer = 0 then
        FTimer := SetTimer(FWindowHandle, 1, 1, nil);
      FTooFastCounter := 0;
    end;
  end else
    FTooFastCounter := 0;
  if FTimer <> 0 then begin
    Msg.Result := 0;
    Exit;
  end;
  if not vWndProcInLoop then begin
    vWndProcInLoop := True;
    try
      if (Msg.Msg = vWMTickCadencer) or (Msg.Msg = WM_TIMER) then begin
        for I := vASAPCadencerList.Count - 1 downto 0 do begin
          Cad := TOSWCadencer(vASAPCadencerList[I]);
          if (Cad <> nil) and (Cad.FMode = cmASAP) and Cad.FEnabled and (Cad.FProgressing = 0) then begin
            if Application.Terminated then
              Cad.SetEnabled(False)
            else begin
              try
                Cad.Sub_0050B090;
                Cad.FTooFastCounter := 0;
              except
                if Cad.FTooFastCounter > 500 then begin
                  Application.HandleException(Self);
                  Cad.SetEnabled(False);
                end else if Cad.FScene <> nil then
                  Cad.FScene.Sub_004CFF0C;
                Inc(Cad.FTooFastCounter);
              end;
            end;
          end;
        end;
        vASAPCadencerList.Pack;
        if vASAPCadencerList.Count = 0 then begin
          vASAPCadencerList.Free;
          vASAPCadencerList := nil;
          vHandler.Free;
          vHandler := nil;
        end else
          PostMessage(FWindowHandle, vWMTickCadencer, 0, 0);
      end;
    finally
      vWndProcInLoop := False;
    end;
  end;
  Msg.Result := 0;
end;

function PortCadencerState: string;
begin
  Result := 'ASAP list ';
  if vASAPCadencerList = nil then Result := Result + 'none' else Result := Result + IntToStr(vASAPCadencerList.Count);
  if vHandler = nil then
    Result := Result + ', no handler'
  else
    Result := Result + Format(', handler timer %d too fast %d', [vHandler.FTimer, vHandler.FTooFastCounter]);
  if vWndProcInLoop then Result := Result + ', in its loop';
end;

{ TOSWCadencer }

procedure TOSWCadencer.Sub_0050A724;
begin
  if FMode = cmASAP then begin
    if vASAPCadencerList = nil then
      vASAPCadencerList := TList.Create;
    if vASAPCadencerList.IndexOf(Self) < 0 then begin
      vASAPCadencerList.Add(Self);
      if vHandler = nil then
        vHandler := TASAPHandler.Create;
    end;
  end else if FMode = cmApplicationIdle then
    Application.OnIdle := Sub_0050AC68;
end;

procedure TOSWCadencer.Sub_0050A7A0;
var
  I: Integer;
begin
  if FMode = cmASAP then begin
    if vASAPCadencerList <> nil then begin
      I := vASAPCadencerList.IndexOf(Self);
      if I >= 0 then
        vASAPCadencerList[I] := nil;
    end;
  end else if FMode = cmApplicationIdle then
    Application.OnIdle := nil;
end;

constructor TOSWCadencer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTimeReference := cmPerformanceCounter;
  downTime := Sub_0050B644;
  FOriginTime := downTime;
  FTimeMultiplier := 1;
  FSleepLength := -1;
  FTooFastCounter := 0;
  FPaused := False;
  SetMode(cmASAP);
  SetEnabled(True);
end;

destructor TOSWCadencer.Destroy;
begin
  Sub_0050A7A0;
  FSubscribedCadenceableComponents.Free;
  FSubscribedCadenceableComponents := nil;
  inherited Destroy;
end;

procedure TOSWCadencer.Sub_0050ABAC(AComponent: TComponent);
begin
  if FSubscribedCadenceableComponents = nil then
    FSubscribedCadenceableComponents := TList.Create;
  if FSubscribedCadenceableComponents.IndexOf(AComponent) < 0 then begin
    FSubscribedCadenceableComponents.Add(AComponent);
    AComponent.FreeNotification(Self);
  end;
end;

procedure TOSWCadencer.Sub_0050ABEC(AComponent: TComponent);
var
  I: Integer;
begin
  if FSubscribedCadenceableComponents <> nil then begin
    I := FSubscribedCadenceableComponents.IndexOf(AComponent);
    if I >= 0 then begin
      FSubscribedCadenceableComponents.Delete(I);
      OSWMisc.Sub_00890844(AComponent, Self);
    end;
  end;
end;

procedure TOSWCadencer.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if Operation = opRemove then begin
    if AComponent = FScene then
      FScene := nil;
    if FSubscribedCadenceableComponents <> nil then
      FSubscribedCadenceableComponents.Remove(AComponent);
  end;
  inherited Notification(AComponent, Operation);
end;

procedure TOSWCadencer.Loaded;
begin
  inherited Loaded;
  Sub_0050AC78;
end;

procedure TOSWCadencer.Sub_0050AC68(Sender: TObject; var Done: Boolean);
begin
  Sub_0050B090;
  Done := False;
end;

procedure TOSWCadencer.Sub_0050AC78;
begin
  if not (csLoading in ComponentState) then
    if (FMode in [cmASAP, cmApplicationIdle]) and not (csDesigning in ComponentState) and (FScene <> nil) and FEnabled then
      Sub_0050A724
    else
      Sub_0050A7A0;
end;

procedure TOSWCadencer.SetEnabled(Value: Boolean);
begin
  if FEnabled <> Value then begin
    if Value and (FTimeMultiplier = 0) then
      Exit;
    FEnabled := Value;
    if not (csDesigning in ComponentState) then begin
      if FEnabled then
        FOriginTime := Sub_0050B644 + FOriginTime - downTime
      else
        downTime := Sub_0050B644;
      Sub_0050AC78;
    end;
  end;
end;

procedure TOSWCadencer.SetScene(Value: TOSWScene);
begin
  if FScene <> Value then begin
    if FScene <> nil then begin
      OSWMisc.Sub_00890844(FScene, Self);
      FScene.Cadencer := nil;
    end;
    FScene := Value;
    if FScene <> nil then begin
      FScene.FreeNotification(Self);
      FScene.Cadencer := Self;
    end;
    Sub_0050AC78;
  end;
end;

procedure TOSWCadencer.SetTimeMultiplier(Value: Double);
var
  RawRef: Double;
begin
  if (Value < FTimeMultiplier) or (Value > FTimeMultiplier) then begin  { 50AD56 }
    if Value = 0 then begin
      if FTimeMultiplier <> 0 then
        lastMultiplier := FTimeMultiplier;
      SetEnabled(False);
    end else begin
      RawRef := Sub_0050B644;
      if FTimeMultiplier = 0 then begin
        FTimeMultiplier := Value;
        SetEnabled(True);
        FOriginTime := RawRef - (RawRef - FOriginTime) * lastMultiplier / Value;
      end else
        FOriginTime := RawRef - (RawRef - FOriginTime) * FTimeMultiplier / Value;
    end;
    FTimeMultiplier := Value;
  end;
end;

function TOSWCadencer.IsStoredTimeMultiplier: Boolean;
begin
  Result := FTimeMultiplier <> 1;
end;

procedure TOSWCadencer.SetMode(Value: TOSWCadencerMode);
begin
  if Value <> FMode then begin
    if FMode <> cmManual then
      Sub_0050A7A0;
    FMode := Value;
    Sub_0050AC78;
  end;
end;

procedure TOSWCadencer.SetTimeReference(Value: TOSWCadencerTimeReference);
begin
  FTimeReference := Value;
end;

procedure TOSWCadencer.Sub_0050AE4C;
var
  TotalDelta: Double;
begin
  if FPaused then begin
    if FFPS > 0 then
      FDeltaTime := 1 / FFPS * FTimeMultiplier
    else
      FDeltaTime := Sub_0050B6A8 - FNewTime;
    FCurrentTime := FNewTime;
    FOriginTime := FDeltaTime / FTimeMultiplier + FOriginTime;
    if FDeltaTime > FNewTime then
      FDeltaTime := FNewTime;
    lastTime := FNewTime - FDeltaTime;
  end else begin
    if FFPS > 0 then begin
      FDeltaTime := 1 / FFPS * FTimeMultiplier;
      FNewTime := FNewTime + FDeltaTime;
    end else begin
      FNewTime := Sub_0050B6A8;
      FDeltaTime := FNewTime - lastTime;
    end;
  end;
  if (FDeltaTime >= FMinDeltaTime) and (FDeltaTime >= FFixedDeltaTime) then begin
    if (FMaxDeltaTime > 0) and (FDeltaTime > FMaxDeltaTime) then begin
      if FPaused then begin
        FDeltaTime := FMaxDeltaTime;
        lastTime := FNewTime - FDeltaTime;
      end else begin
        FOriginTime := (FDeltaTime - FMaxDeltaTime) / FTimeMultiplier + FOriginTime;
        FDeltaTime := FMaxDeltaTime;
        FNewTime := lastTime + FDeltaTime;
      end;
      FCurrentTime := FNewTime;
    end;
    TotalDelta := FDeltaTime;
    if FFixedDeltaTime > 0 then
      FDeltaTime := FFixedDeltaTime;
    while TotalDelta >= FDeltaTime do begin
      lastTime := lastTime + FDeltaTime;
      if FDeltaTime <= 0 then
        Break;
      TotalDelta := TotalDelta - FDeltaTime;
    end;
  end;
end;

procedure TOSWCadencer.Sub_0050B090;
var
  TotalDelta: Double;
  N, I, Cnt: Integer;
  PT: TProgressTimes;
begin
  if FProgressing < 0 then
    Exit;
  if not FEnabled then
    Exit;
  if FSleepLength >= 0 then
    Sleep(FSleepLength);
  if FMode = cmASAP then begin
    ProcessQueuedMessages;
    if vASAPCadencerList = nil then
      Exit;
    if vASAPCadencerList.IndexOf(Self) < 0 then
      Exit;
  end;
  Inc(FProgressing);
  try
    FFrames := FFrames + 1;
    Inc(OC3Hang.HangFrame);                                                { PORT: hang watchdog }
    if FPaused then begin
      if FFPS > 0 then
        FDeltaTime := 1 / FFPS * FTimeMultiplier
      else
        FDeltaTime := Sub_0050B6A8 - FNewTime;
      FCurrentTime := FNewTime;
      FOriginTime := FDeltaTime / FTimeMultiplier + FOriginTime;
      if FDeltaTime > FNewTime then
        FDeltaTime := FNewTime;
      lastTime := FNewTime - FDeltaTime;
    end else begin
      if FFPS > 0 then begin
        FDeltaTime := 1 / FFPS * FTimeMultiplier;
        FNewTime := FNewTime + FDeltaTime;
      end else begin
        FNewTime := Sub_0050B6A8;
        FDeltaTime := FNewTime - lastTime;
      end;
    end;
    if (FDeltaTime >= FMinDeltaTime) and (FDeltaTime >= FFixedDeltaTime) then begin
      if (FMaxDeltaTime > 0) and (FDeltaTime > FMaxDeltaTime) then begin
        if FPaused then begin
          FDeltaTime := FMaxDeltaTime;
          lastTime := FNewTime - FDeltaTime;
        end else begin
          FOriginTime := (FDeltaTime - FMaxDeltaTime) / FTimeMultiplier + FOriginTime;
          FDeltaTime := FMaxDeltaTime;
          FNewTime := lastTime + FDeltaTime;
        end;
        FCurrentTime := FNewTime;
      end;
      TotalDelta := FDeltaTime;
      if FFixedDeltaTime > 0 then
        FDeltaTime := FFixedDeltaTime;
      N := 0;
      if (TotalDelta >= FDeltaTime) and Assigned(FOnProgressBegin) and not (csDesigning in ComponentState) then begin
        FOnProgressBegin(Self, FDeltaTime, FNewTime);
        N := 1;
      end;
      while TotalDelta >= FDeltaTime do begin
        Inc(N);
        lastTime := lastTime + FDeltaTime;
        if (FScene <> nil) and (FDeltaTime <> 0) then begin
          FProgressing := -FProgressing;
          try
            FScene.Sub_004D06D4(FDeltaTime, lastTime);
          finally
            FProgressing := -FProgressing;
          end;
        end;
        PT.deltaTime := FDeltaTime;
        PT.newTime := lastTime;
        if not FPaused and (FSubscribedCadenceableComponents <> nil) then begin
          Cnt := FSubscribedCadenceableComponents.Count;
          for I := 0 to Cnt - 1 do
            if FSubscribedCadenceableComponents.List^[I] <> nil then
              TOSWCadenceAbleComponent(FSubscribedCadenceableComponents.List^[I]).Sub_00890850(PT);
        end;
        if Assigned(FOnProgress) and not (csDesigning in ComponentState) then
          FOnProgress(Self, FDeltaTime, lastTime);
        if FDeltaTime <= 0 then
          Break;
        TotalDelta := TotalDelta - FDeltaTime;
      end;
      if (N > 0) and Assigned(FOnProgressEnd) then
        FOnProgressEnd(Self, FDeltaTime, FNewTime);
    end;
  finally
    Dec(FProgressing);
  end;
end;

function TOSWCadencer.Sub_0050B644: Double;
var
  Q: Int64;
begin
  case FTimeReference of
    cmRTC:
      Result := Now * 86400;
    cmPerformanceCounter:
      begin
        OSWCrossPlatform.Sub_00891630(Q);
        Result := Q / vCounterFrequency;
      end;
    cmExternal:
      Result := FCurrentTime;
  else
    Result := 0;
  end;
end;

function TOSWCadencer.Sub_0050B6A8: Double;
begin
  Result := (Sub_0050B644 - FOriginTime) * FTimeMultiplier;
  FCurrentTime := Result;
end;

function TOSWCadencer.Sub_0050B6D4: TProgressTimes;
begin
  Result.deltaTime := FDeltaTime;
  Result.newTime := FNewTime;
end;

procedure TOSWCadencer.Sub_0050B6F8;
begin
  lastTime := 0;
  downTime := Sub_0050B644;
  FOriginTime := downTime;
end;

procedure TOSWCadencer.Sub_0050B72C;
begin
  if FEnabled and (FMode in [cmASAP, cmApplicationIdle]) then
    Sub_0050A724
  else
    Sub_0050A7A0;
end;

{ TOSWCustomCadencedComponent }

destructor TOSWCustomCadencedComponent.Destroy;
begin
  SetCadencer(nil);
  inherited Destroy;
end;

procedure TOSWCustomCadencedComponent.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = FCadencer) then
    SetCadencer(nil);
  inherited Notification(AComponent, Operation);
end;

procedure TOSWCustomCadencedComponent.SetCadencer(Value: TOSWCadencer);
begin
  if FCadencer <> Value then begin
    if FCadencer <> nil then
      FCadencer.Sub_0050ABEC(Self);
    FCadencer := Value;
    if FCadencer <> nil then
      FCadencer.Sub_0050ABAC(Self);
  end;
end;


{ 0x50A70C }
function Sub_0050A70C: Integer;
begin
  if vASAPCadencerList <> nil then
    Result := vASAPCadencerList.Count
  else
    Result := 0;
end;

initialization
  vWMTickCadencer := RegisterWindowMessage('TickOSWCadencer');
  if not OSWCrossPlatform.Sub_00891638(vCounterFrequency) then
    vCounterFrequency := 0;

finalization
  if vASAPCadencerList <> nil then
    FreeAndNil(vASAPCadencerList);
  if vHandler <> nil then
    FreeAndNil(vHandler);

end.
