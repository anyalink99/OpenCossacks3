unit OSWWin32Viewer;
{$I oc3.inc}

{ The native unit OSWWin32Viewer (0x579D98..0x57A470): TOSWSceneViewer, the windowed OpenGL viewer control
  (native TWinControl descendant, VMT 0x5796AC). Written from this repository's decomp/ recovery and the game
  binary. The control is an LCL TWinControl here: the window messages arrive as the LCL messages of the same
  meaning, and the fields cannot keep the native offsets (the LCL base class has another size); the native offsets
  are noted at the fields. }

interface

uses
  Windows, Classes, Controls, LCLType, LMessages, OSWScene;

type
  { native TVSyncMode: the swap interval of the viewers (wglSwapIntervalEXT 1 / 0) }
  TVSyncMode = (vsmSync, vsmNoSync);
  { native TTouchEvent (method type information of the original) }
  TTouchEvent = procedure(x, y, touchwidth, touchheight: Integer; touchid: Cardinal; multitouch: Boolean) of object;

  TOSWSceneViewer = class(TWinControl)
  public   { fields read by other units }
    FBuffer: TOSWSceneBuffer;                    { 208 }
    FVSync: TVSyncMode;                          { 20C }
    FOwnDC: HDC;                                 { 210 }
    FOnMouseEnter: TNotifyEvent;                 { 218 }
    FOnMouseLeave: TNotifyEvent;                 { 220 }
    FMouseInControl: Boolean;                    { 228 }
    FIsOpenGLAvailable: Boolean;                 { 229 }
    FLastScreenPos: TPoint;                      { 22A }
    FUpdating: Boolean;                          { 232 }
    FOnTouchMove: TTouchEvent;                   { 238 }
    FOnTouchUp: TTouchEvent;                     { 240 }
    FOnTouchDown: TTouchEvent;                   { 248 }
    function IsOnClickStored: Boolean;           { 0x48DBD8 (TControl.IsOnClickStored of the VCL) }
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; { 0x579EB0 }
    procedure CreateParams(var Params: TCreateParams); override;                     { 0x579FC8 }
    procedure CreateWnd; override;                                                   { 0x579FE8 }
    { PORT: registers the own window class (PortUseOwnDCWindowClass) when the LCL registers the class itself }
    class procedure WSRegisterClass; override;
    procedure DestroyWnd; override;                                                  { 0x57A040 }
    procedure Loaded; override;                                                      { 0x57A278 }
    { PORT: the VCL hands a wheel turn nobody handled to the parent, up to the form (CM_MOUSEWHEEL), where the
      game has its handler (TMainForm.MouseWheel, zoom of the camera). The LCL gives it to the window under the
      cursor only, this viewer: the parent form dropped it (the form sees the viewer under the cursor), the
      camera did not zoom. }
    function DoMouseWheel(Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint): Boolean; override;
    procedure WMEraseBkgnd(var Message: TLMEraseBkgnd); message LM_ERASEBKGND;      { 0x57A080 }
    procedure WMSize(var Message: TLMSize); message LM_SIZE;                        { 0x57A098 }
    procedure WMPaint(var Message: TLMPaint); message LM_PAINT;                     { 0x57A0C0 }
    procedure WMGetDlgCode(var Message: TLMNoParams); message LM_GETDLGCODE;        { 0x57A1D0 }
    procedure WMDestroy(var Message: TLMDestroy); message LM_DESTROY;               { 0x57A1D8 }
    procedure CMMouseEnter(var Message: TLMessage); message CM_MOUSEENTER;          { 0x57A220 }
    procedure CMMouseLeave(var Message: TLMessage); message CM_MOUSELEAVE;          { 0x57A24C }
  public
    constructor Create(AOwner: TComponent); override;                                { 0x579D98 }
    destructor Destroy; override;                                                    { 0x579E78 }
    procedure Sub_0057A28C(Sender: TObject); virtual;                                { slot C8 DoBeforeRender }
    procedure Sub_0057A298(Sender: TObject); virtual;                                { slot CC DoBufferChange }
    procedure Sub_0057A2AC(Sender: TObject); overload; virtual;                      { slot D0 DoBufferStructuralChange }
    function Sub_0057A2AC: Integer; overload;                                        { PORT: compat name for XViewer = 0x57A2B4 }
    procedure Sub_00579EF0;                                                          { RecreateWnd }
    procedure SetBeforeRender(const Value: TNotifyEvent);                            { 0x579EF8 }
    function GetBeforeRender: TNotifyEvent;                                          { 0x579F18 }
    procedure SetPostRender(const Value: TNotifyEvent);                              { 0x579F30 }
    function GetPostRender: TNotifyEvent;                                            { 0x579F50 }
    procedure SetAfterRender(const Value: TNotifyEvent);                             { 0x579F68 }
    function GetAfterRender: TNotifyEvent;                                           { 0x579F88 }
    procedure SetCamera(const Value: TOSWCamera);                                    { 0x579FA0 }
    function GetCamera: TOSWCamera;                                                  { 0x579FAC }
    procedure SetBuffer(const Value: TOSWSceneBuffer);                               { 0x579FBC }
    function Sub_0057A2B4: Integer;                                                  { FramesCount }
    function Sub_0057A2C4: Single;                                                   { LastFrameTime }
    function Sub_0057A2DC: Single;                                                   { FramesPerSecond }
    procedure Sub_0057A2F4;                                                          { ResetPerformanceMonitor }
    procedure Sub_0057A300(Frames: Integer);                                         { CalcPerformanceMonitor }
    function GetFieldOfView: Single;                                                 { 0x57A30C }
    function Sub_0057A368: Boolean;                                                  { context valid }
    procedure SetFieldOfView(const Value: Single);                                   { 0x57A394 }
    procedure Sub_0057A3E8;                                                          { BeginUpdate }
    procedure Sub_0057A3F0;                                                          { EndUpdate }
  published
    property Camera: TOSWCamera read GetCamera write SetCamera;
    property VSync: TVSyncMode read FVSync write FVSync default vsmNoSync;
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
    property OnClick stored IsOnClickStored;
    property OnDblClick;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property Align;
    property Anchors;
    property DragCursor;
    property DragMode;
    property Enabled;
    property PopupMenu;
    property Visible;
    property OnDragDrop;
    property OnDragOver;
    property OnStartDrag;
    property OnEndDrag;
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

{ PORT: whether an activation event of the application (Activate True) or a deactivation event (False) no longer
  holds, given the window now in the foreground. The LCL delivers these events later than the VCL: it posts them
  (an asynchronous call queued at WM_ACTIVATEAPP), so a deactivation may arrive after the game's window took the
  foreground again. Acting on such a deactivation in the full screen mode minimized the window and restored the
  desktop's resolution, which activated the game again: the window flashed on and off after switching from the
  windowed to the full screen mode. The game holds the foreground when the foreground window belongs to its
  process (its game window, a dialog, the error window). No foreground window at all (Windows returns 0 for a
  moment while it switches) tells nothing: the event is followed then. }
function ApplicationActivationIsStale(Activate: Boolean; Foreground: HWND): Boolean;
{ PORT: whether the foreground window belongs to the game's process }
function ForegroundIsOurs(Foreground: HWND): Boolean;
{ PORT: whether the game lost an activation: it holds the foreground but its cadencer stays paused (the
  deactivation paused it, the activation that resumes it was dropped or never delivered: the game froze on its
  last frame). WinMain then runs the activation itself (TMainForm.PortCheckActivation). }
function ActivationWasLost(Foreground: HWND; CadencerEnabled: Boolean): Boolean;

{ PORT: the LCL creates every control with its shared window class 'Window' (CS_DBLCLKS only) and ignores
  Params.WindowClass, so the CS_OWNDC of CreateParams (0x579FC8) was lost: the viewer kept a common cache DC for its
  whole life for the OpenGL context, where the original (VCL: a window class of its own) has a private DC. After many
  new models in the editor wglMakeCurrent then failed for good. Windows looks at CS_OWNDC when GetDC is called, so the
  style must stay on the class: PortUseOwnDCWindowClass gives the controls of a class (and of its descendants) a
  window class of their own, 'OSWSceneViewer', a copy of the LCL's 'Window' with CS_OWNDC.
  It registers the ancestors of the class first: a class registered before them (as a unit's initialization did)
  gets its node rebuilt when they come, and the LCL then wrote into a block it had freed (the method table of the
  null game object's properties: the game and the unit tests crashed at their exit). }
procedure PortUseOwnDCWindowClass(AClass: TWinControlClass);

{ PORT: True when the LCL's window procedure already called BeginPaint for this paint message (it passes the DC
  in LM_PAINT); then a paint handler must not call BeginPaint/EndPaint again (see TOSWSceneViewer.WMPaint) }
function PortPaintOpenedByLCL(DC: HDC): Boolean;

implementation

uses
  OSWOpenGL, GameUnit229, WSLCLClasses, Win32WSControls;

const
  cOwnDCClassName: WideString = 'OSWSceneViewer';
  cOwnDCClassNameA: AnsiString = 'OSWSceneViewer';

type
  TOSWOwnDCWSControl = class(TWin32WSWinControl)
  published
    class function CreateHandle(const AWinControl: TWinControl; const AParams: TCreateParams): HWND; override;
  end;

class function TOSWOwnDCWSControl.CreateHandle(const AWinControl: TWinControl; const AParams: TCreateParams): HWND;
var
  Params: TCreateWindowExParams;
  WC: WNDCLASSW;
begin
  if not GetClassInfoW(System.HInstance, PWideChar(cOwnDCClassName), @WC) then
  begin
    if not GetClassInfoW(System.HInstance, 'Window', @WC) then
      Exit(inherited CreateHandle(AWinControl, AParams));        { the LCL's class is not there: as the LCL }
    WC.style := WC.style or CS_OWNDC;
    WC.hInstance := System.HInstance;
    WC.lpszClassName := PWideChar(cOwnDCClassName);
    Windows.RegisterClassW(@WC);
  end;
  PrepareCreateWindow(AWinControl, AParams, Params);
  Params.pClassName := PChar(cOwnDCClassNameA);
  Params.SubClassWndProc := nil;
  FinishCreateWindow(AWinControl, Params, False);
  Result := Params.Window;
end;

type
  TWinControlRegistration = class(TWinControl);   { WSRegisterClass is protected }

procedure PortUseOwnDCWindowClass(AClass: TWinControlClass);
begin
  TWinControlRegistration.WSRegisterClass;        { the LCL's own nodes first: TLCLComponent .. TWinControl }
  RegisterWSComponent(AClass, TOSWOwnDCWSControl);
end;

class procedure TOSWSceneViewer.WSRegisterClass;
const
  Registered: Boolean = False;
begin
  if Registered then
    Exit;
  inherited WSRegisterClass;
  PortUseOwnDCWindowClass(TOSWSceneViewer);
  Registered := True;
end;

type
  TWheelControl = class(TControl);              { DoMouseWheel is protected }

function ForegroundIsOurs(Foreground: HWND): Boolean;
var
  Process: DWORD;
begin
  Process := 0;
  if Foreground <> 0 then
    GetWindowThreadProcessId(Foreground, @Process);
  Result := (Foreground <> 0) and (Process = GetCurrentProcessId);
end;

function ApplicationActivationIsStale(Activate: Boolean; Foreground: HWND): Boolean;
begin
  if Foreground = 0 then
    Result := False
  else
    Result := Activate <> ForegroundIsOurs(Foreground);
end;

function ActivationWasLost(Foreground: HWND; CadencerEnabled: Boolean): Boolean;
begin
  Result := ForegroundIsOurs(Foreground) and not CadencerEnabled;
end;

{ the parent control: the LCL parent, else the control of the parent window (the viewer of the game is put in its
  form by window handle, ParentWindow, and has no LCL parent) }
function WheelParent(C: TWinControl): TWinControl;
begin
  Result := C.Parent;
  if (Result = nil) and C.HandleAllocated then
    Result := FindControl(Windows.GetParent(C.Handle));
end;

function TOSWSceneViewer.DoMouseWheel(Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint): Boolean;
var
  P: TWinControl;
begin
  Result := inherited DoMouseWheel(Shift, WheelDelta, MousePos);
  P := WheelParent(Self);
  while not Result and (P <> nil) do
  begin
    {$PUSH}{$OBJECTCHECKS OFF} { access class: unchecked cast as in the original (-CR) }
    Result := TWheelControl(P).DoMouseWheel(Shift, WheelDelta, P.ScreenToClient(ClientToScreen(MousePos)));
    {$POP}
    P := WheelParent(P);
  end;
end;

{ 0x579D98 }
constructor TOSWSceneViewer.Create(AOwner: TComponent);
begin
  FIsOpenGLAvailable := Sub_004BDBB0;
  inherited Create(AOwner);
  ControlStyle := [csCaptureMouse, csClickEvents, csOpaque, csDoubleClicks];
  if csDesigning in ComponentState then
    ControlStyle := ControlStyle + [csFramed];
  Width := 100;
  Height := 100;
  FVSync := vsmNoSync;
  FBuffer := TOSWSceneBuffer.Create(Self);
  FBuffer.FViewerBeforeRender := Sub_0057A28C;
  FBuffer.FOnChange := Sub_0057A298;
  FBuffer.FOnStructuralChange := Sub_0057A2AC;
  FUpdating := False;
end;

{ 0x579E78 }
destructor TOSWSceneViewer.Destroy;
begin
  FBuffer.Free;
  FBuffer := nil;
  inherited Destroy;
end;

{ 0x579EB0 }
procedure TOSWSceneViewer.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (FBuffer <> nil) and (AComponent = FBuffer.FCamera) then
    SetCamera(nil);
  inherited Notification(AComponent, Operation);
end;

{ 0x579EF0 }
procedure TOSWSceneViewer.Sub_00579EF0;
begin
  RecreateWnd(Self);
end;

{ 0x579EF8 }
procedure TOSWSceneViewer.SetBeforeRender(const Value: TNotifyEvent);
begin
  FBuffer.FBeforeRender := Value;
end;

{ 0x579F18 }
function TOSWSceneViewer.GetBeforeRender: TNotifyEvent;
begin
  Result := FBuffer.FBeforeRender;
end;

{ 0x579F30 }
procedure TOSWSceneViewer.SetPostRender(const Value: TNotifyEvent);
begin
  FBuffer.FPostRender := Value;
end;

{ 0x579F50 }
function TOSWSceneViewer.GetPostRender: TNotifyEvent;
begin
  Result := FBuffer.FPostRender;
end;

{ 0x579F68 }
procedure TOSWSceneViewer.SetAfterRender(const Value: TNotifyEvent);
begin
  FBuffer.FAfterRender := Value;
end;

{ 0x579F88 }
function TOSWSceneViewer.GetAfterRender: TNotifyEvent;
begin
  Result := FBuffer.FAfterRender;
end;

{ 0x579FA0 }
procedure TOSWSceneViewer.SetCamera(const Value: TOSWCamera);
begin
  FBuffer.Sub_004D2768(Value);
end;

{ 0x579FAC }
function TOSWSceneViewer.GetCamera: TOSWCamera;
begin
  Result := FBuffer.FCamera;
end;

{ 0x579FBC }
procedure TOSWSceneViewer.SetBuffer(const Value: TOSWSceneBuffer);
begin
  FBuffer.Assign(Value);
end;

{ 0x579FC8 }
procedure TOSWSceneViewer.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.Style := Params.Style or WS_CLIPCHILDREN or WS_CLIPSIBLINGS;
  Params.WindowClass.style := Params.WindowClass.style or CS_OWNDC;
end;

{ 0x579FE8 }
procedure TOSWSceneViewer.CreateWnd;
begin
  inherited CreateWnd;
  if FIsOpenGLAvailable and not FUpdating then
  begin
    FBuffer.Sub_004D1310(Width, Height);
    FOwnDC := GetDC(Handle);
    FBuffer.Sub_004D10C8(FOwnDC, False, 1);
  end;
end;

{ 0x57A040 }
procedure TOSWSceneViewer.DestroyWnd;
begin
  if FBuffer <> nil then
    FBuffer.Sub_004D12D8;
  if FOwnDC <> 0 then
  begin
    ReleaseDC(Handle, FOwnDC);
    FOwnDC := 0;
  end;
  inherited DestroyWnd;
end;

{ 0x57A080 }
procedure TOSWSceneViewer.WMEraseBkgnd(var Message: TLMEraseBkgnd);
begin
  if FIsOpenGLAvailable then
    Message.Result := 1
  else
    inherited;
end;

{ 0x57A098 }
procedure TOSWSceneViewer.WMSize(var Message: TLMSize);
begin
  inherited;
  FBuffer.Sub_004D1310(Message.Width, Message.Height);
end;


function PortPaintOpenedByLCL(DC: HDC): Boolean;
begin
  Result := DC <> 0;
end;

{ 0x57A0C0: a move of the control on screen re-posts a WM_SIZE (the context follows the window) }
procedure TOSWSceneViewer.WMPaint(var Message: TLMPaint);
var
  P: TPoint;
  PS: Windows.TPaintStruct;
begin
  P := ClientToScreen(Point(0, 0));
  if (FLastScreenPos.X <> P.X) or (FLastScreenPos.Y <> P.Y) then
  begin
    if FBuffer.Sub_004D1308 then
      PostMessage(Handle, WM_SIZE, 0, Width + Height shl 16);
    FLastScreenPos := P;
  end;
  { PORT: the LCL sends LM_PAINT from inside its own BeginPaint (Message.DC); the VCL sent WM_PAINT without one, so
    the original's BeginPaint was the only one. A second BeginPaint/EndPaint inside the LCL's left the window's
    private DC (CS_OWNDC) with an empty visible region for good: SwapBuffers then showed nothing (the editor
    stood still on the screen while the game ran). Within the LCL's paint the viewer only draws. }
  if PortPaintOpenedByLCL(Message.DC) then
  begin
    if Sub_0057A368 and (Width > 0) and (Height > 0) then
      FBuffer.Sub_004D24D8(nil);
    Message.Result := 0;
    Exit;
  end;
  BeginPaint(Handle, PS);
  try
    if Sub_0057A368 and (Width > 0) and (Height > 0) then
      FBuffer.Sub_004D24D8(nil);
  finally
    EndPaint(Handle, PS);
    Message.Result := 0;
  end;
end;

{ 0x57A1D0 }
procedure TOSWSceneViewer.WMGetDlgCode(var Message: TLMNoParams);
begin
  Message.Result := Message.Result or DLGC_WANTARROWS;
end;

{ 0x57A1D8 }
procedure TOSWSceneViewer.WMDestroy(var Message: TLMDestroy);
begin
  if FBuffer <> nil then
  begin
    FBuffer.Sub_004D12D8;
    if FOwnDC <> 0 then
    begin
      ReleaseDC(Handle, FOwnDC);
      FOwnDC := 0;
    end;
  end;
  inherited;
end;

{ 0x57A220 }
procedure TOSWSceneViewer.CMMouseEnter(var Message: TLMessage);
begin
  inherited;
  FMouseInControl := True;
  if Assigned(FOnMouseEnter) then
    FOnMouseEnter(Self);
end;

{ 0x57A24C }
procedure TOSWSceneViewer.CMMouseLeave(var Message: TLMessage);
begin
  inherited;
  FMouseInControl := False;
  if Assigned(FOnMouseLeave) then
    FOnMouseLeave(Self);
end;

{ 0x48DBD8: the VCL's TControl.IsOnClickStored, the stored function of the published OnClick: not stored while
  an action supplies the handler }
type
  TControlActionLinkAccess = class(TControlActionLink);   { IsOnExecuteLinked is protected outside Controls }

function TOSWSceneViewer.IsOnClickStored: Boolean;
begin
  {$PUSH}{$OBJECTCHECKS OFF} { access class: unchecked cast }
  Result := (ActionLink = nil) or not TControlActionLinkAccess(ActionLink).IsOnExecuteLinked;
  {$POP}
end;

{ 0x57A278 }
procedure TOSWSceneViewer.Loaded;
begin
  inherited Loaded;
  HandleNeeded;
end;

{ 0x57A28C }
procedure TOSWSceneViewer.Sub_0057A28C(Sender: TObject);
begin
  Sub_00579554(Ord(FVSync));
end;

{ 0x57A298 }
procedure TOSWSceneViewer.Sub_0057A298(Sender: TObject);
begin
  if not FBuffer.FRendering then
    Invalidate;
end;

{ 0x57A2AC }
procedure TOSWSceneViewer.Sub_0057A2AC(Sender: TObject);
begin
  Sub_00579EF0;
end;

function TOSWSceneViewer.Sub_0057A2AC: Integer;
begin
  Result := Sub_0057A2B4;
end;

{ 0x57A2B4 }
function TOSWSceneViewer.Sub_0057A2B4: Integer;
begin
  Result := FBuffer.FFrameCount;
end;

{ 0x57A2C4 }
function TOSWSceneViewer.Sub_0057A2C4: Single;
begin
  Result := FBuffer.FLastFrameTime;
end;

{ 0x57A2DC }
function TOSWSceneViewer.Sub_0057A2DC: Single;
begin
  Result := FBuffer.FFramesPerSecond;
end;

{ 0x57A2F4 }
procedure TOSWSceneViewer.Sub_0057A2F4;
begin
  FBuffer.Sub_004D1870;
end;

{ 0x57A300 }
procedure TOSWSceneViewer.Sub_0057A300(Frames: Integer);
begin
  FBuffer.Sub_004D1898(Frames);
end;

{ 0x57A30C }
function TOSWSceneViewer.GetFieldOfView: Single;
begin
  if GetCamera = nil then
    Result := 0
  else if Width < Height then
    Result := GetCamera.Sub_004CE900(Width)
  else
    Result := GetCamera.Sub_004CE900(Height);
end;

{ 0x57A368 }
function TOSWSceneViewer.Sub_0057A368: Boolean;
begin
  if (not FBuffer.Sub_004D1308) or (not FBuffer.FRenderingContext.IsValid) then
    Result := False
  else
    Result := True;
end;

{ 0x57A394 }
procedure TOSWSceneViewer.SetFieldOfView(const Value: Single);
begin
  if GetCamera <> nil then
    if Width < Height then
      GetCamera.Sub_004CE96C(Value, Width)
    else
      GetCamera.Sub_004CE96C(Value, Height);
end;

{ 0x57A3E8 }
procedure TOSWSceneViewer.Sub_0057A3E8;
begin
  FUpdating := True;
end;

{ 0x57A3F0 }
procedure TOSWSceneViewer.Sub_0057A3F0;
begin
  FUpdating := False;
  if FIsOpenGLAvailable then
  begin
    FBuffer.Sub_004D1310(Width, Height);
    FOwnDC := GetDC(Handle);
    FBuffer.Sub_004D10C8(FOwnDC, False, 1);
  end;
end;

end.
