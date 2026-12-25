unit frmPalette;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Spin, FRColorEditor, XObjectCollection, XPlayer;

type
  TPaletteForm = class(TForm)
    CameraPopupMenu: TPopupMenu;
    EditCameraProperties: TMenuItem;
    ViewCamera: TMenuItem;
    N1: TMenuItem;
    RenameCamera: TMenuItem;
    DuplicateCamera: TMenuItem;
    DeleteCamera: TMenuItem;
    N2: TMenuItem;
    SortbyName: TMenuItem;
    CameraPanelDock: TPanel;
    TerrainPanelDock: TPanel;
    GameObjectPanelDock: TPanel;
    CollisionPanelDock: TPanel;
    DecalPanelDock: TPanel;
    ConstructorPanelDock: TPanel;
    SelectionPanelDock: TPanel;
    PanelTopControls: TPanel;
    SelectionBrushButton: TSpeedButton;
    PaletteComboBox: TComboBox;
    PanelSelection: TPanel;
    PanelDecal: TPanel;
    TreeViewDecals: TTreeView;
    PanelCollision: TPanel;
    TreeViewCollision: TTreeView;
    LabelCollisionRadius: TLabel;
    TrackBarCollisionRadius: TTrackBar;
    LabelCollisionTag: TLabel;
    EditCollisionTag: TEdit;
    UpDownCollisionTag: TUpDown;
    CheckBoxCollisionRound: TCheckBox;
    PanelGameObject: TPanel;
    PlayersBox: TComboBox;
    BrushSizeLabel: TLabel;
    TreeViewGameObject: TTreeView;
    PanelCamera: TPanel;
    CameraListBox: TListBox;
    CameraLabel: TLabel;
    LabelSmoothingTime: TLabel;
    EditSmoothingTime: TEdit;
    CheckBoxSmoothingChange: TCheckBox;
    SetCameraToCurViewButton: TButton;
    ViewSelectedCameraButton: TButton;
    CreateCameraButton: TButton;
    PanelTerrain: TPanel;
    GroupBoxHeight: TGroupBox;
    LabelRaisingLoweringfactor: TLabel;
    LabelBrushSize: TLabel;
    TrackBarTerrainRaisingFactor: TTrackBar;
    TrackBarBrushSize: TTrackBar;
    CheckBoxRounding: TCheckBox;
    LabelTerrainsGallery: TLabel;
    TreeViewTerrain: TTreeView;
    PanelConstructor: TPanel;
    LabelPlayerName: TLabel;
    ComboBoxPlayerName: TComboBox;
    LabelRaceName: TLabel;
    ComboBoxRaceName: TComboBox;
    ButtonNewCastle: TButton;
    ButtonEditObjects: TButton;
    ButtonDeleteObject: TButton;
    ButtonAddWall: TButton;
    ComboBoxCastleType: TComboBox;
    ComboBoxDefaultTowerType: TComboBox;
    ComboBoxDefaultWallType: TComboBox;
    ComboBoxDefaultGatesType: TComboBox;
    LabelDefaultGatesType: TLabel;
    LabelDefaultWallType: TLabel;
    LabelDefaultTowerType: TLabel;
    LabelCastleType: TLabel;
    RadioGroupConstructorMode: TRadioGroup;
    CheckBoxAddWalls: TCheckBox;
    CheckBoxModifyPosition: TCheckBox;
    LabelWallAngle: TLabel;
    EditRelativeWallAngle: TEdit;
    EditRelativeObjectAngle: TEdit;
    LabelObjectAngle: TLabel;
    CheckListBoxSelectedGameObjects: TCheckListBox;
    SpeedButtonSelectAll: TSpeedButton;
    SpeedButtonDeselectAll: TSpeedButton;
    SpeedButtonInverSelection: TSpeedButton;
    SpeedButtonSelectRefresh: TSpeedButton;
    CheckBoxSelectDecals: TCheckBox;
    LabelSelectPlayers: TLabel;
    CheckListBoxSelectPlayers: TCheckListBox;
    CheckBoxSelectionAutoRefresh: TCheckBox;
    LabelCreateAreaSize: TLabel;
    ButtonExport: TButton;
    ButtonImport: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    BrushSizeGameObject: TSpinEdit;
    AreaGameObjectSize: TSpinEdit;
    N3: TMenuItem;
    PopUpMenuItemExportCameras: TMenuItem;
    PopUpMenuItemImportCameras: TMenuItem;
    PopUpMenuItemAddImportCameras: TMenuItem;
    PanelPatternsDock: TPanel;
    TreeViewPatterns: TTreeView;
    ButtonCreatePattern: TButton;
    ButtonDeletePattern: TButton;
    ButtonSavePatterns: TButton;
    TrackBarPatternMaskRadius: TTrackBar;
    LabelMaskSize: TLabel;
    CheckBoxPatternMaskRound: TCheckBox;
    ButtonDestroyStructures: TButton;
    CheckBoxPatternGroup: TCheckBox;
    CheckBoxColorSmooth: TCheckBox;
    RadioButtonColorNone: TRadioButton;
    RadioButtonColorReplace: TRadioButton;
    RadioButtonColorAdd: TRadioButton;
    RadioButtonColorMul: TRadioButton;
    RadioButtonColorMix: TRadioButton;
    RadioButtonColorClear: TRadioButton;
    BrushesComboBox: TComboBox;
    BrushesAddSpeedButton: TSpeedButton;
    BrushesDelSpeedButton: TSpeedButton;
    procedure FormResize(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CreateCameraButtonClick(Sender: TObject);
    procedure CameraListBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure DeleteCameraClick(Sender: TObject);
    procedure DuplicateCameraClick(Sender: TObject);
    procedure ViewCameraClick(Sender: TObject);
    procedure SortbyNameClick(Sender: TObject);
    procedure ViewSelectedCameraButtonClick(Sender: TObject);
    procedure EditCameraPropertiesClick(Sender: TObject);
    procedure RenameCameraClick(Sender: TObject);
    procedure SetCameraToCurViewButtonClick(Sender: TObject);
    procedure PaletteComboBoxClick(Sender: TObject);
    procedure TreeViewTerrainChange(Sender: TObject; Node: TTreeNode);
    procedure TrackBarTerrainRaisingFactorChange(Sender: TObject);
    procedure TrackBarBrushSizeChange(Sender: TObject);
    procedure CheckBoxRoundingClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure CameraListBoxDblClick(Sender: TObject);
    procedure PlayersBoxChange(Sender: TObject);
    procedure TreeViewGameObjectChange(Sender: TObject; Node: TTreeNode);
    procedure SelectionBrushButtonClick(Sender: TObject);
    procedure TreeViewCollisionChange(Sender: TObject; Node: TTreeNode);
    procedure EditCollisionTagChange(Sender: TObject);
    procedure TrackBarCollisionRadiusChange(Sender: TObject);
    procedure CheckBoxCollisionRoundClick(Sender: TObject);
    procedure TreeViewCollisionClick(Sender: TObject);
    procedure TreeViewDecalsChange(Sender: TObject; Node: TTreeNode);
    procedure CheckBoxSmoothingChangeClick(Sender: TObject);
    procedure EditSmoothingTimeChange(Sender: TObject);
    procedure ButtonEditObjectsClick(Sender: TObject);
    procedure ButtonNewCastleClick(Sender: TObject);
    procedure ButtonAddWallClick(Sender: TObject);
    procedure ComboBoxCastleTypeChange(Sender: TObject);
    procedure ComboBoxDefaultTowerTypeChange(Sender: TObject);
    procedure ComboBoxDefaultWallTypeChange(Sender: TObject);
    procedure ComboBoxDefaultGatesTypeChange(Sender: TObject);
    procedure RadioGroupConstructorModeClick(Sender: TObject);
    procedure CheckBoxAddWallsClick(Sender: TObject);
    procedure EditRelativeObjectAngleChange(Sender: TObject);
    procedure EditRelativeWallAngleChange(Sender: TObject);
    procedure ButtonDeleteObjectClick(Sender: TObject);
    procedure CheckBoxModifyPositionClick(Sender: TObject);
    procedure ComboBoxPlayerNameChange(Sender: TObject);
    procedure ComboBoxRaceNameChange(Sender: TObject);
    procedure CheckListBoxSelectPlayersClickCheck(Sender: TObject);
    procedure CheckListBoxSelectedGameObjectsClickCheck(Sender: TObject);
    procedure CheckListBoxSelectedGameObjectsDblClick(Sender: TObject);
    procedure SpeedButtonSelectRefreshClick(Sender: TObject);
    procedure PanelStartDock(Sender: TObject; var DragObject: TDragDockObject);
    procedure FormDockDrop(Sender: TObject; Source: TDragDockObject; X, Y: Integer);
    procedure SpeedButtonSelectAllClick(Sender: TObject);
    procedure SpeedButtonDeselectAllClick(Sender: TObject);
    procedure SpeedButtonInverSelectionClick(Sender: TObject);
    procedure ButtonExportClick(Sender: TObject);
    procedure ButtonImportClick(Sender: TObject);
    procedure BrushSizeGameObjectChange(Sender: TObject);
    procedure AreaGameObjectSizeChange(Sender: TObject);
    procedure CheckListBoxSelectedGameObjectsMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y:
      Integer);
    procedure PopUpMenuItemExportCamerasClick(Sender: TObject);
    procedure PopUpMenuItemImportCamerasClick(Sender: TObject);
    procedure PopUpMenuItemAddImportCamerasClick(Sender: TObject);
    procedure ButtonCreatePatternClick(Sender: TObject);
    procedure ButtonDeletePatternClick(Sender: TObject);
    procedure ButtonSavePatternsClick(Sender: TObject);
    procedure TreeViewPatternsDblClick(Sender: TObject);
    procedure TrackBarPatternMaskRadiusChange(Sender: TObject);
    procedure CheckBoxPatternMaskRoundClick(Sender: TObject);
    procedure TreeViewPatternsClick(Sender: TObject);
    procedure ButtonDestroyStructuresClick(Sender: TObject);
    procedure CheckBoxPatternGroupClick(Sender: TObject);
    procedure CheckBoxColorSmoothClick(Sender: TObject);
    procedure RadioButtonColorClick(Sender: TObject);
    procedure ColorEditorValueChange(Sender: TObject);
    procedure SyncEditManager;
    procedure BrushesComboBoxUpdate;
    procedure BrushesComboBoxIndex(Index: Integer);
    procedure BrushesAddSpeedButtonClick(Sender: TObject);
    procedure BrushesDelSpeedButtonClick(Sender: TObject);
    procedure BrushesComboBoxClick(Sender: TObject);
  private
    FColorEditor: TRColorEditor;
  public
    procedure CamerasNumberCheck;
    procedure LoadCastleTypes;
    procedure RefreshConstructorPanel;
    procedure PanelsCheck(Index: Integer);
    procedure PrepareList;
    procedure BuildGameObjectPalette(Sender: TObject);
    procedure BuildDecalsPalette(Sender: TObject);
    procedure ResetDefaults;
    procedure CorrectMainFormMenu(Sender: TObject);
    procedure BuildTerrainsGallery(Sender: TObject);
    procedure BuildConstructorPalette(Sender: TObject);
    function GetGameObjectItem: TXObjectItem;
    function GetGameObjectBaseName: string;
    function GetGameObjectPlayerName: string;
    function GetGameObjectPlayer: TXPlayer;
    procedure BuildSelectionPalette(Sender: TObject);
    procedure BuildPatternPalette(Sender: TObject);
  end;

function FormPaletteForm: TPaletteForm;
procedure ReleasePaletteForm;

implementation

uses
  OSWApplicationFileIO, OSWGeometry, OSWVectorTypes, XBrush, XCamera, XCastleCollection, XDecal, XGameObject,
  XManager, XMisc, XPattern, XProject, XRace, XTerrainData, XWallConstructor, frmCameraInfoEdit, frmEditObject,
  frmPattern, frmTools, WinMain;

{$R *.dfm}

resourcestring
  rsDeleteCameraFailed = 'Failed to delete camera';
  rsDuplicateCamera = 'Duplicate camera indentifier';

var
  vPaletteForm: TPaletteForm;
  mx, my: Integer;
  LastTerrainNode: TTreeNode;

procedure ReleasePaletteForm;
begin
  if vPaletteForm <> nil then
  begin
    vPaletteForm.Free;
    vPaletteForm := nil;
  end;
end;

function FormPaletteForm: TPaletteForm;
begin
  if vPaletteForm = nil then
  begin
    vPaletteForm := TPaletteForm.Create(nil);
    vPaletteForm.FormStyle := fsStayOnTop;
  end;
  Result := vPaletteForm;
end;

procedure TPaletteForm.CamerasNumberCheck;
begin
  if CameraListBox.Items.Count > 0 then
  begin
    ViewSelectedCameraButton.Enabled := True;
    SetCameraToCurViewButton.Enabled := True;
  end
  else
  begin
    ViewSelectedCameraButton.Enabled := False;
    SetCameraToCurViewButton.Enabled := False;
  end;
end;

procedure TPaletteForm.LoadCastleTypes;
var
  I: Integer;
  CastleTypes: TXCastleCollection;
begin
  if (ComboBoxCastleType.Items.Count <= 0) or (ComboBoxDefaultTowerType.Items.Count <= 0) then
  begin
    if ComboBoxCastleType.Items.Count = 0 then
    begin
      CastleTypes := gProject.WallConstructor.CastleTypes;
      for I := 0 to CastleTypes.Count - 1 do
        if CastleTypes.Castle[I].RaceName = ComboBoxRaceName.Items[ComboBoxRaceName.ItemIndex] then
          ComboBoxCastleType.Items.Add(CastleTypes.Castle[I].Name);
    end;
    ComboBoxCastleType.ItemIndex := 0;
    ComboBoxCastleTypeChange(nil);
  end;
end;

procedure TPaletteForm.RefreshConstructorPanel;
begin
  if gProject.WallConstructor = nil then
  begin
    gProject.WallConstructor := TXWallConstructor.Create;
    gProject.WallConstructor.Project := gProject;
    gProject.WallConstructor.Players := gProject.Players;
  end;
  gProject.EditManager.SetEditBrushType(mbtConstructor);
  SelectionBrushButton.Down := False;
  LoadCastleTypes;
end;

procedure TPaletteForm.PanelsCheck(Index: Integer);
var
  Panel: TPanel;
begin
  Panel := nil;
  case Index of
    0: Panel := TerrainPanelDock;
    1:
      begin
        Panel := GameObjectPanelDock;
        BuildGameObjectPalette(Self);
      end;
    2:
      begin
        Panel := CameraPanelDock;
        CameraInfoEditForm.ButtonCancelClick(Self);
        PrepareList;
      end;
    3: Panel := CollisionPanelDock;
    4:
      begin
        Panel := DecalPanelDock;
        BuildDecalsPalette(Self);
      end;
    5:
      begin
        Panel := ConstructorPanelDock;
        RefreshConstructorPanel;
        ResetDefaults;
      end;
    6:
      begin
        Panel := SelectionPanelDock;
        BuildSelectionPalette(Self);
      end;
    7:
      begin
        Panel := PanelPatternsDock;
        BuildPatternPalette(Self);
      end;
  end;
  if Panel <> nil then
  begin
    if Panel.HostDockSite = Self then
      Show;
    TXFrmTools.SetValue(PaletteComboBox, Index);
    Panel.Visible := True;
    Panel.BringToFront;
    FormStyle := fsStayOnTop;
  end;
end;

procedure TPaletteForm.FormResize(Sender: TObject);
begin
end;

procedure TPaletteForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Application.MainForm <> nil then
    Application.MainForm.SetFocus;
end;

procedure TPaletteForm.CreateCameraButtonClick(Sender: TObject);
var
  S: string;
begin
  if (gProject <> nil) and (gProject.RenderTree.CameraList <> nil) then
  begin
    S := 'Camera' + IntToStr(gProject.RenderTree.CameraList.Count);
    gProject.RenderTree.CameraList.AddCamera(S);
    CameraListBox.AddItem(S, nil);
    CamerasNumberCheck;
  end;
end;

procedure TPaletteForm.CameraListBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  mx := X;
  my := Y;
  if Shift = [ssRight] then
    if Y < CameraListBox.Items.Count * CameraListBox.ItemHeight then
    begin
      CameraListBox.ItemIndex := Y div CameraListBox.ItemHeight;
      CameraListBox.PopupMenu.Popup(FormPaletteForm.Left + CameraListBox.Left + X + 20,
        FormPaletteForm.Top + CameraListBox.Top + Y + 20);
    end;
end;

procedure TPaletteForm.CameraListBoxDblClick(Sender: TObject);
begin
  if my < CameraListBox.Items.Count * CameraListBox.ItemHeight then
  begin
    CameraListBox.ItemIndex := my div CameraListBox.ItemHeight;
    ViewCameraClick(Self);
    EditCameraPropertiesClick(Sender);
  end;
end;

procedure TPaletteForm.DeleteCameraClick(Sender: TObject);
begin
  if (gProject <> nil) and (gProject.RenderTree.CameraList <> nil) then
  begin
    if gProject.RenderTree.CameraList.RemoveCamera(CameraListBox.Items[CameraListBox.ItemIndex]) then
      CameraListBox.Items.Delete(CameraListBox.ItemIndex)
    else
      ShowMessage(rsDeleteCameraFailed);
    CamerasNumberCheck;
  end;
end;

procedure TPaletteForm.DuplicateCameraClick(Sender: TObject);
var
  Name: TCamString;
  CameraList: TXCameraList;
begin
  if (gProject <> nil) and (gProject.RenderTree.CameraList <> nil) then
  begin
    Name := CameraListBox.Items[CameraListBox.ItemIndex] + ' copy';
    CameraList := gProject.RenderTree.CameraList;
    if CameraList.AddCamera(Name) > -1 then
    begin
      FormPaletteForm.CameraListBox.AddItem(Name, nil);
      CameraList.ReadFromCamera(Name, CameraList.GetCamera(CameraListBox.Items[CameraListBox.ItemIndex]));
    end
    else
      ShowMessage(rsDuplicateCamera);
  end;
end;

procedure TPaletteForm.ViewCameraClick(Sender: TObject);
begin
  if (gProject <> nil) and (gProject.RenderTree.CameraList <> nil) and (CameraListBox.ItemIndex > -1) then
  begin
    gProject.RenderTree.CameraList.SetCurrentCamera(CameraListBox.Items[CameraListBox.ItemIndex]);
    gProject.Viewer.Invalidate;
  end;
end;

procedure TPaletteForm.SortbyNameClick(Sender: TObject);
begin
  CameraListBox.Sorted := True;
  CameraListBox.Update;
  CameraListBox.Sorted := False;
end;

procedure TPaletteForm.ViewSelectedCameraButtonClick(Sender: TObject);
begin
  ViewCameraClick(Self);
end;

procedure TPaletteForm.EditCameraPropertiesClick(Sender: TObject);
begin
  if (CameraListBox.ItemIndex >= 0) and (gProject.RenderTree.CameraList <> nil) then
  begin
    CameraInfoEditForm.SetPCameraInfo(gProject.RenderTree.CameraList[CameraListBox.ItemIndex]);
    CameraInfoEditForm.Show;
  end;
end;

procedure TPaletteForm.RenameCameraClick(Sender: TObject);
begin
  EditCameraPropertiesClick(Self);
end;

procedure TPaletteForm.SetCameraToCurViewButtonClick(Sender: TObject);
begin
  if (gProject <> nil) and (gProject.RenderTree.CameraList <> nil) then
    with gProject.RenderTree.CameraList do
      if CameraListBox.ItemIndex > -1 then
        MainCamera.SetPropertiesToInfo(Items[CameraListBox.ItemIndex]);
end;

procedure TPaletteForm.PrepareList;
var
  I: Integer;
begin
  if (gProject <> nil) and (gProject.RenderTree.CameraList <> nil) then
  begin
    CameraListBox.Clear;
    for I := 0 to gProject.RenderTree.CameraList.Count - 1 do
      with PXCameraInfo(gProject.RenderTree.CameraList[I])^ do
        CameraListBox.AddItem(Name, nil);
    CamerasNumberCheck;
    CheckBoxSmoothingChange.Checked := gProject.RenderTree.CameraList.SmoothingChange;
    EditSmoothingTime.Text := FloatToStr(gProject.RenderTree.CameraList.SmoothingTime);
  end;
  BuildConstructorPalette(Self);
end;

procedure TPaletteForm.CheckBoxSmoothingChangeClick(Sender: TObject);
begin
  if (gProject <> nil) and (gProject.RenderTree.CameraList <> nil) then
    gProject.RenderTree.CameraList.SmoothingChange := CheckBoxSmoothingChange.Checked;
end;

procedure TPaletteForm.EditSmoothingTimeChange(Sender: TObject);
begin
  if (gProject <> nil) and (gProject.RenderTree.CameraList <> nil) then
    gProject.RenderTree.CameraList.SmoothingTime := StrToFloatDef(EditSmoothingTime.Text, 3);
end;

procedure TPaletteForm.PaletteComboBoxClick(Sender: TObject);
begin
  PanelsCheck(PaletteComboBox.ItemIndex);
end;

procedure TPaletteForm.BuildGameObjectPalette(Sender: TObject);
begin
  if (gProject <> nil) and (gProject.Players <> nil) then
  begin
    PlayersBox.Items.BeginUpdate;
    gProject.Players.SetPlayersToStrings(PlayersBox.Items);
    PlayersBox.Items.EndUpdate;
    PlayersBox.ItemIndex := 0;
    PlayersBoxChange(Sender);
  end;
end;

procedure TPaletteForm.BuildDecalsPalette(Sender: TObject);
var
  I: Integer;
  Node: TTreeNode;
begin
  if (gProject <> nil) and (gProject.Map <> nil) then
  begin
    TreeViewDecals.Items.Clear;
    Node := TreeViewDecals.Items.Add(nil, 'Decals');
    for I := 0 to gProject.Map.DecalManager.Collection.Count - 1 do
      TreeViewDecals.Items.AddChild(Node, gProject.Map.DecalManager.Collection.DecalItem[I].Name);
  end;
end;

procedure TPaletteForm.ResetDefaults;
var
  I: Integer;
  Castle: TXCastleItem;
  Blocks: TXMainWallBlockCollection;
begin
  ComboBoxDefaultTowerType.Clear;
  ComboBoxDefaultWallType.Clear;
  ComboBoxDefaultGatesType.Clear;
  if gProject.WallConstructor.CastleTypes.Count <> 0 then
  begin
    Castle := gProject.WallConstructor.CurrentCastleType;
    if Castle = nil then
      Castle := gProject.WallConstructor.CastleTypes.Castle[0];
    for I := 0 to ComboBoxCastleType.Items.Count - 1 do
      if ComboBoxCastleType.Items[I] = Castle.Name then
      begin
        ComboBoxCastleType.ItemIndex := I;
        Break;
      end;
    Blocks := Castle.MainWallBlocks;
    for I := 0 to Blocks.Count - 1 do
    begin
      if (Blocks.MainWallBlock[I].BlockType = btTower) and Blocks.MainWallBlock[I].Independent then
        ComboBoxDefaultTowerType.AddItem(Blocks.MainWallBlock[I].Name, nil);
      if (Blocks.MainWallBlock[I].BlockType = btWall) and Blocks.MainWallBlock[I].Independent then
        ComboBoxDefaultWallType.AddItem(Blocks.MainWallBlock[I].Name, nil);
      if (Blocks.MainWallBlock[I].BlockType = btGates) and Blocks.MainWallBlock[I].Independent then
        ComboBoxDefaultGatesType.AddItem(Blocks.MainWallBlock[I].Name, nil);
    end;
    ComboBoxDefaultTowerType.ItemIndex := 0;
    ComboBoxDefaultWallType.ItemIndex := 0;
    ComboBoxDefaultGatesType.ItemIndex := 0;
    ComboBoxDefaultTowerTypeChange(nil);
    ComboBoxDefaultWallTypeChange(nil);
    ComboBoxDefaultGatesTypeChange(nil);
  end;
end;

procedure TPaletteForm.TreeViewTerrainChange(Sender: TObject; Node: TTreeNode);
var
  I: Byte;
  S: string;
begin
  if (gProject = nil) or (Node = nil) then
    gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush)
  else
  begin
    LastTerrainNode := Node;
    if Node.Text = 'Raise' then
    begin
      gProject.EditManager.SetEditBrushType(mbtHeight);
      gProject.EditManager.HeightBrushMode := hbmRaise;
      gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
      CorrectMainFormMenu(Sender);
    end
    else if Node.Text = 'Lower' then
    begin
      gProject.EditManager.SetEditBrushType(mbtHeight);
      gProject.EditManager.HeightBrushMode := hbmLower;
      gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
      CorrectMainFormMenu(Sender);
    end
    else if Node.Text = 'Smooth' then
    begin
      gProject.EditManager.SetEditBrushType(mbtHeight);
      gProject.EditManager.HeightBrushMode := hbmSmooth;
      gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
      CorrectMainFormMenu(Sender);
    end
    else if Node.Text = 'Plateau' then
    begin
      gProject.EditManager.SetEditBrushType(mbtHeight);
      gProject.EditManager.HeightBrushMode := hbmPlateau;
      gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
      CorrectMainFormMenu(Sender);
    end
    else if Node.Text = 'Random' then
    begin
      gProject.EditManager.SetEditBrushType(mbtHeight);
      gProject.EditManager.HeightBrushMode := hbmRandom;
      gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
      CorrectMainFormMenu(Sender);
    end
    else if (Node.Parent <> nil) and (Node.Parent.Text = 'Tiles') then
    begin
      for I := 0 to gProject.Map.SeasonSet.DefaultSeason.Count - 1 do
        if Node.Text = gProject.Map.SeasonSet.DefaultSeason.TileBlock[I].TileBlockName then
        begin
          gProject.EditManager.SetEditBrushType(mbtTexture);
          MainForm.TerrainBrush.TileBlock := I;
          MainForm.TerrainBrush.Ramp := False;
          MainForm.TerrainBrush.AngleX := gProject.Map.SeasonSet.DefaultSeason.TileBlock[I].AngleX;
          MainForm.TerrainBrush.AngleZ := gProject.Map.SeasonSet.DefaultSeason.TileBlock[I].AngleZ;
          gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
          CorrectMainFormMenu(Sender);
          Exit;
        end;
      if Node.Text = '[NONE]' then
      begin
        MainForm.TerrainBrush.TileBlock := -1;
        if RadioButtonColorNone.Checked then
          gProject.EditManager.SetEditBrushType(mbtNone)
        else
          gProject.EditManager.SetEditBrushType(mbtColor);
        gProject.EditManager.HeightBrushMode := hbmNone;
        gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
      end;
    end
    else if (Node.Parent <> nil) and (Node.Parent.Parent <> nil) then
    begin
      if Node.Parent.Parent.Text = 'Water' then
      begin
        S := Node.Text;
        MainForm.TerrainBrush.WaterBlock := -1;
        MainForm.TerrainBrush.CliffBlock := -1;
        MainForm.TerrainBrush.Ramp := False;
        gProject.EditManager.SetEditBrushType(mbtTexture);
        MainForm.TerrainBrush.Level := 2;
        gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
        if Pos('Decrease 1', S) <> 0 then
        begin
          MainForm.TerrainBrush.Level := 1;
          gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
          Delete(S, 1, Length('Decrease 1'));
        end
        else if Pos('Decrease 2', S) <> 0 then
        begin
          MainForm.TerrainBrush.Level := 0;
          gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
          Delete(S, 1, Length('Decrease 2'));
        end;
        gProject.EditManager.SetEditBrushType(mbtTexture);
        MainForm.TerrainBrush.WaterBlock := 0;
        gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
        with gProject.Map.SeasonSet.DefaultSeason do
          for I := 0 to Count - 1 do
            if CliffBlockSet[I].Name = Node.Parent.Text then
            begin
              MainForm.TerrainBrush.CliffBlock := I;
              gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
            end;
        if Node.Text = '[NONE]' then
        begin
          MainForm.TerrainBrush.WaterBlock := -1;
          MainForm.TerrainBrush.CliffBlock := -1;
          gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
        end;
      end;
      if Node.Parent.Parent.Text = 'Cliffs' then
      begin
        MainForm.TerrainBrush.WaterBlock := -1;
        MainForm.TerrainBrush.CliffBlock := -1;
        MainForm.TerrainBrush.Ramp := False;
        gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
        gProject.EditManager.SetEditBrushType(mbtTexture);
        if Node.Text = 'Decrease 2' then
        begin
          gProject.EditManager.SetEditBrushType(mbtTexture);
          MainForm.TerrainBrush.CliffBlock := gProject.Map.SeasonSet.DefaultSeason.FindCliffBlockSet(Node.Parent.Text);
          MainForm.TerrainBrush.Level := 0;
          gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
        end
        else if Node.Text = 'Decrease 1' then
        begin
          gProject.EditManager.SetEditBrushType(mbtTexture);
          MainForm.TerrainBrush.CliffBlock := gProject.Map.SeasonSet.DefaultSeason.FindCliffBlockSet(Node.Parent.Text);
          MainForm.TerrainBrush.Level := 1;
          gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
        end
        else if Node.Text = 'Same level' then
        begin
          gProject.EditManager.SetEditBrushType(mbtTexture);
          MainForm.TerrainBrush.CliffBlock := gProject.Map.SeasonSet.DefaultSeason.FindCliffBlockSet(Node.Parent.Text);
          MainForm.TerrainBrush.Level := 2;
          gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
        end
        else if Node.Text = 'Increase 1' then
        begin
          gProject.EditManager.SetEditBrushType(mbtTexture);
          MainForm.TerrainBrush.CliffBlock := gProject.Map.SeasonSet.DefaultSeason.FindCliffBlockSet(Node.Parent.Text);
          MainForm.TerrainBrush.Level := 3;
          gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
        end
        else if Node.Text = 'Increase 2' then
        begin
          gProject.EditManager.SetEditBrushType(mbtTexture);
          MainForm.TerrainBrush.CliffBlock := gProject.Map.SeasonSet.DefaultSeason.FindCliffBlockSet(Node.Parent.Text);
          MainForm.TerrainBrush.Level := 4;
          gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
        end
        else if Node.Text = 'Ramp' then
        begin
          gProject.EditManager.SetEditBrushType(mbtTexture);
          MainForm.TerrainBrush.CliffBlock := gProject.Map.SeasonSet.DefaultSeason.FindCliffBlockSet(Node.Parent.Text);
          MainForm.TerrainBrush.Ramp := True;
          gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
        end;
        if Node.Text = '[NONE]' then
        begin
          MainForm.TerrainBrush.CliffBlock := -1;
          gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
        end;
      end;
    end
    else if gProject.EditManager.EditBrushType <> mbtColor then
    begin
      if RadioButtonColorNone.Checked then
        gProject.EditManager.SetEditBrushType(mbtNone)
      else
        gProject.EditManager.SetEditBrushType(mbtColor);
      gProject.EditManager.HeightBrushMode := hbmNone;
      gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
    end
    else if gProject.EditManager.EditBrushType = mbtColor then
      gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
    CorrectMainFormMenu(Sender);
  end;
end;

procedure TPaletteForm.CorrectMainFormMenu(Sender: TObject);
begin
  if gProject.EditManager.EditBrushType = mbtNone then
    MainForm.ToolsSelectionBrushSpaceItemClick(Sender)
  else
  begin
    MainForm.ToolsSelectionBrushSpaceItem.Checked := False;
    SelectionBrushButton.Down := False;
    if (gProject.EditManager.EditBrushType <> mbtTexture) and (gProject.EditManager.EditBrushType <> mbtColor) then
      RadioButtonColorNone.Checked := True;
  end;
  if Sender <> gProject.EditManager then
    BrushesComboBox.ItemIndex := 0;
end;

procedure TPaletteForm.TrackBarTerrainRaisingFactorChange(Sender: TObject);
begin
  gProject.EditManager.HeightFactor := TrackBarTerrainRaisingFactor.Position / 100;
  CorrectMainFormMenu(Sender);
end;

procedure TPaletteForm.TrackBarBrushSizeChange(Sender: TObject);
begin
  MainForm.TerrainBrush.Size := TrackBarBrushSize.Position;
  TreeViewTerrainChange(Self, LastTerrainNode);
  CorrectMainFormMenu(Sender);
end;

procedure TPaletteForm.CheckBoxRoundingClick(Sender: TObject);
begin
  MainForm.TerrainBrush.Round := CheckBoxRounding.Checked;
  gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
  CorrectMainFormMenu(Sender);
end;

procedure TPaletteForm.BuildTerrainsGallery(Sender: TObject);
var
  I: Integer;
  Node, TilesNode, CliffsNode, WaterNode, SetNode: TTreeNode;
begin
  if gProject <> nil then
  begin
    if FColorEditor = nil then
    begin
      FColorEditor := TRColorEditor.Create(Self);
      FColorEditor.Parent := GroupBoxHeight;
      FColorEditor.Left := 6;
      FColorEditor.Top := 145;
      FColorEditor.Width := 289;
      FColorEditor.Height := 95;
      FColorEditor.AutoSize := True;
      FColorEditor.TabOrder := 0;
      FColorEditor.OnChange := ColorEditorValueChange;
      FColorEditor.SetColorValueInt(255, 255, 255, 1000);
      FColorEditor.Update;
    end;
    with TreeViewTerrain.Items do
    begin
      Clear;
      Node := Add(nil, 'Height');
      AddChild(Node, 'Raise');
      AddChild(Node, 'Lower');
      AddChild(Node, 'Smooth');
      AddChild(Node, 'Plateau');
      AddChild(Node, 'Random');
      Node := Add(nil, 'Terrain types');
      TilesNode := AddChild(Node, 'Tiles');
      WaterNode := AddChild(Node, 'Water');
      CliffsNode := AddChild(Node, 'Cliffs');
      if gProject.Map.SeasonSet <> nil then
        for I := 0 to gProject.Map.SeasonSet.DefaultSeason.Count - 1 do
          AddChild(TilesNode, gProject.Map.SeasonSet.DefaultSeason.TileBlock[I].TileBlockName);
      AddChild(TilesNode, '[NONE]');
      if gProject.Map.SeasonSet <> nil then
        for I := 0 to gProject.Map.SeasonSet.DefaultSeason.Count - 1 do
          if gProject.Map.SeasonSet.DefaultSeason.CliffBlockSet[I].Name <> 'NULL' then
          begin
            SetNode := AddChild(CliffsNode, gProject.Map.SeasonSet.DefaultSeason.CliffBlockSet[I].Name);
            AddChild(SetNode, 'Decrease 2');
            AddChild(SetNode, 'Decrease 1');
            AddChild(SetNode, 'Same level');
            AddChild(SetNode, 'Increase 1');
            AddChild(SetNode, 'Increase 2');
            AddChild(SetNode, 'Ramp');
            AddChild(SetNode, '[NONE]');
          end;
      if gProject.Map.SeasonSet <> nil then
        for I := 0 to gProject.Map.SeasonSet.DefaultSeason.Count - 1 do
          if gProject.Map.SeasonSet.DefaultSeason.CliffBlockSet[I].Name <> 'NULL' then
          begin
            SetNode := AddChild(WaterNode, gProject.Map.SeasonSet.DefaultSeason.CliffBlockSet[I].Name);
            AddChild(SetNode, 'Decrease 2');
            AddChild(SetNode, 'Decrease 1');
            AddChild(SetNode, '[NONE]');
          end;
    end;
  end;
end;

procedure TPaletteForm.BuildConstructorPalette(Sender: TObject);
var
  I: Integer;
  RaceName: string;
  Found: Boolean;
  J: Integer;
  WallConstructor: TXWallConstructor;
begin
  WallConstructor := gProject.WallConstructor;
  ComboBoxPlayerName.Clear;
  ComboBoxPlayerName.AddItem('', nil);
  for I := WallConstructor.Castles.Count - 1 downto 0 do
    if WallConstructor.Players.PlayerByName[WallConstructor.Castles.GetCastle(I).PlayerName] = nil then
      WallConstructor.Castles.Castle[I].Destroy;
  for I := 0 to WallConstructor.Castles.Count - 1 do
    if (WallConstructor.Players.PlayerByName[WallConstructor.Castles.GetCastle(I).PlayerName] <> nil) and
      (ComboBoxPlayerName.Items.IndexOf(WallConstructor.Castles.Castle[I].PlayerName) = -1) then
      ComboBoxPlayerName.Items.Add(WallConstructor.Castles.Castle[I].PlayerName);
  with gProject.WallConstructor.CastleTypes do
    for I := 0 to Count - 1 do
    begin
      RaceName := Castle[I].RaceName;
      Found := False;
      for J := 0 to Count - 1 do
        if ComboBoxRaceName.Items[J] = RaceName then
          Found := True;
      if not Found then
        ComboBoxRaceName.AddItem(RaceName, nil);
    end;
  if ComboBoxPlayerName.Items.Count > 1 then
  begin
    ComboBoxPlayerName.ItemIndex := 1;
    ComboBoxPlayerNameChange(nil);
    case gProject.WallConstructor.ConstructorMode of
      cmTowers: RadioGroupConstructorMode.ItemIndex := 0;
      cmGates: RadioGroupConstructorMode.ItemIndex := 1;
    end;
  end
  else
  begin
    ComboBoxRaceName.ItemIndex := 0;
    gProject.WallConstructor.CurrentCastle := nil;
    ComboBoxRaceName.Enabled := True;
    ComboBoxCastleType.Enabled := True;
  end;
end;

procedure TPaletteForm.FormCreate(Sender: TObject);
begin
  if gProject <> nil then
  begin
    BuildTerrainsGallery(Sender);
    BuildGameObjectPalette(Sender);
    BuildGameObjectPalette(Sender);
    BuildConstructorPalette(Sender);
    SelectionPanelDock.ManualDock(Self);
    GameObjectPanelDock.ManualDock(Self);
    DecalPanelDock.ManualDock(Self);
    CameraPanelDock.ManualDock(Self);
    CollisionPanelDock.ManualDock(Self);
    ConstructorPanelDock.ManualDock(Self);
    TerrainPanelDock.ManualDock(Self);
    CheckListBoxSelectedGameObjects.MultiSelect := True;
    CheckBoxColorSmooth.Checked := True;
    BrushesComboBoxUpdate;
  end;
end;

procedure TPaletteForm.PlayersBoxChange(Sender: TObject);
var
  I, J: Integer;
  Player: TXPlayer;
  Node: TTreeNode;
  Items: TList;
  Categories: TStringList;
begin
  if (gProject <> nil) and (gProject.Players <> nil) then
  begin
    TreeViewGameObject.Items.Clear;
    Player := gProject.Players.PlayerByName[PlayersBox.Text];
    if (Player <> nil) and (Player.Race <> nil) then
    begin
      Categories := TStringList.Create;
      Items := TList.Create;
      Player.Race.ObjectCollection.GetCategorieStringList(Categories, '');
      for I := 0 to Categories.Count - 1 do
        with TreeViewGameObject.Items do
        begin
          Node := Add(nil, Categories[I]);
          Player.Race.ObjectCollection.GetObjectItemsList(Items, Categories[I]);
          for J := 0 to Items.Count - 1 do
            with TXObjectItem(Items[J]) do
              if (Properties.DesignProperty <> nil) and Properties.DesignProperty.VisibleAtDesignTime then
                AddChild(Node, BaseName);
        end;
      Categories.Free;
      Items.Free;
    end;
  end;
end;

procedure TPaletteForm.TreeViewGameObjectChange(Sender: TObject; Node: TTreeNode);
var
  Player: TXPlayer;
  ObjectItem: TXObjectItem;
begin
  Player := GetGameObjectPlayer;
  if Player <> nil then
  begin
    ObjectItem := GetGameObjectItem;
    if ObjectItem <> nil then
    begin
      gProject.EditManager.SetEditBrushType(mbtGameObject);
      MainForm.BrushGameObject.BaseName := ObjectItem.BaseName;
      MainForm.BrushGameObject.RaceName := ObjectItem.RaceName;
      MainForm.BrushGameObject.Position := gProject.EditManager.BrushGameObject.Position;
      MainForm.BrushGameObject.Properties[0] := nil;
      MainForm.BrushGameObject.Properties[1] := nil;
      MainForm.BrushGameObject.Properties[2] := nil;
      MainForm.BrushGameObject.Properties[3] := nil;
      MainForm.BrushGameObject.Properties[4] := nil;
      MainForm.BrushGameObject.Properties[5] := nil;
      MainForm.BrushGameObject.Properties[6] := nil;
      MainForm.BrushGameObject.Player := Player;
      gProject.EditManager.GameObjectCount := BrushSizeGameObject.Value;
      gProject.EditManager.GameObjectRadius := AreaGameObjectSize.Value;
      gProject.EditManager.BrushGameObject := MainForm.BrushGameObject;
    end;
  end;
  CorrectMainFormMenu(Sender);
end;

function TPaletteForm.GetGameObjectItem: TXObjectItem;
var
  Player: TXPlayer;
begin
  Player := GetGameObjectPlayer;
  if Player <> nil then
    Result := Player.Race.GetObjectItemByBaseName(GetGameObjectBaseName)
  else
    Result := nil;
end;

function TPaletteForm.GetGameObjectBaseName: string;
var
  Nodes: TList;
begin
  Nodes := TList.Create;
  TreeViewGameObject.GetSelections(Nodes);
  if Nodes.Count > 0 then
    Result := TTreeNode(Nodes[0]).Text;
  Nodes.Free;
end;

function TPaletteForm.GetGameObjectPlayerName: string;
begin
  Result := PlayersBox.Text;
end;

function TPaletteForm.GetGameObjectPlayer: TXPlayer;
begin
  if gProject <> nil then
    Result := gProject.Players.PlayerByName[GetGameObjectPlayerName]
  else
    Result := nil;
end;

procedure TPaletteForm.SelectionBrushButtonClick(Sender: TObject);
begin
  if (gProject.EditManager.EditBrushType = mbtNone) and (PaletteComboBox.ItemIndex = ConstructorPanelDock.Tag) then
  begin
    gProject.EditManager.SetEditBrushType(mbtConstructor);
    SelectionBrushButton.Down := False;
  end
  else if (gProject.EditManager.EditBrushType = mbtNone) and not SelectionBrushButton.Down then
    SelectionBrushButton.Down := True;
  if SelectionBrushButton.Down then
  begin
    gProject.EditManager.SetEditBrushType(mbtNone);
    MainForm.ToolsSelectionBrushSpaceItem.Checked := True;
    RadioButtonColorNone.Checked := True;
  end
  else
    MainForm.ToolsSelectionBrushSpaceItem.Checked := False;
  if SelectionBrushButton.Down then
    BrushesComboBox.ItemIndex := 0;
end;

procedure TPaletteForm.TreeViewCollisionChange(Sender: TObject; Node: TTreeNode);
begin
  if (gProject <> nil) and (Node <> nil) then
  begin
    LastTerrainNode := Node;
    if Node.Text = 'Draw' then
    begin
      gProject.EditManager.CollisionBrushMode := mbmNone;
      gProject.EditManager.SetCollision(-1000, -1000, UpDownCollisionTag.Position, TrackBarCollisionRadius.Position,
        CheckBoxCollisionRound.Checked);
      gProject.EditManager.SetEditBrushType(mbtCollision);
      gProject.EditManager.CollisionBrushMode := mbmDraw;
    end
    else if Node.Text = 'Clear' then
    begin
      gProject.EditManager.SetCollision(-1000, -1000, UpDownCollisionTag.Position, TrackBarCollisionRadius.Position,
        CheckBoxCollisionRound.Checked);
      gProject.EditManager.CollisionBrushMode := mbmNone;
      gProject.EditManager.SetEditBrushType(mbtCollision);
      gProject.EditManager.CollisionBrushMode := mbmClear;
    end;
  end;
end;

procedure TPaletteForm.EditCollisionTagChange(Sender: TObject);
begin
  gProject.EditManager.SetCollision(-1000, -1000, UpDownCollisionTag.Position, TrackBarCollisionRadius.Position,
    CheckBoxCollisionRound.Checked);
  gProject.EditManager.ExcludeEditEvent(eetCollisionPaint);
end;

procedure TPaletteForm.TrackBarCollisionRadiusChange(Sender: TObject);
begin
  gProject.EditManager.SetCollision(-1000, -1000, UpDownCollisionTag.Position, TrackBarCollisionRadius.Position,
    CheckBoxCollisionRound.Checked);
  gProject.EditManager.ExcludeEditEvent(eetCollisionPaint);
end;

procedure TPaletteForm.CheckBoxCollisionRoundClick(Sender: TObject);
begin
  gProject.EditManager.SetCollision(-1000, -1000, UpDownCollisionTag.Position, TrackBarCollisionRadius.Position,
    CheckBoxCollisionRound.Checked);
  gProject.EditManager.ExcludeEditEvent(eetCollisionPaint);
end;

procedure TPaletteForm.TreeViewCollisionClick(Sender: TObject);
begin
  gProject.EditManager.SetEditBrushType(mbtCollision);
end;

procedure TPaletteForm.ButtonEditObjectsClick(Sender: TObject);
var
  V: TAffineVector;
  Obj: TXGameObject;
  Block: TXMainWallBlockItem;
begin
  with gProject.WallConstructor do
    if (CurrentCastle <> nil) and (CastlePlayer(CurrentCastle.Name) <> nil) then
      if gProject.WallConstructor.SelectedObject <> nil then
      begin
        Obj := gProject.WallConstructor.SelectedObject;
        SetVector(V, Obj.AbsolutePosition);
        Block := gProject.WallConstructor.Castles.MainWallBlockByCustomName[Obj.CustomName];
        FormEditObject.MainWallBlock := Block;
        FormEditObject.Show;
      end;
end;

procedure TPaletteForm.ButtonNewCastleClick(Sender: TObject);
var
  N: Integer;
  PlayerName, Name: string;
  V: TAffineVector;
begin
  SetVector(V, 0, 0, 0);
  PlayerName := ComboBoxPlayerName.Text;
  if PlayerName = '' then
    with gProject.WallConstructor do
    begin
      Players.Add;
      N := Players.Count - 1;
      while True do
      begin
        Name := Players.Player[Players.Count - 1].Name;
        if Players.PlayerByName[Name] <> Players.Player[Players.Count - 1] then
        begin
          Inc(N);
          Players.Player[Players.Count - 1].Name := 'Player' + IntToStr(N);
          Continue;
        end;
        Break;
      end;
      Players.Player[Players.Count - 1].SetPlayerRace(gProject.Races.RaceByName[ComboBoxRaceName.Text]);
      AddCastle(ComboBoxCastleType.Text);
      Castles.Castle[Castles.Count - 1].PlayerName := Players.Player[Players.Count - 1].Name;
      ComboBoxPlayerName.AddItem(Players.Player[Players.Count - 1].Name, nil);
      ComboBoxPlayerName.ItemIndex := ComboBoxPlayerName.Items.Count - 1;
      ComboBoxRaceName.Enabled := False;
      CurrentCastle := Castles.Castle[Castles.Count - 1];
      DefaultTower := CastleTypes.GetMainWallBlockByName(ComboBoxDefaultTowerType.Text);
      DefaultWall := CastleTypes.GetMainWallBlockByName(ComboBoxDefaultWallType.Text);
      DefaultGates := CastleTypes.GetMainWallBlockByName(ComboBoxDefaultGatesType.Text);
      CurrentCastle.Name := ComboBoxCastleType.Text;
    end
  else
    with gProject.WallConstructor do
    begin
      AddCastle(ComboBoxCastleType.Text);
      Castles.Castle[Castles.Count - 1].PlayerName := ComboBoxPlayerName.Text;
      case RadioGroupConstructorMode.ItemIndex of
        0: gProject.WallConstructor.ConstructorMode := cmTowers;
        1: gProject.WallConstructor.ConstructorMode := cmGates;
      end;
      ResetLastTowerPositions;
    end;
  gProject.EditManager.SetEditBrushType(mbtConstructor);
  ComboBoxCastleType.Enabled := False;
  gProject.WallConstructor.ResetLastTowerPositions;
end;

procedure TPaletteForm.ButtonAddWallClick(Sender: TObject);
var
  OldModifyPosition: Boolean;
begin
  with gProject.WallConstructor do
  begin
    OldModifyPosition := ModifyPosition;
    ModifyPosition := False;
    if SelectionCount = 2 then
      AddTower(Position[0], Position[2], True);
    ModifyPosition := OldModifyPosition;
  end;
end;

procedure TPaletteForm.ComboBoxCastleTypeChange(Sender: TObject);
var
  I: Integer;
  CastleItem: TXCastleItem;
begin
  with gProject.WallConstructor.CastleTypes do
    CastleItem := CastleByName[ComboBoxCastleType.Items[ComboBoxCastleType.ItemIndex]];
  ComboBoxDefaultTowerType.Clear;
  ComboBoxDefaultWallType.Clear;
  ComboBoxDefaultGatesType.Clear;
  if CastleItem <> nil then
  begin
    for I := 0 to CastleItem.MainWallBlocks.Count - 1 do
      if CastleItem.MainWallBlock[I].BlockType = btTower then
        if CastleItem.MainWallBlock[I].Independent = True then
          ComboBoxDefaultTowerType.AddItem(CastleItem.MainWallBlock[I].Name, nil);
    ComboBoxDefaultTowerType.ItemIndex := 0;
    for I := 0 to CastleItem.MainWallBlocks.Count - 1 do
      if CastleItem.MainWallBlock[I].BlockType = btWall then
        if CastleItem.MainWallBlock[I].Independent = True then
          ComboBoxDefaultWallType.AddItem(CastleItem.MainWallBlock[I].Name, nil);
    ComboBoxDefaultWallType.ItemIndex := 0;
    for I := 0 to CastleItem.MainWallBlocks.Count - 1 do
      if CastleItem.MainWallBlock[I].BlockType = btGates then
        if CastleItem.MainWallBlock[I].Independent = True then
          ComboBoxDefaultGatesType.AddItem(CastleItem.MainWallBlock[I].Name, nil);
    ComboBoxDefaultGatesType.ItemIndex := 0;
    RadioGroupConstructorMode.ItemIndex := 0;
    with gProject.WallConstructor do
      CastleType := CastleTypes.CastleByName[ComboBoxCastleType.Text];
    ComboBoxDefaultTowerTypeChange(nil);
    ComboBoxDefaultWallTypeChange(nil);
    ComboBoxDefaultGatesTypeChange(nil);
    CheckBoxAddWalls.Checked := True;
    CheckBoxModifyPosition.Checked := True;
  end;
end;

procedure TPaletteForm.ComboBoxDefaultTowerTypeChange(Sender: TObject);
begin
  with gProject.WallConstructor do
    DefaultTower := CastleType.GetMainWallBlockByName(ComboBoxDefaultTowerType.Text);
end;

procedure TPaletteForm.ComboBoxDefaultWallTypeChange(Sender: TObject);
begin
  with gProject.WallConstructor do
    DefaultWall := CastleType.GetMainWallBlockByName(ComboBoxDefaultWallType.Text);
end;

procedure TPaletteForm.ComboBoxDefaultGatesTypeChange(Sender: TObject);
begin
  with gProject.WallConstructor do
    DefaultGates := CastleType.GetMainWallBlockByName(ComboBoxDefaultGatesType.Text);
end;

procedure TPaletteForm.RadioGroupConstructorModeClick(Sender: TObject);
begin
  case RadioGroupConstructorMode.ItemIndex of
    0: gProject.WallConstructor.ConstructorMode := cmTowers;
    1: gProject.WallConstructor.ConstructorMode := cmGates;
  end;
end;

procedure TPaletteForm.CheckBoxAddWallsClick(Sender: TObject);
begin
  gProject.WallConstructor.AddWalls := CheckBoxAddWalls.Checked;
end;

procedure TPaletteForm.EditRelativeObjectAngleChange(Sender: TObject);
var
  Code: Integer;
  Angle: Single;
begin
  Val(EditRelativeObjectAngle.Text, Angle, Code);
  if Code = 0 then
  begin
    gProject.WallConstructor.UseObjectAngle := True;
    gProject.WallConstructor.ObjectAngle := Angle;
  end
  else
    gProject.WallConstructor.UseObjectAngle := True;
end;

procedure TPaletteForm.EditRelativeWallAngleChange(Sender: TObject);
var
  Code: Integer;
  Angle: Single;
begin
  Val(EditRelativeWallAngle.Text, Angle, Code);
  if Code = 0 then
  begin
    gProject.WallConstructor.UseWallAngle := True;
    gProject.WallConstructor.WallAngle := Angle;
  end
  else
    gProject.WallConstructor.UseWallAngle := False;
end;

procedure TPaletteForm.ButtonDeleteObjectClick(Sender: TObject);
var
  V: TAffineVector;
  Obj: TXGameObject;
  Block, NextBlock: TXMainWallBlockItem;
begin
  if gProject.WallConstructor.CurrentCastle <> nil then
  begin
    with gProject.WallConstructor do
      if CastlePlayer(CurrentCastle.Name) = nil then
      begin
        CurrentCastle.Destroy;
        Exit;
      end;
    Obj := gProject.WallConstructor.SelectedObject;
    if Obj is TXGameObject then
    begin
      SetVector(V, Obj.AbsolutePosition);
      Block := gProject.WallConstructor.Castles.MainWallBlockByCustomName[Obj.CustomName];
      if Block <> nil then
      begin
        while (Block.PreviousBlock <> nil) and (Block.PreviousBlock.BlockType = Block.BlockType) do
          Block := Block.PreviousBlock;
        while Block <> nil do
        begin
          NextBlock := Block.NextBlock;
          Obj := gProject.WallConstructor.GetGameObjectByWallBlock(Block);
          if NextBlock <> nil then
            NextBlock.PreviousBlock := nil;
          if Obj <> nil then
            Obj.Destroy;
          Block.Destroy;
          Block := NextBlock;
        end;
      end;
      gProject.WallConstructor.ResetLastTowerPositions;
    end;
  end;
end;

procedure TPaletteForm.CheckBoxModifyPositionClick(Sender: TObject);
begin
  gProject.WallConstructor.ModifyPosition := CheckBoxModifyPosition.Checked;
end;

procedure TPaletteForm.ComboBoxPlayerNameChange(Sender: TObject);
begin
  if ComboBoxPlayerName.Text = '' then
  begin
    ComboBoxRaceName.ItemIndex := 0;
    ComboBoxRaceName.Enabled := True;
    ComboBoxRaceNameChange(nil);
    ComboBoxCastleTypeChange(nil);
    ComboBoxCastleType.Enabled := True;
  end
  else
  begin
    if gProject.Players.PlayerByName[ComboBoxPlayerName.Text] = nil then
    begin
      BuildConstructorPalette(Sender);
      Exit;
    end;
    ComboBoxRaceName.Text := gProject.Players.PlayerByName[ComboBoxPlayerName.Text].Race.Name;
    ComboBoxCastleType.Text := gProject.WallConstructor.Castles.CastleByPlayerName[ComboBoxPlayerName.Text].Name;
    ComboBoxRaceNameChange(nil);
    ComboBoxCastleTypeChange(nil);
    ComboBoxRaceName.Enabled := False;
    with gProject.WallConstructor do
    begin
      CurrentCastle := Castles.CastleByName[ComboBoxCastleType.Text];
      DefaultTower := CurrentCastleType.GetMainWallBlockByName(ComboBoxDefaultTowerType.Text);
      DefaultGates := CurrentCastleType.GetMainWallBlockByName(ComboBoxDefaultGatesType.Text);
      DefaultWall := CurrentCastleType.GetMainWallBlockByName(ComboBoxDefaultWallType.Text);
    end;
    ComboBoxCastleType.Enabled := False;
  end;
  gProject.WallConstructor.ResetLastTowerPositions;
  gProject.WallConstructor.CurrentCastle :=
    gProject.WallConstructor.Castles.CastleByPlayerName[ComboBoxPlayerName.Text];
end;

procedure TPaletteForm.ComboBoxRaceNameChange(Sender: TObject);
var
  I: Integer;
  CastleItem: TXCastleItem;
  Name: string;
  CastleTypes: TXCastleCollection;
begin
  ComboBoxCastleType.Clear;
  if ComboBoxPlayerName.ItemIndex > 0 then
    ComboBoxRaceName.ItemIndex := ComboBoxRaceName.Items.IndexOf(
      gProject.Players.PlayerByName[ComboBoxPlayerName.Text].Race.Name);
  CastleTypes := gProject.WallConstructor.CastleTypes;
  for I := 0 to CastleTypes.Count - 1 do
    if CastleTypes.Castle[I].RaceName = ComboBoxRaceName.Text then
      ComboBoxCastleType.AddItem(CastleTypes.Castle[I].Name, nil);
  if ComboBoxCastleType.Items.Count > 0 then
    if ComboBoxPlayerName.Text <> '' then
    begin
      Name := gProject.WallConstructor.Castles.CastleByPlayerName[ComboBoxPlayerName.Text].Name;
      ComboBoxCastleType.ItemIndex := ComboBoxCastleType.Items.IndexOf(Name);
    end
    else
      ComboBoxCastleType.ItemIndex := 0;
  ComboBoxDefaultTowerType.Clear;
  with gProject.WallConstructor.CastleTypes do
    CastleItem := CastleByName[ComboBoxCastleType.Items[ComboBoxCastleType.ItemIndex]];
  ComboBoxDefaultWallType.Clear;
  ComboBoxDefaultGatesType.Clear;
  for I := 0 to CastleItem.MainWallBlocks.Count - 1 do
    if CastleItem.MainWallBlock[I].BlockType = btTower then
      ComboBoxDefaultTowerType.AddItem(CastleItem.MainWallBlock[I].Name, nil);
  ComboBoxDefaultTowerType.ItemIndex := 0;
  for I := 0 to CastleItem.MainWallBlocks.Count - 1 do
    if CastleItem.MainWallBlock[I].BlockType = btWall then
      ComboBoxDefaultWallType.AddItem(CastleItem.MainWallBlock[I].Name, nil);
  ComboBoxDefaultWallType.ItemIndex := 0;
  for I := 0 to CastleItem.MainWallBlocks.Count - 1 do
    if CastleItem.MainWallBlock[I].BlockType = btGates then
      ComboBoxDefaultGatesType.AddItem(CastleItem.MainWallBlock[I].Name, nil);
  ComboBoxDefaultGatesType.ItemIndex := 0;
  RadioGroupConstructorMode.ItemIndex := 0;
  with gProject.WallConstructor do
    CastleType := CastleTypes.CastleByName[ComboBoxCastleType.Text];
  ComboBoxDefaultTowerTypeChange(nil);
  ComboBoxDefaultWallTypeChange(nil);
  ComboBoxDefaultGatesTypeChange(nil);
  CheckBoxAddWalls.Checked := True;
  CheckBoxModifyPosition.Checked := True;
  EditRelativeObjectAngle.Text := '';
  EditRelativeWallAngle.Text := '';
  with gProject.WallConstructor do
  begin
    UseObjectAngle := False;
    ObjectAngle := 0;
    UseWallAngle := False;
    WallAngle := 0;
  end;
end;

procedure TPaletteForm.TreeViewDecalsChange(Sender: TObject; Node: TTreeNode);
var
  Decal: TXDecal;
  W, H: Single;
begin
  Decal := gProject.Map.DecalManager.Collection.Decal[Node.Text];
  if Decal <> nil then
  begin
    W := Decal.Width;
    H := Decal.Height;
    with gProject.EditManager.DecalPaint do
    begin
      Name := Node.Text;
      Angle := 0;
      Width := W;
      Height := H;
    end;
    gProject.EditManager.SetEditBrushType(mbtDecal);
  end;
end;

procedure TPaletteForm.BuildSelectionPalette(Sender: TObject);
var
  I: Integer;
begin
  CheckListBoxSelectPlayers.Clear;
  CheckListBoxSelectPlayers.Items.BeginUpdate;
  for I := 0 to gProject.Players.Count - 1 do
  begin
    CheckListBoxSelectPlayers.Items.Add(gProject.Players.Player[I].Name);
    CheckListBoxSelectPlayers.Checked[I] := gProject.Players.Player[I].Selectable;
  end;
  CheckListBoxSelectPlayers.Items.EndUpdate;
  if CheckBoxSelectionAutoRefresh.Checked then
    SpeedButtonSelectRefresh.Click;
end;

procedure TPaletteForm.BuildPatternPalette(Sender: TObject);
var
  I: Integer;
  Node: TTreeNode;
begin
  if (gProject <> nil) and (gProject.Resource <> nil) then
  begin
    TreeViewPatterns.Items.Clear;
    Node := TreeViewPatterns.Items.Add(nil, 'Pattern Mask');
    TreeViewPatterns.Items.AddChild(Node, 'Draw');
    TreeViewPatterns.Items.AddChild(Node, 'Clear');
    TreeViewPatterns.Items.AddChild(Node, 'Fill');
    Node := TreeViewPatterns.Items.Add(nil, 'Patterns');
    for I := 0 to gProject.Resource.PatternCollection.Count - 1 do
      TreeViewPatterns.Items.AddChild(Node, gProject.Resource.PatternCollection.Pattern[I].Name);
  end;
end;

procedure TPaletteForm.CheckListBoxSelectPlayersClickCheck(Sender: TObject);
var
  Player: TXPlayer;
begin
  if CheckListBoxSelectPlayers.ItemIndex >= 0 then
  begin
    Player := gProject.Players.PlayerByName[CheckListBoxSelectPlayers.Items[CheckListBoxSelectPlayers.ItemIndex]];
    if Player <> nil then
      Player.Selectable := CheckListBoxSelectPlayers.Checked[CheckListBoxSelectPlayers.ItemIndex];
  end;
end;

procedure TPaletteForm.CheckListBoxSelectedGameObjectsClickCheck(Sender: TObject);
begin
  if (CheckListBoxSelectedGameObjects.ItemIndex >= 0) and
    ((CheckListBoxSelectedGameObjects.Items.Objects[CheckListBoxSelectedGameObjects.ItemIndex] is TXGameObject) or
    (CheckListBoxSelectedGameObjects.Items.Objects[CheckListBoxSelectedGameObjects.ItemIndex] is TXDecal)) then
  begin
    if CheckListBoxSelectedGameObjects.Checked[CheckListBoxSelectedGameObjects.ItemIndex] then
      gProject.EditManager.PickedObjects.PickObject(
        CheckListBoxSelectedGameObjects.Items.Objects[CheckListBoxSelectedGameObjects.ItemIndex])
    else
      gProject.EditManager.PickedObjects.UnpickObject(
        CheckListBoxSelectedGameObjects.Items.Objects[CheckListBoxSelectedGameObjects.ItemIndex]);
    gProject.EditManager.UpdatePicked;
  end;
end;

procedure TPaletteForm.CheckListBoxSelectedGameObjectsDblClick(Sender: TObject);
begin
  if CheckListBoxSelectedGameObjects.ItemIndex >= 0 then
  begin
    if CheckListBoxSelectedGameObjects.Items.Objects[CheckListBoxSelectedGameObjects.ItemIndex] is TXGameObject then
    begin
      gProject.Camera.TargetObject.Position.SetAsVector(TXGameObject(
        CheckListBoxSelectedGameObjects.Items.Objects[CheckListBoxSelectedGameObjects.ItemIndex]).Position.AsVector);
      gProject.Viewer.Invalidate;
    end;
    if CheckListBoxSelectedGameObjects.Items.Objects[CheckListBoxSelectedGameObjects.ItemIndex] is TXDecal then
    begin
      gProject.Camera.TargetObject.Position.SetAsVector(TXDecal(
        CheckListBoxSelectedGameObjects.Items.Objects[CheckListBoxSelectedGameObjects.ItemIndex]).Position.AsVector);
      gProject.Viewer.Invalidate;
    end;
  end;
end;

procedure TPaletteForm.SpeedButtonSelectRefreshClick(Sender: TObject);
var
  I: Integer;
begin
  CheckListBoxSelectedGameObjects.Clear;
  CheckListBoxSelectedGameObjects.Items.BeginUpdate;
  for I := 0 to gProject.SpacePartition.Count - 1 do
    if gProject.SpacePartition.Get(I) is TXGameObject then
    begin
      if TXGameObject(gProject.SpacePartition.Get(I)).Picked then
      begin
        CheckListBoxSelectedGameObjects.AddItem('G: ' + TXGameObject(gProject.SpacePartition.Get(I)).BaseName + '  [' +
          TXGameObject(gProject.SpacePartition.Get(I)).CustomName + ']', gProject.SpacePartition.Get(I));
        CheckListBoxSelectedGameObjects.Checked[CheckListBoxSelectedGameObjects.Count - 1] :=
          TXGameObject(gProject.SpacePartition.Get(I)).Picked;
      end;
    end
    else if gProject.SpacePartition.Get(I) is TXDecal then
      if TXDecal(gProject.SpacePartition.Get(I)).Selected then
      begin
        CheckListBoxSelectedGameObjects.AddItem('D: ' + TXDecal(gProject.SpacePartition.Get(I)).Name,
          gProject.SpacePartition.Get(I));
        CheckListBoxSelectedGameObjects.Checked[CheckListBoxSelectedGameObjects.Count - 1] :=
          TXDecal(gProject.SpacePartition.Get(I)).Selected;
      end;
  CheckListBoxSelectedGameObjects.Items.EndUpdate;
  SpeedButtonSelectRefresh.Caption := 'Refresh (' + IntToStr(CheckListBoxSelectedGameObjects.Count) + ')';
end;

procedure TPaletteForm.PanelStartDock(Sender: TObject; var DragObject: TDragDockObject);
begin
  DragObject := TDragDockObject.Create(TControl(Sender).Parent);
end;

procedure TPaletteForm.FormDockDrop(Sender: TObject; Source: TDragDockObject; X, Y: Integer);
begin
  Source.Control.Align := alClient;
  PaletteComboBox.ItemIndex := Source.Control.Tag;
end;

procedure TPaletteForm.SpeedButtonSelectAllClick(Sender: TObject);
var
  I: Integer;
begin
  CheckListBoxSelectedGameObjects.Items.BeginUpdate;
  for I := 0 to CheckListBoxSelectedGameObjects.Count - 1 do
    if (CheckListBoxSelectedGameObjects.SelCount <= 1) or CheckListBoxSelectedGameObjects.Selected[I] then
    begin
      CheckListBoxSelectedGameObjects.Checked[I] := True;
      CheckListBoxSelectedGameObjects.ItemIndex := I;
      CheckListBoxSelectedGameObjectsClickCheck(CheckListBoxSelectedGameObjects);
    end;
  CheckListBoxSelectedGameObjects.Items.EndUpdate;
end;

procedure TPaletteForm.SpeedButtonDeselectAllClick(Sender: TObject);
var
  I: Integer;
begin
  CheckListBoxSelectedGameObjects.Items.BeginUpdate;
  for I := 0 to CheckListBoxSelectedGameObjects.Count - 1 do
    if (CheckListBoxSelectedGameObjects.SelCount <= 1) or CheckListBoxSelectedGameObjects.Selected[I] then
    begin
      CheckListBoxSelectedGameObjects.Checked[I] := False;
      CheckListBoxSelectedGameObjects.ItemIndex := I;
      CheckListBoxSelectedGameObjectsClickCheck(CheckListBoxSelectedGameObjects);
    end;
  CheckListBoxSelectedGameObjects.Items.EndUpdate;
end;

procedure TPaletteForm.SpeedButtonInverSelectionClick(Sender: TObject);
var
  I: Integer;
begin
  CheckListBoxSelectedGameObjects.Items.BeginUpdate;
  for I := 0 to CheckListBoxSelectedGameObjects.Count - 1 do
    if (CheckListBoxSelectedGameObjects.SelCount <= 1) or CheckListBoxSelectedGameObjects.Selected[I] then
    begin
      CheckListBoxSelectedGameObjects.Checked[I] := not CheckListBoxSelectedGameObjects.Checked[I];
      CheckListBoxSelectedGameObjects.ItemIndex := I;
      CheckListBoxSelectedGameObjectsClickCheck(CheckListBoxSelectedGameObjects);
    end;
  CheckListBoxSelectedGameObjects.Items.EndUpdate;
end;

procedure TPaletteForm.ButtonExportClick(Sender: TObject);
var
  Stream: TStream;
begin
  if SaveDialog.Execute then
    if FileCreateValid(SaveDialog.FileName) then
    begin
      Stream := CreateFileStream(SaveDialog.FileName, fmCreate);
      try
        gProject.WallConstructor.SaveToBinStream(Stream);
      finally
        Stream.Free;
      end;
    end;
end;

procedure TPaletteForm.ButtonImportClick(Sender: TObject);
var
  Stream: TStream;
begin
  if OpenDialog.Execute then
    if FileStreamExists(OpenDialog.FileName) then
    begin
      Stream := CreateFileStream(OpenDialog.FileName, fmShareDenyWrite);
      try
        gProject.WallConstructor.LoadFromBinStream(Stream);
      finally
        Stream.Free;
      end;
    end;
end;

procedure TPaletteForm.BrushSizeGameObjectChange(Sender: TObject);
begin
  gProject.EditManager.GameObjectCount := BrushSizeGameObject.Value;
  CorrectMainFormMenu(Sender);
end;

procedure TPaletteForm.AreaGameObjectSizeChange(Sender: TObject);
begin
  gProject.EditManager.GameObjectRadius := AreaGameObjectSize.Value;
  CorrectMainFormMenu(Sender);
end;

procedure TPaletteForm.CheckListBoxSelectedGameObjectsMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  I: Integer;
  S: string;
begin
  if (Shift = [ssCtrl, ssRight]) or (Shift = [ssAlt, ssCtrl, ssRight]) then
    if InputQuery('Get object', 'Object custom name', S) then
    begin
      S := UpperCase(S);
      if Shift = [ssCtrl, ssRight] then
        for I := 0 to CheckListBoxSelectedGameObjects.Count - 1 do
          if Pos(S, UpperCase(CheckListBoxSelectedGameObjects.Items[I])) > 0 then
          begin
            CheckListBoxSelectedGameObjects.ItemIndex := I;
            Exit;
          end;
      if Shift = [ssAlt, ssCtrl, ssRight] then
        for I := 0 to CheckListBoxSelectedGameObjects.Count - 1 do
          CheckListBoxSelectedGameObjects.Checked[I] :=
            Pos(S, UpperCase(CheckListBoxSelectedGameObjects.Items[I])) > 0;
    end;
end;

procedure TPaletteForm.PopUpMenuItemExportCamerasClick(Sender: TObject);
var
  Stream: TStream;
begin
  if SaveDialog.Execute then
  begin
    Stream := CreateFileStream(SaveDialog.FileName, fmCreate);
    try
      gProject.CameraList.SaveToStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TPaletteForm.PopUpMenuItemImportCamerasClick(Sender: TObject);
var
  Stream: TStream;
begin
  if OpenDialog.Execute then
  begin
    Stream := CreateFileStream(OpenDialog.FileName, fmOpenRead);
    try
      gProject.CameraList.LoadFromStream(Stream, True);
      PaletteComboBoxClick(PaletteComboBox);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TPaletteForm.PopUpMenuItemAddImportCamerasClick(Sender: TObject);
var
  Stream: TStream;
begin
  if OpenDialog.Execute then
  begin
    Stream := CreateFileStream(OpenDialog.FileName, fmOpenRead);
    try
      gProject.CameraList.LoadFromStream(Stream, False);
      PaletteComboBoxClick(PaletteComboBox);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TPaletteForm.ButtonCreatePatternClick(Sender: TObject);
var
  Name: string;
  Pattern: TXPattern;
begin
  if gProject.EditManager.SelectionBrushState <> bstNone then
    Exit;
    if InputQuery('Pattern Name', 'Enter a pattern name', Name) then
    begin
      Pattern := gProject.Resource.PatternCollection.Add;
      Pattern.Name := Name;
      Pattern.LoadFromArea(gProject.RenderTree.PatternMask.MinPoint, gProject.RenderTree.PatternMask.MaxPoint);
      if Pattern <> nil then
      begin
        PatternForm.SetPattern(Pattern);
        PatternForm.Show;
      end;
      gProject.Resource.PatternCollection.SaveToFile(gProject.Resource.PatternCollectionFileName);
      BuildPatternPalette(Self);
    end;
end;

procedure TPaletteForm.ButtonDeletePatternClick(Sender: TObject);
var
  I: Integer;
  Node: TTreeNode;
begin
  for I := 0 to TreeViewPatterns.Items.Count - 1 do
    if SameText(TreeViewPatterns.Items[I].Text, 'Patterns') then
    begin
      Node := TreeViewPatterns.Items[I];
      Break;
    end;
  for I := Node.Count - 1 downto 0 do
    if Node.Item[I].Selected then
    begin
      Node.Item[I].Delete;
      gProject.Resource.PatternCollection.Pattern[I].DeleteDataFile;
      gProject.Resource.PatternCollection.Delete(I);
    end;
  gProject.Resource.PatternCollection.SaveToFile(gProject.Resource.PatternCollectionFileName);
end;

procedure TPaletteForm.ButtonSavePatternsClick(Sender: TObject);
begin
  gProject.Resource.PatternCollection.SaveToFile(gProject.Resource.PatternCollectionFileName);
end;

procedure TPaletteForm.TreeViewPatternsDblClick(Sender: TObject);
var
  Pattern: TXPattern;
begin
  Pattern := gProject.Resource.PatternCollection.PatternByName[TreeViewPatterns.Selected.Text];
  if Pattern <> nil then
  begin
    PatternForm.SetPattern(Pattern);
    PatternForm.Show;
  end;
end;

procedure TPaletteForm.TrackBarPatternMaskRadiusChange(Sender: TObject);
begin
  gProject.EditManager.SetPatternMask(-1000, -1000, TrackBarPatternMaskRadius.Position, CheckBoxPatternMaskRound.Checked,
    CheckBoxPatternGroup.Checked);
  gProject.EditManager.ExcludeEditEvent(eetPatternMaskPaint);
end;

procedure TPaletteForm.CheckBoxPatternMaskRoundClick(Sender: TObject);
begin
  gProject.EditManager.SetPatternMask(-1000, -1000, TrackBarPatternMaskRadius.Position, CheckBoxPatternMaskRound.Checked,
    CheckBoxPatternGroup.Checked);
  gProject.EditManager.ExcludeEditEvent(eetPatternMaskPaint);
end;

procedure TPaletteForm.TreeViewPatternsClick(Sender: TObject);
var
  Node: TTreeNode;
begin
  Node := TreeViewPatterns.Selected;
  if (Node <> nil) and (Node.Parent <> nil) and SameText(Node.Parent.Text, 'Pattern Mask') then
  begin
    if SameText(Node.Text, 'Draw') then
    begin
      gProject.EditManager.PatternBrushMode := mbmNone;
      gProject.EditManager.SetPatternMask(-1000, -1000, TrackBarPatternMaskRadius.Position,
        CheckBoxPatternMaskRound.Checked, CheckBoxPatternGroup.Checked);
      gProject.EditManager.SetEditBrushType(mbtPatternMask);
      gProject.EditManager.PatternBrushMode := mbmDraw;
    end
    else if SameText(Node.Text, 'Clear') then
    begin
      gProject.EditManager.PatternBrushMode := mbmNone;
      gProject.EditManager.SetPatternMask(-1000, -1000, TrackBarPatternMaskRadius.Position,
        CheckBoxPatternMaskRound.Checked, CheckBoxPatternGroup.Checked);
      gProject.EditManager.SetEditBrushType(mbtPatternMask);
      gProject.EditManager.PatternBrushMode := mbmClear;
    end
    else if SameText(Node.Text, 'Fill') then
    begin
      gProject.EditManager.PatternBrushMode := mbmNone;
      gProject.EditManager.SetPatternMask(-1000, -1000, TrackBarPatternMaskRadius.Position,
        CheckBoxPatternMaskRound.Checked, CheckBoxPatternGroup.Checked);
      gProject.EditManager.SetEditBrushType(mbtPatternMask);
      gProject.EditManager.PatternBrushMode := mbmFill;
    end;
    SelectionBrushButton.Down := False;
  end
  else if Node <> nil then
  begin
    gProject.EditManager.SetEditBrushType(mbtPattern);
    with gProject.EditManager.PatternPaint do
      Name := Node.Text;
    SelectionBrushButton.Down := False;
  end;
end;

procedure TPaletteForm.ButtonDestroyStructuresClick(Sender: TObject);
begin
  gProject.WallConstructor.Castles.Clear;
  RefreshConstructorPanel;
end;

procedure TPaletteForm.CheckBoxPatternGroupClick(Sender: TObject);
begin
  gProject.EditManager.SetPatternMask(-1000, -1000, TrackBarPatternMaskRadius.Position, CheckBoxPatternMaskRound.Checked,
    CheckBoxPatternGroup.Checked);
  gProject.EditManager.ExcludeEditEvent(eetPatternMaskPaint);
end;

procedure TPaletteForm.CheckBoxColorSmoothClick(Sender: TObject);
begin
  with gProject.EditManager.ColorPaint do
    Smooth := CheckBoxColorSmooth.Checked;
end;

procedure TPaletteForm.RadioButtonColorClick(Sender: TObject);
begin
  with gProject.EditManager.ColorPaint do
    if RadioButtonColorNone.Checked then
      Mode := mbcoNone
    else if RadioButtonColorReplace.Checked then
      Mode := mbcoReplace
    else if RadioButtonColorAdd.Checked then
      Mode := mbcoAdd
    else if RadioButtonColorMul.Checked then
      Mode := mbcoMul
    else if RadioButtonColorMix.Checked then
      Mode := mbcoMix
    else if RadioButtonColorClear.Checked then
      Mode := mbcoClear;
  if gProject.EditManager.ColorPaint.Mode = mbcoNone then
  begin
    if (gProject.EditManager.EditBrushType = mbtTexture) or (gProject.EditManager.EditBrushType = mbtColor) then
      gProject.EditManager.SetEditBrushType(mbtNone);
  end
  else
  begin
    TreeViewTerrain.Selected := nil;
    gProject.EditManager.SetEditBrushType(mbtColor);
  end;
  CorrectMainFormMenu(Sender);
end;

procedure TPaletteForm.ColorEditorValueChange(Sender: TObject);
begin
  with gProject.EditManager.ColorPaint do
    Color := FColorEditor.Color;
end;

procedure TPaletteForm.SyncEditManager;
const
  cDecrease1 = 'Decrease 1';
  cDecrease2 = 'Decrease 2';

  function FindTreeNode(const Text: string; TreeView: TTreeView): TTreeNode;
  var
    I: Integer;
  begin
    Result := nil;
    for I := 0 to TreeView.Items.Count - 1 do
      if SameText(Text, TreeView.Items[I].Text) then
      begin
        Result := TreeView.Items[I];
        Break;
      end;
  end;

var
  I: Integer;
  S: string;
  Node: TTreeNode;
begin
  case gProject.EditManager.EditBrushType of
    mbtTexture, mbtColor:
      begin
        PanelsCheck(0);
        TrackBarTerrainRaisingFactor.Position := Round(100 * gProject.EditManager.HeightFactor);
        TrackBarBrushSize.Position := gProject.EditManager.TerrainBrush.Size;
        CheckBoxRounding.Checked := gProject.EditManager.TerrainBrush.Round;
        CheckBoxColorSmooth.Checked := gProject.EditManager.ColorPaint.Smooth;
        RadioButtonColorNone.Checked := False;
        RadioButtonColorReplace.Checked := False;
        RadioButtonColorAdd.Checked := False;
        RadioButtonColorMul.Checked := False;
        RadioButtonColorMix.Checked := False;
        RadioButtonColorClear.Checked := False;
        case gProject.EditManager.ColorPaint.Mode of
          mbcoNone: RadioButtonColorNone.Checked := True;
          mbcoReplace: RadioButtonColorReplace.Checked := True;
          mbcoAdd: RadioButtonColorAdd.Checked := True;
          mbcoMul: RadioButtonColorMul.Checked := True;
          mbcoMix: RadioButtonColorMix.Checked := True;
          mbcoClear: RadioButtonColorClear.Checked := True;
        end;
        FColorEditor.Color := gProject.EditManager.ColorPaint.Color;
        if gProject.EditManager.EditBrushType = mbtTexture then
        begin
          if (gProject.EditManager.TerrainBrush.TileBlock >= 0) and
            (gProject.EditManager.TerrainBrush.TileBlock < gProject.Map.SeasonSet.DefaultSeason.Count) then
            S := gProject.Map.SeasonSet.DefaultSeason.TileBlock[gProject.EditManager.TerrainBrush.TileBlock].TileBlockName
          else
            S := '';
          Node := FindTreeNode(S, TreeViewTerrain);
          if Node <> nil then
            TreeViewTerrain.Selected := Node;
          if gProject.EditManager.TerrainBrush.WaterBlock = 0 then
          begin
            Node := FindTreeNode('Water', TreeViewTerrain);
            if Node <> nil then
              TreeViewTerrain.Selected := Node;
            if gProject.EditManager.TerrainBrush.Level = 1 then
            begin
              Node := FindTreeNode(cDecrease1, TreeViewTerrain);
              if Node <> nil then
                TreeViewTerrain.Selected := Node;
            end
            else if gProject.EditManager.TerrainBrush.Level = 0 then
            begin
              Node := FindTreeNode(cDecrease2, TreeViewTerrain);
              if Node <> nil then
                TreeViewTerrain.Selected := Node;
            end;
          end
          else if (gProject.EditManager.TerrainBrush.CliffBlock >= 0) and
            (gProject.EditManager.TerrainBrush.CliffBlock < gProject.Map.SeasonSet.DefaultSeason.Count) then
          begin
            if gProject.EditManager.TerrainBrush.Level = 0 then
            begin
              Node := FindTreeNode(cDecrease2, TreeViewTerrain);
              if Node <> nil then
                TreeViewTerrain.Selected := Node;
            end
            else if gProject.EditManager.TerrainBrush.Level = 1 then
            begin
              Node := FindTreeNode(cDecrease1, TreeViewTerrain);
              if Node <> nil then
                TreeViewTerrain.Selected := Node;
            end
            else if gProject.EditManager.TerrainBrush.Level = 2 then
            begin
              Node := FindTreeNode('Same level', TreeViewTerrain);
              if Node <> nil then
                TreeViewTerrain.Selected := Node;
            end
            else if gProject.EditManager.TerrainBrush.Level = 4 then
            begin
              Node := FindTreeNode('Increase 2', TreeViewTerrain);
              if Node <> nil then
                TreeViewTerrain.Selected := Node;
            end
            else if gProject.EditManager.TerrainBrush.Level = 3 then
            begin
              Node := FindTreeNode('Increase 1', TreeViewTerrain);
              if Node <> nil then
                TreeViewTerrain.Selected := Node;
            end
            else if gProject.EditManager.TerrainBrush.Ramp then
            begin
              Node := FindTreeNode('Ramp', TreeViewTerrain);
              if Node <> nil then
                TreeViewTerrain.Selected := Node;
            end;
          end;
        end;
      end;
    mbtHeight:
      begin
        PanelsCheck(0);
        Node := nil;
        case gProject.EditManager.HeightBrushMode of
          hbmRaise: Node := FindTreeNode('Raise', TreeViewTerrain);
          hbmLower: Node := FindTreeNode('Lower', TreeViewTerrain);
          hbmSmooth: Node := FindTreeNode('Smooth', TreeViewTerrain);
          hbmPlateau: Node := FindTreeNode('Plateau', TreeViewTerrain);
          hbmRandom: Node := FindTreeNode('Random', TreeViewTerrain);
        end;
        if Node <> nil then
          TreeViewTerrain.Selected := Node;
        TrackBarTerrainRaisingFactor.Position := Round(100 * gProject.EditManager.HeightFactor);
        TrackBarBrushSize.Position := gProject.EditManager.TerrainBrush.Size;
        CheckBoxRounding.Checked := gProject.EditManager.TerrainBrush.Round;
      end;
    mbtDecal:
      begin
        I := gProject.Map.DecalManager.Collection.GetIndexByName(gProject.EditManager.DecalPaint.Name);
        if (I >= 0) and (I < TreeViewDecals.Items.Count - 1) then
        begin
          PanelsCheck(4);
          TreeViewDecals.Selected := TreeViewDecals.Items[I + 1];
        end;
      end;
    mbtPattern:
      begin
        I := gProject.Resource.PatternCollection.GetIndexByName(gProject.EditManager.PatternPaint.Name);
        if (I >= 0) and (I < TreeViewPatterns.Items.Count - 5) then
        begin
          PanelsCheck(7);
          TreeViewPatterns.Selected := TreeViewPatterns.Items[I + 5];
        end;
      end;
    mbtGameObject:
      begin
        PanelsCheck(1);
        PlayersBox.ItemIndex := gProject.EditManager.EventGameObject.Player.PlayerIndex;
        Node := FindTreeNode(gProject.EditManager.EventGameObject.BaseName, TreeViewGameObject);
        if Node <> nil then
          TreeViewGameObject.Selected := Node;
        BrushSizeGameObject.Value := gProject.EditManager.GameObjectCount;
        AreaGameObjectSize.Value := Round(gProject.EditManager.GameObjectRadius);
      end;
  end;
end;

procedure TPaletteForm.BrushesComboBoxUpdate;
var
  Data: TXBrushData;
  Index, I: Integer;
begin
  Index := BrushesComboBox.ItemIndex;
  BrushesComboBox.OnClick := nil;
  BrushesComboBox.Items.Clear;
  BrushesComboBox.Items.Add('');
  for I := 0 to gProject.EditManager.NumBrushDataList - 1 do
  begin
    Data := gProject.EditManager.BrushDataList[I];
    BrushesComboBox.Items.Add(Data.Name);
  end;
  BrushesComboBox.ItemIndex := Index;
  BrushesComboBox.OnClick := BrushesComboBoxClick;
end;

procedure TPaletteForm.BrushesComboBoxIndex(Index: Integer);
begin
  BrushesComboBox.OnClick := nil;
  BrushesComboBox.ItemIndex := Index;
  BrushesComboBox.OnClick := BrushesComboBoxClick;
end;

procedure TPaletteForm.BrushesAddSpeedButtonClick(Sender: TObject);
var
  Name: string;
begin
  case gProject.EditManager.EditBrushType of
    mbtTexture: Name := 'mbtTexture';
    mbtColor: Name := 'mbtColor';
    mbtHeight: Name := 'mbtHeight';
    mbtDecal: Name := 'mbtDecal';
    mbtPattern: Name := 'mbtPattern';
    mbtGameObject: Name := 'mbtGameObject';
  else
    Name := '';
  end;
  if Name <> '' then
  begin
    Name := Name + IntToStr(BrushesComboBox.Items.Count - 1);
    if InputQuery('Add brush', 'Brush name', Name) then
    begin
      gProject.EditManager.AddBrushDataList(Name);
      BrushesComboBoxUpdate;
      BrushesComboBoxIndex(BrushesComboBox.Items.Count - 1);
    end;
  end;
end;

procedure TPaletteForm.BrushesDelSpeedButtonClick(Sender: TObject);
var
  Index: Integer;
begin
  Index := BrushesComboBox.ItemIndex - 1;
  if (Index >= 0) and (Index < gProject.EditManager.NumBrushDataList) then
    if MessageDlg('Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      gProject.EditManager.DelBrushDataList(Index);
      BrushesComboBoxUpdate;
    end;
end;

procedure TPaletteForm.BrushesComboBoxClick(Sender: TObject);
var
  Index: Integer;
begin
  Index := BrushesComboBox.ItemIndex - 1;
  if (Index >= 0) and (Index < gProject.EditManager.NumBrushDataList) then
    if gProject.EditManager.RestoreBrushDataList(Index) then
      SyncEditManager;
end;

initialization

finalization
  ReleasePaletteForm;

end.
