unit frmMapGen;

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

uses
  OSWGeometry, XCastleGenerator, XDecalSet, XMapCover, XMapGenerator, XMisc, XResource, XSeasonType, XTileSmooth,
  frmAngleTileZone, frmHeightTileZone, frmLightPatternItem, frmLocalParamsItem, frmPatternCover, frmTileCover;

{$R *.dfm}

var
  vFormMapGen: TFormMapGen;

function FormMapGen: TFormMapGen;
begin
  if vFormMapGen = nil then
    vFormMapGen := TFormMapGen.Create(nil);
  Result := vFormMapGen;
end;

procedure TFormMapGen.SetProject(Value: TXProject);
begin
  if (Value <> FProject) and (Value <> nil) then
  begin
    FProject := Value;
    ListBoxParamsCollection.Clear;
    EditLocalParamsItemName.Text := '';
    EditHillPointsDensity.Text := '';
    EditMaxHillsHeight.Text := '';
    EditHillsHeightFactor.Text := '';
    EditGlobalMixFactor.Text := '';
    EditLocalMixFactor.Text := '';
    EditOffsetRadius.Text := '';
    EditSmoothPasses.Text := '';
    EditSmoothLevel.Text := '';
    EditSmoothFactor.Text := '';
    EditMinHeight.Text := '';
    EditMaxHeight.Text := '';
    EditCriticalPointsDist.Text := '';
    ReadGlobalTerrainParams;
  end;
end;

procedure TFormMapGen.ButtonLoadGlobalParamsClick(Sender: TObject);
begin
  if FProject.MapGen <> nil then
  begin
    if OpenDialog.Execute then
      FProject.MapGen.GlobalParams.LoadFromFile(OpenDialog.FileName);
    FProject.MapGen.InitializeArrays;
    ReadGlobalTerrainParams;
  end;
end;

procedure TFormMapGen.ButtonSaveGlobalParamsClick(Sender: TObject);
begin
  if FProject.MapGen <> nil then
    if SaveDialog.Execute then
      FProject.MapGen.GlobalParams.SaveToFile(SaveDialog.FileName);
end;

procedure TFormMapGen.ButtonApplyGlobalParamsClick(Sender: TObject);
var
  N: Integer;
begin
  if FProject.MapGen <> nil then
    with FProject.MapGen.GlobalParams do
    begin
      Sharpness := StrToFloat(EditSharpness.Text);
      FProject.MapGen.Seed := StrToInt64(EditRandomKey.Text);
      TileChangeFactor := StrToFloat(EditTileChangeFactor.Text);
      FrequencyFactor := StrToFloat(EditFrequencyFactor.Text);
      FailStandCount := StrToInt(EditFailStandCount.Text);
      DefaultMapSize := StrToInt(EditDefaultMapSize.Text);
      TileSmoothPasses := StrToInt(EditTileSmoothPasses.Text);
      TileSmoothListFileName := EditTileSmoothListFileName.Text;
      CastlePlateauFactor := StrToFloat(EditCastlePlateauFactor.Text);
      CastleTypeName := EditCastleTypeName.Text;
      IsAddCastles := CheckBoxIsAddCastles.Checked;
      FProject.MapGen.TileSmooth.LoadFromFile(ExtractFilePath(Application.ExeName) + TileSmoothListFileName);
      if StrToInt(EditCellsResolution.Text) <> CellsResolution then
      begin
        N := StrToInt(EditCellsResolution.Text);
        FStringGridShiftI := FStringGridShiftI div CellsResolution * N;
        FStringGridShiftJ := FStringGridShiftJ div CellsResolution * N;
        StringGridParams.ColCount := N;
        StringGridParams.RowCount := N;
        CellsResolution := N;
        FProject.MapGen.InitializeArrays;
        FProject.MapGen.InitializeAllCellsInfo;
        RefreshStringGridMapCells;
      end;
    end;
  RestoreGlobalParamsEditBackground;
end;

procedure TFormMapGen.ButtonGenerateClick(Sender: TObject);
begin
  with FProject.MapGen do
  begin
    EditRandomKey.Text := IntToStr(Seed);
    EditRandomKey.Color := clSilver;
    GenerateMapWithBorders('', True);
    LabelPatternCount.Caption := 'PatternCount: ' + IntToStr(MapCount + BorderCount) + ' = ' + IntToStr(MapCount) +
      ' + ' + IntToStr(BorderCount);
  end;
end;

procedure TFormMapGen.FormActivate(Sender: TObject);
begin
  if FProject.MapGen.LocalParams.Count < 1 then
    ButtonGenerate.Enabled := False;
  EditCurrentClimaticZone.Text := FProject.MapGen.MapCoverCollection.CurrentClimaticZone.Name;
end;

procedure TFormMapGen.FormCreate(Sender: TObject);
begin
end;

procedure TFormMapGen.ListBoxParamsCollectionClick(Sender: TObject);
var
  Index: Integer;
begin
  Index := ListBoxParamsCollection.ItemIndex;
  EditLocalParamsItemName.Text := FProject.MapGen.LocalParams.TerrainParamsItem[Index].Name;
  EditHillPointsDensity.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].HillPointsDensity);
  EditMaxHillsHeight.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].MaxHillsHeight);
  EditHillsHeightFactor.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].HillsHeightFactor);
  EditGlobalMixFactor.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].GlobalMixFactor);
  EditLocalMixFactor.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].LocalMixFactor);
  EditOffsetRadius.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].OffsetRadius);
  EditSmoothPasses.Text := IntToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].SmoothPasses);
  EditSmoothLevel.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].SmoothLevel);
  EditSmoothFactor.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].SmoothFactor);
  EditMinHeight.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].MinHeight);
  EditMaxHeight.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].MaxHeight);
  EditCriticalPointsDist.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].CriticalPointsDist);
  RestoreLocalParamsEditBackground;
  EnableLocalParamsEdit;
end;

procedure TFormMapGen.ButtonAddLocalParamsItemClick(Sender: TObject);
var
  Index: Integer;
begin
  FProject.MapGen.LocalParams.AddTerrainParamsItem;
  with ListBoxParamsCollection do
  begin
    Index := FProject.MapGen.LocalParams.Count - 1;
    AddItem(FProject.MapGen.LocalParams.TerrainParamsItem[Index].Name, nil);
    ItemIndex := Index;
  end;
  EditLocalParamsItemName.Text := FProject.MapGen.LocalParams.TerrainParamsItem[Index].Name;
  EditHillPointsDensity.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].HillPointsDensity);
  EditMaxHillsHeight.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].MaxHillsHeight);
  EditHillsHeightFactor.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].HillsHeightFactor);
  EditGlobalMixFactor.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].GlobalMixFactor);
  EditLocalMixFactor.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].LocalMixFactor);
  EditOffsetRadius.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].OffsetRadius);
  EditSmoothPasses.Text := IntToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].SmoothPasses);
  EditSmoothLevel.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].SmoothLevel);
  EditSmoothFactor.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].SmoothFactor);
  EditMinHeight.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].MinHeight);
  EditMaxHeight.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].MaxHeight);
  EditCriticalPointsDist.Text := FloatToStr(FProject.MapGen.LocalParams.TerrainParamsItem[Index].CriticalPointsDist);
  if FProject.MapGen.LocalParams.Count = 1 then
    FProject.MapGen.InitializeAllCellsInfo;
  ButtonGenerate.Enabled := True;
  RestoreLocalParamsEditBackground;
  EnableLocalParamsEdit;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.ButtonApplyLocalParamsClick(Sender: TObject);
var
  LocalZone: TXPatternLocalZone;
  PresetParams: TXTerrainLocalParams;
  I, J, Index: Integer;
  LocalParams: TXTerrainLocalParamsCollection;
begin
  LocalParams := FProject.MapGen.LocalParams;
  Index := ListBoxParamsCollection.ItemIndex;
  if Index > -1 then
  begin
    for I := 0 to FProject.MapGen.MapCoverCollection.Count - 1 do
      for J := 0 to FProject.MapGen.MapCoverCollection.ClimaticZoneItem[I].PatternCoverList.Count - 1 do
      begin
        LocalZone := FProject.MapGen.MapCoverCollection.ClimaticZoneItem[I].PatternCoverList.PatternCover[J].
          LocalZones.PatternLocalZoneByName(LocalParams.TerrainParamsItem[Index].Name);
        if LocalZone <> nil then
          LocalZone.LocalItemName := EditLocalParamsItemName.Text;
      end;
    for I := 0 to FProject.MapGen.MapCoverCollection.Count - 1 do
      for J := 0 to FProject.MapGen.MapCoverCollection.ClimaticZoneItem[I].TerrainLocalPresetList.Count - 1 do
      begin
        PresetParams := FProject.MapGen.MapCoverCollection.ClimaticZoneItem[I].TerrainLocalPresetList.
          TerrainLocalPreset[J].TerrainLocalParamsByName[LocalParams.TerrainParamsItem[Index].Name];
        if PresetParams <> nil then
          PresetParams.ItemName := EditLocalParamsItemName.Text;
      end;
    LocalParams.TerrainParamsItem[Index].Name := EditLocalParamsItemName.Text;
    LocalParams.TerrainParamsItem[Index].HillPointsDensity := StrToFloat(EditHillPointsDensity.Text);
    LocalParams.TerrainParamsItem[Index].MaxHillsHeight := StrToFloat(EditMaxHillsHeight.Text);
    LocalParams.TerrainParamsItem[Index].HillsHeightFactor := StrToFloat(EditHillsHeightFactor.Text);
    LocalParams.TerrainParamsItem[Index].GlobalMixFactor := StrToFloat(EditGlobalMixFactor.Text);
    LocalParams.TerrainParamsItem[Index].LocalMixFactor := StrToFloat(EditLocalMixFactor.Text);
    LocalParams.TerrainParamsItem[Index].OffsetRadius := StrToFloat(EditOffsetRadius.Text);
    LocalParams.TerrainParamsItem[Index].SmoothPasses := StrToInt(EditSmoothPasses.Text);
    LocalParams.TerrainParamsItem[Index].SmoothLevel := StrToFloat(EditSmoothLevel.Text);
    LocalParams.TerrainParamsItem[Index].SmoothFactor := StrToFloat(EditSmoothFactor.Text);
    LocalParams.TerrainParamsItem[Index].MinHeight := StrToFloat(EditMinHeight.Text);
    LocalParams.TerrainParamsItem[Index].MaxHeight := StrToFloat(EditMaxHeight.Text);
    LocalParams.TerrainParamsItem[Index].CriticalPointsDist := StrToFloat(EditCriticalPointsDist.Text);
  end;
  ListBoxParamsCollection.Items[Index] := EditLocalParamsItemName.Text;
  FProject.MapGen.MapCoverCollection.Initialize;
  RestoreLocalParamsEditBackground;
end;

procedure TFormMapGen.ButtonDeleteLocalParamsItemClick(Sender: TObject);
var
  N, Index, ItemIndex, I, X, Y: Integer;
  Visible: Boolean;
  J, K: Integer;
begin
  Index := ListBoxParamsCollection.ItemIndex;
  if (Index > -1) and (FProject.MapGen.LocalParams.Count > 1) then
  begin
    FProject.MapGen.LocalParams.Delete(Index);
    ListBoxParamsCollection.DeleteSelected;
    N := FProject.MapGen.GlobalParams.CellsResolution;
    for I := 0 to 3 * N - 1 do
      for J := 0 to 3 * N - 1 do
        with FProject.MapGen do
        begin
          ItemIndex := LocalParams.IndexOf(LocalMap[I, J]);
          Visible := GlobalToLocalIndices(I, J, X, Y);
          if ItemIndex > -1 then
          begin
            if Visible then
              StringGridParams.Cells[X, Y] := IntToStr(ItemIndex);
          end
          else
          begin
            LocalMap[I, J] := LocalParams.TerrainParamsItem[0];
            if Visible then
              StringGridParams.Cells[X, Y] := '0';
          end;
        end;
    for K := Index to ListBoxParamsCollection.Count - 1 do
      ListBoxParamsCollection.Items[K] := FProject.MapGen.LocalParams.TerrainParamsItem[K].Name;
    ListBoxParamsCollection.ItemIndex := -1;
    EditLocalParamsItemName.Text := '';
    EditHillPointsDensity.Text := '';
    EditMaxHillsHeight.Text := '';
    EditHillsHeightFactor.Text := '';
    EditGlobalMixFactor.Text := '';
    EditLocalMixFactor.Text := '';
    EditOffsetRadius.Text := '';
    EditSmoothPasses.Text := '';
    EditSmoothLevel.Text := '';
    EditSmoothFactor.Text := '';
    EditMinHeight.Text := '';
    EditMaxHeight.Text := '';
    EditCriticalPointsDist.Text := '';
  end;
  RestoreLocalParamsEditBackground;
  DisableLocalParamsEdit;
end;

procedure TFormMapGen.ButtonSaveLocalParamsClick(Sender: TObject);
begin
  if SaveDialog.Execute then
    FProject.MapGen.LocalParams.SaveToFile(SaveDialog.FileName);
end;

procedure TFormMapGen.StringGridParamsSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
var
  Index, GI, GJ: Integer;
begin
  Index := ListBoxParamsCollection.ItemIndex;
  if Index > -1 then
  begin
    StringGridParams.Cells[ACol, ARow] := IntToStr(Index);
    LocalToGlobalIndices(ARow, ACol, GI, GJ);
    FProject.MapGen.LocalMap[GJ, GI] := FProject.MapGen.LocalParams.TerrainParamsItem[Index];
  end;
end;

procedure TFormMapGen.ButtonLoadTileCoversParametersClick(Sender: TObject);
begin
  if OpenDialog.Execute then
    FProject.MapGen.MapCoverCollection.LoadFromFile(OpenDialog.FileName);
  FProject.MapGen.MapCoverCollection.Initialize;
  RefreshTreeViewClimaticZones;
end;

procedure TFormMapGen.ButtonSaveTileCoversParametersClick(Sender: TObject);
begin
  if SaveDialog.Execute then
    FProject.MapGen.MapCoverCollection.SaveToFile(SaveDialog.FileName);
end;

procedure TFormMapGen.EditTextChange(Sender: TObject);
begin
  TEdit(Sender).Color := clSilver;
end;

procedure TFormMapGen.ReadGlobalTerrainParams;
begin
  EditSharpness.Text := FloatToStr(FProject.MapGen.GlobalParams.Sharpness);
  EditRandomKey.Text := IntToStr(FProject.MapGen.Seed);
  EditTileChangeFactor.Text := FloatToStr(FProject.MapGen.GlobalParams.TileChangeFactor);
  EditCellsResolution.Text := IntToStr(FProject.MapGen.GlobalParams.CellsResolution);
  EditFrequencyFactor.Text := Format('%0.9f', [FProject.MapGen.GlobalParams.FrequencyFactor]);
  EditFailStandCount.Text := IntToStr(FProject.MapGen.GlobalParams.FailStandCount);
  EditDefaultMapSize.Text := IntToStr(FProject.MapGen.GlobalParams.DefaultMapSize);
  EditTileSmoothPasses.Text := IntToStr(FProject.MapGen.GlobalParams.TileSmoothPasses);
  EditTileSmoothListFileName.Text := FProject.MapGen.GlobalParams.TileSmoothListFileName;
  EditCastlePlateauFactor.Text := FloatToStr(FProject.MapGen.GlobalParams.CastlePlateauFactor);
  EditCastleTypeName.Text := FProject.MapGen.GlobalParams.CastleTypeName;
  CheckBoxIsAddCastles.Checked := FProject.MapGen.GlobalParams.IsAddCastles;
  RestoreGlobalParamsEditBackground;
end;

procedure TFormMapGen.RestoreGlobalParamsEditBackground;
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
    if (Components[I] is TEdit) and (TEdit(Components[I]).Parent is TGroupBox) and
      (TEdit(Components[I]).Parent.Name = 'GroupBoxGlobalTerrainParams') then
      TEdit(Components[I]).Color := clWindow;
end;

procedure TFormMapGen.RestoreLocalParamsEditBackground;
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
    if (Components[I] is TEdit) and (TEdit(Components[I]).Parent is TGroupBox) and
      (TEdit(Components[I]).Parent.Name = 'GroupBoxLocalTerrainParams') then
      TEdit(Components[I]).Color := clWindow;
end;

procedure TFormMapGen.DisableLocalParamsEdit;
begin
  EditLocalParamsItemName.Enabled := False;
  EditHillPointsDensity.Enabled := False;
  EditMaxHillsHeight.Enabled := False;
  EditHillsHeightFactor.Enabled := False;
  EditGlobalMixFactor.Enabled := False;
  EditLocalMixFactor.Enabled := False;
  EditOffsetRadius.Enabled := False;
  EditSmoothPasses.Enabled := False;
  EditSmoothLevel.Enabled := False;
  EditSmoothFactor.Enabled := False;
  EditMinHeight.Enabled := False;
  EditMaxHeight.Enabled := False;
  EditCriticalPointsDist.Enabled := False;
  LabelLocalParamsItemName.Enabled := False;
  LabelHillPointsDensity.Enabled := False;
  LabelMaxHillsHeight.Enabled := False;
  LabelHillsHeightFactor.Enabled := False;
  LabelGlobalMixFactor.Enabled := False;
  LabelLocalMixFactor.Enabled := False;
  LabelOffsetRadius.Enabled := False;
  LabelSmoothPasses.Enabled := False;
  LabelSmoothLevel.Enabled := False;
  LabelSmoothFactor.Enabled := False;
  LabelMinHeight.Enabled := False;
  LabelMaxHeight.Enabled := False;
  LabelCriticalPointsDist.Enabled := False;
end;

procedure TFormMapGen.EnableLocalParamsEdit;
begin
  EditLocalParamsItemName.Enabled := True;
  EditHillPointsDensity.Enabled := True;
  EditMaxHillsHeight.Enabled := True;
  EditHillsHeightFactor.Enabled := True;
  EditGlobalMixFactor.Enabled := True;
  EditLocalMixFactor.Enabled := True;
  EditOffsetRadius.Enabled := True;
  EditSmoothPasses.Enabled := True;
  EditSmoothLevel.Enabled := True;
  EditSmoothFactor.Enabled := True;
  EditMinHeight.Enabled := True;
  EditMaxHeight.Enabled := True;
  EditCriticalPointsDist.Enabled := True;
  LabelLocalParamsItemName.Enabled := True;
  LabelHillPointsDensity.Enabled := True;
  LabelMaxHillsHeight.Enabled := True;
  LabelHillsHeightFactor.Enabled := True;
  LabelGlobalMixFactor.Enabled := True;
  LabelLocalMixFactor.Enabled := True;
  LabelOffsetRadius.Enabled := True;
  LabelSmoothPasses.Enabled := True;
  LabelSmoothLevel.Enabled := True;
  LabelSmoothFactor.Enabled := True;
  LabelMinHeight.Enabled := True;
  LabelMaxHeight.Enabled := True;
  LabelCriticalPointsDist.Enabled := True;
end;

function TFormMapGen.LocalToGlobalIndices(I, J: Integer; var GI, GJ: Integer): Boolean;
var
  N: Integer;
begin
  N := FProject.MapGen.GlobalParams.CellsResolution;
  Result := True;
  if SpeedButtonMap.Down then
  begin
    GI := N + I;
    GJ := N + J;
  end
  else if SpeedButtonLT.Down then
  begin
    GI := I;
    GJ := J;
  end
  else if SpeedButtonMT.Down then
  begin
    GI := I;
    GJ := N + J;
  end
  else if SpeedButtonRT.Down then
  begin
    GI := I;
    GJ := 2 * N + J;
  end
  else if SpeedButtonLM.Down then
  begin
    GI := N + I;
    GJ := J;
  end
  else if SpeedButtonRM.Down then
  begin
    GI := N + I;
    GJ := 2 * N + J;
  end
  else if SpeedButtonLB.Down then
  begin
    GI := 2 * N + I;
    GJ := J;
  end
  else if SpeedButtonMB.Down then
  begin
    GI := 2 * N + I;
    GJ := N + J;
  end
  else if SpeedButtonRB.Down then
  begin
    GI := 2 * N + I;
    GJ := 2 * N + J;
  end
  else
    Result := False;
end;

function TFormMapGen.GlobalToLocalIndices(I, J: Integer; var LI, LJ: Integer): Boolean;
var
  N: Integer;
begin
  N := FProject.MapGen.GlobalParams.CellsResolution;
  Result := False;
  if SpeedButtonMap.Down then
  begin
    if IsInRange(I, N, 2 * N - 1) and IsInRange(J, N, 2 * N - 1) then
    begin
      LI := I - N;
      LJ := J - N;
      Result := True;
    end;
  end
  else if SpeedButtonLT.Down then
  begin
    if IsInRange(I, 0, N - 1) and IsInRange(J, 0, N - 1) then
    begin
      LI := I;
      LJ := J;
      Result := True;
    end;
  end
  else if SpeedButtonMT.Down then
  begin
    if IsInRange(I, 0, N - 1) and IsInRange(J, N, 2 * N - 1) then
    begin
      LI := I;
      LJ := J - N;
      Result := True;
    end;
  end
  else if SpeedButtonRT.Down then
  begin
    if IsInRange(I, 0, N - 1) and IsInRange(J, 2 * N, 3 * N - 1) then
    begin
      LI := I;
      LJ := J - 2 * N;
      Result := True;
    end;
  end
  else if SpeedButtonLM.Down then
  begin
    if IsInRange(I, N, 2 * N - 1) and IsInRange(J, 0, N - 1) then
    begin
      LI := I - N;
      LJ := J;
      Result := True;
    end;
  end
  else if SpeedButtonRM.Down then
  begin
    if IsInRange(I, N, 2 * N - 1) and IsInRange(J, 2 * N, 3 * N - 1) then
    begin
      LI := I - N;
      LJ := J - 2 * N;
      Result := True;
    end;
  end
  else if SpeedButtonLB.Down then
  begin
    if IsInRange(I, 2 * N, 3 * N - 1) and IsInRange(J, 0, N - 1) then
    begin
      LI := I - 2 * N;
      LJ := J;
      Result := True;
    end;
  end
  else if SpeedButtonMB.Down then
  begin
    if IsInRange(I, 2 * N, 3 * N - 1) and IsInRange(J, N, 2 * N - 1) then
    begin
      LI := I - 2 * N;
      LJ := J - N;
      Result := True;
    end;
  end
  else if SpeedButtonRB.Down then
  begin
    if IsInRange(I, 2 * N, 3 * N - 1) and IsInRange(J, 2 * N, 3 * N - 1) then
    begin
      LI := I - 2 * N;
      LJ := J - 2 * N;
      Result := True;
    end;
  end;
end;

procedure TFormMapGen.ButtonLoadLocalParamsClick(Sender: TObject);
begin
  if OpenDialog.Execute then
  begin
    FProject.MapGen.LocalParams.LoadFromFile(OpenDialog.FileName);
    RefreshGroupBoxLocalTerrainParams;
  end;
end;

procedure TFormMapGen.ButtonSaveAllClick(Sender: TObject);
begin
  FProject.MapGen.GlobalParams.SaveToFile(FProject.Resource.DirPath + FProject.Resource.GenTerrainGlobalParamsFileName);
  FProject.MapGen.LocalParams.SaveToFile(FProject.Resource.DirPath + FProject.Resource.GenTerrainLocalParamsFileName);
  FProject.MapGen.MapCoverCollection.SaveToFile(FProject.Resource.DirPath +
    FProject.Resource.MapCoverCollectionFileName);
end;

procedure TFormMapGen.ComboBoxMapCellsChange(Sender: TObject);
var
  I, GI, GJ, J: Integer;
begin
  for I := 0 to StringGridParams.ColCount - 1 do
    for J := 0 to StringGridParams.RowCount - 1 do
    begin
      LocalToGlobalIndices(I, J, GI, GJ);
      StringGridParams.Cells[I, J] :=
        IntToStr(FProject.MapGen.LocalParams.IndexOf(FProject.MapGen.LocalMap[GI, GJ]));
    end;
end;

procedure TFormMapGen.InitializeStringGridMapCells;
begin
  StringGridParams.RowCount := FProject.MapGen.GlobalParams.CellsResolution;
  StringGridParams.ColCount := FProject.MapGen.GlobalParams.CellsResolution;
  SpeedButtonMap.Down := True;
  FStringGridShiftI := FProject.MapGen.GlobalParams.CellsResolution;
  FStringGridShiftJ := FProject.MapGen.GlobalParams.CellsResolution;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.RefreshStringGridMapCells;
var
  ShiftI, ShiftJ, I, N, J: Integer;
begin
  N := FProject.MapGen.GlobalParams.CellsResolution;
  ShiftI := FStringGridShiftI;
  ShiftJ := FStringGridShiftJ;
  for I := 0 to N - 1 do
    for J := 0 to N - 1 do
      StringGridParams.Cells[I, J] :=
        IntToStr(FProject.MapGen.LocalParams.IndexOf(FProject.MapGen.LocalMap[I + ShiftI, ShiftJ + J]));
end;

procedure TFormMapGen.RefreshGroupBoxLocalTerrainParams;
var
  I: Integer;
begin
  ListBoxParamsCollection.Clear;
  for I := 0 to FProject.MapGen.LocalParams.Count - 1 do
    ListBoxParamsCollection.AddItem(FProject.MapGen.LocalParams.TerrainParamsItem[I].Name, nil);
  ListBoxParamsCollection.ItemIndex := -1;
  EditLocalParamsItemName.Text := '';
  EditHillPointsDensity.Text := '';
  EditMaxHillsHeight.Text := '';
  EditHillsHeightFactor.Text := '';
  EditGlobalMixFactor.Text := '';
  EditLocalMixFactor.Text := '';
  EditOffsetRadius.Text := '';
  EditSmoothPasses.Text := '';
  EditSmoothLevel.Text := '';
  EditSmoothFactor.Text := '';
  EditMinHeight.Text := '';
  EditMaxHeight.Text := '';
  EditCriticalPointsDist.Text := '';
  RestoreLocalParamsEditBackground;
  DisableLocalParamsEdit;
end;

procedure TFormMapGen.RefreshTreeViewClimaticZones;
var
  RootNode, ZoneNode, HeightZonesNode, HeightZoneNode, PresetNode, Node: TTreeNode;
  I, J, K: Integer;
  Season: TXSeasonType;
  AngleZonesNode, PatternCoversNode, LightPatternsNode: TTreeNode;
begin
  TreeViewClimaticZones.Items.Clear;
  RootNode := TreeViewClimaticZones.Items.Add(nil, 'Climatic zones');
  with FProject.MapGen.MapCoverCollection do
    for I := 0 to Count - 1 do
    begin
      ZoneNode := TreeViewClimaticZones.Items.AddChild(RootNode, ClimaticZoneItem[I].Name);
      HeightZonesNode := TreeViewClimaticZones.Items.AddChild(ZoneNode, 'Height tile zones');
      for J := 0 to ClimaticZoneItem[I].HeightTileZonesCollection.Count - 1 do
      begin
        HeightZoneNode := TreeViewClimaticZones.Items.AddChild(HeightZonesNode,
          ClimaticZoneItem[I].HeightTileZonesCollection.HeightTileZoneItem[J].Name);
        for K := 0 to ClimaticZoneItem[I].HeightTileZonesCollection.HeightTileZoneItem[J].TileCovers.Count - 1 do
          TreeViewClimaticZones.Items.AddChild(HeightZoneNode, IntToStr(K));
      end;
      AngleZonesNode := TreeViewClimaticZones.Items.AddChild(ZoneNode, 'Angle tile zones');
      for J := 0 to ClimaticZoneItem[I].AngleTileZonesCollection.Count - 1 do
        TreeViewClimaticZones.Items.AddChild(AngleZonesNode, IntToStr(J));
      PatternCoversNode := TreeViewClimaticZones.Items.AddChild(ZoneNode, 'Pattern covers');
      for J := 0 to ClimaticZoneItem[I].PatternCoverList.Count - 1 do
        TreeViewClimaticZones.Items.AddChild(PatternCoversNode,
          ClimaticZoneItem[I].PatternCoverList.PatternCover[J].PatternName);
      Node := TreeViewClimaticZones.Items.AddChild(ZoneNode, 'Local presets');
      for J := 0 to ClimaticZoneItem[I].TerrainLocalPresetList.Count - 1 do
      begin
        PresetNode := TreeViewClimaticZones.Items.AddChild(Node,
          ClimaticZoneItem[I].TerrainLocalPresetList.TerrainLocalPreset[J].Name);
        for K := 0 to ClimaticZoneItem[I].TerrainLocalPresetList.TerrainLocalPreset[J].Count - 1 do
          TreeViewClimaticZones.Items.AddChild(PresetNode, IntToStr(K));
      end;
      LightPatternsNode := TreeViewClimaticZones.Items.AddChild(ZoneNode, 'Light patterns');
      for Season := Low(TXSeasonType) to High(TXSeasonType) do
      begin
        Node := TreeViewClimaticZones.Items.AddChild(LightPatternsNode, SeasonTypeToStr(Season));
        for J := 0 to ClimaticZoneItem[I].LightPatterns[Ord(Season)].Count - 1 do
          TreeViewClimaticZones.Items.AddChild(Node,
            ClimaticZoneItem[I].LightPatterns[Ord(Season)].LightPattern[J].FID);
      end;
    end;
end;

procedure TFormMapGen.RefreshGroupBoxMapCovers;
begin
  RefreshTreeViewClimaticZones;
  with FProject.MapGen.MapCoverCollection do
  begin
    if CurrentClimaticZone <> nil then
      EditCurrentClimaticZone.Text := CurrentClimaticZone.Name
    else
      EditCurrentClimaticZone.Text := '';
    ButtonSetClimaticZone.Enabled := False;
    if (CurrentClimaticZone <> nil) and (CurrentClimaticZone.TerrainLocalPresetList.CurrentPreset <> nil) then
      EditCurrentTerrainLocalPreset.Text := CurrentClimaticZone.TerrainLocalPresetList.CurrentPreset.Name
    else
      EditCurrentTerrainLocalPreset.Text := '';
  end;
  ButtonSetTerrainLocalPreset.Enabled := False;
  EditClimaticZoneName.Text := '';
  EditClimaticZoneName.Enabled := False;
  LabelClimaticZoneName.Enabled := False;
  EditTerrainLocalPresetName.Text := '';
  EditTerrainLocalPresetName.Enabled := False;
  LabelTerrainLocalPresetName.Enabled := False;
end;

function TFormMapGen.IsTreeViewClimaticZonesSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  if Node <> nil then
    if Node.Text = 'Climatic zones' then
      Result := True
    else
      Result := False;
end;

function TFormMapGen.IsTreeViewClimaticZoneSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Parent <> nil) and (Node.Parent.Text = 'Climatic zones') then
    Result := True;
end;

function TFormMapGen.IsTreeViewHeightZonesSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  if Node <> nil then
    if Node.Text = 'Height tile zones' then
      Result := True
    else
      Result := False;
end;

function TFormMapGen.IsTreeViewHeightZoneSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Parent <> nil) and (Node.Parent.Text = 'Height tile zones') then
    Result := True;
end;

function TFormMapGen.IsTreeViewAngleZonesSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  if Node <> nil then
    if Node.Text = 'Angle tile zones' then
      Result := True
    else
      Result := False;
end;

function TFormMapGen.IsTreeViewAngleZoneSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Parent <> nil) and (Node.Parent.Text = 'Angle tile zones') then
    Result := True;
end;

function TFormMapGen.IsTreeViewPatternCoversSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  if Node <> nil then
    if Node.Text = 'Pattern covers' then
      Result := True
    else
      Result := False;
end;

function TFormMapGen.IsTreeViewPatternCoverSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Parent <> nil) and (Node.Parent.Text = 'Pattern covers') then
    Result := True;
end;

function TFormMapGen.IsTreeViewTileCoverSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Parent <> nil) and (Node.Parent.Parent <> nil) and
    (Node.Parent.Parent.Text = 'Height tile zones') then
    Result := True;
end;

function TFormMapGen.IsTreeViewTerrainLocalPresetsSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Text = 'Local presets') then
    Result := True;
end;

function TFormMapGen.IsTreeViewTerrainLocalPresetSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Parent <> nil) and (Node.Parent.Text = 'Local presets') then
    Result := True;
end;

function TFormMapGen.IsTreeViewLocalParamsItemSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Parent <> nil) and (Node.Parent.Parent <> nil) and
    (Node.Parent.Parent.Text = 'Local presets') then
    Result := True;
end;

function TFormMapGen.IsTreeViewLightPatternsSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Text = 'Light patterns') then
    Result := True;
end;

function TFormMapGen.IsTreeViewSeasonLightPatternsSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Parent <> nil) and (Node.Parent.Text = 'Light patterns') then
    Result := True;
end;

function TFormMapGen.IsTreeViewLightPatternItemSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Parent <> nil) and (Node.Parent.Parent <> nil) and
    (Node.Parent.Parent.Text = 'Light patterns') then
    Result := True;
end;

procedure TFormMapGen.TreeViewClimaticZoneAction;
var
  ZoneName: string;
  Node: TTreeNode;
  Zone: TXClimaticZoneItem;
begin
  Node := TreeViewClimaticZones.Selected;
  ZoneName := Node.Text;
  Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
  EditClimaticZoneName.Enabled := True;
  LabelClimaticZoneName.Enabled := True;
  EditClimaticZoneName.Text := Zone.Name;
end;

procedure TFormMapGen.TreeViewHeightZoneAction;
var
  ZoneName: string;
  Node: TTreeNode;
  Zone: TXClimaticZoneItem;
  Item: TXHeightTileZoneItem;
begin
  Node := TreeViewClimaticZones.Selected;
  ZoneName := Node.Parent.Parent.Text;
  Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
  Item := Zone.HeightTileZonesCollection.HeightTileZoneItem[Node.Index];
  HeightTileZoneForm.HeightTileZoneItem := Item;
  HeightTileZoneForm.TreeNode := Node;
  HeightTileZoneForm.Show;
end;

procedure TFormMapGen.TreeViewAngleZoneAction;
var
  ZoneName: string;
  Node: TTreeNode;
  Zone: TXClimaticZoneItem;
  Item: TXAngleTileZoneItem;
begin
  Node := TreeViewClimaticZones.Selected;
  ZoneName := Node.Parent.Parent.Text;
  Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
  Item := Zone.AngleTileZonesCollection.AngleTileZoneItem[StrToInt(Node.Text)];
  AngleTileZoneForm.Project := FProject;
  AngleTileZoneForm.AngleTileZoneItem := Item;
  AngleTileZoneForm.Show;
end;

procedure TFormMapGen.TreeViewPatternCoverAction;
var
  ZoneName: string;
  Node: TTreeNode;
  Zone: TXClimaticZoneItem;
  Cover: TXPatternCover;
begin
  Node := TreeViewClimaticZones.Selected;
  ZoneName := Node.Parent.Parent.Text;
  Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
  Cover := Zone.PatternCoverList.PatternCover[Node.Index];
  PatternCoverForm.Project := FProject;
  PatternCoverForm.PatternCover := Cover;
  PatternCoverForm.Node := Node;
  PatternCoverForm.Show;
end;

procedure TFormMapGen.TreeViewTileCoverAction;
var
  ZoneName: string;
  Node: TTreeNode;
  Zone: TXClimaticZoneItem;
  HeightZone: TXHeightTileZoneItem;
  Cover: TXTileCoverItem;
begin
  Node := TreeViewClimaticZones.Selected;
  ZoneName := Node.Parent.Parent.Parent.Text;
  Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
  HeightZone := Zone.HeightTileZonesCollection.HeightTileZoneItem[Node.Parent.Index];
  Cover := HeightZone.TileCovers.TileCoverItem[StrToInt(Node.Text)];
  TileCoverForm.Project := FProject;
  TileCoverForm.TileCoverItem := Cover;
  TileCoverForm.Show;
end;

procedure TFormMapGen.TreeViewTerrainLocalPresetAction;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  LabelTerrainLocalPresetName.Enabled := True;
  EditTerrainLocalPresetName.Enabled := True;
  EditTerrainLocalPresetName.Text := Node.Text;
end;

procedure TFormMapGen.TreeViewLocalParamsItemAction;
var
  ZoneName: string;
  Node: TTreeNode;
  Zone: TXClimaticZoneItem;
  Preset: TXTerrainLocalPreset;
  Params: TXTerrainLocalParams;
begin
  Node := TreeViewClimaticZones.Selected;
  ZoneName := Node.Parent.Parent.Parent.Text;
  Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
  Preset := Zone.TerrainLocalPresetList.GetPresetByName(Node.Parent.Text);
  Params := Preset.TerrainLocalParams[StrToInt(Node.Text)];
  LocalParamsItemForm.Project := FProject;
  LocalParamsItemForm.TerrainLocalParams := Params;
  LocalParamsItemForm.Show;
end;

procedure TFormMapGen.TreeViewLightPatternAction;
var
  ZoneName: string;
  Node: TTreeNode;
  Zone: TXClimaticZoneItem;
  Item: TXLightPatternItem;
  Season: TXSeasonType;
begin
  Node := TreeViewClimaticZones.Selected;
  ZoneName := Node.Parent.Parent.Parent.Text;
  Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
  Season := StrToSeasonType(Node.Parent.Text);
  Item := Zone.LightPatterns[Ord(Season)].LightPattern[Node.Index];
  LightPatternItemForm.Project := FProject;
  LightPatternItemForm.LightPattern := Item;
  LightPatternItemForm.TreeNode := Node;
  LightPatternItemForm.Show;
end;

procedure TFormMapGen.TreeViewReplaceIndices(Node: TTreeNode);
var
  I: Integer;
begin
  for I := 0 to Node.Count - 1 do
    Node.Item[I].Text := IntToStr(I);
end;

procedure TFormMapGen.SpeedButtonLTClick(Sender: TObject);
begin
  FStringGridShiftI := 0;
  FStringGridShiftJ := 0;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.SpeedButtonMTClick(Sender: TObject);
var
  N: Integer;
begin
  N := FProject.MapGen.GlobalParams.CellsResolution;
  FStringGridShiftI := N;
  FStringGridShiftJ := 0;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.SpeedButtonRTClick(Sender: TObject);
var
  N: Integer;
begin
  N := FProject.MapGen.GlobalParams.CellsResolution;
  FStringGridShiftI := 2 * N;
  FStringGridShiftJ := 0;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.SpeedButtonLMClick(Sender: TObject);
var
  N: Integer;
begin
  N := FProject.MapGen.GlobalParams.CellsResolution;
  FStringGridShiftI := 0;
  FStringGridShiftJ := N;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.SpeedButtonMapClick(Sender: TObject);
var
  N: Integer;
begin
  N := FProject.MapGen.GlobalParams.CellsResolution;
  FStringGridShiftI := N;
  FStringGridShiftJ := N;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.SpeedButtonRMClick(Sender: TObject);
var
  N: Integer;
begin
  N := FProject.MapGen.GlobalParams.CellsResolution;
  FStringGridShiftI := 2 * N;
  FStringGridShiftJ := N;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.SpeedButtonLBClick(Sender: TObject);
var
  N: Integer;
begin
  N := FProject.MapGen.GlobalParams.CellsResolution;
  FStringGridShiftI := 0;
  FStringGridShiftJ := 2 * N;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.SpeedButtonMBClick(Sender: TObject);
var
  N: Integer;
begin
  N := FProject.MapGen.GlobalParams.CellsResolution;
  FStringGridShiftI := N;
  FStringGridShiftJ := 2 * N;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.SpeedButtonRBClick(Sender: TObject);
var
  N: Integer;
begin
  N := FProject.MapGen.GlobalParams.CellsResolution;
  FStringGridShiftI := 2 * N;
  FStringGridShiftJ := 2 * N;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.FormShow(Sender: TObject);
var
  N: Integer;
begin
  RefreshGroupBoxLocalTerrainParams;
  N := FProject.MapGen.GlobalParams.CellsResolution;
  SpeedButtonMap.Down := True;
  FStringGridShiftI := N;
  FStringGridShiftJ := N;
  RefreshStringGridMapCells;
  StringGridParams.ColCount := FProject.MapGen.GlobalParams.CellsResolution;
  StringGridParams.RowCount := FProject.MapGen.GlobalParams.CellsResolution;
  DisableLocalParamsEdit;
  RefreshGroupBoxMapCovers;
end;

procedure TFormMapGen.TreeViewClimaticZonesDblClick(Sender: TObject);
begin
  if IsTreeViewClimaticZoneSelected then
    TreeViewClimaticZoneAction
  else
  begin
    EditClimaticZoneName.Text := '';
    EditClimaticZoneName.Enabled := False;
    LabelClimaticZoneName.Enabled := False;
  end;
  if IsTreeViewTerrainLocalPresetSelected then
    TreeViewTerrainLocalPresetAction
  else
  begin
    EditTerrainLocalPresetName.Text := '';
    EditTerrainLocalPresetName.Enabled := False;
    LabelTerrainLocalPresetName.Enabled := False;
  end;
  if IsTreeViewHeightZoneSelected then
    TreeViewHeightZoneAction;
  if IsTreeViewAngleZoneSelected then
    TreeViewAngleZoneAction;
  if IsTreeViewTileCoverSelected then
    TreeViewTileCoverAction;
  if IsTreeViewPatternCoverSelected then
    TreeViewPatternCoverAction;
  if IsTreeViewLocalParamsItemSelected then
    TreeViewLocalParamsItemAction;
  if IsTreeViewLightPatternItemSelected then
    TreeViewLightPatternAction;
end;

procedure TFormMapGen.TreeViewClimaticZonesClick(Sender: TObject);
var
  Node: TTreeNode;
begin
  if IsTreeViewClimaticZonesSelected then
  begin
    ButtonAddMapCover.Enabled := True;
    ButtonDeleteMapCover.Enabled := False;
  end;
  if IsTreeViewClimaticZoneSelected then
  begin
    ButtonAddMapCover.Enabled := False;
    ButtonDeleteMapCover.Enabled := True;
    TreeViewClimaticZoneAction;
  end
  else
  begin
    EditClimaticZoneName.Text := '';
    EditClimaticZoneName.Enabled := False;
    LabelClimaticZoneName.Enabled := False;
  end;
  if IsTreeViewHeightZonesSelected then
  begin
    ButtonAddMapCover.Enabled := True;
    ButtonDeleteMapCover.Enabled := False;
  end;
  if IsTreeViewHeightZoneSelected then
  begin
    ButtonAddMapCover.Enabled := True;
    ButtonDeleteMapCover.Enabled := True;
  end;
  if IsTreeViewAngleZonesSelected then
  begin
    ButtonAddMapCover.Enabled := True;
    ButtonDeleteMapCover.Enabled := False;
  end;
  if IsTreeViewAngleZoneSelected then
  begin
    ButtonAddMapCover.Enabled := False;
    ButtonDeleteMapCover.Enabled := True;
  end;
  if IsTreeViewPatternCoversSelected then
  begin
    ButtonAddMapCover.Enabled := True;
    ButtonDeleteMapCover.Enabled := False;
  end;
  if IsTreeViewPatternCoverSelected then
  begin
    ButtonAddMapCover.Enabled := False;
    ButtonDeleteMapCover.Enabled := True;
  end;
  if IsTreeViewTileCoverSelected then
  begin
    ButtonAddMapCover.Enabled := False;
    ButtonDeleteMapCover.Enabled := True;
  end;
  if IsTreeViewTerrainLocalPresetsSelected then
  begin
    ButtonAddMapCover.Enabled := True;
    ButtonDeleteMapCover.Enabled := False;
  end;
  if IsTreeViewTerrainLocalPresetSelected then
  begin
    ButtonAddMapCover.Enabled := True;
    ButtonDeleteMapCover.Enabled := True;
    TreeViewTerrainLocalPresetAction;
  end
  else
  begin
    EditTerrainLocalPresetName.Text := '';
    EditTerrainLocalPresetName.Enabled := False;
    LabelTerrainLocalPresetName.Enabled := False;
  end;
  if IsTreeViewLocalParamsItemSelected then
  begin
    ButtonAddMapCover.Enabled := False;
    ButtonDeleteMapCover.Enabled := True;
  end;
  if IsTreeViewLightPatternsSelected then
  begin
    ButtonAddMapCover.Enabled := False;
    ButtonDeleteMapCover.Enabled := False;
  end;
  if IsTreeViewSeasonLightPatternsSelected then
  begin
    ButtonAddMapCover.Enabled := True;
    ButtonDeleteMapCover.Enabled := False;
  end;
  if IsTreeViewLightPatternItemSelected then
  begin
    ButtonAddMapCover.Enabled := False;
    ButtonDeleteMapCover.Enabled := True;
  end;
  if IsTreeViewClimaticZoneSelected then
    ButtonSetClimaticZone.Enabled := True
  else
    ButtonSetClimaticZone.Enabled := False;
  ButtonSetTerrainLocalPreset.Enabled := False;
  if IsTreeViewTerrainLocalPresetSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    if Node.Parent.Parent.Text = FProject.MapGen.MapCoverCollection.CurrentClimaticZone.Name then
      ButtonSetTerrainLocalPreset.Enabled := True;
  end;
end;

procedure TFormMapGen.ButtonAddMapCoverClick(Sender: TObject);
var
  ZoneName, NewName: string;
  NewNode, Node: TTreeNode;
  Zone: TXClimaticZoneItem;
  HeightZone: TXHeightTileZoneItem;
  Cover: TXPatternCover;
  Preset: TXTerrainLocalPreset;
  LightPattern: TXLightPatternItem;
begin
  if IsTreeViewClimaticZonesSelected then
  begin
    if InputQuery('Climatic Zone Name', 'Enter climatic zone name', NewName) then
    begin
      Zone := FProject.MapGen.MapCoverCollection.AddClimaticZoneItem;
      Zone.Name := NewName;
      Node := TreeViewClimaticZones.Items[0];
      with FProject.MapGen.MapCoverCollection do
        Node := TreeViewClimaticZones.Items.AddChild(Node, ClimaticZoneItem[Count - 1].Name);
      TreeViewClimaticZones.Items.AddChild(Node, 'Height tile zones');
      TreeViewClimaticZones.Items.AddChild(Node, 'Angle tile zones');
      TreeViewClimaticZones.Items.AddChild(Node, 'Pattern covers');
      TreeViewClimaticZones.Items.AddChild(Node, 'Local presets');
      TreeViewClimaticZones.Items.AddChild(Node, 'Light patterns');
    end;
  end
  else if IsTreeViewHeightZonesSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    ZoneName := Node.Parent.Text;
    Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
    HeightZone := Zone.HeightTileZonesCollection.AddHeightTileZoneItem;
    NewNode := TreeViewClimaticZones.Items.AddChild(Node, HeightZone.Name);
  end
  else if IsTreeViewHeightZoneSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    ZoneName := Node.Parent.Parent.Text;
    Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
    HeightZone := Zone.HeightTileZonesCollection.HeightTileZoneItem[Node.Index];
    HeightZone.TileCovers.AddTileCoverItem;
    NewNode := TreeViewClimaticZones.Items.AddChild(Node, IntToStr(Node.Count));
  end
  else if IsTreeViewAngleZonesSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    ZoneName := Node.Parent.Text;
    Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
    Zone.AngleTileZonesCollection.AddAngleTileZoneItem;
    NewNode := TreeViewClimaticZones.Items.AddChild(Node, IntToStr(Node.Count));
  end
  else if IsTreeViewPatternCoversSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    ZoneName := Node.Parent.Text;
    Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
    Cover := Zone.PatternCoverList.AddPatternCover;
    NewNode := TreeViewClimaticZones.Items.AddChild(Node, Cover.PatternName);
    PatternCoverForm.Project := FProject;
    PatternCoverForm.PatternCover := Cover;
    PatternCoverForm.Node := NewNode;
    PatternCoverForm.Show;
  end
  else if IsTreeViewTerrainLocalPresetsSelected then
  begin
    if InputQuery('Terrain Local Preset Name', 'Enter preset name', NewName) then
    begin
      Node := TreeViewClimaticZones.Selected;
      ZoneName := Node.Parent.Text;
      Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
      Preset := Zone.TerrainLocalPresetList.AddTerrainLocalPreset;
      Preset.Name := NewName;
      NewNode := TreeViewClimaticZones.Items.AddChild(Node, NewName);
    end;
  end
  else if IsTreeViewTerrainLocalPresetSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    ZoneName := Node.Parent.Parent.Text;
    Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
    Preset := Zone.TerrainLocalPresetList.GetPresetByName(Node.Text);
    Preset.AddTerrainLocalParams;
    NewNode := TreeViewClimaticZones.Items.AddChild(Node, IntToStr(Node.Count));
  end
  else if IsTreeViewSeasonLightPatternsSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    ZoneName := Node.Parent.Parent.Text;
    Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
    LightPattern := Zone.LightPatterns[Ord(StrToSeasonType(Node.Text))].AddLightPattern;
    NewNode := TreeViewClimaticZones.Items.AddChild(Node, LightPattern.FID);
    NewNode.Selected := True;
    Node.Expanded := True;
    LightPatternItemForm.Project := FProject;
    LightPatternItemForm.LightPattern := LightPattern;
    LightPatternItemForm.TreeNode := NewNode;
    LightPatternItemForm.Show;
  end;
end;

procedure TFormMapGen.EditClimaticZoneNameChange(Sender: TObject);
var
  ZoneName: string;
  Zone: TXClimaticZoneItem;
  Node: TTreeNode;
begin
  if IsTreeViewClimaticZoneSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    ZoneName := Node.Text;
    Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
    Zone.Name := EditClimaticZoneName.Text;
    Node.Text := EditClimaticZoneName.Text;
    if Zone = FProject.MapGen.MapCoverCollection.CurrentClimaticZone then
      EditCurrentClimaticZone.Text := EditClimaticZoneName.Text;
  end;
end;

procedure TFormMapGen.ButtonDeleteMapCoverClick(Sender: TObject);
var
  ZoneName: string;
  Zone: TXClimaticZoneItem;
  HeightZone: TXHeightTileZoneItem;
  Preset: TXTerrainLocalPreset;
  Season: TXSeasonType;
  Node, ParentNode: TTreeNode;
  Index: Integer;
begin
  Node := TreeViewClimaticZones.Selected;
  ParentNode := Node.Parent;
  if IsTreeViewClimaticZoneSelected then
  begin
    ZoneName := Node.Text;
    Index := FProject.MapGen.MapCoverCollection.ClimaticZoneIndexByName(ZoneName);
    FProject.MapGen.MapCoverCollection.Delete(Index);
    Node.Delete;
  end
  else if IsTreeViewHeightZoneSelected then
  begin
    ZoneName := Node.Parent.Parent.Text;
    Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
    Zone.HeightTileZonesCollection.Delete(Node.Index);
    Node.Delete;
  end
  else if IsTreeViewAngleZoneSelected then
  begin
    ZoneName := Node.Parent.Parent.Text;
    Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
    Zone.AngleTileZonesCollection.Delete(Node.Index);
    Node.Delete;
    TreeViewReplaceIndices(ParentNode);
  end
  else if IsTreeViewPatternCoverSelected then
  begin
    ZoneName := Node.Parent.Parent.Text;
    Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
    Zone.PatternCoverList.Delete(Node.Index);
    Node.Delete;
  end
  else if IsTreeViewTileCoverSelected then
  begin
    ZoneName := Node.Parent.Parent.Parent.Text;
    Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
    HeightZone := Zone.HeightTileZonesCollection.HeightTileZoneItem[Node.Parent.Index];
    HeightZone.TileCovers.Delete(Node.Index);
    Node.Delete;
    TreeViewReplaceIndices(ParentNode);
  end
  else if IsTreeViewTerrainLocalPresetSelected then
  begin
    ZoneName := Node.Parent.Parent.Text;
    Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
    Zone.TerrainLocalPresetList.DeleteTerrainLocalPresetByName(Node.Text);
    Node.Delete;
  end
  else if IsTreeViewLocalParamsItemSelected then
  begin
    ZoneName := Node.Parent.Parent.Parent.Text;
    Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
    Preset := Zone.TerrainLocalPresetList.GetPresetByName(Node.Parent.Text);
    Preset.Delete(Node.Index);
    Node.Delete;
    TreeViewReplaceIndices(ParentNode);
  end
  else if IsTreeViewLightPatternItemSelected then
  begin
    ZoneName := Node.Parent.Parent.Parent.Text;
    Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
    Season := StrToSeasonType(Node.Parent.Text);
    Zone.LightPatterns[Ord(Season)].Delete(Node.Index);
    Node.Delete;
  end;
end;

procedure TFormMapGen.ButtonLoadAllClick(Sender: TObject);
begin
  with FProject.MapGen do
  begin
    GlobalParams.LoadFromFile(Self.FProject.Resource.DirPath + Self.FProject.Resource.GenTerrainGlobalParamsFileName);
    LocalParams.LoadFromFile(Self.FProject.Resource.DirPath + Self.FProject.Resource.GenTerrainLocalParamsFileName);
    MapCoverCollection.LoadFromFile(Self.FProject.Resource.DirPath + Self.FProject.Resource.MapCoverCollectionFileName);
    CastleGenerator.LoadFromFile(GlobalParams.CastlesFileName);
  end;
  FProject.DecalSetManager.DecalSetList.LoadFromFile(FProject.Resource.DecalSetListFileName);
  FProject.MapGen.Initialize;
  ReadGlobalTerrainParams;
  RefreshGroupBoxLocalTerrainParams;
  RefreshGroupBoxMapCovers;
  InitializeStringGridMapCells;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.ButtonSetClimaticZoneClick(Sender: TObject);
var
  ZoneName: string;
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  ZoneName := Node.Text;
  with FProject.MapGen.MapCoverCollection do
  begin
    CurrentIndex := ClimaticZoneIndexByName(ZoneName);
    EditCurrentClimaticZone.Text := ZoneName;
    if CurrentClimaticZone.TerrainLocalPresetList.CurrentPreset <> nil then
      EditCurrentTerrainLocalPreset.Text := CurrentClimaticZone.TerrainLocalPresetList.CurrentPreset.Name
    else
      EditCurrentTerrainLocalPreset.Text := '';
  end;
end;

procedure TFormMapGen.ButtonGenerateCellsInfoClick(Sender: TObject);
begin
  FProject.MapGen.GenerateCellsInfo;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.EditTerrainLocalPresetNameChange(Sender: TObject);
var
  ZoneName: string;
  Node: TTreeNode;
  Zone: TXClimaticZoneItem;
  Preset: TXTerrainLocalPreset;
begin
  if IsTreeViewTerrainLocalPresetSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    ZoneName := Node.Parent.Parent.Text;
    Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
    Preset := Zone.TerrainLocalPresetList.GetPresetByName(Node.Text);
    Preset.Name := EditTerrainLocalPresetName.Text;
    Node.Text := EditTerrainLocalPresetName.Text;
    if Preset = FProject.MapGen.MapCoverCollection.CurrentClimaticZone.TerrainLocalPresetList.CurrentPreset then
      EditCurrentTerrainLocalPreset.Text := EditTerrainLocalPresetName.Text;
  end;
end;

procedure TFormMapGen.ButtonSetTerrainLocalPresetClick(Sender: TObject);
var
  ZoneName: string;
  Node: TTreeNode;
  Zone: TXClimaticZoneItem;
begin
  if IsTreeViewTerrainLocalPresetSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    ZoneName := Node.Parent.Parent.Text;
    Zone := FProject.MapGen.MapCoverCollection.ClimaticZoneByName(ZoneName);
    Zone.TerrainLocalPresetList.CurrentIndex := Node.Index;
    EditCurrentTerrainLocalPreset.Text := Node.Text;
  end;
end;

procedure TFormMapGen.ButtonTileSmoothListFileNameClick(Sender: TObject);
begin
  if OpenDialog.Execute then
    EditTileSmoothListFileName.Text := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
end;

end.
