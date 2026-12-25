unit FRMaterialPreview;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls,
  OSWScene, OSWObjects, OSWTexture, OSWMisc, OSWWin32Viewer;

type
  // Shows a material on a cube or on a sphere
  TRMaterialPreview = class(TFrame)
    CBObject: TComboBox;
    CBBackground: TComboBox;
    procedure CBObjectChange(Sender: TObject);
    procedure CBBackgroundChange(Sender: TObject);
  private
    FScene: TOSWScene;
    FSceneViewer: TOSWSceneViewer;
    FCamera: TOSWCamera;
    FCube: TOSWCube;
    FSphere: TOSWSphere;
    FLightSource: TOSWLightSource;
    FBackground: TOSWPlane;
    function GetOSWMaterial: TOSWMaterial;
    procedure SetOSWMaterial(const Value: TOSWMaterial);
  public
    constructor Create(AOwner: TComponent); override;
    procedure SetHandle(AOwner: TComponent; Handle: HWND);
    property SceneViewer: TOSWSceneViewer read FSceneViewer;
    property OSWMaterial: TOSWMaterial read GetOSWMaterial write SetOSWMaterial;
  end;

implementation

{$R *.dfm}

constructor TRMaterialPreview.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FScene := TOSWScene.Create(Self);
  FScene.ObjectsSorting := osNone;

  FLightSource := TOSWLightSource(FScene.Objects.AddNewChild(TOSWLightSource));
  FLightSource.ConstAttenuation := 1;
  FLightSource.Position.X := 10;
  FLightSource.Position.Y := 10;
  FLightSource.Position.Z := -10;
  FLightSource.Specular.Red := 1;
  FLightSource.Specular.Green := 1;
  FLightSource.Specular.Blue := 1;
  FLightSource.Specular.Alpha := 1;
  FLightSource.SpotCutOff := 180;

  FCube := TOSWCube(FScene.Objects.AddNewChild(TOSWCube));
  FCube.TurnAngle := 45;
  FCube.PitchAngle := 45;
  FCube.Material.Texture.MappingTCoordinates.X := 0;
  FCube.Material.Texture.MappingTCoordinates.Y := 1;
  FCube.Material.Texture.MappingTCoordinates.Z := 0;
  FCube.Material.Texture.MappingTCoordinates.W := 0;

  FSphere := TOSWSphere(FScene.Objects.AddNewChild(TOSWSphere));
  FSphere.Radius := 0.8;
  FSphere.Material.Texture.MappingTCoordinates.X := 0;
  FSphere.Material.Texture.MappingTCoordinates.Y := 1;
  FSphere.Material.Texture.MappingTCoordinates.Z := 0;
  FSphere.Material.Texture.MappingTCoordinates.W := 0;

  FBackground := TOSWPlane(FScene.Objects.AddNewChild(TOSWPlane));
  FBackground.Position.X := 0;
  FBackground.Position.Y := 0;
  FBackground.Position.Z := 0;
  FBackground.Material.Texture.Disabled := False;
  FBackground.Material.Texture.MappingTCoordinates.X := 0;
  FBackground.Material.Texture.MappingTCoordinates.Y := 1;
  FBackground.Material.Texture.MappingTCoordinates.Z := 0;
  FBackground.Material.Texture.MappingTCoordinates.W := 0;
  FBackground.Height := 3;
  FBackground.Width := 3;

  FCamera := TOSWCamera(FScene.Objects.AddNewChild(TOSWCamera));
  FCamera.DepthOfView := 100;
  FCamera.FocalLength := 140;
  FCamera.Position.X := 0;
  FCamera.Position.Y := 0;
  FCamera.Position.Z := -10;
  FCamera.TargetObject := FSphere;

  CBObject.ItemIndex := 0;
  CBObjectChange(Self);
  CBBackground.ItemIndex := 0;
  CBBackgroundChange(Self);
end;

procedure TRMaterialPreview.SetHandle(AOwner: TComponent; Handle: HWND);
begin
  if not Assigned(FSceneViewer) then
    FSceneViewer := TOSWSceneViewer.Create(AOwner);
  FSceneViewer.Left := 2;
  FSceneViewer.Top := 45;
  FSceneViewer.Width := 228;
  FSceneViewer.Height := 193;
  FSceneViewer.ParentWindow := Handle;
  FSceneViewer.RecreateWnd;
  FSceneViewer.Camera := FCamera;
end;

function TRMaterialPreview.GetOSWMaterial: TOSWMaterial;
begin
  if CBObject.ItemIndex = 1 then
    Result := FSphere.Material
  else
    Result := FCube.Material;
end;

procedure TRMaterialPreview.SetOSWMaterial(const Value: TOSWMaterial);
begin
  FCube.Material.Assign(Value);
  FSphere.Material.Assign(Value);
end;

procedure TRMaterialPreview.CBObjectChange(Sender: TObject);
var
  Index: Integer;
begin
  Index := CBObject.ItemIndex;
  FSphere.Visible := (Index and 1) = 1;
  FCube.Visible := (Index and 1) <> 1;
  if FSphere.Visible then
    OSWMaterial := FCube.Material
  else
    OSWMaterial := FSphere.Material;
end;

procedure TRMaterialPreview.CBBackgroundChange(Sender: TObject);
var
  BackgroundColor: TColor;
begin
  case CBBackground.ItemIndex of
    1: BackgroundColor := clWhite;
    2: BackgroundColor := clBlack;
    3: BackgroundColor := clBlue;
    4: BackgroundColor := clRed;
    5: BackgroundColor := clGreen;
  else
    BackgroundColor := clNone;
  end;
  with FBackground.Material do
  begin
    Texture.Disabled := BackgroundColor <> clNone;
    FrontProperties.Diffuse.Color := ConvertWinColor(BackgroundColor);
  end;
  if Assigned(FSceneViewer) then
    FSceneViewer.Buffer.BackgroundColor := BackgroundColor;
end;

end.
