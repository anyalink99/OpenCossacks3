unit OSWFullScreenViewer;
{$I oc3.inc}

{ The native unit OSWFullScreenViewer (0x57AF04..0x57BC38): TOSWFullScreenViewer (VMT 0x57AAD0, InstanceSize
  $100, parent TOSWNonVisualViewer), the viewer that renders into a borderless form and switches the display
  mode. Written from the disassembly of the game binary (field offsets and the published properties from its
  RTTI 0x57AB30) and this repository's decomp/ recovery. The form is an LCL TForm: its native event fields are
  set through the LCL properties of the same names. }

interface

uses
  Windows, Classes, Controls, Forms, Menus, LCLType, LMessages, OSWScene, OSWWin32Viewer;

type
  { native TOSWScreenDepth }
  TScreenDepth = (sd8bits, sd16bits, sd24bits, sd32bits);
  TOSWScreenDepth = TScreenDepth;

  TOSWFullScreenViewer = class(TOSWNonVisualViewer)
  public   { fields read by other units }
    FOwnsForm: Boolean;                          { 58 }
    FForm: TForm;                                { 5C }
    FOwnDC: HDC;                                 { 60 }
    FScreenDepth: TScreenDepth;                  { 64 }
    FActive: Boolean;                            { 65 }
    FField66: Boolean;                           { 66 switched resolution }
    FManualRendering: Boolean;                   { 67 }
    FUpdateCount: Integer;                       { 68 }
    FOnMouseDown: TMouseEvent;                   { 70 }
    FOnMouseUp: TMouseEvent;                     { 78 }
    FOnMouseMove: TMouseMoveEvent;               { 80 }
    FOnMouseWheel: TMouseWheelEvent;             { 88 }
    FOnMouseWheelDown: TMouseWheelUpDownEvent;   { 90 }
    FOnMouseWheelUp: TMouseWheelUpDownEvent;     { 98 }
    FOnClick: TNotifyEvent;                      { A0 }
    FOnDblClick: TNotifyEvent;                   { A8 }
    FOnKeyDown: TKeyEvent;                       { B0 }
    FOnKeyUp: TKeyEvent;                         { B8 }
    FOnKeyPress: TKeyPressEvent;                 { C0 }
    FOnClose: TCloseEvent;                       { C8 }
    FOnCloseQuery: TCloseQueryEvent;             { D0 }
    FOldWndProc: TWndMethod;                     { D8 }
    FStayOnTop: Boolean;                         { E0 }
    FVSync: TVSyncMode;                          { E1 }
    FRefreshRate: Integer;                       { E4 }
    FCursor: TCursor;                            { E8 }
    FPopupMenu: TPopupMenu;                      { EC }
    FOnPaint: TNotifyEvent;                      { F0 }
    FScreenMode: Integer;                        { F8 }
    FNoRender: Boolean;                          { FC }
    function GetFField34: Integer;
    function GetFField38: Integer;
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; { 0x57B178 }
  public
    constructor Create(AOwner: TComponent); override;                         { 0x57AF04 }
    destructor Destroy; override;                                             { 0x57AFA8 }
    procedure Sub_004D2BB0; override;                                         { slot 12 PrepareGLContext 0x57B0F4 }
    procedure Sub_004D2BB4(Sender: TObject); override;                        { slot 13 DoBufferChange 0x57AFF4 }
    procedure Sub_004D2BB8(Sender: TObject); override;                        { slot 14 DoBufferStructuralChange 0x57B014 }
    procedure Sub_00403490(BaseObject: TOSWBaseSceneObject = nil); override;  { slot 15 Render 0x57B0F8 }
    procedure Sub_0057AFE8(Sender: TObject);                                  { DoBeforeRender }
    procedure Sub_0057AFFC;                                                   { invalidate the form }
    procedure Sub_0057B150;                                                   { BeginUpdate }
    procedure Sub_0057B154;                                                   { EndUpdate }
    procedure Sub_0057B1C4(AMode: Integer);                                   { UseVideoMode }
    procedure Sub_0057B2CC;                                                   { restore the default mode }
    procedure Sub_0057B2DC;                                                   { UseCurrentResolution }
    procedure Sub_0057B3A4(AActive: Boolean);                                 { SetActive }
    procedure Sub_0057B3BC;                                                   { Startup }
    procedure Sub_0057B550;                                                   { Shutdown }
    procedure Sub_0057B5EC;                                                   { BindFormEvents }
    procedure Sub_0057B72C(Sender: TObject; var CanClose: Boolean);           { DoCloseQuery }
    procedure Sub_0057B75C(Sender: TObject);                                  { DoPaint }
    procedure Sub_0057B790(var Message: TLMessage);                           { WndProc of the form }
    procedure Sub_0057B7BC(Sender: TObject);                                  { DoActivate }
    procedure Sub_0057B7D8(Sender: TObject);                                  { DoDeactivate }
    procedure Sub_0057B7F4(Sender: TObject);                                  { DoFormDestroy }
    procedure SetScreenDepth(Value: TScreenDepth);                            { 0x57B7FC }
    procedure SetForm(AForm: TForm);                                          { 0x57B814 }
    procedure SetStayOnTop(Value: Boolean);                                   { 0x57B8D8 }
    procedure SetOnCloseQuery(const Value: TCloseQueryEvent);                 { 0x57B8F4 }
    procedure SetOnClose(const Value: TCloseEvent);                           { 0x57B928 }
    procedure SetOnKeyPress(const Value: TKeyPressEvent);                     { 0x57B95C }
    procedure SetOnKeyUp(const Value: TKeyEvent);                             { 0x57B990 }
    procedure SetOnKeyDown(const Value: TKeyEvent);                           { 0x57B9C4 }
    procedure SetOnMouseWheel(const Value: TMouseWheelEvent);                 { 0x57B9F8 }
    procedure SetOnMouseWheelDown(const Value: TMouseWheelUpDownEvent);       { 0x57BA2C }
    procedure SetOnMouseWheelUp(const Value: TMouseWheelUpDownEvent);         { 0x57BA60 }
    procedure SetOnClick(const Value: TNotifyEvent);                          { 0x57BA94 }
    procedure SetOnDblClick(const Value: TNotifyEvent);                       { 0x57BAC8 }
    procedure SetOnMouseMove(const Value: TMouseMoveEvent);                   { 0x57BAFC }
    procedure SetOnMouseDown(const Value: TMouseEvent);                       { 0x57BB30 }
    procedure SetOnMouseUp(const Value: TMouseEvent);                         { 0x57BB5C }
    procedure SetCursor(Value: TCursor);                                      { 0x57BB88 }
    procedure SetPopupMenu(Value: TPopupMenu);                                { 0x57BBA8 }
    procedure SetManualRendering(Value: Boolean);                             { 0x57BBC8 }
    function Sub_0057BBD4: HWND;                                              { the form handle }
    procedure Sub_0057BBE8;                                                   { free the owned form }
    property FField34: Integer read GetFField34;
    property FField38: Integer read GetFField38;
    property FField0E4: Integer read FRefreshRate;
  published
    property ManualRendering: Boolean read FManualRendering write SetManualRendering;
    property ScreenDepth: TScreenDepth read FScreenDepth write SetScreenDepth default sd32bits;
    property StayOnTop: Boolean read FStayOnTop write SetStayOnTop default False;
    property VSync: TVSyncMode read FVSync write FVSync default vsmSync;
    property RefreshRate: Integer read FRefreshRate write FRefreshRate;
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
    property Form: TForm read FForm write SetForm;
    property ScreenMode: Integer read FScreenMode;
    property NoRender: Boolean read FNoRender write FNoRender;
  published
    property SwitchedResolution: Boolean read FField66;
  end;

procedure Sub_0057B1C4(V: TOSWFullScreenViewer; AMode: Integer);

implementation

uses
  SysUtils, OSWOpenGL, OSWCrossPlatform, OSWScreen, GameUnit229;

resourcestring
  { 0x57B0DC / 0x57B538 }
  cUnsupportedVideoMode = 'Unsupported video mode';

const
  { 0x8F7070 }
  cScreenDepthToBPP: array[TScreenDepth] of Integer = (8, 16, 24, 32);

{ 0x57AF04 }
constructor TOSWFullScreenViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FRefreshRate := 0;
  FOwnsForm := False;
  FManualRendering := False;
  FNoRender := True;
  FActive := False;
  FForm := nil;
  FOldWndProc := nil;
  Width := 800;
  Height := 600;
  FScreenDepth := sd32bits;
  FVSync := vsmSync;
  FCursor := crDefault;
  Buffer.FViewerBeforeRender := Sub_0057AFE8;
end;

{ 0x57AFA8 }
destructor TOSWFullScreenViewer.Destroy;
begin
  FNoRender := True;
  Sub_0057B3A4(False);
  SetForm(nil);
  inherited Destroy;
end;

function TOSWFullScreenViewer.GetFField34: Integer;
begin
  Result := Width;
end;

function TOSWFullScreenViewer.GetFField38: Integer;
begin
  Result := Height;
end;

{ 0x57AFE8 }
procedure TOSWFullScreenViewer.Sub_0057AFE8(Sender: TObject);
begin
  Sub_00579554(Ord(FVSync));
end;

{ 0x57AFF4 }
procedure TOSWFullScreenViewer.Sub_004D2BB4(Sender: TObject);
begin
  Sub_0057AFFC;
end;

{ 0x57AFFC }
procedure TOSWFullScreenViewer.Sub_0057AFFC;
begin
  if (FForm <> nil) and not Buffer.FRendering then
    FForm.Invalidate;
end;

{ 0x57B014 }
procedure TOSWFullScreenViewer.Sub_004D2BB8(Sender: TObject);
var
  Res: Word;
begin
  if FActive and (FUpdateCount = 0) then
  begin
    Res := Sub_0057A4BC(Width, Height, cScreenDepthToBPP[FScreenDepth], 0);
    if Res = 0 then
      raise Exception.Create(cUnsupportedVideoMode);
    if (Screen.Width <> Width) or (Screen.Height <> Height) or
      (Sub_008915A8 <> cScreenDepthToBPP[FScreenDepth]) then
    begin
      Sub_0057A890(Res, FRefreshRate);
      FField66 := True;
      if FForm <> nil then
        FForm.SetBounds(0, 0, Width, Height);
      Buffer.Sub_004D1310(Width, Height);
    end;
  end;
end;

{ 0x57B0F4 }
procedure TOSWFullScreenViewer.Sub_004D2BB0;
begin
end;

{ 0x57B0F8 }
procedure TOSWFullScreenViewer.Sub_00403490(BaseObject: TOSWBaseSceneObject);
begin
  if Sub_004BDC7C and not FNoRender and (FForm <> nil) then
  begin
    if Buffer.FRenderingContext = nil then
      Buffer.Sub_004D10C8(0, False, 1);
    if Buffer.Sub_004D1308 and (Width > 0) and (Height > 0) then
      Buffer.Sub_004D24D8(BaseObject);
  end;
end;

{ 0x57B150 }
procedure TOSWFullScreenViewer.Sub_0057B150;
begin
  Inc(FUpdateCount);
end;

{ 0x57B154 }
procedure TOSWFullScreenViewer.Sub_0057B154;
begin
  Dec(FUpdateCount);
  if FUpdateCount = 0 then
  begin
    if FActive then
      Sub_004D2BB8(Self);
  end
  else if FUpdateCount < 0 then
    FUpdateCount := 0;
end;

{ 0x57B178 }
procedure TOSWFullScreenViewer.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (Buffer <> nil) then
  begin
    if AComponent = Buffer.FCamera then
    begin
      Buffer.Sub_004D2768(nil);
      FNoRender := True;
    end
    else if AComponent = FForm then
    begin
      FForm := nil;
      FOwnsForm := False;
    end;
  end;
  inherited Notification(AComponent, Operation);
end;

{ 0x57B1C4 }
procedure TOSWFullScreenViewer.Sub_0057B1C4(AMode: Integer);
begin
  FScreenMode := AMode;
  if FActive and (FForm <> nil) then
  begin
    Sub_0057B150;
    if (Screen.Width <> vVideoModes[AMode].Width) or (Screen.Height <> vVideoModes[AMode].Height) or
      (Sub_008915A8 <> cScreenDepthToBPP[FScreenDepth]) then
    begin
      Sub_0057A890(AMode, FRefreshRate);
      FField66 := True;
    end;
    Width := vVideoModes[AMode].Width;
    Height := vVideoModes[AMode].Height;
    FRefreshRate := vVideoModes[AMode].MaxFrequency;
    FForm.SetBounds(0, 0, Width, Height);
    FForm.Show;
    ShowWindow(FForm.Handle, SW_MAXIMIZE);
    Buffer.Sub_004D1310(Width, Height);
    Sub_0057B154;
  end;
end;

procedure Sub_0057B1C4(V: TOSWFullScreenViewer; AMode: Integer);
begin
  V.Sub_0057B1C4(AMode);
end;

{ 0x57B2CC }
procedure TOSWFullScreenViewer.Sub_0057B2CC;
begin
  Sub_0057A958;
  FField66 := False;
end;

{ 0x57B2DC }
procedure TOSWFullScreenViewer.Sub_0057B2DC;
begin
  Sub_0057B150;
  try
    Width := Screen.Width;
    Height := Screen.Height;
    case Sub_008915A8 of
      24: SetScreenDepth(sd24bits);
      16: SetScreenDepth(sd16bits);
      8: SetScreenDepth(sd8bits);
    else
      SetScreenDepth(sd32bits);
    end;
    if FActive and (FForm <> nil) then
      FForm.Show;
  finally
    Sub_0057B154;
  end;
end;

{ 0x57B3A4 }
procedure TOSWFullScreenViewer.Sub_0057B3A4(AActive: Boolean);
begin
  if AActive = FActive then
    Exit;
  if AActive then
    Sub_0057B3BC
  else
    Sub_0057B550;
end;

{ 0x57B3BC }
procedure TOSWFullScreenViewer.Sub_0057B3BC;
var
  F: TForm;
  Res: Word;
begin
  if (FForm = nil) or FActive then
    Exit;
  F := FForm;
  if F.BorderStyle <> bsNone then
    F.BorderStyle := bsNone;
  F.Cursor := FCursor;
  F.PopupMenu := FPopupMenu;
  F.Top := 0;
  F.Left := 0;
  F.Width := Width;
  F.Height := Height;
  Sub_0057B5EC;
  Res := Sub_0057A4BC(F.Width, F.Height, cScreenDepthToBPP[FScreenDepth], 0);
  if Res = 0 then
    raise Exception.Create(cUnsupportedVideoMode);
  if FStayOnTop then
    F.FormStyle := fsStayOnTop
  else
    F.FormStyle := fsNormal;
  SetWindowLong(F.Handle, GWL_STYLE, GetWindowLong(F.Handle, GWL_STYLE) and LongInt($FF3FFFFF));
  if (Screen.Width <> F.Width) or (Screen.Height <> F.Height) or
    (Sub_008915A8 <> cScreenDepthToBPP[FScreenDepth]) then
  begin
    Sub_0057A890(Res, FRefreshRate);
    FField66 := True;
  end;
  F.Show;
  Buffer.Sub_004D1310(Width, Height);
  FOwnDC := GetDC(FForm.Handle);
  Buffer.Sub_004D10C8(FOwnDC, False, 1);
  FActive := True;
end;

{ 0x57B550 }
procedure TOSWFullScreenViewer.Sub_0057B550;
begin
  if not FActive then
    Exit;
  try
    Buffer.Sub_004D12D8;
    if FForm <> nil then
    begin
      FForm.Cursor := crDefault;
      FForm.PopupMenu := nil;
    end;
  finally
    if FField66 then
      Sub_0057B2CC;
    ShowWindow(FindWindow('Shell_TrayWnd', nil), SW_RESTORE);
    FActive := False;
  end;
end;

{ 0x57B5EC }
procedure TOSWFullScreenViewer.Sub_0057B5EC;
begin
  if FForm = nil then
    Exit;
  FForm.OnMouseDown := FOnMouseDown;
  FForm.OnMouseUp := FOnMouseUp;
  FForm.OnMouseMove := FOnMouseMove;
  FForm.OnMouseWheel := FOnMouseWheel;
  FForm.OnClick := FOnClick;
  FForm.OnDblClick := FOnDblClick;
  FForm.OnCloseQuery := Sub_0057B72C;
  FForm.OnClose := FOnClose;
  FForm.OnKeyUp := FOnKeyUp;
  FForm.OnKeyDown := FOnKeyDown;
  FForm.OnKeyPress := FOnKeyPress;
  FForm.OnPaint := Sub_0057B75C;
  FForm.OnActivate := Sub_0057B7BC;
  FForm.OnDeactivate := Sub_0057B7D8;
  FForm.OnDestroy := Sub_0057B7F4;
end;

{ 0x57B72C }
procedure TOSWFullScreenViewer.Sub_0057B72C(Sender: TObject; var CanClose: Boolean);
begin
  if Assigned(FOnCloseQuery) then
    FOnCloseQuery(Sender, CanClose);
  if CanClose then
    Sub_0057B550;
end;

{ 0x57B75C }
procedure TOSWFullScreenViewer.Sub_0057B75C(Sender: TObject);
begin
  if Assigned(FOnPaint) then
    FOnPaint(Self);
  if FActive and not FManualRendering then
    Sub_00403490(nil);
end;

{ 0x57B790 }
procedure TOSWFullScreenViewer.Sub_0057B790(var Message: TLMessage);
begin
  if Message.Msg = WM_ERASEBKGND then
    Message.Result := 1
  else if Assigned(FOldWndProc) then
    FOldWndProc(Message);
end;

{ 0x57B7BC }
procedure TOSWFullScreenViewer.Sub_0057B7BC(Sender: TObject);
begin
  if (FForm <> nil) and FStayOnTop then
    FForm.FormStyle := fsStayOnTop;
end;

{ 0x57B7D8 }
procedure TOSWFullScreenViewer.Sub_0057B7D8(Sender: TObject);
begin
  if (FForm <> nil) and FStayOnTop then
    FForm.FormStyle := fsNormal;
end;

{ 0x57B7F4 }
procedure TOSWFullScreenViewer.Sub_0057B7F4(Sender: TObject);
begin
  Sub_0057B3A4(False);
end;

{ 0x57B7FC }
procedure TOSWFullScreenViewer.SetScreenDepth(Value: TScreenDepth);
begin
  if Value <> FScreenDepth then
  begin
    FScreenDepth := Value;
    Sub_004D2BB8(Self);
  end;
end;

{ 0x57B814 }
procedure TOSWFullScreenViewer.SetForm(AForm: TForm);
begin
  if FForm <> nil then
  begin
    FForm.WindowProc := FOldWndProc;
    FOldWndProc := nil;
    if FOwnsForm and (AForm <> FForm) then
      Sub_0057BBE8;
  end;
  FForm := AForm;
  if FForm <> nil then
  begin
    FOldWndProc := FForm.WindowProc;
    FForm.WindowProc := Sub_0057B790;
    if FStayOnTop then
      FForm.FormStyle := fsStayOnTop
    else
      FForm.FormStyle := fsNormal;
    FForm.BorderStyle := bsNone;
    FForm.Cursor := FCursor;
    FForm.WindowState := wsMaximized;
    FForm.ControlStyle := FForm.ControlStyle - [csFramed, csSetCaption, csNeedsBorderPaint, csParentBackground] +
      [csOpaque];
  end;
end;

{ 0x57B8D8 }
procedure TOSWFullScreenViewer.SetStayOnTop(Value: Boolean);
begin
  if Value <> FStayOnTop then
  begin
    FStayOnTop := Value;
    Sub_004D2BB8(Self);
  end;
end;

{ 0x57B8F4 }
procedure TOSWFullScreenViewer.SetOnCloseQuery(const Value: TCloseQueryEvent);
begin
  if FForm <> nil then
    FForm.OnCloseQuery := Value;
  FOnCloseQuery := Value;
end;

{ 0x57B928 }
procedure TOSWFullScreenViewer.SetOnClose(const Value: TCloseEvent);
begin
  if FForm <> nil then
    FForm.OnClose := Value;
  FOnClose := Value;
end;

{ 0x57B95C }
procedure TOSWFullScreenViewer.SetOnKeyPress(const Value: TKeyPressEvent);
begin
  if FForm <> nil then
    FForm.OnKeyPress := Value;
  FOnKeyPress := Value;
end;

{ 0x57B990 }
procedure TOSWFullScreenViewer.SetOnKeyUp(const Value: TKeyEvent);
begin
  if FForm <> nil then
    FForm.OnKeyUp := Value;
  FOnKeyUp := Value;
end;

{ 0x57B9C4 }
procedure TOSWFullScreenViewer.SetOnKeyDown(const Value: TKeyEvent);
begin
  if FForm <> nil then
    FForm.OnKeyDown := Value;
  FOnKeyDown := Value;
end;

{ 0x57B9F8 }
procedure TOSWFullScreenViewer.SetOnMouseWheel(const Value: TMouseWheelEvent);
begin
  if FForm <> nil then
    FForm.OnMouseWheel := Value;
  FOnMouseWheel := Value;
end;

{ 0x57BA2C }
procedure TOSWFullScreenViewer.SetOnMouseWheelDown(const Value: TMouseWheelUpDownEvent);
begin
  if FForm <> nil then
    FForm.OnMouseWheelDown := Value;
  FOnMouseWheelDown := Value;
end;

{ 0x57BA60 }
procedure TOSWFullScreenViewer.SetOnMouseWheelUp(const Value: TMouseWheelUpDownEvent);
begin
  if FForm <> nil then
    FForm.OnMouseWheelUp := Value;
  FOnMouseWheelUp := Value;
end;

{ 0x57BA94 }
procedure TOSWFullScreenViewer.SetOnClick(const Value: TNotifyEvent);
begin
  if FForm <> nil then
    FForm.OnClick := Value;
  FOnClick := Value;
end;

{ 0x57BAC8 }
procedure TOSWFullScreenViewer.SetOnDblClick(const Value: TNotifyEvent);
begin
  if FForm <> nil then
    FForm.OnDblClick := Value;
  FOnDblClick := Value;
end;

{ 0x57BAFC }
procedure TOSWFullScreenViewer.SetOnMouseMove(const Value: TMouseMoveEvent);
begin
  if FForm <> nil then
    FForm.OnMouseMove := Value;
  FOnMouseMove := Value;
end;

{ 0x57BB30 }
procedure TOSWFullScreenViewer.SetOnMouseDown(const Value: TMouseEvent);
begin
  if FForm <> nil then
    FForm.OnMouseDown := Value;
  FOnMouseDown := Value;
end;

{ 0x57BB5C }
procedure TOSWFullScreenViewer.SetOnMouseUp(const Value: TMouseEvent);
begin
  if FForm <> nil then
    FForm.OnMouseUp := Value;
  FOnMouseUp := Value;
end;

{ 0x57BB88 }
procedure TOSWFullScreenViewer.SetCursor(Value: TCursor);
begin
  if Value <> FCursor then
  begin
    FCursor := Value;
    if FForm <> nil then
      FForm.Cursor := Value;
  end;
end;

{ 0x57BBA8 }
procedure TOSWFullScreenViewer.SetPopupMenu(Value: TPopupMenu);
begin
  if Value <> FPopupMenu then
  begin
    FPopupMenu := Value;
    if FForm <> nil then
      FForm.PopupMenu := Value;
  end;
end;

{ 0x57BBC8 }
procedure TOSWFullScreenViewer.SetManualRendering(Value: Boolean);
begin
  if Value <> FManualRendering then
    FManualRendering := Value;
end;

{ 0x57BBD4 }
function TOSWFullScreenViewer.Sub_0057BBD4: HWND;
begin
  if FForm <> nil then
    Result := FForm.Handle
  else
    Result := 0;
end;

{ 0x57BBE8 }
procedure TOSWFullScreenViewer.Sub_0057BBE8;
begin
  if FOwnsForm and (FForm <> nil) then
  begin
    Sub_0089151C(FForm);
    FOwnsForm := False;
  end;
end;

end.
