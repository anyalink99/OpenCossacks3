unit frmPalette;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TPaletteForm.FormResize(Sender: TObject); {@00707FF8}
begin
end;

procedure TPaletteForm.FormClose(Sender: TObject; var Action: TCloseAction); {@00707FFC}
begin
end;

procedure TPaletteForm.CreateCameraButtonClick(Sender: TObject); {@0070801C}
begin
end;

procedure TPaletteForm.CameraListBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); {@00708114}
begin
end;

procedure TPaletteForm.DeleteCameraClick(Sender: TObject); {@00708238}
begin
end;

procedure TPaletteForm.DuplicateCameraClick(Sender: TObject); {@00708350}
begin
end;

procedure TPaletteForm.ViewCameraClick(Sender: TObject); {@00708504}
begin
end;

procedure TPaletteForm.SortbyNameClick(Sender: TObject); {@007085E8}
begin
end;

procedure TPaletteForm.ViewSelectedCameraButtonClick(Sender: TObject); {@00708618}
begin
end;

procedure TPaletteForm.EditCameraPropertiesClick(Sender: TObject); {@00708620}
begin
end;

procedure TPaletteForm.RenameCameraClick(Sender: TObject); {@0070868C}
begin
end;

procedure TPaletteForm.SetCameraToCurViewButtonClick(Sender: TObject); {@00708694}
begin
end;

procedure TPaletteForm.PaletteComboBoxClick(Sender: TObject); {@0070892C}
begin
end;

procedure TPaletteForm.TreeViewTerrainChange(Sender: TObject; Node: TTreeNode); {@00708CCC}
begin
end;

procedure TPaletteForm.TrackBarTerrainRaisingFactorChange(Sender: TObject); {@00709920}
begin
end;

procedure TPaletteForm.TrackBarBrushSizeChange(Sender: TObject); {@00709950}
begin
end;

procedure TPaletteForm.CheckBoxRoundingClick(Sender: TObject); {@0070998C}
begin
end;

procedure TPaletteForm.FormCreate(Sender: TObject); {@0070A164}
begin
end;

procedure TPaletteForm.CameraListBoxDblClick(Sender: TObject); {@007081CC}
begin
end;

procedure TPaletteForm.PlayersBoxChange(Sender: TObject); {@0070A240}
begin
end;

procedure TPaletteForm.TreeViewGameObjectChange(Sender: TObject; Node: TTreeNode); {@0070A418}
begin
end;

procedure TPaletteForm.SelectionBrushButtonClick(Sender: TObject); {@0070A720}
begin
end;

procedure TPaletteForm.TreeViewCollisionChange(Sender: TObject; Node: TTreeNode); {@0070A814}
begin
end;

procedure TPaletteForm.EditCollisionTagChange(Sender: TObject); {@0070A970}
begin
end;

procedure TPaletteForm.TrackBarCollisionRadiusChange(Sender: TObject); {@0070A9D0}
begin
end;

procedure TPaletteForm.CheckBoxCollisionRoundClick(Sender: TObject); {@0070AA30}
begin
end;

procedure TPaletteForm.TreeViewCollisionClick(Sender: TObject); {@0070AA90}
begin
end;

procedure TPaletteForm.TreeViewDecalsChange(Sender: TObject; Node: TTreeNode); {@0070BC24}
begin
end;

procedure TPaletteForm.CheckBoxSmoothingChangeClick(Sender: TObject); {@0070884C}
begin
end;

procedure TPaletteForm.EditSmoothingTimeChange(Sender: TObject); {@00708898}
begin
end;

procedure TPaletteForm.ButtonEditObjectsClick(Sender: TObject); {@0070AAA4}
begin
end;

procedure TPaletteForm.ButtonNewCastleClick(Sender: TObject); {@0070AB80}
begin
end;

procedure TPaletteForm.ButtonAddWallClick(Sender: TObject); {@0070AEE0}
begin
end;

procedure TPaletteForm.ComboBoxCastleTypeChange(Sender: TObject); {@0070AF14}
begin
end;

procedure TPaletteForm.ComboBoxDefaultTowerTypeChange(Sender: TObject); {@0070B1A4}
begin
end;

procedure TPaletteForm.ComboBoxDefaultWallTypeChange(Sender: TObject); {@0070B208}
begin
end;

procedure TPaletteForm.ComboBoxDefaultGatesTypeChange(Sender: TObject); {@0070B26C}
begin
end;

procedure TPaletteForm.RadioGroupConstructorModeClick(Sender: TObject); {@0070B2D0}
begin
end;

procedure TPaletteForm.CheckBoxAddWallsClick(Sender: TObject); {@0070B30C}
begin
end;

procedure TPaletteForm.EditRelativeObjectAngleChange(Sender: TObject); {@0070B330}
begin
end;

procedure TPaletteForm.EditRelativeWallAngleChange(Sender: TObject); {@0070B3C4}
begin
end;

procedure TPaletteForm.ButtonDeleteObjectClick(Sender: TObject); {@0070B458}
begin
end;

procedure TPaletteForm.CheckBoxModifyPositionClick(Sender: TObject); {@0070B598}
begin
end;

procedure TPaletteForm.ComboBoxPlayerNameChange(Sender: TObject); {@0070B5BC}
begin
end;

procedure TPaletteForm.ComboBoxRaceNameChange(Sender: TObject); {@0070B7F8}
begin
end;

procedure TPaletteForm.CheckListBoxSelectPlayersClickCheck(Sender: TObject); {@0070BEBC}
begin
end;

procedure TPaletteForm.CheckListBoxSelectedGameObjectsClickCheck(Sender: TObject); {@0070BF60}
begin
end;

procedure TPaletteForm.CheckListBoxSelectedGameObjectsDblClick(Sender: TObject); {@0070C074}
begin
end;

procedure TPaletteForm.SpeedButtonSelectRefreshClick(Sender: TObject); {@0070C188}
begin
end;

procedure TPaletteForm.PanelStartDock(Sender: TObject; var DragObject: TDragDockObject); {@0070C480}
begin
end;

procedure TPaletteForm.FormDockDrop(Sender: TObject; Source: TDragDockObject; X, Y: Integer); {@0070C49C}
begin
end;

procedure TPaletteForm.SpeedButtonSelectAllClick(Sender: TObject); {@0070C4CC}
begin
end;

procedure TPaletteForm.SpeedButtonDeselectAllClick(Sender: TObject); {@0070C564}
begin
end;

procedure TPaletteForm.SpeedButtonInverSelectionClick(Sender: TObject); {@0070C5FC}
begin
end;

procedure TPaletteForm.ButtonExportClick(Sender: TObject); {@0070C6A4}
begin
end;

procedure TPaletteForm.ButtonImportClick(Sender: TObject); {@0070C770}
begin
end;

procedure TPaletteForm.BrushSizeGameObjectChange(Sender: TObject); {@0070C83C}
begin
end;

procedure TPaletteForm.AreaGameObjectSizeChange(Sender: TObject); {@0070C86C}
begin
end;

procedure TPaletteForm.CheckListBoxSelectedGameObjectsMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); {@0070C8A4}
begin
end;

procedure TPaletteForm.PopUpMenuItemExportCamerasClick(Sender: TObject); {@0070CA50}
begin
end;

procedure TPaletteForm.PopUpMenuItemImportCamerasClick(Sender: TObject); {@0070CAFC}
begin
end;

procedure TPaletteForm.PopUpMenuItemAddImportCamerasClick(Sender: TObject); {@0070CBB4}
begin
end;

procedure TPaletteForm.ButtonCreatePatternClick(Sender: TObject); {@0070CC6C}
begin
end;

procedure TPaletteForm.ButtonDeletePatternClick(Sender: TObject); {@0070CDAC}
begin
end;

procedure TPaletteForm.ButtonSavePatternsClick(Sender: TObject); {@0070CEB0}
begin
end;

procedure TPaletteForm.TreeViewPatternsDblClick(Sender: TObject); {@0070CED4}
begin
end;

procedure TPaletteForm.TrackBarPatternMaskRadiusChange(Sender: TObject); {@0070CF18}
begin
end;

procedure TPaletteForm.CheckBoxPatternMaskRoundClick(Sender: TObject); {@0070CF7C}
begin
end;

procedure TPaletteForm.TreeViewPatternsClick(Sender: TObject); {@0070CFE0}
begin
end;

procedure TPaletteForm.ButtonDestroyStructuresClick(Sender: TObject); {@0070D278}
begin
end;

procedure TPaletteForm.CheckBoxPatternGroupClick(Sender: TObject); {@0070D29C}
begin
end;

procedure TPaletteForm.CheckBoxColorSmoothClick(Sender: TObject); {@0070D300}
begin
end;

procedure TPaletteForm.RadioButtonColorClick(Sender: TObject); {@0070D328}
begin
end;

procedure TPaletteForm.ColorEditorValueChange(Sender: TObject); {@0070D438}
begin
end;

procedure TPaletteForm.SyncEditManager; {@0070D4D4}
begin
end;

procedure TPaletteForm.BrushesComboBoxUpdate; {@0070DD64}
begin
end;

procedure TPaletteForm.BrushesComboBoxIndex(Index: Integer); {@0070DE1C}
begin
end;

procedure TPaletteForm.BrushesAddSpeedButtonClick(Sender: TObject); {@0070DE54}
begin
end;

procedure TPaletteForm.BrushesDelSpeedButtonClick(Sender: TObject); {@0070E05C}
begin
end;

procedure TPaletteForm.BrushesComboBoxClick(Sender: TObject); {@0070E0DC}
begin
end;

procedure TPaletteForm.CamerasNumberCheck; {@00707D00}
begin
end;

procedure TPaletteForm.LoadCastleTypes; {@00707D50}
begin
end;

procedure TPaletteForm.RefreshConstructorPanel; {@00707E7C}
begin
end;

procedure TPaletteForm.PanelsCheck(Index: Integer); {@00707EF8}
begin
end;

procedure TPaletteForm.PrepareList; {@00708704}
begin
end;

procedure TPaletteForm.BuildGameObjectPalette(Sender: TObject); {@00708948}
begin
end;

procedure TPaletteForm.BuildDecalsPalette(Sender: TObject); {@007089C0}
begin
end;

procedure TPaletteForm.ResetDefaults; {@00708A74}
begin
end;

procedure TPaletteForm.CorrectMainFormMenu(Sender: TObject); {@0070988C}
begin
end;

procedure TPaletteForm.BuildTerrainsGallery(Sender: TObject); {@007099D8}
begin
end;

procedure TPaletteForm.BuildConstructorPalette(Sender: TObject); {@00709EC0}
begin
end;

function TPaletteForm.GetGameObjectItem: TXObjectItem; {@0070A5F4}
begin
end;

function TPaletteForm.GetGameObjectBaseName: string; {@0070A658}
begin
end;

function TPaletteForm.GetGameObjectPlayerName: string; {@0070A6A0}
begin
end;

function TPaletteForm.GetGameObjectPlayer: TXPlayer; {@0070A6B8}
begin
end;

procedure TPaletteForm.BuildSelectionPalette(Sender: TObject); {@0070BC9C}
begin
end;

procedure TPaletteForm.BuildPatternPalette(Sender: TObject); {@0070BD58}
begin
end;

function FormPaletteForm: TPaletteForm; {@00707CD0}
begin
end;

procedure ReleasePaletteForm; {@00707CB4}
begin
end;

end.
