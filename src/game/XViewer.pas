unit XViewer;

interface

uses {$IFDEF LINUX}LCLType{$ELSE}Windows{$ENDIF}, Classes, Controls, Forms, SysUtils, OSWContext, OSWGeometry, OSWTexture,
  OSWScene, {$IFDEF LINUX}OSWLCLViewer{$ELSE}OSWWin32Viewer{$ENDIF}, OSWFullScreenViewer;

type
  TXViewerMode = (vmNone, vmWindow, vmFullScreen, vmMemory); // @size $01

  TXViewer = class;

  TXViewer = class(TComponent) // @size $BC
  public
    FFullScreenViewer: TOSWFullScreenViewer; // @offset $30
    FWindow: TOSWSceneViewer; // @offset $34
    FMemoryViewer: TOSWMemoryViewer; // @offset $38
    FMode: TXViewerMode; // @offset $3C
    FCamera: TOSWCamera; // @offset $40
    FParentWindow: HWND; // @offset $44
    FScreenForm: TForm; // @offset $48
    FOnMouseLeave: TNotifyEvent; // @offset $50
    FOnMouseEnter: TNotifyEvent; // @offset $58
    FOnMouseDown: TMouseEvent; // @offset $60
    FOnMouseUp: TMouseEvent; // @offset $68
    FOnMouseMove: TMouseMoveEvent; // @offset $70
    FOnMouseWheel: TMouseWheelEvent; // @offset $78
{$IFDEF LINUX}
    FOnMouseWheelDown: TMouseWheelUpDownEvent;
    FOnMouseWheelUp: TMouseWheelUpDownEvent;
{$ENDIF}
    FOnClick: TNotifyEvent; // @offset $80
    FOnDblClick: TNotifyEvent; // @offset $88
    FOnKeyDown: TKeyEvent; // @offset $90
    FOnKeyUp: TKeyEvent; // @offset $98
    FOnKeyPress: TKeyPressEvent; // @offset $A0
    FOnClose: TCloseEvent; // @offset $A8
    FOnCloseQuery: TCloseQueryEvent; // @offset $B0
    procedure Render(BaseObject: TOSWBaseSceneObject); // @addr $57D3B0
    procedure BindFormEvents; // @addr $57C260
    function GetCursor: TCursor; // @addr $57C60C
    function GetStayOnTop: Boolean; // @addr $57C650
    procedure SetStayOnTop(Value: Boolean); // @addr $57C65C
    function GetCamera: TOSWCamera; // @addr $57C998
    function GetBeforeRender: TNotifyEvent; // @addr $57CA10 @ida "void __usercall $name(TXViewer *Self@<eax>, TNotifyEvent *Result@<edx>);"
    procedure SetBeforeRender(const Value: TNotifyEvent); // @addr $57CA54
    function GetPostRender: TNotifyEvent; // @addr $57CA7C @ida "void __usercall $name(TXViewer *Self@<eax>, TNotifyEvent *Result@<edx>);"
    procedure SetPostRender(const Value: TNotifyEvent); // @addr $57CAB8
    function GetAfterRender: TNotifyEvent; // @addr $57CAE0 @ida "void __usercall $name(TXViewer *Self@<eax>, TNotifyEvent *Result@<edx>);"
    procedure SetAfterRender(const Value: TNotifyEvent); // @addr $57CB24
    procedure SetCursor(Value: TCursor); // @addr $57C630
    function GetHandle: HWND; // @addr $57C5B4
    function GetViewerMode: TXViewerMode; // @addr $57C964
    procedure SetViewerMode(Value: TXViewerMode); // @addr $57C668
    procedure SetCamera(Value: TOSWCamera); // @addr $57C99C
    procedure SetWidth(Value: Integer); // @addr $57CDBC
    procedure SetHeight(Value: Integer); // @addr $57CE20
    function GetLeft: Integer; // @addr $57CE58
    function GetTop: Integer; // @addr $57CE6C
    function GetAlign: TAlign; // @addr $57CE80
    procedure SetLeft(Value: Integer); // @addr $57CE60
    procedure SetTop(Value: Integer); // @addr $57CE74
    procedure SetAlign(Value: TAlign); // @addr $57CE88
    destructor Destroy; override; // @addr $57CFF4
    procedure DestroyViewer; // @addr $57D020
    function FramesPerSecond: Single; // @addr $57D10C
    procedure CalcPerformanceMonitor(Count: Integer); // @addr $57D1EC
    function WorldPos(X, Y: Integer): TVector; // @addr $57D220 @ida "void __userpurge $name(void *Self@<eax>, int X@<edx>, int Y@<ecx>, float *Result@<^0>);"
    procedure SetSize(Width, Height: Integer); // @addr $57D3E4
    procedure BeginUpdate(Mode: TXViewerMode); overload; // @addr $57D290 @identity BeginUpdateForMode
    procedure BeginUpdate; overload; // @addr $57D2C0
    procedure EndUpdate; // @addr $57D2F4
    procedure SetHandle(Value: HWND); // @addr $57C5C8
    function GetRefreshRate: Integer; // @addr $57C5F4
    procedure SetRefreshRate(Value: Integer); // @addr $57C600
    constructor Create(AOwner: TComponent); override; // @addr $57CE94 @slot $2C
    function GetOnMouseLeave: TNotifyEvent; // @addr $57CD48 @ida "void __usercall $name(TXViewer *Self@<eax>, void *Result@<edx>);"
    procedure SetOnMouseLeave(const Value: TNotifyEvent); // @addr $57CD54
    function GetOnMouseEnter: TNotifyEvent; // @addr $57CD6C @ida "void __usercall $name(TXViewer *Self@<eax>, void *Result@<edx>);"
    procedure SetOnMouseEnter(const Value: TNotifyEvent); // @addr $57CD78
    function GetOnMouseDown: TMouseEvent; // @addr $57CCB8 @ida "void __usercall $name(TXViewer *Self@<eax>, void *Result@<edx>);"
    procedure SetOnMouseDown(const Value: TMouseEvent); // @addr $57CCC4
    function GetOnMouseUp: TMouseEvent; // @addr $57CCDC @ida "void __usercall $name(TXViewer *Self@<eax>, void *Result@<edx>);"
    procedure SetOnMouseUp(const Value: TMouseEvent); // @addr $57CCE8
    function GetOnMouseMove: TMouseMoveEvent; // @addr $57CD00 @ida "void __usercall $name(TXViewer *Self@<eax>, void *Result@<edx>);"
    procedure SetOnMouseMove(const Value: TMouseMoveEvent); // @addr $57CD0C
    function GetOnMouseWheel: TMouseWheelEvent; // @addr $57CD24 @ida "void __usercall $name(TXViewer *Self@<eax>, void *Result@<edx>);"
    procedure SetOnMouseWheel(const Value: TMouseWheelEvent); // @addr $57CD30
{$IFDEF LINUX}
    function GetOnMouseWheelDown: TMouseWheelUpDownEvent;
    procedure SetOnMouseWheelDown(const Value: TMouseWheelUpDownEvent);
    function GetOnMouseWheelUp: TMouseWheelUpDownEvent;
    procedure SetOnMouseWheelUp(const Value: TMouseWheelUpDownEvent);
{$ENDIF}
    function GetOnClick: TNotifyEvent; // @addr $57CC50 @ida "void __usercall $name(TXViewer *Self@<eax>, void *Result@<edx>);"
    procedure SetOnClick(const Value: TNotifyEvent); // @addr $57CC64
    function GetOnDblClick: TNotifyEvent; // @addr $57CC84 @ida "void __usercall $name(TXViewer *Self@<eax>, void *Result@<edx>);"
    procedure SetOnDblClick(const Value: TNotifyEvent); // @addr $57CC98
    function GetOnKeyDown: TKeyEvent; // @addr $57CBB4 @ida "void __usercall $name(TXViewer *Self@<eax>, void *Result@<edx>);"
    procedure SetOnKeyDown(const Value: TKeyEvent); // @addr $57CBC8
    function GetOnKeyUp: TKeyEvent; // @addr $57CB80 @ida "void __usercall $name(TXViewer *Self@<eax>, void *Result@<edx>);"
    procedure SetOnKeyUp(const Value: TKeyEvent); // @addr $57CB94
    function GetOnKeyPress: TKeyPressEvent; // @addr $57CBE8 @ida "void __usercall $name(TXViewer *Self@<eax>, void *Result@<edx>);"
    procedure SetOnKeyPress(const Value: TKeyPressEvent); // @addr $57CBFC
    function GetOnClose: TCloseEvent; // @addr $57CB4C @ida "void __usercall $name(TXViewer *Self@<eax>, void *Result@<edx>);"
    procedure SetOnClose(const Value: TCloseEvent); // @addr $57CB60
    function GetOnCloseQuery: TCloseQueryEvent; // @addr $57CC1C @ida "void __usercall $name(TXViewer *Self@<eax>, void *Result@<edx>);"
    procedure SetOnCloseQuery(const Value: TCloseQueryEvent); // @addr $57CC30
  public
    FAntiAliasing: TOSWAntiAliasing; // @offset $B8
    FVSyncMode: TVSyncMode; // @offset $B9
    function GetVSyncMode: TVSyncMode; // @addr $57C9EC
    procedure SetVSyncMode(Value: TVSyncMode); // @addr $57C9F4
    procedure SetTextureFilteringQuality(Value: TOSWTextureFilteringQuality); // @addr $57D328
    procedure SetAntiAliasing(Value: TOSWAntiAliasing); // @addr $57D330
    procedure SetDirectAntiAliasing(Value: TOSWAntiAliasing); // @addr $57D368
    function GetTextureFilteringQuality: TOSWTextureFilteringQuality; // @addr $57D3A0
    function GetAntiAliasing: TOSWAntiAliasing; // @addr $57D3A8
    function GetWidth: Integer; // @addr $57CD90
    function GetHeight: Integer; // @addr $57CDF4
    function FrameCount: Integer; // @addr $57D080
    function LastFrameTime: Single; // @addr $57D0BC
    function FramesPerSecondText(Decimals: Integer): AnsiString; // @addr $57D15C
    procedure ResetPerformanceMonitor; // @addr $57D1B8
    function GetBuffer: TOSWSceneBuffer; // @addr $57C968
    procedure Invalidate; // @addr $57D060
    function GetForm: TForm; // @addr $57C5A4
    procedure SetForm(Value: TForm); // @addr $57C5A8
  published
    property Form: TForm read GetForm write SetForm;
    property Handle: HWND read GetHandle write SetHandle;
    property FullScreenViewer: TOSWFullScreenViewer read FFullScreenViewer;
    property WindowViewer: TOSWSceneViewer read FWindow;
    property MemoryViewer: TOSWMemoryViewer read FMemoryViewer;
    property ViewerMode: TXViewerMode read GetViewerMode write SetViewerMode;
    property Buffer: TOSWSceneBuffer read GetBuffer;
    property Camera: TOSWCamera read GetCamera write SetCamera;
    property VSyncMode: TVSyncMode read GetVSyncMode write SetVSyncMode default vsmNoSync;
    property RefreshRate: Integer read GetRefreshRate write SetRefreshRate;
    property Cursor: TCursor read GetCursor write SetCursor default 0;
    property StayOnTop: Boolean read GetStayOnTop write SetStayOnTop default False;
    property BeforeRender: TNotifyEvent read GetBeforeRender write SetBeforeRender;
    property PostRender: TNotifyEvent read GetPostRender write SetPostRender;
    property AfterRender: TNotifyEvent read GetAfterRender write SetAfterRender;
    property OnClose: TCloseEvent read GetOnClose write SetOnClose;
    property OnKeyUp: TKeyEvent read GetOnKeyUp write SetOnKeyUp;
    property OnKeyDown: TKeyEvent read GetOnKeyDown write SetOnKeyDown;
    property OnKeyPress: TKeyPressEvent read GetOnKeyPress write SetOnKeyPress;
    property OnCloseQuery: TCloseQueryEvent read GetOnCloseQuery write SetOnCloseQuery;
    property OnClick: TNotifyEvent read GetOnClick write SetOnClick;
    property OnDblClick: TNotifyEvent read GetOnDblClick write SetOnDblClick;
    property OnMouseDown: TMouseEvent read GetOnMouseDown write SetOnMouseDown;
    property OnMouseUp: TMouseEvent read GetOnMouseUp write SetOnMouseUp;
    property OnMouseMove: TMouseMoveEvent read GetOnMouseMove write SetOnMouseMove;
    property OnMouseWheel: TMouseWheelEvent read GetOnMouseWheel write SetOnMouseWheel;
{$IFDEF LINUX}
    property OnMouseWheelDown: TMouseWheelUpDownEvent read GetOnMouseWheelDown write SetOnMouseWheelDown;
    property OnMouseWheelUp: TMouseWheelUpDownEvent read GetOnMouseWheelUp write SetOnMouseWheelUp;
{$ENDIF}
    property OnMouseLeave: TNotifyEvent read GetOnMouseLeave write SetOnMouseLeave;
    property OnMouseEnter: TNotifyEvent read GetOnMouseEnter write SetOnMouseEnter;
    property Width: Integer read GetWidth write SetWidth default 256;
    property Height: Integer read GetHeight write SetHeight default 256;
    property Left: Integer read GetLeft write SetLeft;
    property Top: Integer read GetTop write SetTop;
    property Align: TAlign read GetAlign write SetAlign;
    property TextureFilteringQuality: TOSWTextureFilteringQuality read GetTextureFilteringQuality write SetTextureFilteringQuality;
    property AntiAliasing: TOSWAntiAliasing read GetAntiAliasing write SetAntiAliasing;
    property DirectAntiAliasing: TOSWAntiAliasing read GetAntiAliasing write SetDirectAntiAliasing;
  end;

implementation

{ @routine $57C260 TXViewer_BindFormEvents }
procedure TXViewer.BindFormEvents;
begin
  if FFullScreenViewer <> nil then
  begin
    FFullScreenViewer.SetOnMouseDown(nil);
    FFullScreenViewer.SetOnMouseUp(nil);
    FFullScreenViewer.SetOnMouseMove(nil);
    FFullScreenViewer.SetOnMouseWheel(nil);
{$IFDEF LINUX}
    FFullScreenViewer.SetOnMouseWheelDown(nil);
    FFullScreenViewer.SetOnMouseWheelUp(nil);
{$ENDIF}
    FFullScreenViewer.SetOnClick(nil);
    FFullScreenViewer.SetOnDblClick(nil);
    FFullScreenViewer.SetOnCloseQuery(nil);
    FFullScreenViewer.SetOnClose(nil);
    FFullScreenViewer.SetOnKeyUp(nil);
    FFullScreenViewer.SetOnKeyDown(nil);
    FFullScreenViewer.SetOnKeyPress(nil);
  end;
  if FWindow <> nil then
  begin
    FWindow.OnMouseLeave := nil;
    FWindow.OnMouseEnter := nil;
    FWindow.OnClick := nil;
    FWindow.OnDblClick := nil;
    FWindow.OnMouseDown := nil;
    FWindow.OnMouseMove := nil;
    FWindow.OnMouseUp := nil;
{$IFDEF FPC}
    FWindow.OnMouseWheel := nil;
{$ENDIF}
  end;
  if FScreenForm <> nil then
  begin
{$IFNDEF LINUX}
    FScreenForm.OnMouseWheel := nil;
{$ENDIF}
    FScreenForm.OnCloseQuery := nil;
    FScreenForm.OnClose := nil;
{$IFNDEF LINUX}
    FScreenForm.OnKeyUp := nil;
    FScreenForm.OnKeyDown := nil;
    FScreenForm.OnKeyPress := nil;
{$ENDIF}
  end;
{$IFDEF LINUX}
  if FWindow <> nil then
  begin
    FWindow.OnMouseWheel := nil;
    FWindow.OnMouseWheelDown := nil;
    FWindow.OnMouseWheelUp := nil;
    FWindow.OnKeyUp := nil;
    FWindow.OnKeyDown := nil;
    FWindow.OnKeyPress := nil;
  end;
{$ENDIF}
  if (FMode = vmFullScreen) and (FFullScreenViewer <> nil) then
  begin
    FFullScreenViewer.SetOnMouseDown(FOnMouseDown);
    FFullScreenViewer.SetOnMouseUp(FOnMouseUp);
    FFullScreenViewer.SetOnMouseMove(FOnMouseMove);
    FFullScreenViewer.SetOnMouseWheel(FOnMouseWheel);
{$IFDEF LINUX}
    FFullScreenViewer.SetOnMouseWheelDown(FOnMouseWheelDown);
    FFullScreenViewer.SetOnMouseWheelUp(FOnMouseWheelUp);
{$ENDIF}
    FFullScreenViewer.SetOnClick(FOnClick);
    FFullScreenViewer.SetOnDblClick(FOnDblClick);
    FFullScreenViewer.SetOnCloseQuery(FOnCloseQuery);
    FFullScreenViewer.SetOnClose(FOnClose);
    FFullScreenViewer.SetOnKeyUp(FOnKeyUp);
    FFullScreenViewer.SetOnKeyDown(FOnKeyDown);
    FFullScreenViewer.SetOnKeyPress(FOnKeyPress);
  end
  else if (FMode = vmWindow) and (FWindow <> nil) then
  begin
    FWindow.OnMouseLeave := FOnMouseLeave;
    FWindow.OnMouseEnter := FOnMouseEnter;
    FWindow.OnClick := FOnClick;
    FWindow.OnDblClick := FOnDblClick;
    FWindow.OnMouseDown := FOnMouseDown;
    FWindow.OnMouseMove := FOnMouseMove;
    FWindow.OnMouseUp := FOnMouseUp;
{$IFDEF FPC}
    FWindow.OnMouseWheel := FOnMouseWheel;
{$ENDIF}
    if FScreenForm <> nil then
    begin
{$IFNDEF LINUX}
      FScreenForm.OnMouseWheel := FOnMouseWheel;
{$ENDIF}
      FScreenForm.OnCloseQuery := FOnCloseQuery;
      FScreenForm.OnClose := FOnClose;
{$IFNDEF LINUX}
      FScreenForm.OnKeyUp := FOnKeyUp;
      FScreenForm.OnKeyDown := FOnKeyDown;
      FScreenForm.OnKeyPress := FOnKeyPress;
{$ENDIF}
    end;
{$IFDEF LINUX}
    FWindow.OnMouseWheel := FOnMouseWheel;
    FWindow.OnMouseWheelDown := FOnMouseWheelDown;
    FWindow.OnMouseWheelUp := FOnMouseWheelUp;
    FWindow.OnKeyUp := FOnKeyUp;
    FWindow.OnKeyDown := FOnKeyDown;
    FWindow.OnKeyPress := FOnKeyPress;
{$ENDIF}
  end;
end;
{ @end $57C260 }

{ @routine $57C5A4 TXViewer_GetForm }
function TXViewer.GetForm: TForm;
begin
  Result := FScreenForm;
end;
{ @end $57C5A4 }

{ @routine $57C5A8 TXViewer_SetForm }
procedure TXViewer.SetForm(Value: TForm);
begin
  FScreenForm := Value;
{$IFDEF FPC}
  if FScreenForm <> nil then
    FScreenForm.DoubleBuffered := False;
{$ENDIF}
  BindFormEvents;
end;
{ @end $57C5A8 }

{ @routine $57C5B4 TXViewer_GetHandle }
function TXViewer.GetHandle: HWND;
begin
  if (FMode = vmFullScreen) and (FFullScreenViewer <> nil) then Result := FFullScreenViewer.GetHandle
  else Result := FParentWindow;
end;
{ @end $57C5B4 }

{ @routine $57C5C8 TXViewer_SetHandle }
procedure TXViewer.SetHandle(Value: HWND);
begin
  FParentWindow := Value;
  if (FMode = vmWindow) and (FWindow <> nil) then
  begin
{$IFDEF FPC}
    if FParentWindow = 0 then
    begin
      FWindow.Visible := False;
      FWindow.ParentWindow := 0;
    end
    else
    begin
      FWindow.ParentWindow := FParentWindow;
      if FWindow.HandleAllocated then
        FWindow.RecreateWnd;
      FWindow.Visible := True;
    end;
{$ELSE}
    FWindow.ParentWindow := FParentWindow;
    FWindow.RecreateWnd;
{$ENDIF}
    BindFormEvents;
  end;
end;
{ @end $57C5C8 }

{ @routine $57C5F4 TXViewer_GetRefreshRate }
function TXViewer.GetRefreshRate: Integer;
begin
  Result := FFullScreenViewer.FFrequency;
end;
{ @end $57C5F4 }

{ @routine $57C600 TXViewer_SetRefreshRate }
procedure TXViewer.SetRefreshRate(Value: Integer);
begin
  FFullScreenViewer.FFrequency := Value;
end;
{ @end $57C600 }

{ @routine $57C60C TXViewer_GetCursor }
function TXViewer.GetCursor: TCursor;
begin
  if FMode = vmFullScreen then Result := FFullScreenViewer.FCursor
  else if FMode = vmWindow then Result := FWindow.Cursor
  else Result := 0;
end;
{ @end $57C60C }

{ @routine $57C630 TXViewer_SetCursor }
procedure TXViewer.SetCursor(Value: TCursor);
begin
  FFullScreenViewer.SetCursor(Value);
  FWindow.Cursor := Value;
end;
{ @end $57C630 }

{ @routine $57C650 TXViewer_GetStayOnTop }
function TXViewer.GetStayOnTop: Boolean;
begin
  Result := FFullScreenViewer.FKeepOnTop;
end;
{ @end $57C650 }

{ @routine $57C65C TXViewer_SetStayOnTop }
procedure TXViewer.SetStayOnTop(Value: Boolean);
begin
  FFullScreenViewer.SetStayOnTop(Value);
end;
{ @end $57C65C }

{ @routine $57C668 TXViewer_SetViewerMode }
procedure TXViewer.SetViewerMode(Value: TXViewerMode);
var
  FogColor: TOSWColor;
  FogStart, FogEnd: Single;
  FogDistance: TFogDistance;
  BackgroundColor: Integer;
  AmbientColor: TVector;
  FogEnabled: Boolean;
  ShadeModel: TOSWShadeModel;
  ContextOptions: TContextOptions;
  RestoreBuffer: Boolean;
begin
  if Value <> FMode then
  begin
    if GetBuffer <> nil then
    begin
      FogColor := GetBuffer.FogEnvironment.Color;
      FogStart := GetBuffer.FogEnvironment.FogStart;
      FogEnd := GetBuffer.FogEnvironment.FogEnd;
      FogDistance := GetBuffer.FogEnvironment.FogDistance;
      BackgroundColor := GetBuffer.BackgroundColor;
      AmbientColor := GetBuffer.AmbientColor.Channels;
      FogEnabled := GetBuffer.FogEnabled;
      ShadeModel := GetBuffer.ShadeModel;
      ContextOptions := GetBuffer.ContextOptions;
      RestoreBuffer := True;
    end
    else RestoreBuffer := False;
    if FMode = vmWindow then
      begin
        FWindow.SetCamera(nil);
        FWindow.Visible := False;
        FWindow.FBuffer.DestroyRC;
      end
    else if FMode = vmFullScreen then
      begin
        FFullScreenViewer.SetCamera(nil);
        FFullScreenViewer.SetActive(False);
        if FFullScreenViewer.FDisplayModeChanged then FFullScreenViewer.RestoreDefaultScreenMode;
      end
    else if FMode = vmMemory then
      begin
        FMemoryViewer.SetCamera(nil);
        FMemoryViewer.FBuffer.DestroyRC;
      end;
    FMode := Value;
    BindFormEvents;
    if FMode = vmWindow then
      begin
        if FWindow.FBuffer.AntiAliasing <> FAntiAliasing then
          FWindow.FBuffer.SetDirectAntiAliasing(FAntiAliasing);
        if FWindow.FVSyncMode <> FVSyncMode then FWindow.FVSyncMode := FVSyncMode;
{$IFDEF FPC}
        if GetHandle = 0 then
        begin
          FWindow.Visible := False;
          FWindow.ParentWindow := 0;
        end
        else
        begin
          FWindow.ParentWindow := GetHandle;
          if FWindow.HandleAllocated then
            FWindow.RecreateWnd;
          FWindow.Visible := True;
        end;
{$ELSE}
        FWindow.ParentWindow := GetHandle;
        FWindow.RecreateWnd;
        FWindow.Visible := True;
{$ENDIF}
        FWindow.SetCamera(FCamera);
      end
    else if FMode = vmFullScreen then
      begin
        if FFullScreenViewer.FBuffer.AntiAliasing <> FAntiAliasing then
          FFullScreenViewer.FBuffer.SetDirectAntiAliasing(FAntiAliasing);
        if FFullScreenViewer.FVSyncMode <> FVSyncMode then FFullScreenViewer.FVSyncMode := FVSyncMode;
        FFullScreenViewer.SetForm(FScreenForm);
        FFullScreenViewer.SetCamera(FCamera);
        FFullScreenViewer.UseCurrentResolution;
        FFullScreenViewer.SetActive(True);
      end
    else if FMode = vmMemory then
      FMemoryViewer.SetCamera(FCamera);
    if RestoreBuffer and (GetBuffer <> nil) then
    begin
      GetBuffer.FogEnvironment.SetFogColor(FogColor);
      GetBuffer.FogEnvironment.SetFogStart(FogStart);
      GetBuffer.FogEnvironment.SetFogEnd(FogEnd);
      GetBuffer.FogEnvironment.SetFogDistance(FogDistance);
      GetBuffer.SetBackgroundColor(BackgroundColor);
      GetBuffer.AmbientColor.SetColorVector(AmbientColor);
      GetBuffer.SetFogEnable(FogEnabled);
      GetBuffer.SetShadeModel(ShadeModel);
      GetBuffer.SetContextOptions(ContextOptions);
    end;
  end;
end;
{ @end $57C668 }

{ @routine $57C964 TXViewer_GetViewerMode }
function TXViewer.GetViewerMode: TXViewerMode;
begin
  Result := FMode;
end;
{ @end $57C964 }

{ @routine $57C968 TXViewer_GetBuffer }
function TXViewer.GetBuffer: TOSWSceneBuffer;
begin
  if FMode = vmWindow then Result := FWindow.FBuffer
  else if FMode = vmFullScreen then Result := FFullScreenViewer.FBuffer
  else if FMode = vmMemory then Result := FMemoryViewer.FBuffer
  else
    Result := nil;
end;
{ @end $57C968 }

{ @routine $57C998 TXViewer_GetCamera }
function TXViewer.GetCamera: TOSWCamera;
begin
  Result := FCamera;
end;
{ @end $57C998 }

{ @routine $57C99C TXViewer_SetCamera }
procedure TXViewer.SetCamera(Value: TOSWCamera);
begin
  FCamera := Value;
  FWindow.SetCamera(nil);
  FFullScreenViewer.SetCamera(nil);
  if FMode = vmWindow then FWindow.SetCamera(FCamera)
  else if FMode = vmFullScreen then FFullScreenViewer.SetCamera(FCamera)
  else if FMode = vmMemory then FMemoryViewer.SetCamera(FCamera);
end;
{ @end $57C99C }

{ @routine $57C9EC TXViewer_GetVSyncMode }
function TXViewer.GetVSyncMode: TVSyncMode;
begin
  Result := FVSyncMode;
end;
{ @end $57C9EC }

{ @routine $57C9F4 TXViewer_SetVSyncMode }
procedure TXViewer.SetVSyncMode(Value: TVSyncMode);
begin
  FWindow.FVSyncMode := Value;
  FFullScreenViewer.FVSyncMode := Value;
  FVSyncMode := Value;
end;
{ @end $57C9F4 }

{ @routine $57CA10 TXViewer_GetBeforeRender }
function TXViewer.GetBeforeRender: TNotifyEvent;
begin
  if FMode = vmFullScreen then Result := FFullScreenViewer.GetBeforeRender()
  else if FMode = vmWindow then Result := FWindow.GetBeforeRender()
  else if FMode = vmMemory then Result := FMemoryViewer.GetBeforeRender()
  else Result := nil;
end;
{ @end $57CA10 }

{ @routine $57CA54 TXViewer_SetBeforeRender }
procedure TXViewer.SetBeforeRender(const Value: TNotifyEvent);
begin
  FWindow.SetBeforeRender(Value);
  FFullScreenViewer.SetBeforeRender(Value);
end;
{ @end $57CA54 }

{ @routine $57CA7C TXViewer_GetPostRender }
function TXViewer.GetPostRender: TNotifyEvent;
begin
  if FMode = vmFullScreen then Result := FFullScreenViewer.GetPostRender()
  else if FMode = vmWindow then Result := FWindow.GetPostRender()
  else if FMode = vmMemory then Result := FMemoryViewer.GetPostRender()
  else Result := nil;
end;
{ @end $57CA7C }

{ @routine $57CAB8 TXViewer_SetPostRender }
procedure TXViewer.SetPostRender(const Value: TNotifyEvent);
begin
  FWindow.SetPostRender(Value);
  FFullScreenViewer.SetPostRender(Value);
end;
{ @end $57CAB8 }

{ @routine $57CAE0 TXViewer_GetAfterRender }
function TXViewer.GetAfterRender: TNotifyEvent;
begin
  if FMode = vmFullScreen then Result := FFullScreenViewer.GetAfterRender()
  else if FMode = vmWindow then Result := FWindow.GetAfterRender()
  else if FMode = vmMemory then Result := FMemoryViewer.GetAfterRender()
  else Result := nil;
end;
{ @end $57CAE0 }

{ @routine $57CB24 TXViewer_SetAfterRender }
procedure TXViewer.SetAfterRender(const Value: TNotifyEvent);
begin
  FWindow.SetAfterRender(Value);
  FFullScreenViewer.SetAfterRender(Value);
end;
{ @end $57CB24 }

{ @routine $57CB4C TXViewer_GetOnClose }
function TXViewer.GetOnClose: TCloseEvent;
begin
  Result := FOnClose;
end;
{ @end $57CB4C }

{ @routine $57CB60 TXViewer_SetOnClose }
procedure TXViewer.SetOnClose(const Value: TCloseEvent);
begin
  FOnClose := Value;
  BindFormEvents;
end;
{ @end $57CB60 }

{ @routine $57CB80 TXViewer_GetOnKeyUp }
function TXViewer.GetOnKeyUp: TKeyEvent;
begin
  Result := FOnKeyUp;
end;
{ @end $57CB80 }

{ @routine $57CB94 TXViewer_SetOnKeyUp }
procedure TXViewer.SetOnKeyUp(const Value: TKeyEvent);
begin
  FOnKeyUp := Value;
  BindFormEvents;
end;
{ @end $57CB94 }

{ @routine $57CBB4 TXViewer_GetOnKeyDown }
function TXViewer.GetOnKeyDown: TKeyEvent;
begin
  Result := FOnKeyDown;
end;
{ @end $57CBB4 }

{ @routine $57CBC8 TXViewer_SetOnKeyDown }
procedure TXViewer.SetOnKeyDown(const Value: TKeyEvent);
begin
  FOnKeyDown := Value;
  BindFormEvents;
end;
{ @end $57CBC8 }

{ @routine $57CBE8 TXViewer_GetOnKeyPress }
function TXViewer.GetOnKeyPress: TKeyPressEvent;
begin
  Result := FOnKeyPress;
end;
{ @end $57CBE8 }

{ @routine $57CBFC TXViewer_SetOnKeyPress }
procedure TXViewer.SetOnKeyPress(const Value: TKeyPressEvent);
begin
  FOnKeyPress := Value;
  BindFormEvents;
end;
{ @end $57CBFC }

{ @routine $57CC1C TXViewer_GetOnCloseQuery }
function TXViewer.GetOnCloseQuery: TCloseQueryEvent;
begin
  Result := FOnCloseQuery;
end;
{ @end $57CC1C }

{ @routine $57CC30 TXViewer_SetOnCloseQuery }
procedure TXViewer.SetOnCloseQuery(const Value: TCloseQueryEvent);
begin
  FOnCloseQuery := Value;
  BindFormEvents;
end;
{ @end $57CC30 }

{ @routine $57CC50 TXViewer_GetOnClick }
function TXViewer.GetOnClick: TNotifyEvent;
begin
  Result := FOnClick;
end;
{ @end $57CC50 }

{ @routine $57CC64 TXViewer_SetOnClick }
procedure TXViewer.SetOnClick(const Value: TNotifyEvent);
begin
  FOnClick := Value;
  BindFormEvents;
end;
{ @end $57CC64 }

{ @routine $57CC84 TXViewer_GetOnDblClick }
function TXViewer.GetOnDblClick: TNotifyEvent;
begin
  Result := FOnDblClick;
end;
{ @end $57CC84 }

{ @routine $57CC98 TXViewer_SetOnDblClick }
procedure TXViewer.SetOnDblClick(const Value: TNotifyEvent);
begin
  FOnDblClick := Value;
  BindFormEvents;
end;
{ @end $57CC98 }

{ @routine $57CCB8 TXViewer_GetOnMouseDown }
function TXViewer.GetOnMouseDown: TMouseEvent;
begin
  Result := FOnMouseDown;
end;
{ @end $57CCB8 }

{ @routine $57CCC4 TXViewer_SetOnMouseDown }
procedure TXViewer.SetOnMouseDown(const Value: TMouseEvent);
begin
  FOnMouseDown := Value;
  BindFormEvents;
end;
{ @end $57CCC4 }

{ @routine $57CCDC TXViewer_GetOnMouseUp }
function TXViewer.GetOnMouseUp: TMouseEvent;
begin
  Result := FOnMouseUp;
end;
{ @end $57CCDC }

{ @routine $57CCE8 TXViewer_SetOnMouseUp }
procedure TXViewer.SetOnMouseUp(const Value: TMouseEvent);
begin
  FOnMouseUp := Value;
  BindFormEvents;
end;
{ @end $57CCE8 }

{ @routine $57CD00 TXViewer_GetOnMouseMove }
function TXViewer.GetOnMouseMove: TMouseMoveEvent;
begin
  Result := FOnMouseMove;
end;
{ @end $57CD00 }

{ @routine $57CD0C TXViewer_SetOnMouseMove }
procedure TXViewer.SetOnMouseMove(const Value: TMouseMoveEvent);
begin
  FOnMouseMove := Value;
  BindFormEvents;
end;
{ @end $57CD0C }

{ @routine $57CD24 TXViewer_GetOnMouseWheel }
function TXViewer.GetOnMouseWheel: TMouseWheelEvent;
begin
  Result := FOnMouseWheel;
end;
{ @end $57CD24 }

{ @routine $57CD30 TXViewer_SetOnMouseWheel }
procedure TXViewer.SetOnMouseWheel(const Value: TMouseWheelEvent);
begin
  FOnMouseWheel := Value;
  BindFormEvents;
end;
{ @end $57CD30 }

{$IFDEF LINUX}
function TXViewer.GetOnMouseWheelDown: TMouseWheelUpDownEvent;
begin
  Result := FOnMouseWheelDown;
end;

procedure TXViewer.SetOnMouseWheelDown(const Value: TMouseWheelUpDownEvent);
begin
  FOnMouseWheelDown := Value;
  BindFormEvents;
end;

function TXViewer.GetOnMouseWheelUp: TMouseWheelUpDownEvent;
begin
  Result := FOnMouseWheelUp;
end;

procedure TXViewer.SetOnMouseWheelUp(const Value: TMouseWheelUpDownEvent);
begin
  FOnMouseWheelUp := Value;
  BindFormEvents;
end;
{$ENDIF}

{ @routine $57CD48 TXViewer_GetOnMouseLeave }
function TXViewer.GetOnMouseLeave: TNotifyEvent;
begin
  Result := FOnMouseLeave;
end;
{ @end $57CD48 }

{ @routine $57CD54 TXViewer_SetOnMouseLeave }
procedure TXViewer.SetOnMouseLeave(const Value: TNotifyEvent);
begin
  FOnMouseLeave := Value;
  BindFormEvents;
end;
{ @end $57CD54 }

{ @routine $57CD6C TXViewer_GetOnMouseEnter }
function TXViewer.GetOnMouseEnter: TNotifyEvent;
begin
  Result := FOnMouseEnter;
end;
{ @end $57CD6C }

{ @routine $57CD78 TXViewer_SetOnMouseEnter }
procedure TXViewer.SetOnMouseEnter(const Value: TNotifyEvent);
begin
  FOnMouseEnter := Value;
  BindFormEvents;
end;
{ @end $57CD78 }

{ @routine $57CD90 TXViewer_GetWidth }
function TXViewer.GetWidth: Integer;
begin
  if FMode = vmFullScreen then Result := FFullScreenViewer.FWidth
  else if FMode = vmWindow then Result := FWindow.Width
  else if FMode = vmMemory then Result := FMemoryViewer.FWidth
  else Result := 0;
end;
{ @end $57CD90 }

{ @routine $57CDBC TXViewer_SetWidth }
procedure TXViewer.SetWidth(Value: Integer);
begin
  FWindow.Width := Value;
  FFullScreenViewer.SetWidth(Value);
  FMemoryViewer.SetWidth(Value);
{$IFDEF FPC}
  if (FMode = vmWindow) and FWindow.HandleAllocated and
    ((FWindow.Parent <> nil) or (FWindow.ParentWindow <> 0)) then
    FWindow.RecreateWnd;
{$ELSE}
  if FMode = vmWindow then FWindow.RecreateWnd;
{$ENDIF}
end;
{ @end $57CDBC }

{ @routine $57CDF4 TXViewer_GetHeight }
function TXViewer.GetHeight: Integer;
begin
  if FMode = vmFullScreen then Result := FFullScreenViewer.FHeight
  else if FMode = vmWindow then Result := FWindow.Height
  else if FMode = vmMemory then Result := FMemoryViewer.FHeight
  else Result := 0;
end;
{ @end $57CDF4 }

{ @routine $57CE20 TXViewer_SetHeight }
procedure TXViewer.SetHeight(Value: Integer);
begin
  FWindow.Height := Value;
  FFullScreenViewer.SetHeight(Value);
  FMemoryViewer.SetHeight(Value);
{$IFDEF FPC}
  if (FMode = vmWindow) and FWindow.HandleAllocated and
    ((FWindow.Parent <> nil) or (FWindow.ParentWindow <> 0)) then
    FWindow.RecreateWnd;
{$ELSE}
  if FMode = vmWindow then FWindow.RecreateWnd;
{$ENDIF}
end;
{ @end $57CE20 }

{ @routine $57CE58 TXViewer_GetLeft }
function TXViewer.GetLeft: Integer;
begin
  Result := FWindow.Left;
end;
{ @end $57CE58 }

{ @routine $57CE60 TXViewer_SetLeft }
procedure TXViewer.SetLeft(Value: Integer);
begin
  FWindow.Left := Value;
end;
{ @end $57CE60 }

{ @routine $57CE6C TXViewer_GetTop }
function TXViewer.GetTop: Integer;
begin
  Result := FWindow.Top;
end;
{ @end $57CE6C }

{ @routine $57CE74 TXViewer_SetTop }
procedure TXViewer.SetTop(Value: Integer);
begin
  FWindow.Top := Value;
end;
{ @end $57CE74 }

{ @routine $57CE80 TXViewer_GetAlign }
function TXViewer.GetAlign: TAlign;
begin
  Result := FWindow.Align;
end;
{ @end $57CE80 }

{ @routine $57CE88 TXViewer_SetAlign }
procedure TXViewer.SetAlign(Value: TAlign);
begin
  FWindow.Align := Value;
end;
{ @end $57CE88 }

{ @routine $57CE94 TXViewer_Create }
constructor TXViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FFullScreenViewer := TOSWFullScreenViewer.Create(Self);
  FFullScreenViewer.SetActive(False);
  FWindow := TOSWSceneViewer.Create(Self);
  FWindow.Visible := False;
{$IFDEF FPC}
  FWindow.DoubleBuffered := False;
  FWindow.FBuffer.SetBackgroundColor(0);
  FFullScreenViewer.FBuffer.SetBackgroundColor(0);
{$ENDIF}
  FMemoryViewer := TOSWMemoryViewer.Create(Self);
  FMode := vmNone;
  SetVSyncMode(vsmNoSync);
  FCamera := nil;
  SetSize(800, 600);
  FCamera := nil;
  FParentWindow := 0;
  FScreenForm := nil;
  FOnMouseLeave := nil;
  FOnMouseEnter := nil;
  FOnMouseDown := nil;
  FOnMouseUp := nil;
  FOnMouseMove := nil;
  FOnMouseWheel := nil;
{$IFDEF LINUX}
  FOnMouseWheelDown := nil;
  FOnMouseWheelUp := nil;
{$ENDIF}
  FOnClick := nil;
  FOnDblClick := nil;
  FOnKeyDown := nil;
  FOnKeyUp := nil;
  FOnKeyPress := nil;
  FOnClose := nil;
  FOnCloseQuery := nil;
  SetTextureFilteringQuality(tfNone);
  SetDirectAntiAliasing(aaDefault);
end;
{ @end $57CE94 }

{ @routine $57CFF4 TXViewer_Destroy }
destructor TXViewer.Destroy;
begin
  DestroyViewer;
  inherited Destroy;
end;
{ @end $57CFF4 }

{ @routine $57D020 TXViewer_DestroyViewer }
procedure TXViewer.DestroyViewer;
begin
  SetViewerMode(vmNone);
  if FFullScreenViewer <> nil then
  begin
    FFullScreenViewer.SetActive(False);
    FreeAndNil(FFullScreenViewer);
  end;
  if FWindow <> nil then FreeAndNil(FWindow);
  if FMemoryViewer <> nil then FreeAndNil(FMemoryViewer);
end;
{ @end $57D020 }

{ @routine $57D060 TXViewer_Invalidate }
procedure TXViewer.Invalidate;
begin
  if FMode = vmWindow then FWindow.Invalidate
  else if FMode = vmFullScreen then FFullScreenViewer.Invalidate;
end;
{ @end $57D060 }

{ @routine $57D080 TXViewer_FrameCount }
function TXViewer.FrameCount: Integer;
begin
  if FMode = vmWindow then Result := FWindow.FrameCount
  else if FMode = vmFullScreen then Result := FFullScreenViewer.FBuffer.FFrameCount
  else if FMode = vmMemory then Result := FMemoryViewer.FBuffer.FFrameCount
  else
    Result := 0;
end;
{ @end $57D080 }

{ @routine $57D0BC TXViewer_LastFrameTime }
function TXViewer.LastFrameTime: Single;
begin
  if FMode = vmWindow then Result := FWindow.LastFrameTime
  else if FMode = vmFullScreen then Result := FFullScreenViewer.FBuffer.FLastFrameSeconds
  else if FMode = vmMemory then Result := FMemoryViewer.FBuffer.FLastFrameSeconds
  else
    Result := 0;
end;
{ @end $57D0BC }

{ @routine $57D10C TXViewer_FramesPerSecond }
function TXViewer.FramesPerSecond: Single;
begin
  if FMode = vmWindow then Result := FWindow.FramesPerSecond
  else if FMode = vmFullScreen then Result := FFullScreenViewer.FBuffer.FFramesPerSecond
  else if FMode = vmMemory then Result := FMemoryViewer.FBuffer.FFramesPerSecond
  else
    Result := 0;
end;
{ @end $57D10C }

{ @routine $57D15C TXViewer_FramesPerSecondText }
function TXViewer.FramesPerSecondText(Decimals: Integer): AnsiString;
begin
  Result := Format('%.*f', [Decimals, FramesPerSecond]);
end;
{ @end $57D15C }

{ @routine $57D1B8 TXViewer_ResetPerformanceMonitor }
procedure TXViewer.ResetPerformanceMonitor;
begin
  if FMode = vmWindow then FWindow.ResetPerformanceMonitor
  else if FMode = vmFullScreen then FFullScreenViewer.FBuffer.ResetPerformanceMonitor
  else if FMode = vmMemory then FMemoryViewer.FBuffer.ResetPerformanceMonitor;
end;
{ @end $57D1B8 }

{ @routine $57D1EC TXViewer_CalcPerformanceMonitor }
procedure TXViewer.CalcPerformanceMonitor(Count: Integer);
begin
  if FMode = vmWindow then FWindow.CalcPerformanceMonitor(Count)
  else if FMode = vmFullScreen then FFullScreenViewer.FBuffer.CalcPerformanceMonitor(Count)
  else if FMode = vmMemory then FMemoryViewer.FBuffer.CalcPerformanceMonitor(Count);
end;
{ @end $57D1EC }

{ @routine $57D220 TXViewer_WorldPos }
function TXViewer.WorldPos(X, Y: Integer): TVector;
var
  Point: TVector;
begin
  if FMode <> vmNone then Y := GetHeight - Y;
  SetVector(Point, X, Y, 0, 0);
  if GetBuffer <> nil then
    GetBuffer.ScreenVectorIntersectWithPlaneXZ(Point, 0, Result)
  else
    SetVector(Result, 0, 0, 0, 0);
end;
{ @end $57D220 }

{ @routine $57D290 TXViewer_BeginUpdateForMode }
procedure TXViewer.BeginUpdate(Mode: TXViewerMode); // @identity BeginUpdateForMode
begin
  if Mode = vmWindow then
  begin
    FWindow.BeginUpdate;
    Exit;
  end;
  if Mode = vmFullScreen then
    FFullScreenViewer.BeginUpdate
  else if Mode = vmMemory then
    FMemoryViewer.FBuffer.BeginUpdate;
end;
{ @end $57D290 }

{ @routine $57D2C0 TXViewer_BeginUpdate }
procedure TXViewer.BeginUpdate;
begin
  if FMode = vmWindow then
    FWindow.BeginUpdate
  else if FMode = vmFullScreen then
    FFullScreenViewer.BeginUpdate
  else if FMode = vmMemory then
    FMemoryViewer.FBuffer.BeginUpdate;
end;
{ @end $57D2C0 }

{ @routine $57D2F4 TXViewer_EndUpdate }
procedure TXViewer.EndUpdate;
begin
  if FMode = vmWindow then
  begin
{$IFDEF FPC}
    if (FWindow.Parent = nil) and (FWindow.ParentWindow = 0) then
    begin
      FWindow.FModeUpdating := False;
      Exit;
    end;
{$IFNDEF LINUX}
    if FWindow.HandleAllocated and (FWindow.FDeviceContext <> 0) then
    begin
      FWindow.FBuffer.DestroyRC;
      ReleaseDC(FWindow.Handle, FWindow.FDeviceContext);
      FWindow.FDeviceContext := 0;
    end;
{$ENDIF}
    if not FWindow.HandleAllocated then
      FWindow.HandleNeeded;
{$ENDIF}
    FWindow.EndUpdate;
  end
  else if FMode = vmFullScreen then
    FFullScreenViewer.EndUpdate
  else if FMode = vmMemory then
    FMemoryViewer.FBuffer.EndUpdate;
end;
{ @end $57D2F4 }

{ @routine $57D328 TXViewer_SetTextureFilteringQuality }
procedure TXViewer.SetTextureFilteringQuality(Value: TOSWTextureFilteringQuality);
begin
  OSWTexture.vDefaultFilteringQuality := Value;
end;
{ @end $57D328 }

{ @routine $57D330 TXViewer_SetAntiAliasing }
procedure TXViewer.SetAntiAliasing(Value: TOSWAntiAliasing);
begin
  if (GetBuffer <> nil) and (GetBuffer.AntiAliasing <> Value) then
    GetBuffer.SetAntiAliasing(Value);
  FAntiAliasing := Value;
end;
{ @end $57D330 }

{ @routine $57D368 TXViewer_SetDirectAntiAliasing }
procedure TXViewer.SetDirectAntiAliasing(Value: TOSWAntiAliasing);
begin
  if (GetBuffer <> nil) and (GetBuffer.AntiAliasing <> Value) then
    GetBuffer.SetDirectAntiAliasing(Value);
  FAntiAliasing := Value;
end;
{ @end $57D368 }

{ @routine $57D3A0 TXViewer_GetTextureFilteringQuality }
function TXViewer.GetTextureFilteringQuality: TOSWTextureFilteringQuality;
begin
  Result := OSWTexture.vDefaultFilteringQuality;
end;
{ @end $57D3A0 }

{ @routine $57D3A8 TXViewer_GetAntiAliasing }
function TXViewer.GetAntiAliasing: TOSWAntiAliasing;
begin
  Result := FAntiAliasing;
end;
{ @end $57D3A8 }

{ @routine $57D3B0 TXViewer_Render }
procedure TXViewer.Render(BaseObject: TOSWBaseSceneObject);
begin
  if FMode = vmWindow then FWindow.FBuffer.Render(BaseObject)
  else if FMode = vmFullScreen then FFullScreenViewer.Render(BaseObject)
  else if FMode = vmMemory then FMemoryViewer.Render(BaseObject);
end;
{ @end $57D3B0 }

{ @routine $57D3E4 TXViewer_SetSize }
procedure TXViewer.SetSize(Width, Height: Integer);
begin
  FWindow.Width := Width;
  FFullScreenViewer.SetWidth(Width);
  FMemoryViewer.SetWidth(Width);
  FWindow.Height := Height;
  FFullScreenViewer.SetHeight(Height);
  FMemoryViewer.SetHeight(Height);
{$IFDEF FPC}
  if (FMode = vmWindow) and FWindow.HandleAllocated and
    ((FWindow.Parent <> nil) or (FWindow.ParentWindow <> 0)) then
    FWindow.RecreateWnd;
{$ELSE}
  if FMode = vmWindow then FWindow.RecreateWnd;
{$ENDIF}
end;
{ @end $57D3E4 }

// @unit-initialization $57D46C
// @unit-finalization $57D43C
initialization
end.
