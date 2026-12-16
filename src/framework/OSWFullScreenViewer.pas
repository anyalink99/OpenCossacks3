unit OSWFullScreenViewer;

interface

uses Types, {$IFDEF LINUX}LCLType, LCLIntf, LMessages{$ELSE}Windows, Messages{$ENDIF},
  Classes, Controls, Forms, Menus, OSWContext, OSWScene,
  {$IFNDEF LINUX}OSWWin32Viewer, {$ENDIF}OSWOpenGL, OSWMisc;

type
  TOSWScreenDepth = (sd8bits, sd16bits, sd24bits, sd32bits); // @size $01
  TOSWFullScreenViewer = class(TOSWNonVisualViewer) // @size $100
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  private
    FCachedHandle: HWND;
    FPaintPending: Boolean;
    FVSyncApplied: Boolean;
    FAppliedVSyncMode: TVSyncMode;
    FAppliedVSyncContext: TOSWContext;
    procedure FlushPendingPaint;
  {$ENDIF}
  {$ENDIF}
  public
    FOwnsWindow: Boolean; // @offset $58
    FWindow: TForm; // @offset $5C
    FDeviceContext: TOSWDeviceContext; // @offset $60
    FColorDepth: TOSWScreenDepth; // @offset $64
    FActive: Boolean; // @offset $65
    FDisplayModeChanged: Boolean; // @offset $66
    FManualRendering: Boolean; // @offset $67
    FModeUpdateCount: Integer; // @offset $68
    FOnMouseDown: TMouseEvent; // @offset $70
    FOnMouseUp: TMouseEvent; // @offset $78
    FOnMouseMove: TMouseMoveEvent; // @offset $80
    FOnMouseWheel: TMouseWheelEvent; // @offset $88
    FOnMouseWheelDown: TMouseWheelUpDownEvent; // @offset $90
    FOnMouseWheelUp: TMouseWheelUpDownEvent; // @offset $98
    FOnClick: TNotifyEvent; // @offset $A0
    FOnDblClick: TNotifyEvent; // @offset $A8
    FOnKeyDown: TKeyEvent; // @offset $B0
    FOnKeyUp: TKeyEvent; // @offset $B8
    FOnKeyPress: TKeyPressEvent; // @offset $C0
    FOnClose: TCloseEvent; // @offset $C8
    FOnCloseQuery: TCloseQueryEvent; // @offset $D0
    FWindowProc: TWndMethod; // @offset $D8
    FKeepOnTop: Boolean; // @offset $E0
    FVSyncMode: TVSyncMode; // @offset $E1
    FFrequency: Integer; // @offset $E4
    FCursor: TCursor; // @offset $E8
    FPopupMenu: TPopupMenu; // @offset $EC
    FOnPaint: TNotifyEvent; // @offset $F0
    FVideoModeIndex: Integer; // @offset $F8
    procedure SetOnMouseWheelDown(const Value: TMouseWheelUpDownEvent); // @addr $57BA2C
    procedure SetOnMouseWheelUp(const Value: TMouseWheelUpDownEvent); // @addr $57BA60
    procedure SetOnMouseDown(const Value: TMouseEvent); // @addr $57BB30
    procedure SetOnMouseUp(const Value: TMouseEvent); // @addr $57BB5C
    procedure SetOnMouseMove(const Value: TMouseMoveEvent); // @addr $57BAFC
    procedure SetOnMouseWheel(const Value: TMouseWheelEvent); // @addr $57B9F8
    procedure SetOnClick(const Value: TNotifyEvent); // @addr $57BA94
    procedure SetOnDblClick(const Value: TNotifyEvent); // @addr $57BAC8
    procedure SetOnKeyDown(const Value: TKeyEvent); // @addr $57B9C4
    procedure SetOnKeyUp(const Value: TKeyEvent); // @addr $57B990
    procedure SetOnKeyPress(const Value: TKeyPressEvent); // @addr $57B95C
    procedure SetOnClose(const Value: TCloseEvent); // @addr $57B928
    procedure SetOnCloseQuery(const Value: TCloseQueryEvent); // @addr $57B8F4
  public
    FSuppressRendering: Boolean; // @offset $FC
    constructor Create(AOwner: TComponent); override; // @addr $57AF04 @slot $2C
    destructor Destroy; override; // @addr $57AFA8
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $57B178 @slot $10
    procedure DoBufferStructuralChange(Sender: TObject); override; // @addr $57B014 @slot $38
    procedure Invalidate; // @addr $57AFFC
    procedure SetActive(Value: Boolean); // @addr $57B3A4
    procedure Startup; // @addr $57B3BC
    procedure Shutdown; // @addr $57B550
    procedure BindFormEvents; // @addr $57B5EC
    procedure DoCloseQuery(Sender: TObject; var CanClose: Boolean); // @addr $57B72C
    procedure DoActivate(Sender: TObject); // @addr $57B7BC
    procedure DoDeactivate(Sender: TObject); // @addr $57B7D8
    procedure DoFormDestroy(Sender: TObject); // @addr $57B7F4
    procedure RestoreDefaultScreenMode; // @addr $57B2CC
    procedure UseCurrentResolution; // @addr $57B2DC
    procedure DestroyOwnedForm; // @addr $57BBE8
    procedure WndProc(var Message: {$IFDEF LINUX}TLMessage{$ELSE}TMessage{$ENDIF}); // @addr $57B790
    procedure SetForm(Value: TForm); // @addr $57B814
    function GetHandle: HWND; // @addr $57BBD4
    procedure DoBeforeRender(Sender: TObject); // @addr $57AFE8
    procedure DoBufferChange(Sender: TObject); override; // @addr $57AFF4 @slot $34
    procedure PrepareOSWContext; override; // @addr $57B0F4 @slot $30
    procedure Render(BaseObject: TOSWBaseSceneObject); override; // @addr $57B0F8 @slot $3C
    procedure BeginUpdate; // @addr $57B150
    procedure EndUpdate; // @addr $57B154
    procedure SetCursor(Value: TCursor); // @addr $57BB88
    procedure SetStayOnTop(Value: Boolean); // @addr $57B8D8
    procedure SetPopupMenu(Value: TPopupMenu); // @addr $57BBA8
    procedure SetManualRendering(Value: Boolean); // @addr $57BBC8
    procedure SetScreenDepth(Value: TOSWScreenDepth); // @addr $57B7FC
    procedure DoPaint(Sender: TObject); // @addr $57B75C
    procedure Reactivate; // @unbound
    function LastFrameTime: Single; // @unbound
    function FramesPerSecond: Single; // @unbound
    function FramesPerSecondText(Decimals: Integer): AnsiString; // @unbound
    procedure ResetPerformanceMonitor; // @unbound
    function GetScreenMode: Integer; // @unbound
    function CreateOwnedForm: TForm; // @unbound
    procedure SetScreenMode(Index: Integer); // @addr $57B1C4
  published
    property ManualRendering: Boolean read FManualRendering write SetManualRendering;
    property ScreenDepth: TOSWScreenDepth read FColorDepth write SetScreenDepth default sd32bits;
    property StayOnTop: Boolean read FKeepOnTop write SetStayOnTop default False;
    property VSync: TVSyncMode read FVSyncMode write FVSyncMode default vsmSync;
    property RefreshRate: Integer read FFrequency write FFrequency;
    property Cursor: TCursor read FCursor write SetCursor default crDefault;
    property PopupMenu: TPopupMenu read FPopupMenu write SetPopupMenu;
    property OnClose: TCloseEvent read FOnClose write SetOnClose;
    property OnKeyUp: TKeyEvent read FOnKeyUp write SetOnKeyUp;
    property OnKeyDown: TKeyEvent read FOnKeyDown write SetOnKeyDown;
    property OnKeyPress: TKeyPressEvent read FOnKeyPress write SetOnKeyPress;
    property OnCloseQuery: TCloseQueryEvent read FOnCloseQuery write SetOnCloseQuery;
    property OnClick: TNotifyEvent read FOnClick write SetOnClick;
    property OnDblClick: TNotifyEvent read FOnDblClick write SetOnDblClick;
    property OnMouseDown: TMouseEvent read FOnMouseDown write SetOnMouseDown;
    property OnMouseUp: TMouseEvent read FOnMouseUp write SetOnMouseUp;
    property OnMouseMove: TMouseMoveEvent read FOnMouseMove write SetOnMouseMove;
    property OnMouseWheel: TMouseWheelEvent read FOnMouseWheel write SetOnMouseWheel;
    property OnMouseWheelDown: TMouseWheelUpDownEvent read FOnMouseWheelDown write SetOnMouseWheelDown;
    property OnMouseWheelUp: TMouseWheelUpDownEvent read FOnMouseWheelUp write SetOnMouseWheelUp;
    property OnPaint: TNotifyEvent read FOnPaint write FOnPaint;
    property Form: TForm read FWindow write SetForm;
    property ScreenMode: Integer read FVideoModeIndex;
    property NoRender: Boolean read FSuppressRendering write FSuppressRendering;
    property SwitchedResolution: Boolean read FDisplayModeChanged;
  end;

implementation

uses OSWCrossPlatform, SysUtils, OSWScreen, OSWViewer{$IFDEF LINUX}, Gtk2Proc{$ELSE}{$IFDEF FPC}, OSWCadencer{$ENDIF}{$ENDIF};

const
  BitDepth: array[0..3] of Integer = (8, 16, 24, 32); // @addr $8F7070

{ @routine $57AF04 TOSWFullScreenViewer_Create }
constructor TOSWFullScreenViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FFrequency := 0;
  FOwnsWindow := False;
  FManualRendering := False;
  FSuppressRendering := True;
  FActive := False;
  FWindow := nil;
  FWindowProc := nil;
  SetWidth(800);
  SetHeight(600);
  FColorDepth := sd32bits;
  FVSyncMode := vsmSync;
  FCursor := 0;
  FBuffer.FOnViewerBeforeRender := DoBeforeRender;
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  FCachedHandle := 0;
  FPaintPending := False;
  FVSyncApplied := False;
  FAppliedVSyncMode := vsmSync;
  FAppliedVSyncContext := nil;
  RegisterPendingPaintFlusher(FlushPendingPaint);
  {$ENDIF}
  {$ENDIF}
end;
{ @end $57AF04 }

{ @routine $57AFA8 TOSWFullScreenViewer_Destroy }
destructor TOSWFullScreenViewer.Destroy;
begin
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  UnregisterPendingPaintFlusher(FlushPendingPaint);
  FCachedHandle := 0;
  FPaintPending := False;
  {$ENDIF}
  {$ENDIF}
  FSuppressRendering := True;
  SetActive(False);
  SetForm(nil);
  inherited Destroy;
end;
{ @end $57AFA8 }

{ @routine $57AFE8 TOSWFullScreenViewer_DoBeforeRender }
procedure TOSWFullScreenViewer.DoBeforeRender(Sender: TObject);
{$IFDEF FPC}
{$IFNDEF LINUX}
var
  CurCtx: TOSWContext;
  TargetInterval: Integer;
{$ENDIF}
{$ENDIF}
begin
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  FPaintPending := False;
  if FBuffer <> nil then
    CurCtx := FBuffer.RenderingContext
  else
    CurCtx := nil;
  if (not FVSyncApplied) or (FAppliedVSyncMode <> FVSyncMode) or (FAppliedVSyncContext <> CurCtx) then
  begin
    if WGL_EXT_swap_control and Assigned(wglSwapIntervalEXT) then
    begin
      if FVSyncMode = vsmSync then
        TargetInterval := 1
      else
        TargetInterval := 0;
      if Assigned(wglGetSwapIntervalEXT) then
      begin
        if wglGetSwapIntervalEXT() <> TargetInterval then
          wglSwapIntervalEXT(TargetInterval);
      end
      else
        wglSwapIntervalEXT(TargetInterval);
    end;
    FVSyncApplied := True;
    FAppliedVSyncMode := FVSyncMode;
    FAppliedVSyncContext := CurCtx;
  end;
  {$ELSE}
  SetupVSync(FVSyncMode);
  {$ENDIF}
  {$ELSE}
  SetupVSync(FVSyncMode);
  {$ENDIF}
end;
{ @end $57AFE8 }

{ @routine $57AFF4 TOSWFullScreenViewer_DoBufferChange }
procedure TOSWFullScreenViewer.DoBufferChange(Sender: TObject);
begin
  Invalidate;
end;
{ @end $57AFF4 }

{ @routine $57AFFC TOSWFullScreenViewer_Invalidate }
procedure TOSWFullScreenViewer.Invalidate;
{$IFDEF FPC}
{$IFNDEF LINUX}
var
  Wnd: HWND;
{$ENDIF}
{$ENDIF}
begin
  if (FWindow <> nil) and not FBuffer.FRendering then
  begin
    {$IFDEF FPC}
    {$IFNDEF LINUX}
    if FPaintPending then
      Exit;
    Wnd := FCachedHandle;
    if (Wnd = 0) and FWindow.HandleAllocated then
    begin
      Wnd := FWindow.Handle;
      FCachedHandle := Wnd;
    end;
    if Wnd <> 0 then
    begin
      FPaintPending := True;
      Windows.InvalidateRect(Wnd, nil, False);
    end
    else
      FWindow.Invalidate;
    {$ELSE}
    FWindow.Invalidate;
    {$ENDIF}
    {$ELSE}
    FWindow.Invalidate;
    {$ENDIF}
  end;
end;
{ @end $57AFFC }

{$IFDEF FPC}
{$IFNDEF LINUX}
procedure TOSWFullScreenViewer.FlushPendingPaint;
var
  Wnd: HWND;
  ClientRect: TRect;
begin
  if (not FPaintPending) or (FBuffer = nil) or FBuffer.FRendering then
    Exit;
  if (not FActive) or FManualRendering or (FWindow = nil) or
     (FSuppressRendering and (not Assigned(FOnPaint))) then
  begin
    FPaintPending := False;
    Exit;
  end;
  Wnd := FCachedHandle;
  if (Wnd <> 0) and (not Windows.IsWindow(Wnd)) then
  begin
    Wnd := 0;
    FCachedHandle := 0;
  end;
  if (Wnd = 0) and FWindow.HandleAllocated then
  begin
    Wnd := FWindow.Handle;
    FCachedHandle := Wnd;
  end;
  if (Wnd = 0) or (not Windows.IsWindowVisible(Wnd)) or
     (not Windows.GetClientRect(Wnd, ClientRect)) or
     (ClientRect.Right <= 0) or (ClientRect.Bottom <= 0) then
  begin
    FPaintPending := False;
    Exit;
  end;
  Windows.UpdateWindow(Wnd);
  FPaintPending := False;
end;
{$ENDIF}
{$ENDIF}

{ @routine $57B014 TOSWFullScreenViewer_DoBufferStructuralChange }
procedure TOSWFullScreenViewer.DoBufferStructuralChange(Sender: TObject);
var
  Mode: Word;
  {$IFNDEF LINUX}
  CurFreq, TargetFreq: Integer;
  {$ENDIF}
begin
  if FActive and (FModeUpdateCount = 0) then
  begin
    Mode := GetIndexFromResolution(FWidth, FHeight, BitDepth[Ord(FColorDepth)], FFrequency);
    if Mode = 0 then
      raise Exception.Create('Unsupported video mode');
    {$IFDEF LINUX}
    if (Screen.Width <> FWidth) or (Screen.Height <> FHeight) or
      (GetCurrentColorDepth <> BitDepth[Ord(FColorDepth)]) then
    begin
      SetFullscreenMode(Mode, FFrequency);
      FDisplayModeChanged := True;
      if FWindow <> nil then
        FWindow.SetBounds(0, 0, FWidth, FHeight);
      FBuffer.Resize(FWidth, FHeight);
    end;
    {$ELSE}
    TargetFreq := FFrequency;
    if TargetFreq <= 0 then
      TargetFreq := vVideoModes[Mode].MaxFrequency;
    CurFreq := OSWGetCurrentRefreshRate;
    if (Screen.Width <> FWidth) or (Screen.Height <> FHeight) or
      (GetCurrentColorDepth <> BitDepth[Ord(FColorDepth)]) or
      ((TargetFreq > 0) and (((CurFreq > 0) and (CurFreq <> TargetFreq)) or
       ((CurFreq <= 0) and (FFrequency <> TargetFreq)))) then
    begin
      SetFullscreenMode(Mode, TargetFreq);
      FDisplayModeChanged := True;
      if FWindow <> nil then
        FWindow.SetBounds(0, 0, FWidth, FHeight);
      FBuffer.Resize(FWidth, FHeight);
    end;
    if TargetFreq > 0 then
      FFrequency := TargetFreq;
    {$ENDIF}
  end;
end;
{ @end $57B014 }

{ @routine $57B0F4 TOSWFullScreenViewer_PrepareOSWContext }
procedure TOSWFullScreenViewer.PrepareOSWContext;
begin
end;
{ @end $57B0F4 }

{ @routine $57B0F8 TOSWFullScreenViewer_Render }
procedure TOSWFullScreenViewer.Render(BaseObject: TOSWBaseSceneObject);
begin
  if LoadOpenGL and not FSuppressRendering and (FWindow <> nil) then
  begin
    if FBuffer.RenderingContext = nil then FBuffer.CreateRC(0, False, 1);
    if FBuffer.RCInstantiated and (FWidth > 0) and (FHeight > 0) then FBuffer.Render(BaseObject);
  end;
end;
{ @end $57B0F8 }

{ @routine $57B150 TOSWFullScreenViewer_BeginUpdate }
procedure TOSWFullScreenViewer.BeginUpdate;
begin
  Inc(FModeUpdateCount);
end;
{ @end $57B150 }

{ @routine $57B154 TOSWFullScreenViewer_EndUpdate }
procedure TOSWFullScreenViewer.EndUpdate;
begin
  Dec(FModeUpdateCount);
  if FModeUpdateCount = 0 then
  begin
    if FActive then DoBufferStructuralChange(Self);
  end
  else if FModeUpdateCount < 0 then FModeUpdateCount := 0;
end;
{ @end $57B154 }

procedure TOSWFullScreenViewer.Reactivate;
begin
  Shutdown;
  Startup;
end;

{ @routine $57B178 TOSWFullScreenViewer_Notification }
procedure TOSWFullScreenViewer.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (FBuffer <> nil) then
  begin
    if AComponent = FBuffer.Camera then
    begin
      FBuffer.SetCamera(nil);
      FSuppressRendering := True;
    end
    else if AComponent = FWindow then
    begin
      {$IFDEF FPC}
      {$IFNDEF LINUX}
      FCachedHandle := 0;
      FPaintPending := False;
      {$ENDIF}
      {$ENDIF}
      FWindow := nil;
      FOwnsWindow := False;
    end;
  end;
  inherited Notification(AComponent, Operation);
end;
{ @end $57B178 }

function TOSWFullScreenViewer.LastFrameTime: Single;
begin
  Result := FBuffer.FLastFrameSeconds;
end;

function TOSWFullScreenViewer.FramesPerSecond: Single;
begin
  Result := FBuffer.FFramesPerSecond;
end;

function TOSWFullScreenViewer.FramesPerSecondText(Decimals: Integer): AnsiString;
begin
  Result := Format('%.*f FPS', [Decimals, FBuffer.FFramesPerSecond]);
end;

procedure TOSWFullScreenViewer.ResetPerformanceMonitor;
begin
  FBuffer.ResetPerformanceMonitor;
end;

{ @routine $57B1C4 TOSWFullScreenViewer_SetScreenMode }
procedure TOSWFullScreenViewer.SetScreenMode(Index: Integer);
{$IFNDEF LINUX}
var
  TargetFreq, CurFreq: Integer;
{$ENDIF}
begin
  ReadVideoModes;
  if (Index < 0) or (Index >= vNumberVideoModes) then
    Index := 0;
  FVideoModeIndex := Index;
  if FActive and (FWindow <> nil) then
  begin
    BeginUpdate;
    {$IFDEF LINUX}
    if (Screen.Width <> vVideoModes[Index]^.hdisplay) or
      (Screen.Height <> vVideoModes[Index]^.vdisplay) or
      (GetCurrentColorDepth <> BitDepth[Ord(FColorDepth)]) then
    begin
      SetFullscreenMode(Index, FFrequency);
      FDisplayModeChanged := True;
    end;
    SetWidth(vVideoModes[Index]^.hdisplay);
    SetHeight(vVideoModes[Index]^.vdisplay);
    {$ELSE}
    TargetFreq := vVideoModes[Index].MaxFrequency;
    CurFreq := OSWGetCurrentRefreshRate;
    if (Screen.Width <> vVideoModes[Index].Width) or
      (Screen.Height <> vVideoModes[Index].Height) or
      (GetCurrentColorDepth <> BitDepth[Ord(FColorDepth)]) or
      ((TargetFreq > 0) and (((CurFreq > 0) and (CurFreq <> TargetFreq)) or
       ((CurFreq <= 0) and (FFrequency <> TargetFreq)))) then
    begin
      SetFullscreenMode(Index, TargetFreq);
      FDisplayModeChanged := True;
    end;
    SetWidth(vVideoModes[Index].Width);
    SetHeight(vVideoModes[Index].Height);
    FFrequency := TargetFreq;
    {$ENDIF}
    FWindow.SetBounds(0, 0, FWidth, FHeight);
    FWindow.Show;
    {$IFNDEF LINUX}
    ShowWindow(FWindow.Handle, SW_MAXIMIZE);
    {$ENDIF}
    FBuffer.Resize(FWidth, FHeight);
    EndUpdate;
  end;
end;
{ @end $57B1C4 }

function TOSWFullScreenViewer.GetScreenMode: Integer;
var
  Mode: TDisplayVideoMode;
  {$IFNDEF LINUX}
  I, TargetFreq, TargetDepth: Integer;
  BestIdx, BestFreq, BestFreqDiff, CurFreqDiff: Integer;
  BestDepthMatch, DepthMatch: Boolean;
  {$ENDIF}
begin
  ReadVideoModes;
  {$IFDEF LINUX}
  for Result := 0 to vNumberVideoModes - 1 do
  begin
    Mode := vVideoModes[Result];
    if (Mode^.hdisplay = FWidth) and (Mode^.vdisplay = FHeight) then Exit;
  end;
  Result := vCurrentVideoMode;
  {$ELSE}
  TargetFreq := FFrequency;
  if TargetFreq <= 0 then
    TargetFreq := OSWGetCurrentRefreshRate;
  TargetDepth := BitDepth[Ord(FColorDepth)];
  BestIdx := -1;
  BestDepthMatch := False;
  BestFreq := -1;
  BestFreqDiff := 99999;
  for I := 1 to vNumberVideoModes - 1 do
  begin
    Mode := vVideoModes[I];
    if (Mode.Width = FWidth) and (Mode.Height = FHeight) then
    begin
      DepthMatch := (Mode.ColorDepth = TargetDepth);
      if DepthMatch and (TargetFreq > 0) and (Integer(Mode.MaxFrequency) = TargetFreq) then
      begin
        Result := I;
        Exit;
      end;
      if BestIdx < 0 then
      begin
        BestIdx := I;
        BestDepthMatch := DepthMatch;
        BestFreq := Mode.MaxFrequency;
        if TargetFreq > 0 then
          BestFreqDiff := Abs(Integer(Mode.MaxFrequency) - TargetFreq)
        else
          BestFreqDiff := 0;
      end
      else if DepthMatch and not BestDepthMatch then
      begin
        BestIdx := I;
        BestDepthMatch := True;
        BestFreq := Mode.MaxFrequency;
        if TargetFreq > 0 then
          BestFreqDiff := Abs(Integer(Mode.MaxFrequency) - TargetFreq)
        else
          BestFreqDiff := 0;
      end
      else if DepthMatch = BestDepthMatch then
      begin
        if TargetFreq <= 0 then
        begin
          if Integer(Mode.MaxFrequency) > BestFreq then
          begin
            BestIdx := I;
            BestFreq := Mode.MaxFrequency;
          end;
        end
        else
        begin
          CurFreqDiff := Abs(Integer(Mode.MaxFrequency) - TargetFreq);
          if (CurFreqDiff < BestFreqDiff) or
             ((CurFreqDiff = BestFreqDiff) and (Integer(Mode.MaxFrequency) > BestFreq)) then
          begin
            BestIdx := I;
            BestFreqDiff := CurFreqDiff;
            BestFreq := Mode.MaxFrequency;
          end;
        end;
      end;
    end;
  end;
  if BestIdx >= 0 then
    Result := BestIdx
  else if (vNumberVideoModes > 0) and (vVideoModes[0].Width = FWidth) and (vVideoModes[0].Height = FHeight) then
    Result := 0
  else
    Result := vCurrentVideoMode;
  {$ENDIF}
end;

{ @routine $57B2CC TOSWFullScreenViewer_RestoreDefaultScreenMode }
procedure TOSWFullScreenViewer.RestoreDefaultScreenMode;
begin
  RestoreDefaultMode;
  FDisplayModeChanged := False;
end;
{ @end $57B2CC }

{ @routine $57B2DC TOSWFullScreenViewer_UseCurrentResolution }
procedure TOSWFullScreenViewer.UseCurrentResolution;
begin
  BeginUpdate;
  try
    SetWidth(Screen.Width);
    SetHeight(Screen.Height);
    {$IFNDEF LINUX}
    FFrequency := OSWGetCurrentRefreshRate;
    {$ENDIF}
    case GetCurrentColorDepth of
      24: SetScreenDepth(sd24bits);
      16: SetScreenDepth(sd16bits);
       8: SetScreenDepth(sd8bits);
    else
      SetScreenDepth(sd32bits);
    end;
    if FActive and (FWindow <> nil) then
      FWindow.Show;
  finally
    EndUpdate;
  end;
end;
{ @end $57B2DC }

{ @routine $57B3A4 TOSWFullScreenViewer_SetActive }
procedure TOSWFullScreenViewer.SetActive(Value: Boolean);
begin
  if Value <> FActive then
  begin
    if Value then Startup else Shutdown;
  end;
end;
{ @end $57B3A4 }

{ @routine $57B3BC TOSWFullScreenViewer_Startup }
procedure TOSWFullScreenViewer.Startup;
var
  Mode: Word;
  {$IFNDEF LINUX}
  CurFreq, TargetFreq: Integer;
  {$ENDIF}
begin
  if (FWindow <> nil) and not FActive then
  begin
    with FWindow do
    begin
      if BorderStyle <> bsNone then
        BorderStyle := bsNone;
      Cursor := FCursor;
      PopupMenu := FPopupMenu;
      Top := 0;
      Left := 0;
      Width := FWidth;
      Height := FHeight;
      BindFormEvents;
      Mode := GetIndexFromResolution(Width, Height, BitDepth[Ord(FColorDepth)], FFrequency);
      if Mode = 0 then
        raise Exception.Create('Unsupported video mode');
      if FKeepOnTop then
        FormStyle := fsStayOnTop
      else
        FormStyle := fsNormal;
      {$IFNDEF LINUX}
      {$IFDEF CPUX86_64}
      SetWindowLongPtr(Handle, GWL_STYLE, GetWindowLongPtr(Handle, GWL_STYLE) and not WS_CAPTION);
      {$ELSE}
      SetWindowLong(Handle, GWL_STYLE, GetWindowLong(Handle, GWL_STYLE) and not WS_CAPTION);
      {$ENDIF}
      {$ENDIF}
      {$IFDEF LINUX}
      if (Screen.Width <> Width) or (Screen.Height <> Height) or
        (GetCurrentColorDepth <> BitDepth[Ord(FColorDepth)]) then
      begin
        SetFullscreenMode(Mode, FFrequency);
        FDisplayModeChanged := True;
      end;
      {$ELSE}
      TargetFreq := FFrequency;
      if TargetFreq <= 0 then
        TargetFreq := vVideoModes[Mode].MaxFrequency;
      CurFreq := OSWGetCurrentRefreshRate;
      if (Screen.Width <> Width) or (Screen.Height <> Height) or
        (GetCurrentColorDepth <> BitDepth[Ord(FColorDepth)]) or
        ((TargetFreq > 0) and (((CurFreq > 0) and (CurFreq <> TargetFreq)) or
         ((CurFreq <= 0) and (FFrequency <> TargetFreq)))) then
      begin
        SetFullscreenMode(Mode, TargetFreq);
        FDisplayModeChanged := True;
      end;
      if TargetFreq > 0 then
        FFrequency := TargetFreq;
      {$ENDIF}
      Show;
    end;
    FBuffer.Resize(FWidth, FHeight);
    {$IFDEF FPC}
    {$IFNDEF LINUX}
    FCachedHandle := FWindow.Handle;
    FPaintPending := False;
    FVSyncApplied := False;
    FAppliedVSyncContext := nil;
    FDeviceContext := GetDC(FCachedHandle);
    {$ELSE}
    FDeviceContext := GetDC(FWindow.Handle);
    {$ENDIF}
    {$ELSE}
    FDeviceContext := GetDC(FWindow.Handle);
    {$ENDIF}
    FBuffer.CreateRC(FDeviceContext, False, 1);
    {$IFDEF LINUX}GrabMouseToForm(FWindow);{$ENDIF}
    FActive := True;
  end;
end;
{ @end $57B3BC }

{ @routine $57B550 TOSWFullScreenViewer_Shutdown }
procedure TOSWFullScreenViewer.Shutdown;
begin
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  FCachedHandle := 0;
  FPaintPending := False;
  FVSyncApplied := False;
  FAppliedVSyncContext := nil;
  {$ENDIF}
  {$ENDIF}
  if FActive then
    try
      FBuffer.DestroyRC;
      if FWindow <> nil then
      begin
        FWindow.Cursor := crDefault;
        FWindow.PopupMenu := nil;
      end;
    finally
      {$IFDEF LINUX}ReleaseMouseFromForm(FWindow);{$ENDIF}
      if FDisplayModeChanged then
        RestoreDefaultScreenMode;
      {$IFNDEF LINUX}
      ShowWindow(FindWindow('Shell_TrayWnd', nil), SW_RESTORE);
      {$ENDIF}
      FActive := False;
    end;
end;
{ @end $57B550 }

{ @routine $57B5EC TOSWFullScreenViewer_BindFormEvents }
procedure TOSWFullScreenViewer.BindFormEvents;
begin
  if FWindow <> nil then
    with FWindow do
    begin
      OnMouseDown := FOnMouseDown;
      OnMouseUp := FOnMouseUp;
      OnMouseMove := FOnMouseMove;
      OnMouseWheel := FOnMouseWheel;
      OnClick := FOnClick;
      OnDblClick := FOnDblClick;
      OnCloseQuery := DoCloseQuery;
      OnClose := FOnClose;
      OnKeyUp := FOnKeyUp;
      OnKeyDown := FOnKeyDown;
      OnKeyPress := FOnKeyPress;
      OnPaint := DoPaint;
      OnActivate := DoActivate;
      OnDeactivate := DoDeactivate;
      OnDestroy := DoFormDestroy;
    end;
end;
{ @end $57B5EC }

{ @routine $57B72C TOSWFullScreenViewer_DoCloseQuery }
procedure TOSWFullScreenViewer.DoCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if Assigned(FOnCloseQuery) then
    FOnCloseQuery(Sender, CanClose);
  if CanClose then
    Shutdown;
end;
{ @end $57B72C }

{ @routine $57B75C TOSWFullScreenViewer_DoPaint }
procedure TOSWFullScreenViewer.DoPaint(Sender: TObject);
begin
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  FPaintPending := False;
  {$ENDIF}
  {$ENDIF}
  if Assigned(FOnPaint) then FOnPaint(Self);
  if FActive and not FManualRendering then Render(nil);
end;
{ @end $57B75C }

{ @routine $57B790 TOSWFullScreenViewer_WndProc }
procedure TOSWFullScreenViewer.WndProc(var Message: {$IFDEF LINUX}TLMessage{$ELSE}TMessage{$ENDIF});
begin
  case Message.Msg of
    {$IFDEF LINUX}LM_ERASEBKGND{$ELSE}WM_ERASEBKGND{$ENDIF}: Message.Result := 1;
  else
    if Assigned(FWindowProc) then FWindowProc(Message);
  end;
end;
{ @end $57B790 }

{ @routine $57B7BC TOSWFullScreenViewer_DoActivate }
procedure TOSWFullScreenViewer.DoActivate(Sender: TObject);
begin
  if (FWindow <> nil) and FKeepOnTop then
  begin
    {$IFDEF FPC}
    {$IFNDEF LINUX}
    FCachedHandle := 0;
    {$ENDIF}
    {$ENDIF}
    FWindow.FormStyle := fsStayOnTop;
  end;
end;
{ @end $57B7BC }

{ @routine $57B7D8 TOSWFullScreenViewer_DoDeactivate }
procedure TOSWFullScreenViewer.DoDeactivate(Sender: TObject);
begin
  if (FWindow <> nil) and FKeepOnTop then
  begin
    {$IFDEF FPC}
    {$IFNDEF LINUX}
    FCachedHandle := 0;
    {$ENDIF}
    {$ENDIF}
    FWindow.FormStyle := fsNormal;
  end;
end;
{ @end $57B7D8 }

{ @routine $57B7F4 TOSWFullScreenViewer_DoFormDestroy }
procedure TOSWFullScreenViewer.DoFormDestroy(Sender: TObject);
begin
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  FCachedHandle := 0;
  FPaintPending := False;
  FVSyncApplied := False;
  FAppliedVSyncContext := nil;
  {$ENDIF}
  {$ENDIF}
  SetActive(False);
end;
{ @end $57B7F4 }

{ @routine $57B7FC TOSWFullScreenViewer_SetScreenDepth }
procedure TOSWFullScreenViewer.SetScreenDepth(Value: TOSWScreenDepth);
begin
  if FColorDepth <> Value then
  begin
    FColorDepth := Value;
    DoBufferStructuralChange(Self);
  end;
end;
{ @end $57B7FC }

{ @routine $57B814 TOSWFullScreenViewer_SetForm }
procedure TOSWFullScreenViewer.SetForm(Value: TForm);
begin
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  FCachedHandle := 0;
  FPaintPending := False;
  FVSyncApplied := False;
  FAppliedVSyncContext := nil;
  {$ENDIF}
  {$ENDIF}
  if FWindow <> nil then
  begin
    FWindow.WindowProc := FWindowProc;
    FWindowProc := nil;
    if FOwnsWindow and (Value <> FWindow) then DestroyOwnedForm;
  end;
  FWindow := Value;
  if FWindow <> nil then
  begin
    FWindowProc := FWindow.WindowProc;
    FWindow.WindowProc := WndProc;
    if FKeepOnTop then FWindow.FormStyle := fsStayOnTop
    else FWindow.FormStyle := fsNormal;
    FWindow.BorderStyle := bsNone;
    FWindow.Cursor := FCursor;
    FWindow.WindowState := wsMaximized;
    FWindow.ControlStyle := FWindow.ControlStyle -
      [csFramed, csSetCaption, csNeedsBorderPaint, csParentBackground] + [csOpaque];
  end;
end;
{ @end $57B814 }

{ @routine $57B8D8 TOSWFullScreenViewer_SetStayOnTop }
procedure TOSWFullScreenViewer.SetStayOnTop(Value: Boolean);
begin
  if FKeepOnTop <> Value then
  begin
    FKeepOnTop := Value;
    DoBufferStructuralChange(Self);
  end;
end;
{ @end $57B8D8 }

{ @routine $57B8F4 TOSWFullScreenViewer_SetOnCloseQuery }
procedure TOSWFullScreenViewer.SetOnCloseQuery(const Value: TCloseQueryEvent);
begin
  if FWindow <> nil then FWindow.OnCloseQuery := Value;
  FOnCloseQuery := Value;
end;
{ @end $57B8F4 }

{ @routine $57B928 TOSWFullScreenViewer_SetOnClose }
procedure TOSWFullScreenViewer.SetOnClose(const Value: TCloseEvent);
begin
  if FWindow <> nil then FWindow.OnClose := Value;
  FOnClose := Value;
end;
{ @end $57B928 }

{ @routine $57B95C TOSWFullScreenViewer_SetOnKeyPress }
procedure TOSWFullScreenViewer.SetOnKeyPress(const Value: TKeyPressEvent);
begin
  if FWindow <> nil then FWindow.OnKeyPress := Value;
  FOnKeyPress := Value;
end;
{ @end $57B95C }

{ @routine $57B990 TOSWFullScreenViewer_SetOnKeyUp }
procedure TOSWFullScreenViewer.SetOnKeyUp(const Value: TKeyEvent);
begin
  if FWindow <> nil then FWindow.OnKeyUp := Value;
  FOnKeyUp := Value;
end;
{ @end $57B990 }

{ @routine $57B9C4 TOSWFullScreenViewer_SetOnKeyDown }
procedure TOSWFullScreenViewer.SetOnKeyDown(const Value: TKeyEvent);
begin
  if FWindow <> nil then FWindow.OnKeyDown := Value;
  FOnKeyDown := Value;
end;
{ @end $57B9C4 }

{ @routine $57B9F8 TOSWFullScreenViewer_SetOnMouseWheel }
procedure TOSWFullScreenViewer.SetOnMouseWheel(const Value: TMouseWheelEvent);
begin
  if FWindow <> nil then FWindow.OnMouseWheel := Value;
  FOnMouseWheel := Value;
end;
{ @end $57B9F8 }

{ @routine $57BA2C TOSWFullScreenViewer_SetOnMouseWheelDown }
procedure TOSWFullScreenViewer.SetOnMouseWheelDown(const Value: TMouseWheelUpDownEvent);
begin
  if FWindow <> nil then
    FWindow.OnMouseWheelDown := Value;
  FOnMouseWheelDown := Value;
end;
{ @end $57BA2C }

{ @routine $57BA60 TOSWFullScreenViewer_SetOnMouseWheelUp }
procedure TOSWFullScreenViewer.SetOnMouseWheelUp(const Value: TMouseWheelUpDownEvent);
begin
  if FWindow <> nil then
    FWindow.OnMouseWheelUp := Value;
  FOnMouseWheelUp := Value;
end;
{ @end $57BA60 }

{ @routine $57BA94 TOSWFullScreenViewer_SetOnClick }
procedure TOSWFullScreenViewer.SetOnClick(const Value: TNotifyEvent);
begin
  if FWindow <> nil then FWindow.OnClick := Value;
  FOnClick := Value;
end;
{ @end $57BA94 }

{ @routine $57BAC8 TOSWFullScreenViewer_SetOnDblClick }
procedure TOSWFullScreenViewer.SetOnDblClick(const Value: TNotifyEvent);
begin
  if FWindow <> nil then FWindow.OnDblClick := Value;
  FOnDblClick := Value;
end;
{ @end $57BAC8 }

{ @routine $57BAFC TOSWFullScreenViewer_SetOnMouseMove }
procedure TOSWFullScreenViewer.SetOnMouseMove(const Value: TMouseMoveEvent);
begin
  if FWindow <> nil then FWindow.OnMouseMove := Value;
  FOnMouseMove := Value;
end;
{ @end $57BAFC }

{ @routine $57BB30 TOSWFullScreenViewer_SetOnMouseDown }
procedure TOSWFullScreenViewer.SetOnMouseDown(const Value: TMouseEvent);
begin
  if FWindow <> nil then FWindow.OnMouseDown := Value;
  FOnMouseDown := Value;
end;
{ @end $57BB30 }

{ @routine $57BB5C TOSWFullScreenViewer_SetOnMouseUp }
procedure TOSWFullScreenViewer.SetOnMouseUp(const Value: TMouseEvent);
begin
  if FWindow <> nil then FWindow.OnMouseUp := Value;
  FOnMouseUp := Value;
end;
{ @end $57BB5C }

{ @routine $57BB88 TOSWFullScreenViewer_SetCursor }
procedure TOSWFullScreenViewer.SetCursor(Value: TCursor);
begin
  if FCursor <> Value then
  begin
    FCursor := Value;
    if FWindow <> nil then FWindow.Cursor := Value;
  end;
end;
{ @end $57BB88 }

{ @routine $57BBA8 TOSWFullScreenViewer_SetPopupMenu }
procedure TOSWFullScreenViewer.SetPopupMenu(Value: TPopupMenu);
begin
  if FPopupMenu <> Value then
  begin
    FPopupMenu := Value;
    if FWindow <> nil then
      FWindow.PopupMenu := Value;
  end;
end;
{ @end $57BBA8 }

{ @routine $57BBC8 TOSWFullScreenViewer_SetManualRendering }
procedure TOSWFullScreenViewer.SetManualRendering(Value: Boolean);
begin
  if FManualRendering <> Value then
    FManualRendering := Value;
end;
{ @end $57BBC8 }

{ @routine $57BBD4 TOSWFullScreenViewer_GetHandle }
function TOSWFullScreenViewer.GetHandle: HWND;
begin
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  if (FCachedHandle <> 0) and (FWindow <> nil) and FWindow.HandleAllocated and Windows.IsWindow(FCachedHandle) then
  begin
    Result := FCachedHandle;
    Exit;
  end;
  {$ENDIF}
  {$ENDIF}
  if FWindow <> nil then Result := FWindow.Handle else Result := 0;
end;
{ @end $57BBD4 }

{ @routine $57BBE8 TOSWFullScreenViewer_DestroyOwnedForm }
procedure TOSWFullScreenViewer.DestroyOwnedForm;
begin
  if FOwnsWindow and (FWindow <> nil) then
  begin
    OSWCrossPlatform.FreeAndNil(FWindow);
    FOwnsWindow := False;
  end;
end;
{ @end $57BBE8 }

function TOSWFullScreenViewer.CreateOwnedForm: TForm;
begin
  if FWindow = nil then
  begin
    FOwnsWindow := True;
    FWindow := TForm.Create(nil);
    FWindow.Show;
    BindFormEvents;
    Result := FWindow;
  end
  else
  begin
    FOwnsWindow := False;
    Result := nil;
  end;
end;

// @unit-initialization $57BC38
// @unit-finalization $57BC08
initialization
end.
