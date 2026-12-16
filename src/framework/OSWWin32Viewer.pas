unit OSWWin32Viewer;

interface

uses {$IFDEF FPC}LCLType, {$ENDIF}Windows, Classes, Controls, Messages, OSWContext, OSWScene, OSWOpenGL;

type
  TTouchEvent = procedure(x, y, touchwidth, touchheight: Integer; touchid: Cardinal; multitouch: Boolean) of object; // @size $08

  TOSWSceneViewer = class(TWinControl) // @size $250
  private
    {$IFDEF FPC}
    FCachedHandle: HWND;
    FPaintPending: Boolean;
    FVSyncApplied: Boolean;
    FAppliedVSyncMode: TVSyncMode;
    FAppliedVSyncContext: TOSWContext;
    procedure FlushPendingPaint;
    {$ENDIF}
    procedure WMEraseBkgnd(var Message: TMessage); message WM_ERASEBKGND; // @addr $57A080 @dmt $14
    procedure WMPaint(var Message: TMessage); message WM_PAINT; // @addr $57A0C0 @dmt $F
    procedure WMSize(var Message: TMessage); message WM_SIZE; // @addr $57A098 @dmt $5
    procedure WMGetDlgCode(var Message: TMessage); message WM_GETDLGCODE; // @addr $57A1D0 @dmt $87
    procedure WMDestroy(var Message: TMessage); message WM_DESTROY; // @addr $57A1D8 @dmt $2
    procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER; // @addr $57A220 @dmt $B013
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE; // @addr $57A24C @dmt $B014
  protected
    {$IFDEF FPC}
    class procedure WSRegisterClass; override;
    {$ENDIF}
    procedure Loaded; override; // @addr $57A278 @slot $0C
    procedure CreateParams(var Params: TCreateParams); override; // @addr $579FC8 @slot $98
    procedure CreateWnd; override; // @addr $579FE8 @slot $A0
    procedure DestroyWnd; override; // @addr $57A040 @slot $B0
  public
    FBuffer: TOSWSceneBuffer; // @offset $208
    FVSyncMode: TVSyncMode; // @offset $20C
    FDeviceContext: TOSWDeviceContext; // @offset $210
    FOnMouseEnter: TNotifyEvent; // @offset $218
    FOnMouseLeave: TNotifyEvent; // @offset $220
    FMouseInWindow: Boolean; // @offset $228
    FGLAvailable: Boolean; // @offset $229
    FLastClientOrigin: TPoint; // @offset $22A
    FModeUpdating: Boolean; // @offset $232
    FOnTouchMove: TTouchEvent; // @offset $238
    FOnTouchUp: TTouchEvent; // @offset $240
    FOnTouchDown: TTouchEvent; // @offset $248
    constructor Create(AOwner: TComponent); override; // @addr $579D98 @slot $2C
    destructor Destroy; override; // @addr $579E78
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $579EB0 @slot $10
    procedure DoBeforeRender(Sender: TObject); virtual; // @addr $57A28C @slot $C8
    procedure DoBufferChange(Sender: TObject); virtual; // @addr $57A298 @slot $CC
    procedure DoBufferStructuralChange(Sender: TObject); virtual; // @addr $57A2AC @slot $D0
    procedure BeginUpdate; // @addr $57A3E8
    procedure EndUpdate; // @addr $57A3F0
    procedure RecreateWnd; // @addr $579EF0
    procedure SetBeforeRender(const Value: TNotifyEvent); // @addr $579EF8
    function GetBeforeRender: TNotifyEvent; // @addr $579F18 @ida "void __usercall $name(TOSWSceneViewer *Self@<eax>, TNotifyEvent *Result@<edx>);"
    procedure SetPostRender(const Value: TNotifyEvent); // @addr $579F30
    function GetPostRender: TNotifyEvent; // @addr $579F50 @ida "void __usercall $name(TOSWSceneViewer *Self@<eax>, TNotifyEvent *Result@<edx>);"
    procedure SetAfterRender(const Value: TNotifyEvent); // @addr $579F68
    function GetAfterRender: TNotifyEvent; // @addr $579F88 @ida "void __usercall $name(TOSWSceneViewer *Self@<eax>, TNotifyEvent *Result@<edx>);"
    procedure SetCamera(Value: TOSWCamera); // @addr $579FA0
    function GetCamera: TOSWCamera; // @addr $579FAC
    procedure SetBuffer(Value: TOSWSceneBuffer); // @addr $579FBC
    function GetIsRenderingContextAvailable: Boolean; // @addr $57A368
    function GetFieldOfView: Single; // @addr $57A30C
    procedure SetFieldOfView(Value: Single); // @addr $57A394
    function FrameCount: Integer; // @addr $57A2B4
    function LastFrameTime: Single; // @addr $57A2C4
    function FramesPerSecond: Single; // @addr $57A2DC
    procedure ResetPerformanceMonitor; // @addr $57A2F4
    procedure CalcPerformanceMonitor(Count: Integer); // @addr $57A300
  published
    property Camera: TOSWCamera read GetCamera write SetCamera;
    property VSync: TVSyncMode read FVSyncMode write FVSyncMode default vsmNoSync;
    property BeforeRender: TNotifyEvent read GetBeforeRender write SetBeforeRender;
    property PostRender: TNotifyEvent read GetPostRender write SetPostRender;
    property AfterRender: TNotifyEvent read GetAfterRender write SetAfterRender;
    property Buffer: TOSWSceneBuffer read FBuffer write SetBuffer;
    property FieldOfView: Single read GetFieldOfView write SetFieldOfView;
    property OnMouseLeave: TNotifyEvent read FOnMouseLeave write FOnMouseLeave;
    property OnMouseEnter: TNotifyEvent read FOnMouseEnter write FOnMouseEnter;
    property OnTouchMove: TTouchEvent read FOnTouchMove write FOnTouchMove;
    property OnTouchUp: TTouchEvent read FOnTouchUp write FOnTouchUp;
    property OnTouchDown: TTouchEvent read FOnTouchDown write FOnTouchDown;
    property Align;
    property Anchors;
    property DragCursor;
    property DragMode;
    property Enabled;
    property HelpContext;
    property Hint;
    property PopupMenu;
    property Visible;
    property OnClick;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnStartDrag;
    property OnEndDrag;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnMouseWheel;
    property OnMouseWheelDown;
    property OnMouseWheelUp;
    property OnKeyDown;
    property OnKeyUp;
    property OnContextPopup;
    property TabStop;
    property TabOrder;
    property OnEnter;
    property OnExit;
  end;

implementation

uses {$IFDEF FPC}LMessages, WSLCLClasses, WSControls, Win32WSControls, Win32Int, Win32Proc, LCLMessageGlue, OSWCadencer, {$ENDIF}OSWViewer, OSWWin32Context;

{$IFDEF FPC}
const
  OSWViewerClsName: array[0..14] of AnsiChar = 'OSWSceneViewer'#0;
  OSWViewerClsNameW: array[0..14] of WideChar = (
    'O', 'S', 'W', 'S', 'c', 'e', 'n', 'e', 'V', 'i', 'e', 'w', 'e', 'r', #0);

var
  OSWViewerClassRegistered: Boolean = False;

type
  TWSOSWSceneViewer = class(TWin32WSWinControl)
  published
    class function CreateHandle(const AWinControl: TWinControl;
      const AParams: TCreateParams): HWND; override;
    class function GetDoubleBuffered(const AWinControl: TWinControl): Boolean; override;
    class procedure Invalidate(const AWinControl: TWinControl); override;
  end;

function OSWViewerWindowProc(Window: HWND; Msg: UINT; WParam: Windows.WPARAM;
  LParam: Windows.LPARAM): LRESULT; stdcall;
var
  PaintMsg: TLMPaint;
  WinInfo: PWin32WindowInfo;
  WinCtrl: TWinControl;
  ClientRect: TRect;
  Paint: TPaintStruct;
begin
  case Msg of
    WM_ERASEBKGND:
      begin
        WinInfo := GetWin32WindowInfo(Window);
        if WinInfo <> nil then
          WinCtrl := WinInfo^.WinControl
        else
          WinCtrl := nil;
        if (WinCtrl is TOSWSceneViewer) and TOSWSceneViewer(WinCtrl).GetIsRenderingContextAvailable then
        begin
          Result := 1;
          Exit;
        end;
        if (WParam <> 0) and Windows.GetClientRect(Window, ClientRect) then
          Windows.FillRect(HDC(WParam), ClientRect, Windows.GetStockObject(BLACK_BRUSH));
        Result := 1;
        Exit;
      end;
    WM_PAINT:
      begin
        WinInfo := GetWin32WindowInfo(Window);
        if WinInfo <> nil then
          WinCtrl := WinInfo^.WinControl
        else
          WinCtrl := nil;
        if WinCtrl is TOSWSceneViewer then
        begin
          FillChar(PaintMsg, SizeOf(PaintMsg), 0);
          PaintMsg.Msg := LM_PAINT;
          PaintMsg.DC := HDC(WParam);
          DeliverMessage(WinCtrl, PaintMsg);
          Result := PaintMsg.Result;
        end
        else
        begin
          Windows.BeginPaint(Window, Paint);
          try
            if Paint.hdc <> 0 then
              Windows.FillRect(Paint.hdc, Paint.rcPaint, Windows.GetStockObject(BLACK_BRUSH));
          finally
            Windows.EndPaint(Window, Paint);
          end;
          Result := 0;
        end;
      end;
  else
    Result := WindowProc(Window, Msg, WParam, LParam);
  end;
end;

procedure EnsureOSWViewerWindowClass;
var
  WndCls: WNDCLASSW;
begin
  if OSWViewerClassRegistered then
    Exit;
  FillChar(WndCls, SizeOf(WndCls), 0);
  WndCls.style := CS_HREDRAW or CS_VREDRAW or CS_OWNDC or CS_DBLCLKS;
  WndCls.lpfnWndProc := @OSWViewerWindowProc;
  WndCls.hInstance := System.HInstance;
  WndCls.hCursor := Windows.LoadCursor(0, IDC_ARROW);
  WndCls.hbrBackground := 0;
  WndCls.lpszClassName := @OSWViewerClsNameW[0];
  if (Windows.RegisterClassW(@WndCls) <> 0) or
     (Windows.GetLastError = ERROR_CLASS_ALREADY_EXISTS) then
    OSWViewerClassRegistered := True;
end;

class function TWSOSWSceneViewer.CreateHandle(const AWinControl: TWinControl;
  const AParams: TCreateParams): HWND;
var
  Params: TCreateWindowExParams;
begin
  EnsureOSWViewerWindowClass;
  PrepareCreateWindow(AWinControl, AParams, Params);
  with Params do
  begin
    if OSWViewerClassRegistered then
    begin
      pClassName := @OSWViewerClsName[0];
      SubClassWndProc := nil;
    end
    else
    begin
      pClassName := @ClsName[0];
      SubClassWndProc := @OSWViewerWindowProc;
    end;
  end;
  FinishCreateWindow(AWinControl, Params, False);
  if Params.WindowInfo <> nil then
    Params.WindowInfo^.needParentPaint := False;
  Result := Params.Window;
end;

class function TWSOSWSceneViewer.GetDoubleBuffered(const AWinControl: TWinControl): Boolean;
begin
  Result := False;
end;

class procedure TWSOSWSceneViewer.Invalidate(const AWinControl: TWinControl);
begin
  if AWinControl is TOSWSceneViewer then
  begin
    if TOSWSceneViewer(AWinControl).FCachedHandle <> 0 then
      Windows.InvalidateRect(TOSWSceneViewer(AWinControl).FCachedHandle, nil, False);
  end
  else if AWinControl.HandleAllocated then
    Windows.InvalidateRect(AWinControl.Handle, nil, False);
end;

procedure LCLRecreateWnd(AControl: TWinControl);
begin
  Controls.RecreateWnd(AControl);
end;

class procedure TOSWSceneViewer.WSRegisterClass;
const
  Registered: Boolean = False;
begin
  if Registered then
    Exit;
  inherited WSRegisterClass;
  RegisterWSComponent(TOSWSceneViewer, TWSOSWSceneViewer);
  Registered := True;
end;
{$ENDIF}

{ @routine $579D98 TOSWSceneViewer_Create }
constructor TOSWSceneViewer.Create(AOwner: TComponent);
begin
  FGLAvailable := InitOpenGL;
  inherited Create(AOwner);
  ControlStyle := [csCaptureMouse, csClickEvents, csOpaque, csDoubleClicks];
  if csDesigning in ComponentState then ControlStyle := ControlStyle + [csFramed];
  {$IFDEF FPC}
  ParentDoubleBuffered := False;
  DoubleBuffered := False;
  {$ENDIF}
  Width := 100;
  Height := 100;
  FVSyncMode := vsmNoSync;
  {$IFDEF FPC}
  FCachedHandle := 0;
  FPaintPending := False;
  FVSyncApplied := False;
  FAppliedVSyncMode := vsmNoSync;
  FAppliedVSyncContext := nil;
  RegisterPendingPaintFlusher(FlushPendingPaint);
  {$ENDIF}
  FBuffer := TOSWSceneBuffer.Create(Self);
  FBuffer.FOnViewerBeforeRender := DoBeforeRender;
  FBuffer.FOnChange := DoBufferChange;
  FBuffer.FOnStructuralChange := DoBufferStructuralChange;
  FModeUpdating := False;
end;
{ @end $579D98 }

{ @routine $579E78 TOSWSceneViewer_Destroy }
destructor TOSWSceneViewer.Destroy;
begin
  {$IFDEF FPC}
  UnregisterPendingPaintFlusher(FlushPendingPaint);
  FCachedHandle := 0;
  FPaintPending := False;
  {$ENDIF}
  FBuffer.Free;
  FBuffer := nil;
  inherited Destroy;
end;
{ @end $579E78 }

{ @routine $579EB0 TOSWSceneViewer_Notification }
procedure TOSWSceneViewer.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (FBuffer <> nil) and (AComponent = FBuffer.Camera) then
    SetCamera(nil);
  inherited Notification(AComponent, Operation);
end;
{ @end $579EB0 }

{ @routine $579EF0 TOSWSceneViewer_RecreateWnd }
procedure TOSWSceneViewer.RecreateWnd;
begin
  {$IFDEF FPC}
  if HandleAllocated then
    LCLRecreateWnd(Self);
  {$ELSE}
  inherited RecreateWnd;
  {$ENDIF}
end;
{ @end $579EF0 }

{ @routine $579EF8 TOSWSceneViewer_SetBeforeRender }
procedure TOSWSceneViewer.SetBeforeRender(const Value: TNotifyEvent);
begin
  FBuffer.FOnBeforeRender := Value;
end;
{ @end $579EF8 }

{ @routine $579F18 TOSWSceneViewer_GetBeforeRender }
function TOSWSceneViewer.GetBeforeRender: TNotifyEvent;
begin
  Result := FBuffer.FOnBeforeRender;
end;
{ @end $579F18 }

{ @routine $579F30 TOSWSceneViewer_SetPostRender }
procedure TOSWSceneViewer.SetPostRender(const Value: TNotifyEvent);
begin
  FBuffer.FOnPostRender := Value;
end;
{ @end $579F30 }

{ @routine $579F50 TOSWSceneViewer_GetPostRender }
function TOSWSceneViewer.GetPostRender: TNotifyEvent;
begin
  Result := FBuffer.FOnPostRender;
end;
{ @end $579F50 }

{ @routine $579F68 TOSWSceneViewer_SetAfterRender }
procedure TOSWSceneViewer.SetAfterRender(const Value: TNotifyEvent);
begin
  FBuffer.FOnAfterRender := Value;
end;
{ @end $579F68 }

{ @routine $579F88 TOSWSceneViewer_GetAfterRender }
function TOSWSceneViewer.GetAfterRender: TNotifyEvent;
begin
  Result := FBuffer.FOnAfterRender;
end;
{ @end $579F88 }

{ @routine $579FA0 TOSWSceneViewer_SetCamera }
procedure TOSWSceneViewer.SetCamera(Value: TOSWCamera);
begin
  FBuffer.SetCamera(Value);
end;
{ @end $579FA0 }

{ @routine $579FAC TOSWSceneViewer_GetCamera }
function TOSWSceneViewer.GetCamera: TOSWCamera;
begin
  Result := FBuffer.Camera;
end;
{ @end $579FAC }

{ @routine $579FBC TOSWSceneViewer_SetBuffer }
procedure TOSWSceneViewer.SetBuffer(Value: TOSWSceneBuffer);
begin
  FBuffer.Assign(Value);
end;
{ @end $579FBC }

{ @routine $579FC8 TOSWSceneViewer_CreateParams }
procedure TOSWSceneViewer.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.Style := Params.Style or WS_CLIPCHILDREN or WS_CLIPSIBLINGS;
  Params.WindowClass.Style := Params.WindowClass.Style or CS_OWNDC;
end;
{ @end $579FC8 }

{ @routine $579FE8 TOSWSceneViewer_CreateWnd }
procedure TOSWSceneViewer.CreateWnd;
{$IFDEF FPC}
var
  ClientRect: TRect;
  ViewW, ViewH: Integer;
{$ENDIF}
begin
  inherited CreateWnd;
  {$IFDEF FPC}
  if HandleAllocated then
    FCachedHandle := Handle
  else
    FCachedHandle := 0;
  FPaintPending := False;
  FVSyncApplied := False;
  FAppliedVSyncContext := nil;
  if FGLAvailable and (not FModeUpdating) and (FCachedHandle <> 0) then
  begin
    if FDeviceContext <> 0 then
    begin
      ReleaseDC(FCachedHandle, FDeviceContext);
      FDeviceContext := 0;
    end;
    ViewW := Width;
    ViewH := Height;
    if Windows.GetClientRect(FCachedHandle, ClientRect) and (ClientRect.Right > 0) and (ClientRect.Bottom > 0) then
    begin
      ViewW := ClientRect.Right;
      ViewH := ClientRect.Bottom;
    end;
    FBuffer.Resize(ViewW, ViewH);
    FDeviceContext := GetDC(FCachedHandle);
    if FDeviceContext <> 0 then
      FBuffer.CreateRC(FDeviceContext, False, 1);
  end;
  {$ELSE}
  if FGLAvailable and not FModeUpdating and HandleAllocated then
  begin
    if FDeviceContext <> 0 then
    begin
      ReleaseDC(Handle, FDeviceContext);
      FDeviceContext := 0;
    end;
    FBuffer.Resize(Width, Height);
    FDeviceContext := GetDC(Handle);
    if FDeviceContext <> 0 then
      FBuffer.CreateRC(FDeviceContext, False, 1);
  end;
  {$ENDIF}
end;
{ @end $579FE8 }

{ @routine $57A040 TOSWSceneViewer_DestroyWnd }
procedure TOSWSceneViewer.DestroyWnd;
{$IFDEF FPC}
var
  Wnd: HWND;
{$ENDIF}
begin
  {$IFDEF FPC}
  Wnd := FCachedHandle;
  FCachedHandle := 0;
  FPaintPending := False;
  FVSyncApplied := False;
  FAppliedVSyncContext := nil;
  {$ENDIF}
  if FBuffer <> nil then
    FBuffer.DestroyRC;
  if FDeviceContext <> 0 then
  begin
    {$IFDEF FPC}
    if Wnd <> 0 then
      ReleaseDC(Wnd, FDeviceContext)
    else if HandleAllocated then
      ReleaseDC(Handle, FDeviceContext);
    {$ELSE}
    if HandleAllocated then
      ReleaseDC(Handle, FDeviceContext);
    {$ENDIF}
    FDeviceContext := 0;
  end;
  inherited DestroyWnd;
end;
{ @end $57A040 }

{ @routine $57A080 TOSWSceneViewer_WMEraseBkgnd }
procedure TOSWSceneViewer.WMEraseBkgnd(var Message: TMessage);
begin
  if FGLAvailable then
    Message.Result := 1
  else
    inherited;
end;
{ @end $57A080 }

{ @routine $57A098 TOSWSceneViewer_WMSize }
procedure TOSWSceneViewer.WMSize(var Message: TMessage);
{$IFDEF FPC}
var
  Wnd: HWND;
  ClientRect: TRect;
  ViewW, ViewH: Integer;
{$ENDIF}
begin
  inherited;
  if FBuffer <> nil then
  begin
    {$IFDEF FPC}
    FPaintPending := False;
    ViewW := TWMSize(Message).Width;
    ViewH := TWMSize(Message).Height;
    Wnd := FCachedHandle;
    if (Wnd = 0) and HandleAllocated then
    begin
      Wnd := Handle;
      FCachedHandle := Wnd;
    end;
    if (Wnd <> 0) and Windows.GetClientRect(Wnd, ClientRect) and
      (ClientRect.Right > 0) and (ClientRect.Bottom > 0) then
    begin
      ViewW := ClientRect.Right;
      ViewH := ClientRect.Bottom;
    end;
    if (ViewW > 0) and (ViewH > 0) and
       ((FBuffer.Viewport.Right <> ViewW) or (FBuffer.Viewport.Bottom <> ViewH)) then
      FBuffer.Resize(ViewW, ViewH);
    {$ELSE}
    FBuffer.Resize(TWMSize(Message).Width, TWMSize(Message).Height);
    {$ENDIF}
  end;
end;
{ @end $57A098 }

{ @routine $57A0C0 TOSWSceneViewer_WMPaint }
procedure TOSWSceneViewer.WMPaint(var Message: TMessage);
var
  Origin: TPoint;
  Paint: TPaintStruct;
  {$IFDEF FPC}
  Wnd: HWND;
  ClientRect: TRect;
  ViewW, ViewH: Integer;
  {$ENDIF}
begin
  {$IFDEF FPC}
  FPaintPending := False;
  Wnd := FCachedHandle;
  if Wnd = 0 then
  begin
    if not HandleAllocated then
    begin
      Message.Result := 0;
      Exit;
    end;
    Wnd := Handle;
    FCachedHandle := Wnd;
  end;
  Origin.X := 0;
  Origin.Y := 0;
  Windows.ClientToScreen(Wnd, Origin);
  ViewW := Width;
  ViewH := Height;
  if Windows.GetClientRect(Wnd, ClientRect) and (ClientRect.Right > 0) and (ClientRect.Bottom > 0) then
  begin
    ViewW := ClientRect.Right;
    ViewH := ClientRect.Bottom;
  end;
  if (ViewW > 0) and (ViewH > 0) and
     ((Origin.X <> FLastClientOrigin.X) or (Origin.Y <> FLastClientOrigin.Y)) then
  begin
    if (FBuffer <> nil) and FBuffer.RCInstantiated then
      PostMessage(Wnd, WM_SIZE, 0, LPARAM(Word(ViewW)) or (LPARAM(Word(ViewH)) shl 16));
    FLastClientOrigin := Origin;
  end;
  if (FBuffer <> nil) and (ViewW > 0) and (ViewH > 0) and
    ((FBuffer.Viewport.Right <> ViewW) or (FBuffer.Viewport.Bottom <> ViewH)) then
    FBuffer.Resize(ViewW, ViewH);
  if TLMPaint(Message).PaintStruct <> nil then
  begin
    FPaintPending := False;
    if GetIsRenderingContextAvailable and (ViewW > 0) and (ViewH > 0) then
    begin
      if Assigned(FBuffer.Camera) and Assigned(FBuffer.Camera.Scene) then
        FBuffer.Render(nil)
      else
        FBuffer.ClearAndSwap;
    end;
    Message.Result := 0;
    Exit;
  end;
  BeginPaint(Wnd, Paint);
  FPaintPending := False;
  try
    if GetIsRenderingContextAvailable and (ViewW > 0) and (ViewH > 0) then
    begin
      if Assigned(FBuffer.Camera) and Assigned(FBuffer.Camera.Scene) then
        FBuffer.Render(nil)
      else
        FBuffer.ClearAndSwap;
    end
    else if Paint.hdc <> 0 then
      Windows.FillRect(Paint.hdc, Paint.rcPaint, Windows.GetStockObject(BLACK_BRUSH));
  finally
    EndPaint(Wnd, Paint);
    Message.Result := 0;
  end;
  {$ELSE}
  if not HandleAllocated then
  begin
    Message.Result := 0;
    Exit;
  end;
  Origin := ClientToScreen(Point(0, 0));
  if (Origin.X <> FLastClientOrigin.X) or (Origin.Y <> FLastClientOrigin.Y) then
  begin
    if (FBuffer <> nil) and FBuffer.RCInstantiated then
      PostMessage(Handle, WM_SIZE, 0, LPARAM(Word(Width)) or (LPARAM(Word(Height)) shl 16));
    FLastClientOrigin := Origin;
  end;
  BeginPaint(Handle, Paint);
  try
    if GetIsRenderingContextAvailable and (Width > 0) and (Height > 0) then
      FBuffer.Render(nil);
  finally
    EndPaint(Handle, Paint);
    Message.Result := 0;
  end;
  {$ENDIF}
end;
{ @end $57A0C0 }

{ @routine $57A1D0 TOSWSceneViewer_WMGetDlgCode }
procedure TOSWSceneViewer.WMGetDlgCode(var Message: TMessage);
begin
  Message.Result := Message.Result or DLGC_WANTARROWS;
end;
{ @end $57A1D0 }

{ @routine $57A1D8 TOSWSceneViewer_WMDestroy }
procedure TOSWSceneViewer.WMDestroy(var Message: TMessage);
{$IFDEF FPC}
var
  Wnd: HWND;
{$ENDIF}
begin
  {$IFDEF FPC}
  Wnd := FCachedHandle;
  FCachedHandle := 0;
  FPaintPending := False;
  FVSyncApplied := False;
  FAppliedVSyncContext := nil;
  {$ENDIF}
  if FBuffer <> nil then
    FBuffer.DestroyRC;
  if FDeviceContext <> 0 then
  begin
    {$IFDEF FPC}
    if Wnd <> 0 then
      ReleaseDC(Wnd, FDeviceContext)
    else if HandleAllocated then
      ReleaseDC(Handle, FDeviceContext);
    {$ELSE}
    if HandleAllocated then
      ReleaseDC(Handle, FDeviceContext);
    {$ENDIF}
    FDeviceContext := 0;
  end;
  inherited;
end;
{ @end $57A1D8 }

{ @routine $57A220 TOSWSceneViewer_CMMouseEnter }
procedure TOSWSceneViewer.CMMouseEnter(var Message: TMessage);
begin
  inherited;
  FMouseInWindow := True;
  if Assigned(OnMouseEnter) then
    OnMouseEnter(Self);
end;
{ @end $57A220 }

{ @routine $57A24C TOSWSceneViewer_CMMouseLeave }
procedure TOSWSceneViewer.CMMouseLeave(var Message: TMessage);
begin
  inherited;
  FMouseInWindow := False;
  if Assigned(OnMouseLeave) then
    OnMouseLeave(Self);
end;
{ @end $57A24C }

{ @routine $57A278 TOSWSceneViewer_Loaded }
procedure TOSWSceneViewer.Loaded;
begin
  inherited Loaded;
  {$IFDEF FPC}
  if (Parent <> nil) or (ParentWindow <> 0) then
    HandleNeeded;
  {$ELSE}
  HandleNeeded;
  {$ENDIF}
end;
{ @end $57A278 }

{ @routine $57A28C TOSWSceneViewer_DoBeforeRender }
procedure TOSWSceneViewer.DoBeforeRender(Sender: TObject);
{$IFDEF FPC}
var
  CurCtx: TOSWContext;
  TargetInterval: Integer;
{$ENDIF}
begin
  {$IFDEF FPC}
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
end;
{ @end $57A28C }

{ @routine $57A298 TOSWSceneViewer_DoBufferChange }
procedure TOSWSceneViewer.DoBufferChange(Sender: TObject);
{$IFDEF FPC}
var
  Wnd: HWND;
{$ENDIF}
begin
  if not FBuffer.FRendering then
  begin
    {$IFDEF FPC}
    // Coalesce repeated NotifyChange calls within a single simulation tick
    // before touching LCL Handle or Win32 APIs.
    if FPaintPending then
      Exit;
    Wnd := FCachedHandle;
    if Wnd = 0 then
    begin
      if not HandleAllocated then
      begin
        Invalidate;
        Exit;
      end;
      Wnd := Handle;
      FCachedHandle := Wnd;
    end;
    FPaintPending := True;
    Windows.InvalidateRect(Wnd, nil, False);
    {$ELSE}
    Invalidate;
    {$ENDIF}
  end;
end;
{ @end $57A298 }

{$IFDEF FPC}
procedure TOSWSceneViewer.FlushPendingPaint;
var
  Wnd: HWND;
  ClientRect: TRect;
begin
  if (not FPaintPending) or (FBuffer = nil) or FBuffer.FRendering then
    Exit;
  Wnd := FCachedHandle;
  if Wnd = 0 then
  begin
    FPaintPending := False;
    Exit;
  end;
  if (not Windows.IsWindowVisible(Wnd)) or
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

{ @routine $57A2AC TOSWSceneViewer_DoBufferStructuralChange }
procedure TOSWSceneViewer.DoBufferStructuralChange(Sender: TObject);
begin
  RecreateWnd;
end;
{ @end $57A2AC }

{ @routine $57A2B4 TOSWSceneViewer_FrameCount }
function TOSWSceneViewer.FrameCount: Integer;
begin
  Result := FBuffer.FFrameCount;
end;
{ @end $57A2B4 }

{ @routine $57A2C4 TOSWSceneViewer_LastFrameTime }
function TOSWSceneViewer.LastFrameTime: Single;
begin
  Result := FBuffer.FLastFrameSeconds;
end;
{ @end $57A2C4 }

{ @routine $57A2DC TOSWSceneViewer_FramesPerSecond }
function TOSWSceneViewer.FramesPerSecond: Single;
begin
  Result := FBuffer.FFramesPerSecond;
end;
{ @end $57A2DC }

{ @routine $57A2F4 TOSWSceneViewer_ResetPerformanceMonitor }
procedure TOSWSceneViewer.ResetPerformanceMonitor;
begin
  FBuffer.ResetPerformanceMonitor;
end;
{ @end $57A2F4 }

{ @routine $57A300 TOSWSceneViewer_CalcPerformanceMonitor }
procedure TOSWSceneViewer.CalcPerformanceMonitor(Count: Integer);
begin
  FBuffer.CalcPerformanceMonitor(Count);
end;
{ @end $57A300 }

{ @routine $57A30C TOSWSceneViewer_GetFieldOfView }
function TOSWSceneViewer.GetFieldOfView: Single;
begin
  if GetCamera = nil then
    Result := 0
  else
  begin
    if Width < Height then
      Result := GetCamera.GetFieldOfView(Width)
    else
      Result := GetCamera.GetFieldOfView(Height);
  end;
end;
{ @end $57A30C }

{ @routine $57A368 TOSWSceneViewer_GetIsRenderingContextAvailable }
function TOSWSceneViewer.GetIsRenderingContextAvailable: Boolean;
begin
  Result := (FBuffer <> nil) and FBuffer.RCInstantiated and FBuffer.RenderingContext.IsValid;
end;
{ @end $57A368 }

{ @routine $57A394 TOSWSceneViewer_SetFieldOfView }
procedure TOSWSceneViewer.SetFieldOfView(Value: Single);
begin
  if GetCamera <> nil then
  begin
    if Width < Height then
      GetCamera.SetFieldOfView(Value, Width)
    else
      GetCamera.SetFieldOfView(Value, Height);
  end;
end;
{ @end $57A394 }

{ @routine $57A3E8 TOSWSceneViewer_BeginUpdate }
procedure TOSWSceneViewer.BeginUpdate;
begin
  FModeUpdating := True;
end;
{ @end $57A3E8 }

{ @routine $57A3F0 TOSWSceneViewer_EndUpdate }
procedure TOSWSceneViewer.EndUpdate;
{$IFDEF FPC}
var
  Wnd: HWND;
  ClientRect: TRect;
  ViewW, ViewH: Integer;
{$ENDIF}
begin
  FModeUpdating := False;
  {$IFDEF FPC}
  FPaintPending := False;
  FVSyncApplied := False;
  FAppliedVSyncContext := nil;
  {$ENDIF}
  if FGLAvailable and (FBuffer <> nil) then
  begin
    if not HandleAllocated then
    begin
      FBuffer.Resize(Width, Height);
      HandleNeeded;
      Exit;
    end;
    {$IFDEF FPC}
    Wnd := Handle;
    FCachedHandle := Wnd;
    ViewW := Width;
    ViewH := Height;
    if Windows.GetClientRect(Wnd, ClientRect) and (ClientRect.Right > 0) and (ClientRect.Bottom > 0) then
    begin
      ViewW := ClientRect.Right;
      ViewH := ClientRect.Bottom;
    end;
    FBuffer.Resize(ViewW, ViewH);
    if FDeviceContext = 0 then
      FDeviceContext := GetDC(Wnd);
    if FDeviceContext <> 0 then
    begin
      FBuffer.CreateRC(FDeviceContext, False, 1);
      FPaintPending := True;
      Windows.InvalidateRect(Wnd, nil, False);
    end;
    {$ELSE}
    FBuffer.Resize(Width, Height);
    if FDeviceContext = 0 then
      FDeviceContext := GetDC(Handle);
    if FDeviceContext <> 0 then
      FBuffer.CreateRC(FDeviceContext, False, 1);
    {$ENDIF}
  end;
end;
{ @end $57A3F0 }

// @unit-initialization $57A470
// @unit-finalization $57A440
initialization
{$IFDEF FPC}
finalization
  if OSWViewerClassRegistered then
  begin
    Windows.UnregisterClassW(@OSWViewerClsNameW[0], System.HInstance);
    OSWViewerClassRegistered := False;
  end;
{$ENDIF}
end.
