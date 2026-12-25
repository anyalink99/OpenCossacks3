unit frmCloudsCollection;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls,
  OSWWin32Viewer, OSWScene, OSWObjects, XClouds, XMaterialLibraryInterface;

type
  TCloudsCollectionForm = class(TForm)
    PanelCloudView: TPanel;
    ComboBoxMaterials: TComboBox;
    LabelMaterials: TLabel;
    ListBoxClouds: TListBox;
    ButtonAddCloud: TButton;
    ButtonRemoveCloud: TButton;
    EditName: TEdit;
    LabelName: TLabel;
    LabelAlphaDistance: TLabel;
    EditAlphaDistance: TEdit;
    UpDownAlphaDistance: TUpDown;
    UpDownPriority: TUpDown;
    EditPriority: TEdit;
    LabelPriority: TLabel;
    LabelBillBoardFactor: TLabel;
    EditBillBoardFactor: TEdit;
    UpDownBillBoardFactor: TUpDown;
    LabelMaxWeather: TLabel;
    LabelMinWeather: TLabel;
    LabelMaxUpHeight: TLabel;
    LabelMinUpHeight: TLabel;
    EditMaxWeather: TEdit;
    EditMinWeather: TEdit;
    EditMaxUpHeight: TEdit;
    EditMinUpHeight: TEdit;
    UpDownMaxWeather: TUpDown;
    UpDownMinWeather: TUpDown;
    UpDownMaxUpHeight: TUpDown;
    UpDownMinUpHeight: TUpDown;
    GroupBox3: TGroupBox;
    LabelMaxHeight: TLabel;
    LabelMinHeight: TLabel;
    LabelMaxWidth: TLabel;
    LabelMinWidth: TLabel;
    EditMaxHeight: TEdit;
    EditMinHeight: TEdit;
    EditMaxWidth: TEdit;
    EditMinWidth: TEdit;
    UpDownMaxHeight: TUpDown;
    UpDownMinHeight: TUpDown;
    UpDownMaxWidth: TUpDown;
    UpDownMinWidth: TUpDown;
    ComboBoxSeason: TComboBox;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    ButtonSaveAs: TButton;
    SaveDialog1: TSaveDialog;
    OpenDialog1: TOpenDialog;
    procedure ListBoxCloudsClick(Sender: TObject);
    procedure ButtonAddCloudClick(Sender: TObject);
    procedure ButtonRemoveCloudClick(Sender: TObject);
    procedure EditNameChange(Sender: TObject);
    procedure ComboBoxMaterialsChange(Sender: TObject);
    procedure ComboBoxSeasonChange(Sender: TObject);
    procedure EditAlphaDistanceChange(Sender: TObject);
    procedure EditPriorityChange(Sender: TObject);
    procedure EditBillBoardFactorChange(Sender: TObject);
    procedure EditMaxWeatherChange(Sender: TObject);
    procedure EditMinWeatherChange(Sender: TObject);
    procedure EditMaxUpHeightChange(Sender: TObject);
    procedure EditMinUpHeightChange(Sender: TObject);
    procedure EditMaxHeightChange(Sender: TObject);
    procedure EditMinHeightChange(Sender: TObject);
    procedure EditMaxWidthChange(Sender: TObject);
    procedure EditMinWidthChange(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure PanelCloudViewResize(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    FSceneViewer: TOSWSceneViewer;
    FScene: TOSWScene;
    FCamera: TOSWCamera;
    FPlane: TOSWPlane;
    FMouseX: Integer;
    FMouseY: Integer;
    FCloudsCollection: TXCloudsCollection;
    FMaterialLibraryInterface: TXMaterialLibraryInterface;
    FCloudsBlock: TXCloudsBlock;
    procedure OSWInitScene(Sender: TObject);
    procedure OSWSceneViewerMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure SetCloudsCollection(Value: TXCloudsCollection);
    procedure SetMaterialLibraryInterface(Value: TXMaterialLibraryInterface);
    procedure SetCloudsBlock(Value: TXCloudsBlock);
    procedure UpdateData;
    procedure UpdateComponents;
  public
    property CloudsCollection: TXCloudsCollection read FCloudsCollection write SetCloudsCollection;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface write SetMaterialLibraryInterface;
    property CloudsBlock: TXCloudsBlock read FCloudsBlock write SetCloudsBlock;
  end;

var
  vCloudsCollectionForm: TCloudsCollectionForm;

function CloudsCollectionForm: TCloudsCollectionForm;
procedure ReleaseCloudsCollectionForm;

implementation

uses
  OSWGeometry, OSWTexture;

{$R *.dfm}

procedure TCloudsCollectionForm.OSWInitScene(Sender: TObject);
begin
  if not Assigned(FScene) then
  begin
    FScene := TOSWScene.Create(Self);
    FCamera := TOSWCamera(FScene.Objects.AddNewChild(TOSWCamera));
    FCamera.DepthOfView := 200;
    FCamera.Position.X := 0;
    FCamera.Position.Y := 4;
    FCamera.Position.Z := 0;
    FSceneViewer := TOSWSceneViewer.Create(PanelCloudView);
    FSceneViewer.ParentWindow := PanelCloudView.Handle;
    FSceneViewer.RecreateWnd;
    FSceneViewer.Camera := FCamera;
    FSceneViewer.Align := alClient;
    FSceneViewer.OnMouseMove := OSWSceneViewerMouseMove;
    FSceneViewer.Buffer.Lighting := False;
    FPlane := TOSWPlane(FScene.Objects.AddNewChild(TOSWPlane));
    FPlane.Direction.SetVector(0, 1, 0);
    FPlane.Position.AsVector := PointMake(0, 0, 0);
    FPlane.Height := 1.6;
    FPlane.Width := 1.6;
    FPlane.Material.FaceCulling := fcNoCull;
    FPlane.Material.BlendingMode := bmOpaque;
    FPlane.Material.Texture.Disabled := False;
    FCamera.TargetObject := FPlane;
    FCamera.MoveAroundTarget(0, 0);
  end;
end;

procedure TCloudsCollectionForm.OSWSceneViewerMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if Shift = [ssLeft] then
    FCamera.MoveAroundTarget(FMouseY - Y, FMouseX - X);
  FMouseX := X;
  FMouseY := Y;
end;

procedure TCloudsCollectionForm.PanelCloudViewResize(Sender: TObject);
begin
  FSceneViewer.Width := PanelCloudView.Width;
  FSceneViewer.Height := PanelCloudView.Height;
end;

function CloudsCollectionForm: TCloudsCollectionForm;
begin
  if not Assigned(vCloudsCollectionForm) then
    vCloudsCollectionForm := TCloudsCollectionForm.Create(nil);
  Result := vCloudsCollectionForm;
end;

procedure ReleaseCloudsCollectionForm;
begin
  if Assigned(vCloudsCollectionForm) then
  begin
    vCloudsCollectionForm.Free;
    vCloudsCollectionForm := nil;
  end;
end;

procedure TCloudsCollectionForm.SetCloudsCollection(Value: TXCloudsCollection);
begin
  FCloudsCollection := Value;
  UpdateData;
end;

procedure TCloudsCollectionForm.SetMaterialLibraryInterface(Value: TXMaterialLibraryInterface);
begin
  FMaterialLibraryInterface := Value;
  FPlane.Material.MaterialLibrary := FMaterialLibraryInterface.MaterialLibrary;
  UpdateData;
end;

procedure TCloudsCollectionForm.SetCloudsBlock(Value: TXCloudsBlock);
begin
  FCloudsBlock := Value;
end;

procedure TCloudsCollectionForm.UpdateData;
var
  I: Integer;
begin
  if Assigned(FCloudsCollection) then
  begin
    ListBoxClouds.Clear;
    for I := 0 to FCloudsCollection.Count - 1 do
    begin
      ListBoxClouds.Items.Add(FCloudsCollection.CloudItem[I].Name);
    end;
  end;
  if Assigned(FMaterialLibraryInterface) then
  begin
    ComboBoxMaterials.Clear;
    for I := 0 to FMaterialLibraryInterface.MaterialLibrary.Materials.Count - 1 do
      ComboBoxMaterials.Items.Add(FMaterialLibraryInterface.MaterialLibrary.Materials[I].Name);
  end;
end;

procedure TCloudsCollectionForm.UpdateComponents;
var
  CloudItem: TXCloudItem;
begin
  CloudItem := nil;
  if Assigned(FCloudsCollection) then
    CloudItem := FCloudsCollection.CloudItem[ListBoxClouds.ItemIndex];
  if Assigned(CloudItem) then
  begin
    EditName.Text := CloudItem.Name;
    ComboBoxMaterials.ItemIndex := ComboBoxMaterials.Items.IndexOf(CloudItem.LibMaterialName);
    if Assigned(FCloudsBlock) then
    begin
      if ComboBoxMaterials.ItemIndex >= 0 then
      begin
        if CloudItem.LibMaterialName <> '' then
          FPlane.Material := FCloudsBlock.MaterialLibraryInterface.MaterialLibrary.Materials[ComboBoxMaterials.ItemIndex].Material
        else
          FPlane.Material.Texture.Disabled := True;
      end
      else
        FPlane.Material.Texture.Disabled := True;
    end
    else
      FPlane.Material.Texture.Disabled := True;
    ComboBoxSeason.ItemIndex := CloudItem.Season;
    UpDownAlphaDistance.Position := Round(CloudItem.AlphaLerpDistance);
    UpDownPriority.Position := Round(CloudItem.Priority);
    UpDownBillBoardFactor.Position := Round(CloudItem.BillboardFactor);
    UpDownMaxWeather.Position := Round(CloudItem.MaxWeather);
    UpDownMinWeather.Position := Round(CloudItem.MinWeather);
    UpDownMaxUpHeight.Position := Round(CloudItem.MaxUpHeight);
    UpDownMinUpHeight.Position := Round(CloudItem.MinUpHeight);
    UpDownMaxHeight.Position := Round(CloudItem.MaxHeight);
    UpDownMinHeight.Position := Round(CloudItem.MinHeight);
    UpDownMaxWidth.Position := Round(CloudItem.MaxWidth);
    UpDownMinWidth.Position := Round(CloudItem.MinWidth);
  end;
end;

procedure TCloudsCollectionForm.ListBoxCloudsClick(Sender: TObject);
begin
  UpdateComponents;
end;

procedure TCloudsCollectionForm.ButtonAddCloudClick(Sender: TObject);
begin
  if Assigned(FCloudsCollection) then
  begin
    FCloudsCollection.AddCloudItem.PrepareData;
    UpdateData;
    UpdateComponents;
  end;
end;

procedure TCloudsCollectionForm.ButtonRemoveCloudClick(Sender: TObject);
begin
  if Assigned(FCloudsCollection) then
  begin
    if ListBoxClouds.ItemIndex >= 0 then
    begin
      FCloudsCollection.Delete(ListBoxClouds.ItemIndex);
      UpdateData;
      UpdateComponents;
    end;
  end;
end;

procedure TCloudsCollectionForm.EditNameChange(Sender: TObject);
begin
  if Assigned(FCloudsCollection) then
  begin
    if ListBoxClouds.ItemIndex >= 0 then
    begin
      FCloudsCollection.CloudItem[ListBoxClouds.ItemIndex].Name := EditName.Text;
      ListBoxClouds.Items[ListBoxClouds.ItemIndex] := EditName.Text;
    end;
  end;
end;

procedure TCloudsCollectionForm.ComboBoxMaterialsChange(Sender: TObject);
begin
  if Assigned(FCloudsCollection) then
  begin
    if ListBoxClouds.ItemIndex >= 0 then
    begin
      FCloudsCollection.CloudItem[ListBoxClouds.ItemIndex].LibMaterialName := ComboBoxMaterials.Items[ComboBoxMaterials.ItemIndex];
      if Assigned(FCloudsBlock) then
      begin
        if ComboBoxMaterials.ItemIndex >= 0 then
        begin
          if FCloudsCollection.CloudItem[ListBoxClouds.ItemIndex].LibMaterialName <> '' then
            FPlane.Material := FCloudsBlock.MaterialLibraryInterface.MaterialLibrary.Materials[ComboBoxMaterials.ItemIndex].Material
          else
            FPlane.Material.Texture.Disabled := True;
        end
        else
          FPlane.Material.Texture.Disabled := True;
      end
      else
        FPlane.Material.Texture.Disabled := True;
    end;
  end;
end;

procedure TCloudsCollectionForm.ComboBoxSeasonChange(Sender: TObject);
begin
  if Assigned(FCloudsCollection) then
  begin
    if ListBoxClouds.ItemIndex >= 0 then
    begin
      FCloudsCollection.CloudItem[ListBoxClouds.ItemIndex].Season := ComboBoxSeason.ItemIndex;
      if Assigned(FCloudsBlock) then
        FCloudsBlock.UpdateCloudIndices;
    end;
  end;
end;

procedure TCloudsCollectionForm.EditAlphaDistanceChange(Sender: TObject);
begin
  if Assigned(FCloudsCollection) then
  begin
    if ListBoxClouds.ItemIndex >= 0 then
      FCloudsCollection.CloudItem[ListBoxClouds.ItemIndex].AlphaLerpDistance := UpDownAlphaDistance.Position;
  end;
end;

procedure TCloudsCollectionForm.EditPriorityChange(Sender: TObject);
begin
  if Assigned(FCloudsCollection) then
  begin
    if ListBoxClouds.ItemIndex >= 0 then
      FCloudsCollection.CloudItem[ListBoxClouds.ItemIndex].Priority := UpDownPriority.Position;
  end;
end;

procedure TCloudsCollectionForm.EditBillBoardFactorChange(Sender: TObject);
begin
  if Assigned(FCloudsCollection) then
  begin
    if ListBoxClouds.ItemIndex >= 0 then
      FCloudsCollection.CloudItem[ListBoxClouds.ItemIndex].BillboardFactor := UpDownBillBoardFactor.Position;
  end;
end;

procedure TCloudsCollectionForm.EditMaxWeatherChange(Sender: TObject);
begin
  if Assigned(FCloudsCollection) then
  begin
    if ListBoxClouds.ItemIndex >= 0 then
    begin
      FCloudsCollection.CloudItem[ListBoxClouds.ItemIndex].MaxWeather := UpDownMaxWeather.Position;
      if Assigned(FCloudsBlock) then
        FCloudsBlock.UpdateCloudIndices;
    end;
  end;
end;

procedure TCloudsCollectionForm.EditMinWeatherChange(Sender: TObject);
begin
  if Assigned(FCloudsCollection) then
  begin
    if ListBoxClouds.ItemIndex >= 0 then
    begin
      FCloudsCollection.CloudItem[ListBoxClouds.ItemIndex].MinWeather := UpDownMinWeather.Position;
      if Assigned(FCloudsBlock) then
        FCloudsBlock.UpdateCloudIndices;
    end;
  end;
end;

procedure TCloudsCollectionForm.EditMaxUpHeightChange(Sender: TObject);
begin
  if Assigned(FCloudsCollection) then
  begin
    if ListBoxClouds.ItemIndex >= 0 then
      FCloudsCollection.CloudItem[ListBoxClouds.ItemIndex].MaxUpHeight := UpDownMaxUpHeight.Position;
  end;
end;

procedure TCloudsCollectionForm.EditMinUpHeightChange(Sender: TObject);
begin
  if Assigned(FCloudsCollection) then
  begin
    if ListBoxClouds.ItemIndex >= 0 then
      FCloudsCollection.CloudItem[ListBoxClouds.ItemIndex].MinUpHeight := UpDownMinUpHeight.Position;
  end;
end;

procedure TCloudsCollectionForm.EditMaxHeightChange(Sender: TObject);
begin
  if Assigned(FCloudsCollection) then
  begin
    if ListBoxClouds.ItemIndex >= 0 then
      FCloudsCollection.CloudItem[ListBoxClouds.ItemIndex].MaxHeight := UpDownMaxHeight.Position;
  end;
end;

procedure TCloudsCollectionForm.EditMinHeightChange(Sender: TObject);
begin
  if Assigned(FCloudsCollection) then
  begin
    if ListBoxClouds.ItemIndex >= 0 then
      FCloudsCollection.CloudItem[ListBoxClouds.ItemIndex].MinHeight := UpDownMinHeight.Position;
  end;
end;

procedure TCloudsCollectionForm.EditMaxWidthChange(Sender: TObject);
begin
  if Assigned(FCloudsCollection) then
  begin
    if ListBoxClouds.ItemIndex >= 0 then
      FCloudsCollection.CloudItem[ListBoxClouds.ItemIndex].MaxWidth := UpDownMaxWidth.Position;
  end;
end;

procedure TCloudsCollectionForm.EditMinWidthChange(Sender: TObject);
begin
  if Assigned(FCloudsCollection) then
  begin
    if ListBoxClouds.ItemIndex >= 0 then
      FCloudsCollection.CloudItem[ListBoxClouds.ItemIndex].MinWidth := UpDownMinWidth.Position;
  end;
end;

procedure TCloudsCollectionForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(FCloudsCollection) then
  begin
    if OpenDialog1.Execute then
    begin
      FCloudsCollection.LoadFromFile(OpenDialog1.FileName);
      UpdateData;
    end;
  end;
end;

procedure TCloudsCollectionForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(FCloudsCollection) then
    FCloudsCollection.SaveToFile(FCloudsCollection.FileName);
end;

procedure TCloudsCollectionForm.ButtonSaveAsClick(Sender: TObject);
begin
  if Assigned(FCloudsCollection) then
  begin
    if SaveDialog1.Execute then
      FCloudsCollection.SaveToFile(SaveDialog1.FileName);
  end;
end;

procedure TCloudsCollectionForm.FormCreate(Sender: TObject);
begin
  OSWInitScene(Sender);
  UpdateData;
end;

initialization

finalization
  ReleaseCloudsCollectionForm;

end.
