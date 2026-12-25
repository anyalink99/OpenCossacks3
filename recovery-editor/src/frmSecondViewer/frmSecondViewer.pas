unit frmSecondViewer;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Menus, OSWWin32Viewer, OSWObjects,
  XCamera, XProject;

type
  TFormSecondViewer = class;

  TXSecondSceneViewer = class(TOSWSceneViewer)
  private
    FFormViewer: TFormSecondViewer;
    procedure WMPaint(var Message: TWMPaint); message WM_PAINT;
  public
    property FormViewer: TFormSecondViewer read FFormViewer write FFormViewer;
  end;

  TFormSecondViewer = class(TForm)
    PopupMenu: TPopupMenu;
    MenuItemCameras: TMenuItem;
    MenuItemCameraMain: TMenuItem;
    MenuItemCameraSecond: TMenuItem;
    N1: TMenuItem;
    SecondCopyfromMain1: TMenuItem;
    procedure FormResize(Sender: TObject);
    procedure MenuItemCameraMainClick(Sender: TObject);
    procedure MenuItemCameraSecondClick(Sender: TObject);
    procedure PopupMenuPopup(Sender: TObject);
    procedure FormMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure FormMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure SecondCopyfromMain1Click(Sender: TObject);
  private
    FViewer: TXSecondSceneViewer;
    FCameraTarget: TOSWDummyCube;
    FSecondCamera: TXCamera;
    FProject: TXProject;
    FCamera: TXCamera;
    FDeltaY: Integer;
    FDeltaX: Integer;
    FMousePos: TPoint;
    FMouseDownPos: TPoint;
    function SetupViewer: Boolean;
    function GetSecondCamera: TXCamera;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property SecondCamera: TXCamera read GetSecondCamera;
  end;

function FormSecondViewer(AProject: TXProject): TFormSecondViewer;
function IsCreatedFormSecondViewer: Boolean;
procedure ReleaseFormSecondViewer;

implementation

uses
  Math, Types, OSWScene, OSWVectorTypes, OSWGeometry, XRenderer, XViewer, XTerrain, XGui;

{$R *.dfm}

var
  vFormSecondViewer: TFormSecondViewer;

function FormSecondViewer(AProject: TXProject): TFormSecondViewer;
begin
  if vFormSecondViewer = nil then
  begin
    Application.CreateForm(TFormSecondViewer, vFormSecondViewer);
    vFormSecondViewer.FProject := AProject;
    vFormSecondViewer.SetupViewer;
  end;
  Result := vFormSecondViewer;
end;

function IsCreatedFormSecondViewer: Boolean;
begin
  Result := vFormSecondViewer <> nil;
end;

procedure ReleaseFormSecondViewer;
begin
  if vFormSecondViewer <> nil then
  begin
    vFormSecondViewer.Free;
    vFormSecondViewer := nil;
  end;
end;

constructor TFormSecondViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TFormSecondViewer.Destroy;
begin
  if Self = vFormSecondViewer then
    vFormSecondViewer := nil;
  FViewer.Free;
  FCameraTarget.Free;
  inherited Destroy;
end;

function TFormSecondViewer.SetupViewer: Boolean;
begin
  if (FViewer = nil) and (FProject <> nil) then
  begin
    FCamera := FProject.Render.RenderTree.CameraList.MainCamera;
    FViewer := TXSecondSceneViewer.Create(Self);
    FViewer.FormViewer := Self;
    FViewer.ParentWindow := Handle;
    FViewer.Camera := FCamera;
    FViewer.Align := alClient;
    FViewer.Visible := True;
    FViewer.RecreateWnd;
    FViewer.OnMouseDown := FormMouseDown;
    FViewer.OnMouseMove := FormMouseMove;
    FViewer.OnMouseUp := FormMouseUp;
    FViewer.Buffer.FogEnvironment.FogStart := FProject.Viewer.Buffer.FogEnvironment.FogStart;
    FViewer.Buffer.FogEnvironment.FogEnd := FProject.Viewer.Buffer.FogEnvironment.FogEnd;
    FViewer.Buffer.FogEnvironment.FogDistance := FProject.Viewer.Buffer.FogEnvironment.FogDistance;
    FViewer.Buffer.BackgroundColor := FProject.Viewer.Buffer.BackgroundColor;
    FViewer.Buffer.AmbientColor.Color := FProject.Viewer.Buffer.AmbientColor.Color;
    FViewer.Buffer.FogEnable := FProject.Viewer.Buffer.FogEnable;
    FViewer.Buffer.ShadeModel := FProject.Viewer.Buffer.ShadeModel;
    FViewer.Buffer.ContextOptions := FProject.Viewer.Buffer.ContextOptions;
  end;
  if FViewer <> nil then
  begin
  end;
  Result := FViewer <> nil;
end;

procedure TFormSecondViewer.FormResize(Sender: TObject);
begin
  if SetupViewer then
  begin
    FViewer.Width := ClientWidth;
    FViewer.Height := ClientHeight;
  end;
end;

procedure TFormSecondViewer.PopupMenuPopup(Sender: TObject);
begin
  if SetupViewer then
    if FProject.Render.RenderTree.CameraList.MainCamera = FCamera then
    begin
      MenuItemCameraMain.Checked := True;
      MenuItemCameraSecond.Checked := False;
    end
    else
    begin
      MenuItemCameraMain.Checked := False;
      MenuItemCameraSecond.Checked := True;
    end;
end;

procedure TFormSecondViewer.MenuItemCameraMainClick(Sender: TObject);
begin
  if SetupViewer and (FProject.Render.RenderTree.CameraList.MainCamera <> FCamera) then
    FCamera := FProject.Render.RenderTree.CameraList.MainCamera;
end;

procedure TFormSecondViewer.MenuItemCameraSecondClick(Sender: TObject);
begin
  if SetupViewer and (SecondCamera <> FCamera) then
    FCamera := SecondCamera;
end;

procedure TFormSecondViewer.SecondCopyfromMain1Click(Sender: TObject);
var
  Info: TXCameraInfo;
begin
  if SetupViewer then
  begin
    FProject.Camera.SetPropertiesToInfo(@Info);
    SecondCamera.SetPropertiesFromInfo(@Info);
    if SecondCamera <> FCamera then
      FCamera := SecondCamera;
  end;
end;

function TFormSecondViewer.GetSecondCamera: TXCamera;
begin
  if FSecondCamera = nil then
  begin
    FCameraTarget := TOSWDummyCube(FProject.Render.RenderTree.AddNewChild(TOSWDummyCube));
    FSecondCamera := TXCamera(FCameraTarget.AddNewChild(TXCamera));
    FSecondCamera.TargetObject := FCameraTarget;
    FSecondCamera.FOwner := FProject.Render.RenderTree.CameraList;
  end;
  Result := FSecondCamera;
end;

procedure TFormSecondViewer.FormMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  FMouseDownPos := Point(X, Y);
end;

procedure TFormSecondViewer.FormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  HalfWidth, HalfHeight: Integer;
  OldPoint, NewPoint: TVector;
begin
  FDeltaX := FMousePos.X - X;
  FDeltaY := FMousePos.Y - Y;
  if SetupViewer and (SecondCamera = FCamera) then
  begin
    if ssMiddle in Shift then
      SecondCamera.MoveAroundParentTarget(FDeltaY * 0.5 * 0.5, FDeltaX * 0.5 * 0.5);
    if ssRight in Shift then
    begin
      HalfWidth := FProject.Terrain.FWidth div 2;
      HalfHeight := FProject.Terrain.FHeight div 2;
      FViewer.Buffer.ScreenVectorIntersectWithPlaneXZ(VectorMake(X, FViewer.Height - Y, 0, 0), 0, NewPoint);
      NewPoint[0] := Max(Min(NewPoint[0], HalfWidth), -HalfWidth);
      NewPoint[2] := Max(Min(NewPoint[2], HalfHeight), -HalfHeight);
      FViewer.Buffer.ScreenVectorIntersectWithPlaneXZ(VectorMake(FMousePos.X, FViewer.Height - FMousePos.Y, 0, 0), 0,
        OldPoint);
      OldPoint[0] := Max(Min(OldPoint[0], HalfWidth), -HalfWidth);
      OldPoint[2] := Max(Min(OldPoint[2], HalfHeight), -HalfHeight);
      SecondCamera.TargetX := SecondCamera.TargetX + (NewPoint[0] - OldPoint[0]);
      SecondCamera.TargetY := SecondCamera.TargetY + (NewPoint[2] - OldPoint[2]);
    end;
  end;
  FMousePos := Point(X, Y);
end;

procedure TFormSecondViewer.FormMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if (FMouseDownPos.X = X) and (FMouseDownPos.Y = Y) and (Button = mbRight) then
    PopupMenu.Popup(Mouse.CursorPos.X, Mouse.CursorPos.Y);
end;

procedure TFormSecondViewer.FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
begin
  if SetupViewer and (SecondCamera = FCamera) then
    if ssCtrl in Shift then
      FCameraTarget.Position.Y := FCameraTarget.Position.Y + Power(1.1, -WheelDelta / 120) * 0.01
    else
      SecondCamera.AdjustDistanceToTarget(Power(1.1, -WheelDelta / 120));
end;

procedure TFormSecondViewer.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TXSecondSceneViewer.WMPaint(var Message: TWMPaint);
var
  GuiVisible: Boolean;
begin
  if (FormViewer <> nil) and (FormViewer.FProject <> nil) then
  try
    FormViewer.FProject.Scene.BeginLock;
    GuiVisible := FormViewer.FProject.GuiBaseControl.Visible;
    FormViewer.FProject.GuiBaseControl.Visible := False;
    Buffer.Rendering := True;
    Buffer.SetCamera(FormViewer.FCamera);
    Buffer.Rendering := False;
    inherited;
  finally
    FormViewer.FProject.GuiBaseControl.Visible := GuiVisible;
    Buffer.Rendering := True;
    FormViewer.FProject.Viewer.Buffer.SetCamera(FormViewer.FProject.Camera);
    Buffer.Rendering := False;
    FormViewer.FProject.Scene.EndLock;
  end
  else
    inherited;
end;

end.
