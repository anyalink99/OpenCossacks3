unit OSWWin32Viewer;

interface

uses {$IFDEF FPC}LCLType, {$ENDIF}Windows, Classes, Controls, Messages, OSWContext, OSWScene, OSWOpenGL;

type
  TTouchEvent = procedure(x, y, touchwidth, touchheight: Integer; touchid: Cardinal; multitouch: Boolean) of object; // @size $08

  TOSWSceneViewer = class(TWinControl) // @size $250
  private
    procedure WMEraseBkgnd(var Message: TMessage); message WM_ERASEBKGND; // @addr $57A080 @dmt $14
    procedure WMPaint(var Message: TMessage); message WM_PAINT; // @addr $57A0C0 @dmt $F
    procedure WMSize(var Message: TMessage); message WM_SIZE; // @addr $57A098 @dmt $5
    procedure WMGetDlgCode(var Message: TMessage); message WM_GETDLGCODE; // @addr $57A1D0 @dmt $87
    procedure WMDestroy(var Message: TMessage); message WM_DESTROY; // @addr $57A1D8 @dmt $2
    procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER; // @addr $57A220 @dmt $B013
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE; // @addr $57A24C @dmt $B014
  protected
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

uses OSWViewer, OSWWin32Context;

{ @routine $579D98 TOSWSceneViewer_Create }
constructor TOSWSceneViewer.Create(AOwner: TComponent);
begin
  FGLAvailable := InitOpenGL;
  inherited Create(AOwner);
  ControlStyle := [csCaptureMouse, csClickEvents, csOpaque, csDoubleClicks];
  if csDesigning in ComponentState then ControlStyle := ControlStyle + [csFramed];
  Width := 100;
  Height := 100;
  FVSyncMode := vsmNoSync;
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
  begin
    DestroyWnd;
    CreateWnd;
  end;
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
begin
  inherited CreateWnd;
  if FGLAvailable and not FModeUpdating then
  begin
    FBuffer.Resize(Width, Height);
    FDeviceContext := GetDC(Handle);
    FBuffer.CreateRC(FDeviceContext, False, 1);
  end;
end;
{ @end $579FE8 }

{ @routine $57A040 TOSWSceneViewer_DestroyWnd }
procedure TOSWSceneViewer.DestroyWnd;
begin
  if FBuffer <> nil then
    FBuffer.DestroyRC;
  if FDeviceContext <> 0 then
  begin
    ReleaseDC(Handle, FDeviceContext);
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
begin
  inherited;
  FBuffer.Resize(TWMSize(Message).Width, TWMSize(Message).Height);
end;
{ @end $57A098 }

{ @routine $57A0C0 TOSWSceneViewer_WMPaint }
procedure TOSWSceneViewer.WMPaint(var Message: TMessage);
var
  Origin: TPoint;
  Paint: TPaintStruct;
begin
  Origin := ClientToScreen(Point(0, 0));
  if (Origin.X <> FLastClientOrigin.X) or (Origin.Y <> FLastClientOrigin.Y) then
  begin
    if FBuffer.RCInstantiated then
      PostMessage(Handle, WM_SIZE, 0, Width + (Height shl 16));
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
begin
  if FBuffer <> nil then
  begin
    FBuffer.DestroyRC;
    if FDeviceContext <> 0 then
    begin
      ReleaseDC(Handle, FDeviceContext);
      FDeviceContext := 0;
    end;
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
  HandleNeeded;
end;
{ @end $57A278 }

{ @routine $57A28C TOSWSceneViewer_DoBeforeRender }
procedure TOSWSceneViewer.DoBeforeRender(Sender: TObject);
begin
  SetupVSync(FVSyncMode);
end;
{ @end $57A28C }

{ @routine $57A298 TOSWSceneViewer_DoBufferChange }
procedure TOSWSceneViewer.DoBufferChange(Sender: TObject);
begin
  if not FBuffer.FRendering then Invalidate;
end;
{ @end $57A298 }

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
  Result := FBuffer.RCInstantiated and FBuffer.RenderingContext.IsValid;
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
begin
  FModeUpdating := False;
  if FGLAvailable then
  begin
    FBuffer.Resize(Width, Height);
    FDeviceContext := GetDC(Handle);
    FBuffer.CreateRC(FDeviceContext, False, 1);
  end;
end;
{ @end $57A3F0 }

// @unit-initialization $57A470
// @unit-finalization $57A440
initialization
end.
