unit XViewer;
{$I oc3.inc}

{ r22: TXViewer (native size >= $BC, ancestor TComponent). Translated from this repository's decomp/ recovery and the
  game binary. }

interface

uses
  D7Types, Windows, SysUtils, Classes, Controls, Forms, Graphics, OSWScene, OSWContext, OSWVectorTypes, OSWGeometry,
  OSWTexture, OSWFullScreenViewer, OSWWin32Viewer;

type
  TXViewerMode = (vmNone, vmWindow, vmFullScreen, vmMemory);

  TXViewer = class(TComponent)
  public   { fields read by other units }
    FFullScreen: TOSWFullScreenViewer;           { 30 }
    FSceneViewer: TOSWSceneViewer;               { 34 }
    FMemoryViewer: TOSWMemoryViewer;             { 38 }
    FMode: Byte;                                 { 3C }
    FCamera: TOSWCamera;                         { 40 }
    FHandle: D7Types.HWND;                       { 44 }
    FForm: TForm;                                { 48 }
    FOnMouseLeave: TNotifyEvent;                 { 50 }
    FOnMouseEnter: TNotifyEvent;                 { 58 }
    FOnMouseDown: TMouseEvent;                   { 60 }
    FOnMouseUp: TMouseEvent;                     { 68 }
    FOnMouseMove: TMouseMoveEvent;               { 70 }
    FOnMouseWheel: TMouseWheelEvent;             { 78 }
    FOnClick: TNotifyEvent;                      { 80 }
    FOnDblClick: TNotifyEvent;                   { 88 }
    FOnKeyDown: TKeyEvent;                       { 90 }
    FOnKeyUp: TKeyEvent;                         { 98 }
    FOnKeyPress: TKeyPressEvent;                 { A0 }
    FOnClose: TCloseEvent;                       { A8 }
    FOnCloseQuery: TCloseQueryEvent;             { B0 }
    FAntiAliasing: Byte;                         { B8 }
    FVSyncMode: Byte;                            { B9 }
    procedure Sub_0057C260;                                     { re-route stored events }
    function GetViewerModeE: TXViewerMode;
    procedure SetViewerModeE(Value: TXViewerMode);
  public
    constructor Create(AOwner: TComponent); override;           { 0x57CE94 }
    destructor Destroy; override;                               { 0x57CFF4 }
    function GetForm: TForm;                                    { 0x57C5A4 }
    procedure SetForm(Value: TForm);                            { 0x57C5A8 }
    function GetHandle: D7Types.HWND;                           { 0x57C5B4 }
    procedure SetHandle(Value: D7Types.HWND);                   { 0x57C5C8 }
    function GetRefreshRate: Integer;                           { 0x57C5F4 }
    procedure SetRefreshRate(Value: Integer);                   { 0x57C600 }
    function GetCursor: TCursor;                                { 0x57C60C }
    procedure SetCursor(Value: TCursor);                        { 0x57C630 }
    function GetStayOnTop: Boolean;                             { 0x57C650 }
    procedure SetStayOnTop(Value: Boolean);                     { 0x57C65C }
    procedure SetViewerMode(M: Byte);                           { 0x57C668 }
    function GetViewerMode: Byte;                               { 0x57C964 }
    function GetBuffer: TOSWSceneBuffer;                        { 0x57C968 }
    function GetCamera: TOSWCamera;                             { 0x57C998 }
    procedure SetCamera(Value: TOSWCamera);                     { 0x57C99C }
    function GetVSyncMode: TVSyncMode;                          { 0x57C9EC }
    procedure SetVSyncMode(V: TVSyncMode);                      { 0x57C9F4 }
    function GetBeforeRender: TNotifyEvent;                     { 0x57CA10 }
    procedure SetBeforeRender(const Value: TNotifyEvent);       { 0x57CA54 }
    function GetPostRender: TNotifyEvent;                       { 0x57CA7C }
    procedure SetPostRender(const Value: TNotifyEvent);         { 0x57CAB8 }
    function GetAfterRender: TNotifyEvent;                      { 0x57CAE0 }
    procedure SetAfterRender(const Value: TNotifyEvent);        { 0x57CB24 }
    function GetOnClose: TCloseEvent;                           { 0x57CB4C }
    procedure SetOnClose(const Value: TCloseEvent);             { 0x57CB60 }
    function GetOnKeyUp: TKeyEvent;                             { 0x57CB80 }
    procedure SetOnKeyUp(const Value: TKeyEvent);               { 0x57CB94 }
    function GetOnKeyDown: TKeyEvent;                           { 0x57CBB4 }
    procedure SetOnKeyDown(const Value: TKeyEvent);             { 0x57CBC8 }
    function GetOnKeyPress: TKeyPressEvent;                     { 0x57CBE8 }
    procedure SetOnKeyPress(const Value: TKeyPressEvent);       { 0x57CBFC }
    function GetOnCloseQuery: TCloseQueryEvent;                 { 0x57CC1C }
    procedure SetOnCloseQuery(const Value: TCloseQueryEvent);   { 0x57CC30 }
    function GetOnClick: TNotifyEvent;                          { 0x57CC50 }
    procedure SetOnClick(const Value: TNotifyEvent);            { 0x57CC64 }
    function GetOnDblClick: TNotifyEvent;                       { 0x57CC84 }
    procedure SetOnDblClick(const Value: TNotifyEvent);         { 0x57CC98 }
    function GetOnMouseDown: TMouseEvent;                       { 0x57CCB8 }
    procedure SetOnMouseDown(const Value: TMouseEvent);         { 0x57CCC4 }
    function GetOnMouseUp: TMouseEvent;                         { 0x57CCDC }
    procedure SetOnMouseUp(const Value: TMouseEvent);           { 0x57CCE8 }
    function GetOnMouseMove: TMouseMoveEvent;                   { 0x57CD00 }
    procedure SetOnMouseMove(const Value: TMouseMoveEvent);     { 0x57CD0C }
    function GetOnMouseWheel: TMouseWheelEvent;                 { 0x57CD24 }
    procedure SetOnMouseWheel(const Value: TMouseWheelEvent);   { 0x57CD30 }
    function GetOnMouseLeave: TNotifyEvent;                     { 0x57CD48 }
    procedure SetOnMouseLeave(const Value: TNotifyEvent);       { 0x57CD54 }
    function GetOnMouseEnter: TNotifyEvent;                     { 0x57CD6C }
    procedure SetOnMouseEnter(const Value: TNotifyEvent);       { 0x57CD78 }
    function GetWidth: Integer;                                 { 0x57CD90 }
    procedure SetWidth(A: Integer);                             { 0x57CDBC }
    function GetHeight: Integer;                                { 0x57CDF4 }
    procedure SetHeight(A: Integer);                            { 0x57CE20 }
    function GetLeft: Integer;                                  { 0x57CE58 }
    procedure SetLeft(Value: Integer);                          { 0x57CE60 }
    function GetTop: Integer;                                   { 0x57CE6C }
    procedure SetTop(Value: Integer);                           { 0x57CE74 }
    function GetAlign: TAlign;                                  { 0x57CE80 }
    procedure SetAlign(Value: TAlign);                          { 0x57CE88 }
    procedure Sub_0057D020;                                     { free viewers }
    procedure Sub_0057D060;                                     { invalidate / repaint }
    function Sub_0057D080: Integer;                             { frame count }
    function Sub_0057D0BC: Single;                              { last frame time }
    function Sub_0057D10C: Single;                              { frames per second }
    function Sub_0057D15C(I: Integer): AnsiString;              { FPS text }
    procedure Sub_0057D1B8;                                     { reset performance monitor }
    procedure Sub_0057D1EC(X: Integer);                         { calc performance monitor }
    procedure Sub_0057D220(X, Y: Integer; var P: TVector); overload;  { screen -> ground plane Y=0 }
    function Sub_0057D220(X, Y: Integer): TVector; overload;        { PORT: convenience form used by XProject }
    procedure Sub_0057D290(K: Byte);                            { begin update of viewer K }
    procedure Sub_0057D2C0;                                     { begin update of current }
    procedure Sub_0057D2F4;                                     { end update of current }
    procedure SetTextureFilteringQuality(A: TOSWTextureFilteringQuality); { 0x57D328 }
    procedure Sub_0057D330(A: TOSWAntiAliasing);                { SetAntiAliasing }
    procedure Sub_0057D368(A: TOSWAntiAliasing);                { SetDirectAntiAliasing }
    function GetTextureFilteringQuality: TOSWTextureFilteringQuality; { 0x57D3A0 }
    function Sub_0057D3A8: TOSWAntiAliasing;                    { GetAntiAliasing }
    procedure Sub_0057D3B0(P: TOSWBaseSceneObject);             { render }
    procedure Sub_0057D3E4(A, B: Integer);                      { set size }
    property FField30: TOSWFullScreenViewer read FFullScreen;
    property SceneViewer: TOSWSceneViewer read FSceneViewer;
  published
    property FullScreenViewer: TOSWFullScreenViewer read FFullScreen;
    property MemoryViewer: TOSWMemoryViewer read FMemoryViewer;
    property ViewerMode: TXViewerMode read GetViewerModeE write SetViewerModeE;
    property Buffer: TOSWSceneBuffer read GetBuffer;
    property Camera: TOSWCamera read GetCamera write SetCamera;
    property VSyncMode: TVSyncMode read GetVSyncMode write SetVSyncMode default vsmNoSync;
    property RefreshRate: Integer read GetRefreshRate write SetRefreshRate;
    property Cursor: TCursor read GetCursor write SetCursor default 0;
    property StayOnTop: Boolean read GetStayOnTop write SetStayOnTop default False;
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
    property OnMouseLeave: TNotifyEvent read GetOnMouseLeave write SetOnMouseLeave;
    property OnMouseEnter: TNotifyEvent read GetOnMouseEnter write SetOnMouseEnter;
    property Width: Integer read GetWidth write SetWidth default 256;
    property Height: Integer read GetHeight write SetHeight default 256;
    property Left: Integer read GetLeft write SetLeft;
    property Top: Integer read GetTop write SetTop;
    property Align: TAlign read GetAlign write SetAlign;
    property TextureFilteringQuality: TOSWTextureFilteringQuality read GetTextureFilteringQuality
      write SetTextureFilteringQuality;
    property AntiAliasing: TOSWAntiAliasing read Sub_0057D3A8 write Sub_0057D330;
    property DirectAntiAliasing: TOSWAntiAliasing read Sub_0057D3A8 write Sub_0057D368;
  published
    property Form: TForm read GetForm write SetForm;
    property Handle: D7Types.HWND read GetHandle write SetHandle;
    property WindowViewer: TOSWSceneViewer read FSceneViewer;
    property BeforeRender: TNotifyEvent read GetBeforeRender write SetBeforeRender;
    property PostRender: TNotifyEvent read GetPostRender write SetPostRender;
    property AfterRender: TNotifyEvent read GetAfterRender write SetAfterRender;
  end;

implementation

procedure TXViewer.Sub_0057C260;
begin
  FFullScreen.SetOnMouseDown(nil);
  FFullScreen.SetOnMouseUp(nil);
  FFullScreen.SetOnMouseMove(nil);
  FFullScreen.SetOnMouseWheel(nil);
  FFullScreen.SetOnClick(nil);
  FFullScreen.SetOnDblClick(nil);
  FFullScreen.SetOnCloseQuery(nil);
  FFullScreen.SetOnClose(nil);
  FFullScreen.SetOnKeyUp(nil);
  FFullScreen.SetOnKeyDown(nil);
  FFullScreen.SetOnKeyPress(nil);
  FSceneViewer.FOnMouseLeave := nil;   { 220 }
  FSceneViewer.FOnMouseEnter := nil;   { 218 }
  FSceneViewer.OnClick := nil;         { 120 }
  FSceneViewer.OnDblClick := nil;      { 128 }
  FSceneViewer.OnMouseDown := nil;     { D0 }
  FSceneViewer.OnMouseMove := nil;     { D8 }
  FSceneViewer.OnMouseUp := nil;       { E0 }
  if FForm <> nil then
  begin
    FForm.OnMouseWheel := nil;         { 138 }
    FForm.OnCloseQuery := nil;         { 298 }
    FForm.OnClose := nil;              { 290 }
    FForm.OnKeyUp := nil;              { 1E8 }
    FForm.OnKeyDown := nil;            { 1D8 }
    FForm.OnKeyPress := nil;           { 1E0 }
  end;
  if FMode = 2 then
  begin
    FFullScreen.SetOnMouseDown(FOnMouseDown);
    FFullScreen.SetOnMouseUp(FOnMouseUp);
    FFullScreen.SetOnMouseMove(FOnMouseMove);
    FFullScreen.SetOnMouseWheel(FOnMouseWheel);
    FFullScreen.SetOnClick(FOnClick);
    FFullScreen.SetOnDblClick(FOnDblClick);
    FFullScreen.SetOnCloseQuery(FOnCloseQuery);
    FFullScreen.SetOnClose(FOnClose);
    FFullScreen.SetOnKeyUp(FOnKeyUp);
    FFullScreen.SetOnKeyDown(FOnKeyDown);
    FFullScreen.SetOnKeyPress(FOnKeyPress);
  end
  else if FMode = 1 then
  begin
    FSceneViewer.FOnMouseLeave := FOnMouseLeave;
    FSceneViewer.FOnMouseEnter := FOnMouseEnter;
    FSceneViewer.OnClick := FOnClick;
    FSceneViewer.OnDblClick := FOnDblClick;
    FSceneViewer.OnMouseDown := FOnMouseDown;
    FSceneViewer.OnMouseMove := FOnMouseMove;
    FSceneViewer.OnMouseUp := FOnMouseUp;
    if FForm <> nil then
    begin
      FForm.OnMouseWheel := FOnMouseWheel;
      FForm.OnCloseQuery := FOnCloseQuery;
      FForm.OnClose := FOnClose;
      FForm.OnKeyUp := FOnKeyUp;
      FForm.OnKeyDown := FOnKeyDown;
      FForm.OnKeyPress := FOnKeyPress;
    end;
  end;
end;

function TXViewer.GetViewerModeE: TXViewerMode; begin Result := TXViewerMode(FMode); end;
procedure TXViewer.SetViewerModeE(Value: TXViewerMode); begin SetViewerMode(Ord(Value)); end;

function TXViewer.GetForm: TForm; begin Result := FForm; end;

procedure TXViewer.SetForm(Value: TForm);
begin
  FForm := Value;
  Sub_0057C260;
end;

function TXViewer.GetHandle: D7Types.HWND;
begin
  if FMode = 2 then Result := FFullScreen.Sub_0057BBD4 else Result := FHandle;
end;

procedure TXViewer.SetHandle(Value: D7Types.HWND);
begin
  FHandle := Value;
  if FMode <> 1 then Exit;
  FSceneViewer.ParentWindow := FHandle;
  FSceneViewer.Sub_00579EF0;
  Sub_0057C260;
end;

function TXViewer.GetRefreshRate: Integer; begin Result := FFullScreen.FRefreshRate; end;
procedure TXViewer.SetRefreshRate(Value: Integer); begin FFullScreen.FRefreshRate := Value; end;

function TXViewer.GetCursor: TCursor;
begin
  if FMode = 2 then
    Result := FFullScreen.FCursor
  else if FMode = 1 then
    Result := FSceneViewer.Cursor
  else
    Result := 0;
end;

procedure TXViewer.SetCursor(Value: TCursor);
begin
  FFullScreen.SetCursor(Value);
  FSceneViewer.Cursor := Value;
end;

function TXViewer.GetStayOnTop: Boolean; begin Result := FFullScreen.FStayOnTop; end;
procedure TXViewer.SetStayOnTop(Value: Boolean); begin FFullScreen.SetStayOnTop(Value); end;

procedure TXViewer.SetViewerMode(M: Byte);
var
  FogColor: TOSWColor;
  FogStart, FogEnd: Single;
  FogDistance: TFogDistance;
  BackColor: TColor;
  Ambient: TVector;
  FogEnable: Boolean;
  Shade: TOSWShadeModel;
  Options: TContextOptions;
  HaveBuffer: Boolean;
begin
  if M = FMode then Exit;
  if GetBuffer <> nil then
  begin
    FogColor := GetBuffer.FFogEnvironment.FogColor;
    FogStart := GetBuffer.FFogEnvironment.FogStart;
    FogEnd := GetBuffer.FFogEnvironment.FogEnd;
    FogDistance := GetBuffer.FFogEnvironment.FogDistance;
    BackColor := GetBuffer.FBackgroundColor;
    Ambient := GetBuffer.FAmbientColor.Color;
    FogEnable := GetBuffer.FFogEnable;
    Shade := GetBuffer.FShadeModel;
    Options := GetBuffer.FContextOptions;
    HaveBuffer := True;
  end
  else
    HaveBuffer := False;
  if FMode = 1 then
  begin
    FSceneViewer.SetCamera(nil);
    FSceneViewer.Visible := False;
    FSceneViewer.FBuffer.Sub_004D12D8;
  end
  else if FMode = 2 then
  begin
    FFullScreen.Camera := nil;
    FFullScreen.Sub_0057B3A4(False);
    if FFullScreen.FField66 then FFullScreen.Sub_0057B2CC;
  end
  else if FMode = 3 then
  begin
    FMemoryViewer.Camera := nil;
    FMemoryViewer.Buffer.Sub_004D12D8;
  end;
  FMode := M;
  Sub_0057C260;
  if FMode = 1 then
  begin
    if Byte(FSceneViewer.FBuffer.FAntiAliasing) <> FAntiAliasing then
      FSceneViewer.FBuffer.SetDirectAntiAliasing(TOSWAntiAliasing(FAntiAliasing));
    if Ord(FSceneViewer.FVSync) <> FVSyncMode then FSceneViewer.FVSync := TVSyncMode(FVSyncMode);
    FSceneViewer.ParentWindow := GetHandle;
    FSceneViewer.Sub_00579EF0;
    FSceneViewer.Visible := True;
    FSceneViewer.SetCamera(FCamera);
  end
  else if FMode = 2 then
  begin
    if Byte(FFullScreen.Buffer.FAntiAliasing) <> FAntiAliasing then
      FFullScreen.Buffer.SetDirectAntiAliasing(TOSWAntiAliasing(FAntiAliasing));
    if Ord(FFullScreen.FVSync) <> FVSyncMode then FFullScreen.FVSync := TVSyncMode(FVSyncMode);
    FFullScreen.SetForm(FForm);
    FFullScreen.Camera := FCamera;
    FFullScreen.Sub_0057B2DC;
    FFullScreen.Sub_0057B3A4(True);
  end
  else if FMode = 3 then
    FMemoryViewer.Camera := FCamera;
  if HaveBuffer and (GetBuffer <> nil) then
  begin
    GetBuffer.FFogEnvironment.FogColor := FogColor;
    GetBuffer.FFogEnvironment.FogStart := FogStart;
    GetBuffer.FFogEnvironment.FogEnd := FogEnd;
    GetBuffer.FFogEnvironment.FogDistance := FogDistance;
    GetBuffer.SetBackgroundColor(BackColor);
    GetBuffer.FAmbientColor.Sub_004E9A90(Ambient);
    GetBuffer.SetFogEnable(FogEnable);
    GetBuffer.SetShadeModel(Shade);
    GetBuffer.SetContextOptions(Options);
  end;
end;

function TXViewer.GetViewerMode: Byte; begin Result := FMode; end;

function TXViewer.GetBuffer: TOSWSceneBuffer;
begin
  if FMode = 1 then Result := FSceneViewer.FBuffer
  else if FMode = 2 then Result := FFullScreen.Buffer
  else if FMode = 3 then Result := FMemoryViewer.Buffer
  else Result := nil;
end;

function TXViewer.GetCamera: TOSWCamera; begin Result := FCamera; end;

procedure TXViewer.SetCamera(Value: TOSWCamera);
begin
  FCamera := Value;
  FSceneViewer.SetCamera(nil);
  FFullScreen.Camera := nil;
  if FMode = 1 then
    FSceneViewer.SetCamera(FCamera)
  else if FMode = 2 then
    FFullScreen.Camera := FCamera
  else if FMode = 3 then
    FMemoryViewer.Camera := FCamera;
end;

function TXViewer.GetVSyncMode: TVSyncMode; begin Result := TVSyncMode(FVSyncMode); end;

procedure TXViewer.SetVSyncMode(V: TVSyncMode);
begin
  FSceneViewer.FVSync := V;
  FFullScreen.FVSync := V;
  FVSyncMode := Ord(V);
end;

function TXViewer.GetBeforeRender: TNotifyEvent;
begin
  if FMode = 2 then Result := FFullScreen.BeforeRender
  else if FMode = 1 then Result := FSceneViewer.GetBeforeRender
  else if FMode = 3 then Result := FMemoryViewer.BeforeRender
  else Result := nil;
end;

procedure TXViewer.SetBeforeRender(const Value: TNotifyEvent);
begin
  FSceneViewer.SetBeforeRender(Value);
  FFullScreen.BeforeRender := Value;
end;

function TXViewer.GetPostRender: TNotifyEvent;
begin
  Result := nil;  { PORT: native leaves the result untouched for other modes }
  if FMode = 2 then Result := FFullScreen.PostRender
  else if FMode = 1 then Result := FSceneViewer.GetPostRender
  else if FMode = 3 then Result := FMemoryViewer.PostRender;
end;

procedure TXViewer.SetPostRender(const Value: TNotifyEvent);
begin
  FSceneViewer.SetPostRender(Value);
  FFullScreen.PostRender := Value;
end;

function TXViewer.GetAfterRender: TNotifyEvent;
begin
  if FMode = 2 then Result := FFullScreen.AfterRender
  else if FMode = 1 then Result := FSceneViewer.GetAfterRender
  else if FMode = 3 then Result := FMemoryViewer.AfterRender
  else Result := nil;
end;

procedure TXViewer.SetAfterRender(const Value: TNotifyEvent);
begin
  FSceneViewer.SetAfterRender(Value);
  FFullScreen.AfterRender := Value;
end;

function TXViewer.GetOnClose: TCloseEvent; begin Result := FOnClose; end;
procedure TXViewer.SetOnClose(const Value: TCloseEvent); begin FOnClose := Value; Sub_0057C260; end;
function TXViewer.GetOnKeyUp: TKeyEvent; begin Result := FOnKeyUp; end;
procedure TXViewer.SetOnKeyUp(const Value: TKeyEvent); begin FOnKeyUp := Value; Sub_0057C260; end;
function TXViewer.GetOnKeyDown: TKeyEvent; begin Result := FOnKeyDown; end;
procedure TXViewer.SetOnKeyDown(const Value: TKeyEvent); begin FOnKeyDown := Value; Sub_0057C260; end;
function TXViewer.GetOnKeyPress: TKeyPressEvent; begin Result := FOnKeyPress; end;
procedure TXViewer.SetOnKeyPress(const Value: TKeyPressEvent); begin FOnKeyPress := Value; Sub_0057C260; end;
function TXViewer.GetOnCloseQuery: TCloseQueryEvent; begin Result := FOnCloseQuery; end;
procedure TXViewer.SetOnCloseQuery(const Value: TCloseQueryEvent); begin FOnCloseQuery := Value; Sub_0057C260; end;
function TXViewer.GetOnClick: TNotifyEvent; begin Result := FOnClick; end;
procedure TXViewer.SetOnClick(const Value: TNotifyEvent); begin FOnClick := Value; Sub_0057C260; end;
function TXViewer.GetOnDblClick: TNotifyEvent; begin Result := FOnDblClick; end;
procedure TXViewer.SetOnDblClick(const Value: TNotifyEvent); begin FOnDblClick := Value; Sub_0057C260; end;
function TXViewer.GetOnMouseDown: TMouseEvent; begin Result := FOnMouseDown; end;
procedure TXViewer.SetOnMouseDown(const Value: TMouseEvent); begin FOnMouseDown := Value; Sub_0057C260; end;
function TXViewer.GetOnMouseUp: TMouseEvent; begin Result := FOnMouseUp; end;
procedure TXViewer.SetOnMouseUp(const Value: TMouseEvent); begin FOnMouseUp := Value; Sub_0057C260; end;
function TXViewer.GetOnMouseMove: TMouseMoveEvent; begin Result := FOnMouseMove; end;
procedure TXViewer.SetOnMouseMove(const Value: TMouseMoveEvent); begin FOnMouseMove := Value; Sub_0057C260; end;
function TXViewer.GetOnMouseWheel: TMouseWheelEvent; begin Result := FOnMouseWheel; end;
procedure TXViewer.SetOnMouseWheel(const Value: TMouseWheelEvent); begin FOnMouseWheel := Value; Sub_0057C260; end;
function TXViewer.GetOnMouseLeave: TNotifyEvent; begin Result := FOnMouseLeave; end;
procedure TXViewer.SetOnMouseLeave(const Value: TNotifyEvent); begin FOnMouseLeave := Value; Sub_0057C260; end;
function TXViewer.GetOnMouseEnter: TNotifyEvent; begin Result := FOnMouseEnter; end;
procedure TXViewer.SetOnMouseEnter(const Value: TNotifyEvent); begin FOnMouseEnter := Value; Sub_0057C260; end;

function TXViewer.GetWidth: Integer;
begin
  if FMode = 2 then Result := FFullScreen.Width
  else if FMode = 1 then Result := FSceneViewer.Width     { native +48 }
  else if FMode = 3 then Result := FMemoryViewer.Width
  else Result := 0;
end;

procedure TXViewer.SetWidth(A: Integer);
begin
  FSceneViewer.Width := A;
  FFullScreen.Width := A;
  FMemoryViewer.Width := A;
  if FMode <> 1 then Exit;
  FSceneViewer.Sub_00579EF0;
end;

function TXViewer.GetHeight: Integer;
begin
  if FMode = 2 then Result := FFullScreen.Height
  else if FMode = 1 then Result := FSceneViewer.Height    { native +4C }
  else if FMode = 3 then Result := FMemoryViewer.Height
  else Result := 0;
end;

procedure TXViewer.SetHeight(A: Integer);
begin
  FSceneViewer.Height := A;
  FFullScreen.Height := A;
  FMemoryViewer.Height := A;
  if FMode <> 1 then Exit;
  FSceneViewer.Sub_00579EF0;
end;

function TXViewer.GetLeft: Integer; begin Result := FSceneViewer.Left; end;
procedure TXViewer.SetLeft(Value: Integer); begin FSceneViewer.Left := Value; end;
function TXViewer.GetTop: Integer; begin Result := FSceneViewer.Top; end;
procedure TXViewer.SetTop(Value: Integer); begin FSceneViewer.Top := Value; end;
function TXViewer.GetAlign: TAlign; begin Result := FSceneViewer.Align; end;
procedure TXViewer.SetAlign(Value: TAlign); begin FSceneViewer.Align := Value; end;

constructor TXViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FFullScreen := TOSWFullScreenViewer.Create(Self);
  FFullScreen.Sub_0057B3A4(False);
  FSceneViewer := TOSWSceneViewer.Create(Self);
  FSceneViewer.Visible := False;
  FMemoryViewer := TOSWMemoryViewer.Create(Self);
  FMode := 0;
  SetVSyncMode(vsmNoSync);
  FCamera := nil;
  Sub_0057D3E4(800, 600);
  FCamera := nil;
  FHandle := 0;
  FForm := nil;
  FOnMouseLeave := nil;
  FOnMouseEnter := nil;
  FOnMouseDown := nil;
  FOnMouseUp := nil;
  FOnMouseMove := nil;
  FOnMouseWheel := nil;
  FOnClick := nil;
  FOnDblClick := nil;
  FOnKeyDown := nil;
  FOnKeyUp := nil;
  FOnKeyPress := nil;
  FOnClose := nil;
  FOnCloseQuery := nil;
  SetTextureFilteringQuality(tfNone);
  Sub_0057D368(TOSWAntiAliasing(0));
end;

destructor TXViewer.Destroy;
begin
  Sub_0057D020;
  inherited Destroy;
end;

procedure TXViewer.Sub_0057D020;
begin
  SetViewerMode(0);
  if FFullScreen <> nil then
  begin
    FFullScreen.Sub_0057B3A4(False);
    FreeAndNil(FFullScreen);
  end;
  if FSceneViewer <> nil then
    FreeAndNil(FSceneViewer);
  if FMemoryViewer = nil then Exit;
  FreeAndNil(FMemoryViewer);
end;

procedure TXViewer.Sub_0057D060;
begin
  if FMode = 1 then
    FSceneViewer.Invalidate   { native virtual +7C of TWinControl }
  else if FMode = 2 then
    FFullScreen.Sub_0057AFFC;
end;

function TXViewer.Sub_0057D080: Integer;
begin
  if FMode = 1 then Result := FSceneViewer.Sub_0057A2AC
  else if FMode = 2 then Result := FFullScreen.Buffer.FFrameCount
  else if FMode = 3 then Result := FMemoryViewer.Buffer.FFrameCount
  else Result := 0;
end;

function TXViewer.Sub_0057D0BC: Single;
begin
  if FMode = 1 then Result := FSceneViewer.Sub_0057A2C4
  else if FMode = 2 then Result := FFullScreen.Buffer.FLastFrameTime
  else if FMode = 3 then Result := FMemoryViewer.Buffer.FLastFrameTime
  else Result := 0;
end;

function TXViewer.Sub_0057D10C: Single;
begin
  if FMode = 1 then Result := FSceneViewer.Sub_0057A2DC
  else if FMode = 2 then Result := FFullScreen.Buffer.FFramesPerSecond
  else if FMode = 3 then Result := FMemoryViewer.Buffer.FFramesPerSecond
  else Result := 0;
end;

function TXViewer.Sub_0057D15C(I: Integer): AnsiString;
begin
  Result := Format('%.*f', [I, Sub_0057D10C]);
end;

procedure TXViewer.Sub_0057D1B8;
begin
  if FMode = 1 then FSceneViewer.Sub_0057A2F4
  else if FMode = 2 then FFullScreen.Buffer.Sub_004D1870
  else if FMode = 3 then FMemoryViewer.Buffer.Sub_004D1870;
end;

procedure TXViewer.Sub_0057D1EC(X: Integer);
begin
  if FMode = 1 then FSceneViewer.Sub_0057A300(X)
  else if FMode = 2 then FFullScreen.Buffer.Sub_004D1898(X)
  else if FMode = 3 then FMemoryViewer.Buffer.Sub_004D1898(X);
end;

procedure TXViewer.Sub_0057D220(X, Y: Integer; var P: TVector);
var
  L: TVector;
begin
  if FMode <> 0 then
    Y := GetHeight - Y;
  OSWGeometry.Sub_004A225C(L, X, Y, 0, 0);
  if GetBuffer <> nil then
    GetBuffer.Sub_004D1F78(L, 0, P);
end;

function TXViewer.Sub_0057D220(X, Y: Integer): TVector;
begin
  FillChar(Result, SizeOf(Result), 0);  { PORT: native callers pass their own var; it stays unchanged without a buffer }
  Sub_0057D220(X, Y, Result);
end;

procedure TXViewer.Sub_0057D290(K: Byte);
begin
  if K = 1 then FSceneViewer.Sub_0057A3E8
  else if K = 2 then FFullScreen.Sub_0057B150
  else if K = 3 then FMemoryViewer.Buffer.Sub_0089081C;
end;

procedure TXViewer.Sub_0057D2C0;
begin
  if FMode = 1 then FSceneViewer.Sub_0057A3E8
  else if FMode = 2 then FFullScreen.Sub_0057B150
  else if FMode = 3 then FMemoryViewer.Buffer.Sub_0089081C;
end;

procedure TXViewer.Sub_0057D2F4;
begin
  if FMode = 1 then FSceneViewer.Sub_0057A3F0
  else if FMode = 2 then FFullScreen.Sub_0057B154
  else if FMode = 3 then FMemoryViewer.Buffer.Sub_00890820;
end;

procedure TXViewer.SetTextureFilteringQuality(A: TOSWTextureFilteringQuality);
begin
  OSWTexture.Var_008F5AAC := Ord(A);   { through the slot 0x8FC60C }
end;

procedure TXViewer.Sub_0057D330(A: TOSWAntiAliasing);
begin
  if (GetBuffer <> nil) and (A <> GetBuffer.FAntiAliasing) then
    GetBuffer.SetAntiAliasing(A);
  FAntiAliasing := Byte(A);
end;

procedure TXViewer.Sub_0057D368(A: TOSWAntiAliasing);
begin
  if (GetBuffer <> nil) and (A <> GetBuffer.FAntiAliasing) then
    GetBuffer.SetDirectAntiAliasing(A);
  FAntiAliasing := Byte(A);
end;

function TXViewer.GetTextureFilteringQuality: TOSWTextureFilteringQuality;
begin
  Result := TOSWTextureFilteringQuality(OSWTexture.Var_008F5AAC);
end;

function TXViewer.Sub_0057D3A8: TOSWAntiAliasing; begin Result := TOSWAntiAliasing(FAntiAliasing); end;

procedure TXViewer.Sub_0057D3B0(P: TOSWBaseSceneObject);
begin
  if FMode = 1 then FSceneViewer.FBuffer.Sub_004D24D8(P)
  else if FMode = 2 then FFullScreen.Sub_00403490(P)
  else if FMode = 3 then FMemoryViewer.Sub_00403490(P);
end;

procedure TXViewer.Sub_0057D3E4(A, B: Integer);
begin
  FSceneViewer.Width := A;
  FFullScreen.Width := A;
  FMemoryViewer.Width := A;
  FSceneViewer.Height := B;
  FFullScreen.Height := B;
  FMemoryViewer.Height := B;
  if FMode <> 1 then Exit;
  FSceneViewer.Sub_00579EF0;
end;

end.
