unit frmMapGen;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Buttons,
  Grids, XProject;

type
  TFormMapGen = class(TForm)
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ButtonGenerate: TButton;
    GroupBoxGlobalTerrainParams: TGroupBox;
    LabelSharpness: TLabel;
    LabelRandomKey: TLabel;
    EditSharpness: TEdit;
    EditRandomKey: TEdit;
    GroupBoxLocalTerrainParams: TGroupBox;
    ListBoxParamsCollection: TListBox;
    ButtonApplyLocalParams: TButton;
    ButtonAddLocalParamsItem: TButton;
    ButtonDeleteLocalParamsItem: TButton;
    ButtonSaveLocalParams: TButton;
    EditHillPointsDensity: TEdit;
    EditHillsHeightFactor: TEdit;
    EditMaxHillsHeight: TEdit;
    LabelHillPointsDensity: TLabel;
    LabelMaxHillsHeight: TLabel;
    LabelHillsHeightFactor: TLabel;
    ButtonLoadGlobalParams: TButton;
    ButtonSaveGlobalParams: TButton;
    ButtonApplyGlobalParams: TButton;
    EditCellsResolution: TEdit;
    LabelCellsResolution: TLabel;
    GroupBoxMapCovers: TGroupBox;
    ButtonLoadTileCoversParameters: TButton;
    ButtonSaveTileCoversParameters: TButton;
    ButtonLoadLocalParams: TButton;
    GroupBoxMapCells: TGroupBox;
    StringGridParams: TStringGrid;
    LabelPartOfMap: TLabel;
    ButtonSaveAll: TButton;
    EditTileChangeFactor: TEdit;
    LabelTileChangeFactor: TLabel;
    SpeedButtonLT: TSpeedButton;
    SpeedButtonMT: TSpeedButton;
    SpeedButtonRT: TSpeedButton;
    SpeedButtonLM: TSpeedButton;
    SpeedButtonRM: TSpeedButton;
    SpeedButtonLB: TSpeedButton;
    SpeedButtonMB: TSpeedButton;
    SpeedButtonRB: TSpeedButton;
    SpeedButtonMap: TSpeedButton;
    LabelMapCellsInfo: TLabel;
    TreeViewClimaticZones: TTreeView;
    ButtonAddMapCover: TButton;
    LabelClimaticZones: TLabel;
    ButtonDeleteMapCover: TButton;
    EditClimaticZoneName: TEdit;
    LabelClimaticZoneName: TLabel;
    ButtonLoadAll: TButton;
    ButtonSetClimaticZone: TButton;
    LabelFrequencyFactor: TLabel;
    EditFrequencyFactor: TEdit;
    LabelCurrentClimaticZone: TLabel;
    EditCurrentClimaticZone: TEdit;
    EditLocalMixFactor: TEdit;
    LabelLocalMixFactor: TLabel;
    EditGlobalMixFactor: TEdit;
    LabelGlobalMixFactor: TLabel;
    EditOffsetRadius: TEdit;
    LabelOffsetRadius: TLabel;
    EditLocalParamsItemName: TEdit;
    LabelLocalParamsItemName: TLabel;
    LabelSmoothLevel: TLabel;
    EditSmoothLevel: TEdit;
    EditMinHeight: TEdit;
    LabelMinHeight: TLabel;
    LabelMaxHeight: TLabel;
    EditMaxHeight: TEdit;
    ButtonGenerateCellsInfo: TButton;
    EditFailStandCount: TEdit;
    LabelFailStandCount: TLabel;
    LabelSmoothPasses: TLabel;
    EditSmoothPasses: TEdit;
    EditTerrainLocalPresetName: TEdit;
    LabelTerrainLocalPresetName: TLabel;
    EditCurrentTerrainLocalPreset: TEdit;
    LabelCurrentTerrainLocalPreset: TLabel;
    ButtonSetTerrainLocalPreset: TButton;
    EditDefaultMapSize: TEdit;
    LabelDefaultMapSize: TLabel;
    LabelPatternCount: TLabel;
    EditSmoothFactor: TEdit;
    LabelSmoothFactor: TLabel;
    EditCriticalPointsDist: TEdit;
    LabelCriticalPointsDist: TLabel;
    EditTileSmoothPasses: TEdit;
    LabelTileSmoothPasses: TLabel;
    LabelTileSmoothListFileName: TLabel;
    EditTileSmoothListFileName: TEdit;
    ButtonTileSmoothListFileName: TButton;
    CheckBoxIsAddCastles: TCheckBox;
    EditCastlePlateauFactor: TEdit;
    LabelCastlePlateauFactor: TLabel;
    EditCastleTypeName: TEdit;
    LabelCastleTypeName: TLabel;
    procedure ButtonLoadGlobalParamsClick(Sender: TObject);
    procedure ButtonSaveGlobalParamsClick(Sender: TObject);
    procedure ButtonApplyGlobalParamsClick(Sender: TObject);
    procedure ButtonGenerateClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ListBoxParamsCollectionClick(Sender: TObject);
    procedure ButtonAddLocalParamsItemClick(Sender: TObject);
    procedure ButtonApplyLocalParamsClick(Sender: TObject);
    procedure ButtonDeleteLocalParamsItemClick(Sender: TObject);
    procedure ButtonSaveLocalParamsClick(Sender: TObject);
    procedure StringGridParamsSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure ButtonLoadTileCoversParametersClick(Sender: TObject);
    procedure ButtonSaveTileCoversParametersClick(Sender: TObject);
    procedure EditTextChange(Sender: TObject);
    procedure ButtonLoadLocalParamsClick(Sender: TObject);
    procedure ButtonSaveAllClick(Sender: TObject);
    procedure ComboBoxMapCellsChange(Sender: TObject);
    procedure SpeedButtonLTClick(Sender: TObject);
    procedure SpeedButtonMTClick(Sender: TObject);
    procedure SpeedButtonRTClick(Sender: TObject);
    procedure SpeedButtonLMClick(Sender: TObject);
    procedure SpeedButtonMapClick(Sender: TObject);
    procedure SpeedButtonRMClick(Sender: TObject);
    procedure SpeedButtonLBClick(Sender: TObject);
    procedure SpeedButtonMBClick(Sender: TObject);
    procedure SpeedButtonRBClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure TreeViewClimaticZonesDblClick(Sender: TObject);
    procedure TreeViewClimaticZonesClick(Sender: TObject);
    procedure ButtonAddMapCoverClick(Sender: TObject);
    procedure EditClimaticZoneNameChange(Sender: TObject);
    procedure ButtonDeleteMapCoverClick(Sender: TObject);
    procedure ButtonLoadAllClick(Sender: TObject);
    procedure ButtonSetClimaticZoneClick(Sender: TObject);
    procedure ButtonGenerateCellsInfoClick(Sender: TObject);
    procedure EditTerrainLocalPresetNameChange(Sender: TObject);
    procedure ButtonSetTerrainLocalPresetClick(Sender: TObject);
    procedure ButtonTileSmoothListFileNameClick(Sender: TObject);
  private
    FProject: TXProject;
    FStringGridShiftI: Integer;
    FStringGridShiftJ: Integer;
    procedure SetProject(Value: TXProject);
  public
    procedure ReadGlobalTerrainParams;
    procedure RestoreGlobalParamsEditBackground;
    procedure RestoreLocalParamsEditBackground;
    procedure DisableLocalParamsEdit;
    procedure EnableLocalParamsEdit;
    function LocalToGlobalIndices(I, J: Integer; var GI, GJ: Integer): Boolean;
    function GlobalToLocalIndices(I, J: Integer; var LI, LJ: Integer): Boolean;
    procedure InitializeStringGridMapCells;
    procedure RefreshStringGridMapCells;
    procedure RefreshGroupBoxLocalTerrainParams;
    procedure RefreshTreeViewClimaticZones;
    procedure RefreshGroupBoxMapCovers;
    function IsTreeViewClimaticZonesSelected: Boolean;
    function IsTreeViewClimaticZoneSelected: Boolean;
    function IsTreeViewHeightZonesSelected: Boolean;
    function IsTreeViewHeightZoneSelected: Boolean;
    function IsTreeViewAngleZonesSelected: Boolean;
    function IsTreeViewAngleZoneSelected: Boolean;
    function IsTreeViewPatternCoversSelected: Boolean;
    function IsTreeViewPatternCoverSelected: Boolean;
    function IsTreeViewTileCoverSelected: Boolean;
    function IsTreeViewTerrainLocalPresetsSelected: Boolean;
    function IsTreeViewTerrainLocalPresetSelected: Boolean;
    function IsTreeViewLocalParamsItemSelected: Boolean;
    function IsTreeViewLightPatternsSelected: Boolean;
    function IsTreeViewSeasonLightPatternsSelected: Boolean;
    function IsTreeViewLightPatternItemSelected: Boolean;
    procedure TreeViewClimaticZoneAction;
    procedure TreeViewHeightZoneAction;
    procedure TreeViewAngleZoneAction;
    procedure TreeViewPatternCoverAction;
    procedure TreeViewTileCoverAction;
    procedure TreeViewTerrainLocalPresetAction;
    procedure TreeViewLocalParamsItemAction;
    procedure TreeViewLightPatternAction;
    procedure TreeViewReplaceIndices(Node: TTreeNode);
  published
    property Project: TXProject read FProject write SetProject;
    property StringGridShiftI: Integer read FStringGridShiftI write FStringGridShiftI;
    property StringGridShiftJ: Integer read FStringGridShiftJ write FStringGridShiftJ;
  end;

function FormMapGen: TFormMapGen;

implementation

procedure TFormMapGen.ButtonLoadGlobalParamsClick(Sender: TObject); {@0073FD40}
begin
end;

procedure TFormMapGen.ButtonSaveGlobalParamsClick(Sender: TObject); {@0073FDD4}
begin
end;

procedure TFormMapGen.ButtonApplyGlobalParamsClick(Sender: TObject); {@0073FE50}
begin
end;

procedure TFormMapGen.ButtonGenerateClick(Sender: TObject); {@007400D0}
begin
end;

procedure TFormMapGen.FormActivate(Sender: TObject); {@007401E0}
begin
end;

procedure TFormMapGen.FormCreate(Sender: TObject); {@0074022C}
begin
end;

procedure TFormMapGen.ListBoxParamsCollectionClick(Sender: TObject); {@00740230}
begin
end;

procedure TFormMapGen.ButtonAddLocalParamsItemClick(Sender: TObject); {@0074053C}
begin
end;

procedure TFormMapGen.ButtonApplyLocalParamsClick(Sender: TObject); {@007408E0}
begin
end;

procedure TFormMapGen.ButtonDeleteLocalParamsItemClick(Sender: TObject); {@00740D1C}
begin
end;

procedure TFormMapGen.ButtonSaveLocalParamsClick(Sender: TObject); {@00740FD4}
begin
end;

procedure TFormMapGen.StringGridParamsSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean); {@00741040}
begin
end;

procedure TFormMapGen.ButtonLoadTileCoversParametersClick(Sender: TObject); {@00741104}
begin
end;

procedure TFormMapGen.ButtonSaveTileCoversParametersClick(Sender: TObject); {@0074118C}
begin
end;

procedure TFormMapGen.EditTextChange(Sender: TObject); {@007411F8}
begin
end;

procedure TFormMapGen.ButtonLoadLocalParamsClick(Sender: TObject); {@00741F14}
begin
end;

procedure TFormMapGen.ButtonSaveAllClick(Sender: TObject); {@00741F88}
begin
end;

procedure TFormMapGen.ComboBoxMapCellsChange(Sender: TObject); {@00742060}
begin
end;

procedure TFormMapGen.SpeedButtonLTClick(Sender: TObject); {@00743450}
begin
end;

procedure TFormMapGen.SpeedButtonMTClick(Sender: TObject); {@00743468}
begin
end;

procedure TFormMapGen.SpeedButtonRTClick(Sender: TObject); {@00743490}
begin
end;

procedure TFormMapGen.SpeedButtonLMClick(Sender: TObject); {@007434B8}
begin
end;

procedure TFormMapGen.SpeedButtonMapClick(Sender: TObject); {@007434E0}
begin
end;

procedure TFormMapGen.SpeedButtonRMClick(Sender: TObject); {@00743504}
begin
end;

procedure TFormMapGen.SpeedButtonLBClick(Sender: TObject); {@0074352C}
begin
end;

procedure TFormMapGen.SpeedButtonMBClick(Sender: TObject); {@00743554}
begin
end;

procedure TFormMapGen.SpeedButtonRBClick(Sender: TObject); {@0074357C}
begin
end;

procedure TFormMapGen.FormShow(Sender: TObject); {@007435A4}
begin
end;

procedure TFormMapGen.TreeViewClimaticZonesDblClick(Sender: TObject); {@0074362C}
begin
end;

procedure TFormMapGen.TreeViewClimaticZonesClick(Sender: TObject); {@00743714}
begin
end;

procedure TFormMapGen.ButtonAddMapCoverClick(Sender: TObject); {@00743A30}
begin
end;

procedure TFormMapGen.EditClimaticZoneNameChange(Sender: TObject); {@00744084}
begin
end;

procedure TFormMapGen.ButtonDeleteMapCoverClick(Sender: TObject); {@00744178}
begin
end;

procedure TFormMapGen.ButtonLoadAllClick(Sender: TObject); {@00744508}
begin
end;

procedure TFormMapGen.ButtonSetClimaticZoneClick(Sender: TObject); {@0074462C}
begin
end;

procedure TFormMapGen.ButtonGenerateCellsInfoClick(Sender: TObject); {@007446EC}
begin
end;

procedure TFormMapGen.EditTerrainLocalPresetNameChange(Sender: TObject); {@0074470C}
begin
end;

procedure TFormMapGen.ButtonSetTerrainLocalPresetClick(Sender: TObject); {@00744820}
begin
end;

procedure TFormMapGen.ButtonTileSmoothListFileNameClick(Sender: TObject); {@007448C0}
begin
end;

procedure TFormMapGen.SetProject(Value: TXProject); {@0073FC60}
begin
end;

procedure TFormMapGen.ReadGlobalTerrainParams; {@00741208}
begin
end;

procedure TFormMapGen.RestoreGlobalParamsEditBackground; {@00741464}
begin
end;

procedure TFormMapGen.RestoreLocalParamsEditBackground; {@00741508}
begin
end;

procedure TFormMapGen.DisableLocalParamsEdit; {@007415AC}
begin
end;

procedure TFormMapGen.EnableLocalParamsEdit; {@00741704}
begin
end;

function TFormMapGen.LocalToGlobalIndices(I, J: Integer; var GI, GJ: Integer): Boolean; {@0074185C}
begin
end;

function TFormMapGen.GlobalToLocalIndices(I, J: Integer; var LI, LJ: Integer): Boolean; {@007419B4}
begin
end;

procedure TFormMapGen.InitializeStringGridMapCells; {@00742148}
begin
end;

procedure TFormMapGen.RefreshStringGridMapCells; {@007421CC}
begin
end;

procedure TFormMapGen.RefreshGroupBoxLocalTerrainParams; {@007422B4}
begin
end;

procedure TFormMapGen.RefreshTreeViewClimaticZones; {@007423E0}
begin
end;

procedure TFormMapGen.RefreshGroupBoxMapCovers; {@00742868}
begin
end;

function TFormMapGen.IsTreeViewClimaticZonesSelected: Boolean; {@00742968}
begin
end;

function TFormMapGen.IsTreeViewClimaticZoneSelected: Boolean; {@007429B0}
begin
end;

function TFormMapGen.IsTreeViewHeightZonesSelected: Boolean; {@00742A08}
begin
end;

function TFormMapGen.IsTreeViewHeightZoneSelected: Boolean; {@00742A54}
begin
end;

function TFormMapGen.IsTreeViewAngleZonesSelected: Boolean; {@00742AB0}
begin
end;

function TFormMapGen.IsTreeViewAngleZoneSelected: Boolean; {@00742AFC}
begin
end;

function TFormMapGen.IsTreeViewPatternCoversSelected: Boolean; {@00742B58}
begin
end;

function TFormMapGen.IsTreeViewPatternCoverSelected: Boolean; {@00742BA0}
begin
end;

function TFormMapGen.IsTreeViewTileCoverSelected: Boolean; {@00742BF8}
begin
end;

function TFormMapGen.IsTreeViewTerrainLocalPresetsSelected: Boolean; {@00742C68}
begin
end;

function TFormMapGen.IsTreeViewTerrainLocalPresetSelected: Boolean; {@00742CAC}
begin
end;

function TFormMapGen.IsTreeViewLocalParamsItemSelected: Boolean; {@00742D04}
begin
end;

function TFormMapGen.IsTreeViewLightPatternsSelected: Boolean; {@00742D70}
begin
end;

function TFormMapGen.IsTreeViewSeasonLightPatternsSelected: Boolean; {@00742DB4}
begin
end;

function TFormMapGen.IsTreeViewLightPatternItemSelected: Boolean; {@00742E0C}
begin
end;

procedure TFormMapGen.TreeViewClimaticZoneAction; {@00742E78}
begin
end;

procedure TFormMapGen.TreeViewHeightZoneAction; {@00742F0C}
begin
end;

procedure TFormMapGen.TreeViewAngleZoneAction; {@00742FB8}
begin
end;

procedure TFormMapGen.TreeViewPatternCoverAction; {@0074306C}
begin
end;

procedure TFormMapGen.TreeViewTileCoverAction; {@00743128}
begin
end;

procedure TFormMapGen.TreeViewTerrainLocalPresetAction; {@007431F8}
begin
end;

procedure TFormMapGen.TreeViewLocalParamsItemAction; {@00743234}
begin
end;

procedure TFormMapGen.TreeViewLightPatternAction; {@00743300}
begin
end;

procedure TFormMapGen.TreeViewReplaceIndices(Node: TTreeNode); {@007433E0}
begin
end;

function FormMapGen: TFormMapGen; {@0073FC3C}
begin
end;

end.
