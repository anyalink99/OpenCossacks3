unit OSWCadencer;

interface

uses OSWMisc, OSWScene, Classes, {$IFDEF LINUX}LMessages, SyncObjs{$ELSE}Messages{$ENDIF};

type
  TOSWCadencerMode = (cmManual, cmASAP, cmApplicationIdle); // @size $01
  TOSWCadencerTimeReference = (cmRTC, cmPerformanceCounter, cmExternal); // @size $01

  TOSWCadencer = class(TComponent) // @size $D4
  public
    FSubscribers: TList; // @offset $30
    FScene: TOSWScene; // @offset $34
    FTimeMultiplier: Double; // @offset $38
    FEnabled: Boolean; // @offset $40
    FSleepLength: Integer; // @offset $44
    FMode: TOSWCadencerMode; // @offset $48
    FTimeReference: TOSWCadencerTimeReference; // @offset $49
    CurrentTime: Double; // @offset $50
    FOriginTime: Double; // @offset $58
    FMaxDeltaTime: Double; // @offset $60
    FMinDeltaTime: Double; // @offset $68
    FFixedDeltaTime: Double; // @offset $70
    FOnProgress: TOSWProgressEvent; // @offset $78
    FBeforeProgress: TOSWProgressEvent; // @offset $80
    FAfterProgress: TOSWProgressEvent; // @offset $88
    FProgressDepth: Integer; // @offset $90
    FProgressErrors: Integer; // @offset $94
    FProgressPaused: Boolean; // @offset $98
    FFrameCount: Int64; // @offset $A0
    FLastTime: Double; // @offset $A8
    FDownTime: Double; // @offset $B0
    FLastMultiplier: Double; // @offset $B8
    FProgressTime: TProgressTimes; // @offset $C0
    FFixedFrameRate: Integer; // @offset $D0
    {$IFDEF FPC}{$IFNDEF LINUX}
    FOnRenderOnly: TOSWProgressEvent;
    FDecoupleInit: Boolean;
    FHadRenderOnlySinceLastSim: Boolean;
    FPrevMouseButtonsDown: Boolean;
    FLastRenderTime: Double;
    FLastSimStartQpc: Int64;
    FLastSimEndQpc: Int64;
    FSmoothedFullSimMs: Single;
    FLastPostSimMs: Single;
    {$ENDIF}{$ENDIF}

    constructor Create(AOwner: TComponent); override; // @addr $50AAE0 @slot $2C
    destructor Destroy; override; // @addr $50AB70
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $50AC1C @slot $10
    procedure Loaded; override; // @addr $50AC54 @slot $0C
    procedure Subscribe(Client: TOSWCadenceAbleComponent); // @addr $50ABAC
    procedure Unsubscribe(Client: TOSWCadenceAbleComponent); // @addr $50ABEC
    procedure SetEnabled(Value: Boolean); // @addr $50ACA8
    procedure SetScene(Value: TOSWScene); // @addr $50AD04
    procedure SetMode(Value: TOSWCadencerMode); // @addr $50AE20
    procedure SetTimeReference(Value: TOSWCadencerTimeReference); // @addr $50AE48
    procedure SetTimeMultiplier(const Value: Double); // @addr $50AD44
    function StoreTimeMultiplier: Boolean; // @addr $50AE08
    function GetRawReferenceTime: Double; // @addr $50B644
    function GetCurrentTime: Double; // @addr $50B6A8
    function GetProgressTimes: TProgressTimes; // @addr $50B6D4
    {$IFDEF LINUX}
    function IsBusy: Boolean;
    procedure SetCurrentTime(Value: Double);
    {$ENDIF}
    procedure Reset; // @addr $50B6F8
    procedure Restart; // @addr $50B72C
    procedure ProgressDeltaTime; // @addr $50AE4C
    procedure Progress; // @addr $50B090
  private
    procedure OnIdleEvent(Sender: TObject; var Done: Boolean); // @addr $50AC68
    procedure RestartASAP; // @addr $50AC78
  published
    property Scene: TOSWScene read FScene write SetScene;
    property Enabled: Boolean read FEnabled write SetEnabled default True;
    property TimeReference: TOSWCadencerTimeReference read FTimeReference write SetTimeReference default cmPerformanceCounter;
    property TimeMultiplier: Double read FTimeMultiplier write SetTimeMultiplier stored StoreTimeMultiplier;
    property MaxDeltaTime: Double read FMaxDeltaTime write FMaxDeltaTime;
    property MinDeltaTime: Double read FMinDeltaTime write FMinDeltaTime;
    property FixedDeltaTime: Double read FFixedDeltaTime write FFixedDeltaTime;
    property Mode: TOSWCadencerMode read FMode write SetMode default cmASAP;
    property SleepLength: Integer read FSleepLength write FSleepLength default -1;
    property OnProgress: TOSWProgressEvent read FOnProgress write FOnProgress;
    property OnProgressBegin: TOSWProgressEvent read FBeforeProgress write FBeforeProgress;
    property OnProgressEnd: TOSWProgressEvent read FAfterProgress write FAfterProgress;
    property Paused: Boolean read FProgressPaused write FProgressPaused default False;
    property FPS: Integer read FFixedFrameRate write FFixedFrameRate;
    property Frames: Int64 read FFrameCount write FFrameCount;
  end;

  TOSWCustomCadencedComponent = class(TOSWUpdateAbleComponent) // @size $34
  public
    FCadencer: TOSWCadencer; // @offset $30
    destructor Destroy; override; // @addr $50B748
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $50B778 @slot $10
    procedure SetCadencer(Value: TOSWCadencer); // @addr $50B7A4
  end;

  TOSWCadencedComponent = class(TOSWCustomCadencedComponent) // @size $34
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
  end;

  {$IFDEF LINUX}
  TASAPHandler = class;
  TTimerThread = class(TThread)
  private
    FHandler: TASAPHandler;
    FInterval: Word;
  protected
    procedure Execute; override;
  public
    constructor Create(CreateSuspended: Boolean); virtual;
  end;
  {$ENDIF}

  TASAPHandler = class(TObject) // @size $10
  private
    {$IFDEF LINUX}
    FThread: TTimerThread;
    FCriticalSection: TCriticalSection;
    procedure TimerProc;
    procedure Cadence(var Message: TLMessage);
    {$ELSE}
    FWindow: {$IFDEF CPUX86_64}PtrUInt{$ELSE}Cardinal{$ENDIF}; // @offset $04
    FConsecutiveTicks: Integer; // @offset $08
    FTimer: {$IFDEF CPUX86_64}PtrUInt{$ELSE}Cardinal{$ENDIF}; // @offset $0C
    {$IFDEF FPC}
    FTickPending: Boolean;
    FYieldingToIdle: Boolean;
    FIdleRegistered: Boolean;
    FLastIdleTick: Cardinal;
    FPostedTicksSinceIdle: Integer;
    procedure PostTick;
    function HasActiveCadencer: Boolean;
    procedure OnAppIdle(Sender: TObject; var Done: Boolean);
    {$ENDIF}
    procedure WindowProc(var Message: TMessage); // @addr $50A884
    {$ENDIF}
  public
    constructor Create; // @addr $50A7EC
    destructor Destroy; override; // @addr $50A844
  end;

type
  TCadencerExceptionLogProc = procedure(const Context, ExcClass, ExcMsg: AnsiString);

var
  vOnCadencerException: TCadencerExceptionLogProc = nil;

function GetASAPCadencerCount: Integer; // @addr $50A70C
procedure RegisterASAPCadencer(Cadencer: TOSWCadencer); // @addr $50A724
procedure UnregisterASAPCadencer(Cadencer: TOSWCadencer); // @addr $50A7A0
{$IFDEF FPC}
{$IFNDEF LINUX}
type
  TOSWPendingPaintFlushProc = procedure of object;

procedure RegisterPendingPaintFlusher(const Proc: TOSWPendingPaintFlushProc);
procedure UnregisterPendingPaintFlusher(const Proc: TOSWPendingPaintFlushProc);
{$ENDIF}
{$ENDIF}

implementation

uses OSWCrossPlatform, Forms, SysUtils{$IFNDEF LINUX}, Windows{$IFDEF FPC}, XPortSettings, XScriptPerfTelemetry{$ENDIF}{$ENDIF};

var
  {$IFNDEF LINUX}
  CadencerTickMessage: Cardinal; // @addr $902EF4
  {$ENDIF}
  ActiveCadencers: TList; // @addr $902EF8
  ASAPHandler: TASAPHandler; // @addr $902EFC
  CounterFrequency: Int64; // @addr $902F00
  {$IFNDEF LINUX}
  HandlingCadencerTick: Boolean; // @addr $902F08
  {$IFDEF FPC}
  CadencerWndClassRegistered: Boolean = False;
  PendingPaintFlushers: array of TOSWPendingPaintFlushProc;
  FlushingViewerPaints: Boolean = False;
  {$ENDIF}
  {$ENDIF}

{$IFDEF FPC}
{$IFNDEF LINUX}
procedure RegisterPendingPaintFlusher(const Proc: TOSWPendingPaintFlushProc);
var
  I, N: Integer;
begin
  for I := 0 to High(PendingPaintFlushers) do
    if (TMethod(PendingPaintFlushers[I]).Code = TMethod(Proc).Code) and
       (TMethod(PendingPaintFlushers[I]).Data = TMethod(Proc).Data) then
      Exit;
  N := Length(PendingPaintFlushers);
  SetLength(PendingPaintFlushers, N + 1);
  PendingPaintFlushers[N] := Proc;
end;

procedure UnregisterPendingPaintFlusher(const Proc: TOSWPendingPaintFlushProc);
var
  I, J, N: Integer;
begin
  N := Length(PendingPaintFlushers);
  for I := 0 to N - 1 do
    if (TMethod(PendingPaintFlushers[I]).Code = TMethod(Proc).Code) and
       (TMethod(PendingPaintFlushers[I]).Data = TMethod(Proc).Data) then
    begin
      for J := I to N - 2 do
        PendingPaintFlushers[J] := PendingPaintFlushers[J + 1];
      SetLength(PendingPaintFlushers, N - 1);
      Exit;
    end;
end;

procedure FlushPendingViewerPaints;
var
  I, Count: Integer;
  LocalBuf: array[0..7] of TOSWPendingPaintFlushProc;
  Proc: TOSWPendingPaintFlushProc;
begin
  Count := Length(PendingPaintFlushers);
  if FlushingViewerPaints or (Count = 0) then
    Exit;
  FlushingViewerPaints := True;
  try
    if Count = 1 then
    begin
      Proc := PendingPaintFlushers[0];
      if Assigned(Proc) then
        Proc();
    end
    else
    begin
      if Count > Length(LocalBuf) then
        Count := Length(LocalBuf);
      for I := 0 to Count - 1 do
        LocalBuf[I] := PendingPaintFlushers[I];
      for I := 0 to Count - 1 do
      begin
        if Assigned(Application) and Application.Terminated then
          Break;
        if Assigned(LocalBuf[I]) then
          LocalBuf[I]();
      end;
    end;
  finally
    FlushingViewerPaints := False;
  end;
end;

const
  cHwndMessage = HWND(-3);
  cCadencerWndClassNameW: array[0..17] of WideChar = (
    'O', 'S', 'W', 'C', 'a', 'd', 'e', 'n', 'c', 'e', 'r', 'M', 's', 'g', 'W', 'n', 'd', #0);

function CadencerMsgWndProc(Wnd: HWND; Msg: UINT; WParam: Windows.WPARAM;
  LParam: Windows.LPARAM): LRESULT; stdcall;
var
  Handler: TASAPHandler;
  WinMsg: TMessage;
begin
  Handler := TASAPHandler(GetWindowLongPtrW(Wnd, GWLP_USERDATA));
  if Assigned(Handler) and ((Msg = CadencerTickMessage) or (Msg = WM_TIMER)) then
  begin
    WinMsg.Msg := Msg;
    WinMsg.WParam := WParam;
    WinMsg.LParam := LParam;
    WinMsg.Result := 0;
    Handler.WindowProc(WinMsg);
    Result := WinMsg.Result;
    Exit;
  end;
  Result := DefWindowProcW(Wnd, Msg, WParam, LParam);
end;

procedure DrainNonPaintMessages(MaxCount: Integer);
var
  Msg: TMsg;
  Dispatched: Integer;
  IgnoredTicks: Integer;
begin
  Dispatched := 0;
  IgnoredTicks := 0;
  while (Dispatched < MaxCount) and
        Windows.PeekMessageW(Msg, 0, 0, WM_PAINT - 1, PM_REMOVE) do
  begin
    if Msg.message = WM_QUIT then
    begin
      Windows.PostQuitMessage(Integer(Msg.wParam));
      if Assigned(Application) then
        Application.Terminate;
      Exit;
    end;
    Windows.TranslateMessage(@Msg);
    Windows.DispatchMessageW(@Msg);
    Inc(Dispatched);
    if Assigned(Application) and Application.Terminated then
      Exit;
  end;
  while (Dispatched < MaxCount) and
        Windows.PeekMessageW(Msg, 0, WM_PAINT + 1, $FFFF, PM_REMOVE) do
  begin
    if Msg.message = WM_QUIT then
    begin
      Windows.PostQuitMessage(Integer(Msg.wParam));
      if Assigned(Application) then
        Application.Terminate;
      Exit;
    end;
    if (CadencerTickMessage <> 0) and (Msg.message = CadencerTickMessage) then
    begin
      if Assigned(ASAPHandler) then
        ASAPHandler.FTickPending := False;
      Inc(IgnoredTicks);
      if IgnoredTicks >= 256 then
        Break;
      Continue;
    end;
    if HandlingCadencerTick and (Msg.message = WM_TIMER) and
       Assigned(ASAPHandler) and (Msg.hwnd = ASAPHandler.FWindow) then
    begin
      Inc(IgnoredTicks);
      if IgnoredTicks >= 256 then
        Break;
      Continue;
    end;
    Windows.TranslateMessage(@Msg);
    Windows.DispatchMessageW(@Msg);
    Inc(Dispatched);
    if Assigned(Application) and Application.Terminated then
      Exit;
  end;
end;

procedure PumpPendingMessagesOnce;
const
  cMaxMessagesPerFrame = 512;
  cMaxPaintsPerTick = 2;
  cMaxPostPaintMessages = 128;
var
  Msg: TMsg;
  Dispatched: Integer;
  IgnoredTicks: Integer;
  PaintCount: Integer;
  LastPaintWnd: HWND;
  PaintStartTick: DWORD;
  StopPainting: Boolean;
begin
  Dispatched := 0;
  IgnoredTicks := 0;
  PaintCount := 0;
  LastPaintWnd := 0;
  StopPainting := False;
  while (Dispatched < cMaxMessagesPerFrame) and
        Windows.PeekMessageW(Msg, 0, 0, 0, PM_REMOVE) do
  begin
    if Msg.message = WM_QUIT then
    begin
      Windows.PostQuitMessage(Integer(Msg.wParam));
      if Assigned(Application) then
        Application.Terminate;
      Break;
    end;
    if (CadencerTickMessage <> 0) and (Msg.message = CadencerTickMessage) then
    begin
      if Assigned(ASAPHandler) then
        ASAPHandler.FTickPending := False;
      Inc(IgnoredTicks);
      if IgnoredTicks >= 256 then
        Break;
      Continue;
    end;
    if HandlingCadencerTick and (Msg.message = WM_TIMER) and
       Assigned(ASAPHandler) and (Msg.hwnd = ASAPHandler.FWindow) then
    begin
      Inc(IgnoredTicks);
      if IgnoredTicks >= 256 then
        Break;
      Continue;
    end;
    if Msg.message = WM_PAINT then
    begin
      // Cap back-to-back renders on the same HWND (e.g. 1000 Hz mouse move ->
      // InvalidateRect), while still allowing both MainForm and TOSWSceneViewer
      // to paint in the same tick when both are invalidated (Alt-Tab / resize).
      if (PaintCount > 0) and ((Msg.hwnd = LastPaintWnd) or (PaintCount >= cMaxPaintsPerTick)) then
      begin
        // PeekMessageW with PM_REMOVE does not validate a window's update region,
        // so WM_PAINT remains pending for the next tick.
        StopPainting := True;
        Break;
      end;
      PaintStartTick := Windows.GetTickCount;
      Windows.TranslateMessage(@Msg);
      Windows.DispatchMessageW(@Msg);
      Inc(Dispatched);
      Inc(PaintCount);
      LastPaintWnd := Msg.hwnd;
      if Assigned(Application) and Application.Terminated then
        Break;
      if (PaintCount >= cMaxPaintsPerTick) or (DWORD(Windows.GetTickCount - PaintStartTick) >= 2) then
      begin
        StopPainting := True;
        Break;
      end;
      Continue;
    end;
    Windows.TranslateMessage(@Msg);
    Windows.DispatchMessageW(@Msg);
    Inc(Dispatched);
    if Assigned(Application) and Application.Terminated then
      Break;
  end;
  if StopPainting and (not (Assigned(Application) and Application.Terminated)) then
  begin
    // Drain any input, window-management, or WM_TIMER messages that arrived
    // during WMPaint without permitting another WM_PAINT in the same tick.
    DrainNonPaintMessages(cMaxPostPaintMessages);
  end;
  CheckSynchronize;
end;

function EnsureCadencerWndClass: Boolean;
var
  WC: WNDCLASSW;
begin
  if CadencerWndClassRegistered then
  begin
    Result := True;
    Exit;
  end;
  FillChar(WC, SizeOf(WC), 0);
  WC.lpfnWndProc := @CadencerMsgWndProc;
  WC.hInstance := System.HInstance;
  WC.lpszClassName := @cCadencerWndClassNameW[0];
  if (Windows.RegisterClassW(@WC) <> 0) or
     (Windows.GetLastError = ERROR_CLASS_ALREADY_EXISTS) then
    CadencerWndClassRegistered := True;
  Result := CadencerWndClassRegistered;
end;
{$ENDIF}
{$ENDIF}

{ @routine $50A70C GetASAPCadencerCount }
function GetASAPCadencerCount: Integer;
begin
  if ActiveCadencers <> nil then Result := ActiveCadencers.Count else Result := 0;
end;
{ @end $50A70C }

{ @routine $50A724 RegisterASAPCadencer }
procedure RegisterASAPCadencer(Cadencer: TOSWCadencer);
begin
  if Cadencer.FMode = cmASAP then
  begin
    if ActiveCadencers = nil then ActiveCadencers := TList.Create;
    if ActiveCadencers.IndexOf(Cadencer) < 0 then
    begin
      ActiveCadencers.Add(Cadencer);
      if ASAPHandler = nil then ASAPHandler := TASAPHandler.Create
      {$IFDEF FPC}
      {$IFNDEF LINUX}
      else if (not HandlingCadencerTick) and (ASAPHandler.FTimer = 0) and (not ASAPHandler.FTickPending) then
        ASAPHandler.PostTick;
      {$ENDIF}
      {$ENDIF};
    end;
  end
  else if Cadencer.FMode = cmApplicationIdle then
    Application.OnIdle := Cadencer.OnIdleEvent;
end;
{ @end $50A724 }

{ @routine $50A7A0 UnregisterASAPCadencer }
procedure UnregisterASAPCadencer(Cadencer: TOSWCadencer);
var
  Index: Integer;
begin
  if Cadencer.FMode = cmASAP then
  begin
    if ActiveCadencers <> nil then
    begin
      Index := ActiveCadencers.IndexOf(Cadencer);
      if Index >= 0 then ActiveCadencers[Index] := nil;
    end;
  end
  else if Cadencer.FMode = cmApplicationIdle then
    Application.OnIdle := nil;
end;
{ @end $50A7A0 }

{$IFDEF LINUX}
constructor TTimerThread.Create(CreateSuspended: Boolean);
begin
  inherited Create(CreateSuspended);
end;

procedure TTimerThread.Execute;
var
  Current, AfterSync, Frequency, Next: Int64;
begin
  OSWCrossPlatform.QueryPerformanceFrequency(Frequency);
  OSWCrossPlatform.QueryPerformanceCounter(Current);
  Next := Current + Frequency * FInterval div 1000;
  while not Terminated do
  begin
    FHandler.FCriticalSection.Acquire;
    FHandler.FCriticalSection.Release;
    while not Terminated do
    begin
      OSWCrossPlatform.QueryPerformanceCounter(Current);
      if Current >= Next then Break;
      Sleep(1);
    end;
    if not Terminated then
    begin
      Synchronize(FHandler.TimerProc);
      OSWCrossPlatform.QueryPerformanceCounter(AfterSync);
      Next := Current + Frequency * FInterval div 1000;
      if Next <= AfterSync then Next := AfterSync + Frequency * FInterval div 1000;
    end;
  end;
end;

{$ENDIF}

{ @routine $50A7EC TASAPHandler_Create }
constructor TASAPHandler.Create;
begin
  inherited Create;
  {$IFDEF LINUX}
  FCriticalSection := TCriticalSection.Create;
  FCriticalSection.Acquire;
  FThread := TTimerThread.Create(False);
  with FThread do
  begin
    FHandler := Self;
    FreeOnTerminate := False;
    Priority := tpTimeCritical;
    FInterval := 1;
  end;
  FCriticalSection.Release;
  {$ELSE}
  {$IFDEF FPC}
  FTickPending := False;
  FYieldingToIdle := False;
  FIdleRegistered := False;
  FLastIdleTick := Windows.GetTickCount;
  FPostedTicksSinceIdle := 0;
  FWindow := 0;
  if EnsureCadencerWndClass then
  begin
    FWindow := CreateWindowExW(0, @cCadencerWndClassNameW[0], nil, 0,
      0, 0, 0, 0, cHwndMessage, 0, System.HInstance, nil);
    if FWindow <> 0 then
      SetWindowLongPtrW(FWindow, GWLP_USERDATA, PtrInt(Self));
  end;
  if Assigned(Application) then
  begin
    Application.AddOnIdleHandler(OnAppIdle, True);
    FIdleRegistered := True;
  end;
  PostTick;
  {$ELSE}
  FWindow := Classes.AllocateHWnd(WindowProc);
  PostMessage(FWindow, CadencerTickMessage, 0, 0);
  {$ENDIF}
  {$ENDIF}
end;
{ @end $50A7EC }

{ @routine $50A844 TASAPHandler_Destroy }
destructor TASAPHandler.Destroy;
begin
  {$IFDEF LINUX}
  FCriticalSection.Acquire;
  FThread.Terminate;
  CheckSynchronize;
  FThread.WaitFor;
  FThread.Free;
  FCriticalSection.Free;
  {$ELSE}
  if FTimer <> 0 then KillTimer(FWindow, FTimer);
  {$IFDEF FPC}
  if FIdleRegistered and Assigned(Application) then
  begin
    Application.RemoveOnIdleHandler(OnAppIdle);
    FIdleRegistered := False;
  end;
  if FWindow <> 0 then
  begin
    SetWindowLongPtrW(FWindow, GWLP_USERDATA, 0);
    DestroyWindow(FWindow);
    FWindow := 0;
  end;
  FTickPending := False;
  FYieldingToIdle := False;
  {$ELSE}
  Classes.DeallocateHWnd(FWindow);
  {$ENDIF}
  {$ENDIF}
  inherited Destroy;
end;
{ @end $50A844 }

{$IFDEF FPC}
{$IFNDEF LINUX}
procedure TASAPHandler.PostTick;
begin
  if (FWindow <> 0) and (CadencerTickMessage <> 0) and (not FTickPending) then
  begin
    FTickPending := PostMessage(FWindow, CadencerTickMessage, 0, 0);
    if (not FTickPending) and (FTimer = 0) then
      FTimer := SetTimer(FWindow, 1, 1, nil);
  end;
end;

function TASAPHandler.HasActiveCadencer: Boolean;
var
  I: Integer;
  Cadencer: TOSWCadencer;
begin
  Result := False;
  if not Assigned(ActiveCadencers) then
    Exit;
  for I := ActiveCadencers.Count - 1 downto 0 do
  begin
    Cadencer := TOSWCadencer(ActiveCadencers[I]);
    if Assigned(Cadencer) and (Cadencer.FMode = cmASAP) and Cadencer.Enabled and
       (Cadencer.FProgressDepth = 0) then
    begin
      Result := True;
      Exit;
    end;
  end;
end;

procedure TASAPHandler.OnAppIdle(Sender: TObject; var Done: Boolean);
begin
  // LCL TApplication.Idle runs only after TWin32WidgetSet.AppProcessMessages
  // has emptied the Win32 message queue and executed ReleaseComponents +
  // ProcessAsyncCallQueue. Any previously posted tick has already been drained.
  FTickPending := False;
  FYieldingToIdle := False;
  FPostedTicksSinceIdle := 0;
  FLastIdleTick := Windows.GetTickCount;
  if FTimer <> 0 then
  begin
    KillTimer(FWindow, FTimer);
    FTimer := 0;
  end;
  if (ASAPHandler = Self) and (not HandlingCadencerTick) and
     Assigned(Application) and (not Application.Terminated) and HasActiveCadencer then
  begin
    PostTick;
    Done := False;
  end;
end;
{$ENDIF}
{$ENDIF}

{$IFDEF LINUX}
procedure TASAPHandler.TimerProc;
var
  Message: TLMessage;
begin
  Message.Msg := $1060D;
  Cadence(Message);
end;

procedure TASAPHandler.Cadence(var Message: TLMessage);
{$ELSE}
{ @routine $50A884 TASAPHandler_WindowProc }
procedure TASAPHandler.WindowProc(var Message: TMessage);
{$ENDIF}
var
  Index: Integer;
  Cadencer: TOSWCadencer;
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  AnyProgressed: Boolean;
  {$ENDIF}
  {$ENDIF}
begin
  {$IFDEF LINUX}
  if (ASAPHandler <> nil) and (ActiveCadencers <> nil) and (ActiveCadencers.Count <> 0) then
  begin
  {$ELSE}
  if Message.Msg = WM_TIMER then
  begin
    if FTimer <> 0 then
    begin
      KillTimer(FWindow, FTimer);
      FTimer := 0;
    end;
    {$IFDEF FPC}
    FYieldingToIdle := False;
    FLastIdleTick := Windows.GetTickCount;
    {$ENDIF}
  end
  {$IFDEF FPC}
  else if Message.Msg = CadencerTickMessage then
    FTickPending := False
  {$ENDIF};
  if (Message.Msg <> WM_TIMER) and (Cardinal(GetMessageTime) = GetTickCount) then
  begin
    Inc(FConsecutiveTicks);
    if FConsecutiveTicks > 5000 then
    begin
      if FTimer = 0 then FTimer := SetTimer(FWindow, 1, 1, nil);
      FConsecutiveTicks := 0;
    end;
  end
  else
    FConsecutiveTicks := 0;
  if FTimer <> 0 then
  begin
    Message.Result := 0;
    Exit;
  end;
  if not HandlingCadencerTick then
  begin
    HandlingCadencerTick := True;
    try
      if (Message.Msg = CadencerTickMessage) or (Message.Msg = WM_TIMER) then
      begin
        {$ENDIF}
        {$IFDEF FPC}
        {$IFNDEF LINUX}
        AnyProgressed := False;
        if Assigned(ActiveCadencers) then
        begin
        {$ENDIF}
        {$ENDIF}
        for Index := ActiveCadencers.Count - 1 downto 0 do
        begin
          Cadencer := TOSWCadencer(ActiveCadencers[Index]);
          if Assigned(Cadencer) and (Cadencer.FMode = cmASAP) and Cadencer.Enabled and
             (Cadencer.FProgressDepth = 0) then
          begin
            if Application.Terminated then Cadencer.SetEnabled(False)
            else
              try
                {$IFDEF FPC}
                {$IFNDEF LINUX}
                AnyProgressed := True;
                {$ENDIF}
                {$ENDIF}
                Cadencer.Progress;
                {$IFNDEF COMPANION}
                Cadencer.FProgressErrors := 0;
                {$ENDIF}
              except
                on E: Exception do
                begin
                  if Assigned(vOnCadencerException) and
                     ((Cadencer.FProgressErrors < 10) or ((Cadencer.FProgressErrors mod 100) = 0)) then
                    vOnCadencerException('OSWCadencer.Progress', E.ClassName, E.Message);
                  {$IFDEF COMPANION}
                  Application.HandleException(Self);
                  Cadencer.SetEnabled(False);
                  {$ELSE}
                  if Cadencer.FProgressErrors > 500 then
                  begin
                    Application.HandleException(Self);
                    Cadencer.SetEnabled(False);
                  end
                  else if Cadencer.FScene <> nil then
                    Cadencer.FScene.UnlockUpdating;
                  Inc(Cadencer.FProgressErrors);
                  {$ENDIF}
                end;
              end;
          end;
        end;
        {$IFDEF FPC}
        {$IFNDEF LINUX}
        if AnyProgressed and (not (Assigned(Application) and Application.Terminated)) then
          FlushPendingViewerPaints;
        {$ENDIF}
        {$ENDIF}
        {$IFNDEF LINUX}
        if Assigned(ActiveCadencers) then
          ActiveCadencers.Pack;
        if (ActiveCadencers = nil) or (ActiveCadencers.Count = 0) then
        begin
          if ActiveCadencers <> nil then
          begin
            ActiveCadencers.Free;
            ActiveCadencers := nil;
          end;
          if ASAPHandler <> nil then
          begin
            ASAPHandler.Free;
            ASAPHandler := nil;
          end;
        end
        else
          {$IFDEF FPC}
          if AnyProgressed then
          begin
            // Simulation and rendering are already strictly 1:1 via
            // FlushPendingViewerPaints above. Keep the loop hot with PostTick
            // (0ms wait, zero SetTimer/AppWaitMessage overhead) and only yield
            // to LCL TApplication.Idle once per 250 ms (when no mouse/key input
            // is currently queued, or at a 1000 ms hard ceiling) so
            // ReleaseComponents, ProcessAsyncCallQueue, and external
            // Application.ProcessMessages run cleanly without 15ms timer
            // stalls during high-rate mouse movement. OnAppIdle (registered
            // AsFirst=True) forces Done := False and immediately calls PostTick
            // so AppWaitMessage never sleeps while an ASAP cadencer is active.
            if FIdleRegistered and (DWORD(Windows.GetTickCount - FLastIdleTick) >= 250) and
               (((Windows.GetQueueStatus($0007) shr 16) = 0) or
                (DWORD(Windows.GetTickCount - FLastIdleTick) >= 1000)) then
            begin
              FYieldingToIdle := True;
              FPostedTicksSinceIdle := 0;
              if FTimer = 0 then
                FTimer := SetTimer(FWindow, 1, 15, nil);
            end
            else
              PostTick;
          end
          else if FTimer = 0 then
            FTimer := SetTimer(FWindow, 1, 15, nil);
          {$ELSE}
          PostMessage(FWindow, CadencerTickMessage, 0, 0);
          {$ENDIF}
        {$IFDEF FPC}
        end;
        {$ENDIF}
      end;
    finally
      HandlingCadencerTick := False;
      {$IFDEF FPC}
      if (ASAPHandler = Self) and Assigned(ActiveCadencers) and (ActiveCadencers.Count > 0) and
         (FTimer = 0) and (not FTickPending) and (not FYieldingToIdle) then
        PostTick;
      {$ENDIF}
    end;
    {$ENDIF}
  end;
  {$IFNDEF LINUX}
  Message.Result := 0;
  {$ENDIF}
end;
{ @end $50A884 }

{ @routine $50AAE0 TOSWCadencer_Create }
constructor TOSWCadencer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTimeReference := cmPerformanceCounter;
  FDownTime := GetRawReferenceTime;
  FOriginTime := FDownTime;
  FTimeMultiplier := 1;
  FSleepLength := -1;
  FProgressErrors := 0;
  FProgressPaused := False;
  {$IFDEF FPC}{$IFNDEF LINUX}
  FDecoupleInit := False;
  FHadRenderOnlySinceLastSim := False;
  FPrevMouseButtonsDown := False;
  FLastRenderTime := 0;
  FLastSimStartQpc := 0;
  FLastSimEndQpc := 0;
  FSmoothedFullSimMs := 0;
  FLastPostSimMs := 0;
  {$ENDIF}{$ENDIF}
  SetMode(cmASAP);
  SetEnabled(True);
end;
{ @end $50AAE0 }

{ @routine $50AB70 TOSWCadencer_Destroy }
destructor TOSWCadencer.Destroy;
begin
  UnregisterASAPCadencer(Self);
  FSubscribers.Free;
  FSubscribers := nil;
  inherited Destroy;
end;
{ @end $50AB70 }

{ @routine $50ABAC TOSWCadencer_Subscribe }
procedure TOSWCadencer.Subscribe(Client: TOSWCadenceAbleComponent);
begin
  if FSubscribers = nil then FSubscribers := TList.Create;
  if FSubscribers.IndexOf(Client) < 0 then
  begin
    FSubscribers.Add(Client);
    Client.FreeNotification(Self);
  end;
end;
{ @end $50ABAC }

{ @routine $50ABEC TOSWCadencer_Unsubscribe }
procedure TOSWCadencer.Unsubscribe(Client: TOSWCadenceAbleComponent);
var
  Index: Integer;
begin
  if FSubscribers <> nil then
  begin
    Index := FSubscribers.IndexOf(Client);
    if Index >= 0 then
    begin
      FSubscribers.Delete(Index);
      Client.RemoveFreeNotification(Self);
    end;
  end;
end;
{ @end $50ABEC }

{ @routine $50AC1C TOSWCadencer_Notification }
procedure TOSWCadencer.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if Operation = opRemove then
  begin
    if AComponent = FScene then FScene := nil;
    if FSubscribers <> nil then FSubscribers.Remove(AComponent);
  end;
  inherited Notification(AComponent, Operation);
end;
{ @end $50AC1C }

{ @routine $50AC54 TOSWCadencer_Loaded }
procedure TOSWCadencer.Loaded;
begin
  inherited Loaded;
  RestartASAP;
end;
{ @end $50AC54 }

{ @routine $50AC68 TOSWCadencer_OnIdleEvent }
procedure TOSWCadencer.OnIdleEvent(Sender: TObject; var Done: Boolean);
begin
  Progress;
  Done := False;
end;
{ @end $50AC68 }

{ @routine $50AC78 TOSWCadencer_RestartASAP }
procedure TOSWCadencer.RestartASAP;
begin
  if not (csLoading in ComponentState) then
    if (FMode in [cmASAP, cmApplicationIdle]) and not (csDesigning in ComponentState) and
       Assigned(FScene) and Enabled then
      RegisterASAPCadencer(Self)
    else
      UnregisterASAPCadencer(Self);
end;
{ @end $50AC78 }

{ @routine $50ACA8 TOSWCadencer_SetEnabled }
procedure TOSWCadencer.SetEnabled(Value: Boolean);
begin
  if (Value <> Enabled) and (not Value or (FTimeMultiplier <> 0)) then
  begin
    FEnabled := Value;
    if not (csDesigning in ComponentState) then
    begin
      if Enabled then FOriginTime := GetRawReferenceTime + FOriginTime - FDownTime
      else FDownTime := GetRawReferenceTime;
      RestartASAP;
    end;
  end;
end;
{ @end $50ACA8 }

{ @routine $50AD04 TOSWCadencer_SetScene }
procedure TOSWCadencer.SetScene(Value: TOSWScene);
begin
  if Value <> FScene then
  begin
    if FScene <> nil then
    begin
      FScene.RemoveFreeNotification(Self);
      FScene.Cadencer := nil;
    end;
    FScene := Value;
    if FScene <> nil then
    begin
      FScene.FreeNotification(Self);
      FScene.Cadencer := Self;
    end;
    RestartASAP;
  end;
end;
{ @end $50AD04 }

{ @routine $50AD44 TOSWCadencer_SetTimeMultiplier }
procedure TOSWCadencer.SetTimeMultiplier(const Value: Double);
var
  RawTime: Double;
begin
  if Value <> FTimeMultiplier then
  begin
    if Value = 0 then
    begin
      if FTimeMultiplier <> 0 then FLastMultiplier := FTimeMultiplier;
      SetEnabled(False);
    end
    else
    begin
      RawTime := GetRawReferenceTime;
      if FTimeMultiplier = 0 then
      begin
        FTimeMultiplier := Value;
        SetEnabled(True);
        FOriginTime := RawTime - (RawTime - FOriginTime) * FLastMultiplier / Value;
      end
      else
        FOriginTime := RawTime - (RawTime - FOriginTime) * FTimeMultiplier / Value;
    end;
    FTimeMultiplier := Value;
  end;
end;
{ @end $50AD44 }

{ @routine $50AE08 TOSWCadencer_StoreTimeMultiplier }
function TOSWCadencer.StoreTimeMultiplier: Boolean;
begin
  Result := FTimeMultiplier <> 1;
end;
{ @end $50AE08 }

{ @routine $50AE20 TOSWCadencer_SetMode }
procedure TOSWCadencer.SetMode(Value: TOSWCadencerMode);
begin
  if Value <> FMode then
  begin
    if FMode <> cmManual then UnregisterASAPCadencer(Self);
    FMode := Value;
    RestartASAP;
  end;
end;
{ @end $50AE20 }

{ @routine $50AE48 TOSWCadencer_SetTimeReference }
procedure TOSWCadencer.SetTimeReference(Value: TOSWCadencerTimeReference);
begin
  FTimeReference := Value;
end;
{ @end $50AE48 }

{ @routine $50AE4C TOSWCadencer_ProgressDeltaTime }
procedure TOSWCadencer.ProgressDeltaTime;
var
  RemainingTime: Double;
begin
  if FProgressPaused then
  begin
    if FFixedFrameRate > 0 then
      FProgressTime.DeltaTime := (1 / FFixedFrameRate) * FTimeMultiplier
    else
      FProgressTime.DeltaTime := GetCurrentTime - FProgressTime.NewTime;
    CurrentTime := FProgressTime.NewTime;
    FOriginTime := FProgressTime.DeltaTime / FTimeMultiplier + FOriginTime;
    if FProgressTime.DeltaTime > FProgressTime.NewTime then
      FProgressTime.DeltaTime := FProgressTime.NewTime;
    FLastTime := FProgressTime.NewTime - FProgressTime.DeltaTime;
  end
  else if FFixedFrameRate > 0 then
  begin
    FProgressTime.DeltaTime := (1 / FFixedFrameRate) * FTimeMultiplier;
    FProgressTime.NewTime := FProgressTime.NewTime + FProgressTime.DeltaTime;
  end
  else
  begin
    FProgressTime.NewTime := GetCurrentTime;
    FProgressTime.DeltaTime := FProgressTime.NewTime - FLastTime;
  end;
  if (FProgressTime.DeltaTime >= FMinDeltaTime) and (FProgressTime.DeltaTime >= FFixedDeltaTime) then
  begin
    if (FMaxDeltaTime > 0) and (FProgressTime.DeltaTime > FMaxDeltaTime) then
    begin
      if FProgressPaused then
      begin
        FProgressTime.DeltaTime := FMaxDeltaTime;
        FLastTime := FProgressTime.NewTime - FProgressTime.DeltaTime;
      end
      else
      begin
        FOriginTime := (FProgressTime.DeltaTime - FMaxDeltaTime) / FTimeMultiplier + FOriginTime;
        FProgressTime.DeltaTime := FMaxDeltaTime;
        FProgressTime.NewTime := FLastTime + FProgressTime.DeltaTime;
      end;
      CurrentTime := FProgressTime.NewTime;
    end;
    RemainingTime := FProgressTime.DeltaTime;
    if FFixedDeltaTime > 0 then FProgressTime.DeltaTime := FFixedDeltaTime;
    while RemainingTime >= FProgressTime.DeltaTime do
    begin
      FLastTime := FLastTime + FProgressTime.DeltaTime;
      if FProgressTime.DeltaTime <= 0 then Break;
      RemainingTime := RemainingTime - FProgressTime.DeltaTime;
    end;
  end;
end;
{ @end $50AE4C }

{ @routine $50B090 TOSWCadencer_Progress }
procedure TOSWCadencer.Progress;
var
  RemainingTime: Double;
  ProgressEvents, Index: Integer;
  Times: TProgressTimes;
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  TickStart: DWORD;
  CanDecouple, RunFullSim, UseCamOverride, MouseButtonsDown: Boolean;
  MinSimIntervalSec, MinRenderWindowSec: Double;
  ElapsedSinceSimStart, ElapsedSinceSimEnd: Double;
  LastSimDurSec, TargetRenderWindowSec, DecoupleAlpha: Double;
  RenderDeltaTime, NowTime: Double;
  NowQpc, SimStartQpc, SimPreEndQpc, PostStartQpc, SimEndQpc, SubT0, SubT1: Int64;
  ThisSimMs, FullTickMs: Single;
  {$ENDIF}
  {$ENDIF}
begin
  if FProgressDepth < 0 then Exit;
  if not Enabled then Exit;
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  if (FSleepLength >= 0) and
     ((FSleepLength > 1) or (gPortSettings.FpsLimit > 0) or (gPortSettings.VSyncMode <> cVSyncOff)) then
    SysUtils.Sleep(FSleepLength);
  {$ELSE}
  if FSleepLength >= 0 then SysUtils.Sleep(FSleepLength);
  {$ENDIF}
  {$ELSE}
  if FSleepLength >= 0 then SysUtils.Sleep(FSleepLength);
  {$ENDIF}
  if FMode = cmASAP then
  begin
    {$IFDEF FPC}
    {$IFNDEF LINUX}
    PumpPendingMessagesOnce;
    {$ELSE}
    Application.ProcessMessages;
    {$ENDIF}
    {$ELSE}
    Application.ProcessMessages;
    {$ENDIF}
    if (ActiveCadencers = nil) or (ActiveCadencers.IndexOf(Self) < 0) then Exit;
  end;
  Inc(FProgressDepth);
  try
    FFrameCount := FFrameCount + 1;
    if FProgressPaused then
    begin
      if FFixedFrameRate > 0 then
        FProgressTime.DeltaTime := (1 / FFixedFrameRate) * FTimeMultiplier
      else
        FProgressTime.DeltaTime := GetCurrentTime - FProgressTime.NewTime;
      CurrentTime := FProgressTime.NewTime;
      FOriginTime := FProgressTime.DeltaTime / FTimeMultiplier + FOriginTime;
      if FProgressTime.DeltaTime > FProgressTime.NewTime then
        FProgressTime.DeltaTime := FProgressTime.NewTime;
      FLastTime := FProgressTime.NewTime - FProgressTime.DeltaTime;
    end
    else if FFixedFrameRate > 0 then
    begin
      FProgressTime.DeltaTime := (1 / FFixedFrameRate) * FTimeMultiplier;
      FProgressTime.NewTime := FProgressTime.NewTime + FProgressTime.DeltaTime;
    end
    else
    begin
      FProgressTime.NewTime := GetCurrentTime;
      FProgressTime.DeltaTime := FProgressTime.NewTime - FLastTime;
      if FProgressTime.DeltaTime < 0 then
      begin
        FLastTime := FProgressTime.NewTime;
        FProgressTime.DeltaTime := 0;
      end;
    end;
    {$IFDEF FPC}
    {$IFNDEF LINUX}
    CanDecouple := Assigned(FOnRenderOnly) and gPortSettings.RenderSimDecoupling and
                   (FMode = cmASAP) and
                   (FFixedFrameRate = 0) and
                   (FFixedDeltaTime = 0) and
                   (not FProgressPaused) and
                   (not gSimDecoupleBlocked) and
                   (not (csDesigning in ComponentState)) and
                   (FTimeMultiplier > 0.0) and
                   (FTimeMultiplier <= 1.05);
    NowTime := FProgressTime.NewTime;
    if not FDecoupleInit then
    begin
      FLastRenderTime := NowTime;
      RenderDeltaTime := FProgressTime.DeltaTime;
    end
    else
    begin
      RenderDeltaTime := NowTime - FLastRenderTime;
      if RenderDeltaTime < 0.0 then
        RenderDeltaTime := 0.0
      else if RenderDeltaTime > 0.1 then
        RenderDeltaTime := 0.1;
    end;
    FLastRenderTime := NowTime;

    RunFullSim := True;
    if CanDecouple and FDecoupleInit and (CounterFrequency > 0) and
       (FLastSimStartQpc > 0) and
       ((FSmoothedFullSimMs > 1.0) or
        ((gActiveSimUnitLoad >= 512) and (FSmoothedFullSimMs > 0.4))) then
    begin
      { Sim cost grows with the simulated DeltaTime, so a longer render window
        only makes the next tick (and the frozen frame it causes) longer. The
        old 30 Hz mode with a 2x-sim window fed back on itself up to ~30 ms
        ticks every ~90 ms, which showed as choppy unit animation. Keep ticks
        short and frequent instead. }
      MinSimIntervalSec := 0.016667;   { up to 60 Hz sim, unlocked render }
      if FSmoothedFullSimMs <= 6.0 then
        MinRenderWindowSec := 0.012    { at least 12 ms of render-only frames after sim ends }
      else
        MinRenderWindowSec := 0.010;
      { Keep drag-box selection, orders, and unit-control HUD snappy (<= 16 ms) while mouse buttons are active or just released. }
      MouseButtonsDown := (Windows.GetAsyncKeyState(VK_LBUTTON) < 0) or
                          (Windows.GetAsyncKeyState(VK_RBUTTON) < 0);
      if MouseButtonsDown or FPrevMouseButtonsDown then
      begin
        if MinRenderWindowSec > 0.016 then
          MinRenderWindowSec := 0.016;
        if MinSimIntervalSec > 0.016 then
          MinSimIntervalSec := 0.016;
      end;
      FPrevMouseButtonsDown := MouseButtonsDown;

      OSWCrossPlatform.QueryPerformanceCounter(NowQpc);
      ElapsedSinceSimStart := (NowQpc - FLastSimStartQpc) / CounterFrequency;
      ElapsedSinceSimEnd := (NowQpc - FLastSimEndQpc) / CounterFrequency;
      gSimDecoupleActive := True;
      if (ElapsedSinceSimStart >= 0.0) and (ElapsedSinceSimEnd >= 0.0) and
         (ElapsedSinceSimStart < 0.25) and
         ((ElapsedSinceSimStart < MinSimIntervalSec) or
          (ElapsedSinceSimEnd < MinRenderWindowSec)) then
      begin
        RunFullSim := False;
        LastSimDurSec := (FLastSimEndQpc - FLastSimStartQpc) / CounterFrequency;
        if LastSimDurSec < 0.0 then
          LastSimDurSec := 0.0;
        TargetRenderWindowSec := MinSimIntervalSec - LastSimDurSec;
        if MinRenderWindowSec > TargetRenderWindowSec then
          TargetRenderWindowSec := MinRenderWindowSec;
        if TargetRenderWindowSec > 0.0001 then
          DecoupleAlpha := ElapsedSinceSimEnd / TargetRenderWindowSec
        else
          DecoupleAlpha := 1.0;
        if DecoupleAlpha < 0.0 then
          DecoupleAlpha := 0.0
        else if DecoupleAlpha > 1.0 then
          DecoupleAlpha := 1.0;
        gSimDecoupleAlpha := DecoupleAlpha;
        gSimDecoupleRenderTime := NowTime;
        if ElapsedSinceSimEnd > 0.0 then
        begin
          gSimDecoupleExtraAnimSec := ElapsedSinceSimEnd * FTimeMultiplier;
          if gSimDecoupleExtraAnimSec > 0.075 then
            gSimDecoupleExtraAnimSec := 0.075;
        end
        else
          gSimDecoupleExtraAnimSec := 0.0;
      end
      else
      begin
        gSimDecoupleAlpha := 1.0;
        gSimDecoupleExtraAnimSec := 0.0;
        gSimDecoupleRenderTime := NowTime;
      end;
    end
    else
    begin
      FPrevMouseButtonsDown := False;
      gSimDecoupleActive := False;
      gSimDecoupleAlpha := 1.0;
      gSimDecoupleExtraAnimSec := 0.0;
      gSimDecoupleRenderTime := NowTime;
    end;

    if not RunFullSim then
    begin
      { Decoupled render-only frame: keep FLastTime intact so the next full
        simulation tick receives the exact accumulated simulation DeltaTime,
        while camera movement, UI/cursor input, and OpenGL rendering run unlocked. }
      FProgressTime.DeltaTime := RenderDeltaTime;
      FProgressTime.NewTime := NowTime;
      SimStartQpc := 0;
      SimPreEndQpc := 0;
      PostStartQpc := 0;
      if CounterFrequency > 0 then
        OSWCrossPlatform.QueryPerformanceCounter(SimStartQpc);
      if Assigned(FScene) and (RenderDeltaTime > 0.0) then
      begin
        FProgressDepth := -FProgressDepth;
        try
          FScene.ProgressCamerasOnly(RenderDeltaTime, NowTime);
        finally
          FProgressDepth := -FProgressDepth;
        end;
      end;
      if (CounterFrequency > 0) and (SimStartQpc > 0) then
      begin
        OSWCrossPlatform.QueryPerformanceCounter(SimPreEndQpc);
        PostStartQpc := SimPreEndQpc;
        ThisSimMs := ((SimPreEndQpc - SimStartQpc) * 1000.0) / CounterFrequency + FLastPostSimMs;
        if ThisSimMs < 0.0 then ThisSimMs := 0.0;
        if gFrameStageTimings.SceneSimMs <= 0.0 then
          gFrameStageTimings.SceneSimMs := ThisSimMs
        else
          gFrameStageTimings.SceneSimMs := gFrameStageTimings.SceneSimMs * 0.85 + ThisSimMs * 0.15;
      end;
      { Never run commands, path completion or simulation callbacks twice. }
      if Assigned(FOnRenderOnly) and not gSimDecoupleBlocked then
        FOnRenderOnly(Self, RenderDeltaTime, NowTime);
      if (CounterFrequency > 0) and (PostStartQpc > 0) then
      begin
        OSWCrossPlatform.QueryPerformanceCounter(SimEndQpc);
        FLastPostSimMs := ((SimEndQpc - PostStartQpc) * 1000.0) / CounterFrequency;
        if FLastPostSimMs < 0.0 then FLastPostSimMs := 0.0;
      end;
      FHadRenderOnlySinceLastSim := True;
      if Assigned(FScene) then
        FScene.NotifyChange(Self);
      Exit;
    end;
    {$ENDIF}
    {$ENDIF}
    if (FProgressTime.DeltaTime >= FMinDeltaTime) and (FProgressTime.DeltaTime >= FFixedDeltaTime) then
    begin
      if (FMaxDeltaTime > 0) and (FProgressTime.DeltaTime > FMaxDeltaTime) then
      begin
        if FProgressPaused then
        begin
          FProgressTime.DeltaTime := FMaxDeltaTime;
          FLastTime := FProgressTime.NewTime - FProgressTime.DeltaTime;
        end
        else
        begin
          FOriginTime := (FProgressTime.DeltaTime - FMaxDeltaTime) / FTimeMultiplier + FOriginTime;
          FProgressTime.DeltaTime := FMaxDeltaTime;
          FProgressTime.NewTime := FLastTime + FProgressTime.DeltaTime;
        end;
        CurrentTime := FProgressTime.NewTime;
      end
      {$IFDEF FPC}
      {$IFNDEF LINUX}
      else if (FMaxDeltaTime <= 0) and FHadRenderOnlySinceLastSim and
              (not FProgressPaused) and (FProgressTime.DeltaTime > 0.1) then
      begin
        FOriginTime := (FProgressTime.DeltaTime - 0.1) / FTimeMultiplier + FOriginTime;
        FProgressTime.DeltaTime := 0.1;
        FProgressTime.NewTime := FLastTime + FProgressTime.DeltaTime;
        CurrentTime := FProgressTime.NewTime;
      end
      {$ENDIF}
      {$ENDIF};
      RemainingTime := FProgressTime.DeltaTime;
      if FFixedDeltaTime > 0 then FProgressTime.DeltaTime := FFixedDeltaTime;
      ProgressEvents := 0;
      {$IFDEF FPC}
      {$IFNDEF LINUX}
      SimStartQpc := 0;
      SimPreEndQpc := 0;
      PostStartQpc := 0;
      if CounterFrequency > 0 then
        OSWCrossPlatform.QueryPerformanceCounter(SimStartQpc);
      {$ENDIF}
      {$ENDIF}
      if (RemainingTime >= FProgressTime.DeltaTime) and Assigned(FBeforeProgress) and
        not (csDesigning in ComponentState) then
      begin
        {$IFDEF FPC}{$IFNDEF LINUX}
        if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
        {$ENDIF}{$ENDIF}
        FBeforeProgress(Self, FProgressTime.DeltaTime, FProgressTime.NewTime);
        {$IFDEF FPC}{$IFNDEF LINUX}
        if SubT0 <> 0 then
        begin
          SubT1 := ScriptPerfNowTicks;
          ScriptPerfRecordSimSub(SIM_SUB_BEFORE_PROGRESS, SubT1 - SubT0);
        end;
        {$ENDIF}{$ENDIF}
        ProgressEvents := 1;
      end;
      {$IFDEF FPC}
      {$IFNDEF LINUX}
      TickStart := Windows.GetTickCount;
      {$ENDIF}
      {$ENDIF}
      while RemainingTime >= FProgressTime.DeltaTime do
      begin
        Inc(ProgressEvents);
        {$IFDEF FPC}
        {$IFNDEF LINUX}
        if (FMode = cmASAP) and (ProgressEvents > 1) and
           (DWORD(Windows.GetTickCount - TickStart) >= 100) then
        begin
          DrainNonPaintMessages(64);
          TickStart := Windows.GetTickCount;
          if Assigned(Application) and Application.Terminated then
            Break;
        end;
        {$ENDIF}
        {$ENDIF}
        FLastTime := FLastTime + FProgressTime.DeltaTime;
        if Assigned(FScene) and (FProgressTime.DeltaTime <> 0) then
        begin
          FProgressDepth := -FProgressDepth;
          {$IFDEF FPC}
          {$IFNDEF LINUX}
          UseCamOverride := FHadRenderOnlySinceLastSim;
          if UseCamOverride then
          begin
            FHadRenderOnlySinceLastSim := False;
            FScene.SetCameraProgressOverride(True, RenderDeltaTime, FLastTime);
          end;
          {$ENDIF}
          {$ENDIF}
          try
            {$IFDEF FPC}{$IFNDEF LINUX}
            if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
            {$ENDIF}{$ENDIF}
            FScene.Progress(FProgressTime.DeltaTime, FLastTime);
            {$IFDEF FPC}{$IFNDEF LINUX}
            if SubT0 <> 0 then
            begin
              SubT1 := ScriptPerfNowTicks;
              ScriptPerfRecordSimSub(SIM_SUB_SCENE_PROGRESS, SubT1 - SubT0);
            end;
            {$ENDIF}{$ENDIF}
          finally
            {$IFDEF FPC}
            {$IFNDEF LINUX}
            if UseCamOverride then
              FScene.SetCameraProgressOverride(False, 0.0, 0.0);
            {$ENDIF}
            {$ENDIF}
            FProgressDepth := -FProgressDepth;
          end;
        end;
        Times.DeltaTime := FProgressTime.DeltaTime;
        Times.NewTime := FLastTime;
        if not FProgressPaused and Assigned(FSubscribers) then
        begin
          {$IFDEF FPC}{$IFNDEF LINUX}
          if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
          {$ENDIF}{$ENDIF}
          for Index := 0 to FSubscribers.Count - 1 do
            if FSubscribers.List^[Index] <> nil then
              TOSWCadenceAbleComponent(FSubscribers.List^[Index]).DoProgress(Times);
          {$IFDEF FPC}{$IFNDEF LINUX}
          if SubT0 <> 0 then
          begin
            SubT1 := ScriptPerfNowTicks;
            ScriptPerfRecordSimSub(SIM_SUB_SUBSCRIBERS_ALL, SubT1 - SubT0);
          end;
          {$ENDIF}{$ENDIF}
        end;
        {$IFDEF FPC}
        {$IFNDEF LINUX}
        if (CounterFrequency > 0) and (SimStartQpc > 0) then
        begin
          OSWCrossPlatform.QueryPerformanceCounter(SimPreEndQpc);
          PostStartQpc := SimPreEndQpc;
          ThisSimMs := ((SimPreEndQpc - SimStartQpc) * 1000.0) / CounterFrequency + FLastPostSimMs;
          if ThisSimMs < 0.0 then ThisSimMs := 0.0;
          if gFrameStageTimings.SceneSimMs <= 0.0 then
            gFrameStageTimings.SceneSimMs := ThisSimMs
          else
            gFrameStageTimings.SceneSimMs := gFrameStageTimings.SceneSimMs * 0.85 + ThisSimMs * 0.15;
        end;
        {$ENDIF}
        {$ENDIF}
        { Project.OnProgress may close the current capture. }
        {$IFDEF FPC}{$IFNDEF LINUX}
        if gScriptPerfCaptureActive then
          ScriptPerfRecordSimTick;
        {$ENDIF}{$ENDIF}
        if Assigned(FOnProgress) and not (csDesigning in ComponentState) then
        begin
          {$IFDEF FPC}{$IFNDEF LINUX}
          if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
          {$ENDIF}{$ENDIF}
          FOnProgress(Self, FProgressTime.DeltaTime, FLastTime);
          {$IFDEF FPC}{$IFNDEF LINUX}
          if SubT0 <> 0 then
          begin
            SubT1 := ScriptPerfNowTicks;
            ScriptPerfRecordSimSub(SIM_SUB_PROJECT_ONPROGRESS, SubT1 - SubT0);
          end;
          {$ENDIF}{$ENDIF}
        end;
        if FProgressTime.DeltaTime <= 0 then Break;
        RemainingTime := RemainingTime - FProgressTime.DeltaTime;
      end;
      if (ProgressEvents > 0) and Assigned(FAfterProgress) then
      begin
        {$IFDEF FPC}{$IFNDEF LINUX}
        if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
        {$ENDIF}{$ENDIF}
        FAfterProgress(Self, FProgressTime.DeltaTime, FProgressTime.NewTime);
        {$IFDEF FPC}{$IFNDEF LINUX}
        if SubT0 <> 0 then
        begin
          SubT1 := ScriptPerfNowTicks;
          ScriptPerfRecordSimSub(SIM_SUB_AFTER_PROGRESS, SubT1 - SubT0);
        end;
        {$ENDIF}{$ENDIF}
      end;
      {$IFDEF FPC}
      {$IFNDEF LINUX}
      if (CounterFrequency > 0) and (SimStartQpc > 0) then
      begin
        OSWCrossPlatform.QueryPerformanceCounter(SimEndQpc);
        if PostStartQpc > 0 then
        begin
          FLastPostSimMs := ((SimEndQpc - PostStartQpc) * 1000.0) / CounterFrequency;
          if FLastPostSimMs < 0.0 then FLastPostSimMs := 0.0;
        end
        else
          FLastPostSimMs := 0.0;
        FullTickMs := ((SimEndQpc - SimStartQpc) * 1000.0) / CounterFrequency;
        if FullTickMs < 0.0 then FullTickMs := 0.0;
        if SimPreEndQpc = 0 then
        begin
          if gFrameStageTimings.SceneSimMs <= 0.0 then
            gFrameStageTimings.SceneSimMs := FullTickMs
          else
            gFrameStageTimings.SceneSimMs := gFrameStageTimings.SceneSimMs * 0.85 + FullTickMs * 0.15;
        end;
        if CanDecouple then
        begin
          if FSmoothedFullSimMs <= 0.0 then
            FSmoothedFullSimMs := FullTickMs
          else
            FSmoothedFullSimMs := FSmoothedFullSimMs * 0.80 + FullTickMs * 0.20;
          FLastSimStartQpc := SimStartQpc;
          FLastSimEndQpc := SimEndQpc;
          FDecoupleInit := True;
          gSimDecoupleExtraAnimSec := 0.0;
          gSimDecoupleAlpha := 1.0;
          gSimDecoupleRenderTime := FLastTime;
          gSimDecoupleActive := (FSmoothedFullSimMs > 1.0) or
            ((gActiveSimUnitLoad >= 512) and (FSmoothedFullSimMs > 0.4));
        end
        else
        begin
          FDecoupleInit := False;
          FHadRenderOnlySinceLastSim := False;
          FPrevMouseButtonsDown := False;
          FLastSimStartQpc := 0;
          FLastSimEndQpc := 0;
          gSimDecoupleActive := False;
          gSimDecoupleAlpha := 1.0;
          gSimDecoupleExtraAnimSec := 0.0;
          gSimDecoupleRenderTime := FLastTime;
          if FProgressPaused then
            FSmoothedFullSimMs := 0.0;
        end;
      end;
      if (FMode = cmASAP) and (DWORD(Windows.GetTickCount - TickStart) >= 100) then
        DrainNonPaintMessages(64);
      {$ENDIF}
      {$ENDIF}
    end;
  finally
    Dec(FProgressDepth);
  end;
end;
{ @end $50B090 }

{ @routine $50B644 TOSWCadencer_GetRawReferenceTime }
function TOSWCadencer.GetRawReferenceTime: Double;
var
  Counter: Int64;
begin
  case FTimeReference of
    cmRTC: Result := Now * 86400;
    cmPerformanceCounter:
      begin
        if CounterFrequency <= 0 then
          if not OSWCrossPlatform.QueryPerformanceFrequency(CounterFrequency) then
            CounterFrequency := 0;
        if CounterFrequency > 0 then
        begin
          OSWCrossPlatform.QueryPerformanceCounter(Counter);
          Result := Counter / CounterFrequency;
        end
        else
          Result := Now * 86400;
      end;
    cmExternal: Result := CurrentTime;
  else
    Result := 0;
  end;
end;
{ @end $50B644 }

{ @routine $50B6A8 TOSWCadencer_GetCurrentTime }
function TOSWCadencer.GetCurrentTime: Double;
begin
  Result := (GetRawReferenceTime - FOriginTime) * FTimeMultiplier;
  CurrentTime := Result;
end;
{ @end $50B6A8 }

{ @routine $50B6D4 TOSWCadencer_GetProgressTimes }
function TOSWCadencer.GetProgressTimes: TProgressTimes;
begin
  Result.DeltaTime := FProgressTime.DeltaTime;
  Result.NewTime := FProgressTime.NewTime;
end;
{ @end $50B6D4 }

{$IFDEF LINUX}
function TOSWCadencer.IsBusy: Boolean;
begin
  Result := FProgressDepth <> 0;
end;

{$ENDIF}

{ @routine $50B6F8 TOSWCadencer_Reset }
procedure TOSWCadencer.Reset;
begin
  FLastTime := 0;
  FDownTime := GetRawReferenceTime;
  FOriginTime := FDownTime;
  {$IFDEF FPC}{$IFNDEF LINUX}
  FDecoupleInit := False;
  FHadRenderOnlySinceLastSim := False;
  FPrevMouseButtonsDown := False;
  FLastRenderTime := 0;
  FLastSimStartQpc := 0;
  FLastSimEndQpc := 0;
  FSmoothedFullSimMs := 0;
  FLastPostSimMs := 0;
  gSimDecoupleActive := False;
  gSimDecoupleAlpha := 1.0;
  gSimDecoupleExtraAnimSec := 0.0;
  gSimDecoupleRenderTime := 0.0;
  {$ENDIF}{$ENDIF}
end;
{ @end $50B6F8 }

{ @routine $50B72C TOSWCadencer_Restart }
procedure TOSWCadencer.Restart;
begin
  if Enabled and (FMode in [cmASAP, cmApplicationIdle]) then
    RegisterASAPCadencer(Self)
  else
    UnregisterASAPCadencer(Self);
end;
{ @end $50B72C }

{$IFDEF LINUX}
procedure TOSWCadencer.SetCurrentTime(Value: Double);
begin
  FLastTime := Value - (CurrentTime - FLastTime);
  FOriginTime := FOriginTime + (CurrentTime - Value);
  CurrentTime := Value;
end;
{$ENDIF}

{ @routine $50B748 TOSWCustomCadencedComponent_Destroy }
destructor TOSWCustomCadencedComponent.Destroy;
begin
  SetCadencer(nil);
  inherited Destroy;
end;
{ @end $50B748 }

{ @routine $50B778 TOSWCustomCadencedComponent_Notification }
procedure TOSWCustomCadencedComponent.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = FCadencer) then SetCadencer(nil);
  inherited Notification(AComponent, Operation);
end;
{ @end $50B778 }

{ @routine $50B7A4 TOSWCustomCadencedComponent_SetCadencer }
procedure TOSWCustomCadencedComponent.SetCadencer(Value: TOSWCadencer);
begin
  if Value <> FCadencer then
  begin
    if FCadencer <> nil then FCadencer.Unsubscribe(Self);
    FCadencer := Value;
    if FCadencer <> nil then FCadencer.Subscribe(Self);
  end;
end;
{ @end $50B7A4 }

// @unit-initialization $50B828
initialization
  {$IFNDEF LINUX}
  CadencerTickMessage := RegisterWindowMessage('TickOSWCadencer');
  {$ENDIF}
  if not OSWCrossPlatform.QueryPerformanceFrequency(CounterFrequency) then CounterFrequency := 0;
// @unit-finalization $50B7D0
finalization
  if Assigned(ActiveCadencers) then FreeAndNil(ActiveCadencers);
  if Assigned(ASAPHandler) then FreeAndNil(ASAPHandler);
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  SetLength(PendingPaintFlushers, 0);
  if CadencerWndClassRegistered then
  begin
    Windows.UnregisterClassW(@cCadencerWndClassNameW[0], System.HInstance);
    CadencerWndClassRegistered := False;
  end;
  {$ENDIF}
  {$ENDIF}
end.
