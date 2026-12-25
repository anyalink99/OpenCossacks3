unit frmGlobalMap;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtDlgs;

type
  TGlobalMapForm = class(TForm)
    EditTileCoverFileName: TEdit;
    LabelTileCoverFileName: TLabel;
    ButtonOpenTileCoverFile: TButton;
    OpenDialog: TOpenDialog;
    EditHeightDataFileName: TEdit;
    LabelHeightDataFileName: TLabel;
    ButtonOpenHeightDataFile: TButton;
    OpenPictureDialog: TOpenPictureDialog;
    EditMinHeight: TEdit;
    LabelMinHeight: TLabel;
    EditMaxHeight: TEdit;
    LabelMaxHeight: TLabel;
    ButtonSave: TButton;
    SaveDialog: TSaveDialog;
    ButtonLoad: TButton;
    EditSurfaceFileName: TEdit;
    LabelSurfaceFileName: TLabel;
    ButtonOpenSurfaceFileName: TButton;
    ButtonGenerate: TButton;
    EditWidth: TEdit;
    LabelWidth: TLabel;
    EditHeight: TEdit;
    LabelHeight: TLabel;
    ButtonApply: TButton;
    EditSharpFactor: TEdit;
    LabelSharpFactor: TLabel;
    EditSmoothPasses: TEdit;
    LabelSmoothPasses: TLabel;
    EditTileSmoothPasses: TEdit;
    LabelTileSmoothPasses: TLabel;
    EditTileSmoothListFileName: TEdit;
    LabelTileSmoothListFileName: TLabel;
    ButtonTileSmoothListFileName: TButton;
    EditMaxDepth: TEdit;
    LabelMaxDepth: TLabel;
    CheckBoxAddWater: TCheckBox;
    EditTownFailCount: TEdit;
    LabelTownFailCount: TLabel;
    EditTownTypesFileName: TEdit;
    LabelTownTypesFileName: TLabel;
    ButtonTownTypesFileName: TButton;
    EditTownListFileName: TEdit;
    LabelTownListFileName: TLabel;
    ButtonTownListFileName: TButton;
    CheckBoxIsGenerateTerrain: TCheckBox;
    EditTownRoadName: TEdit;
    LabelTownRoadName: TLabel;
    CheckBoxIsAddPatterns: TCheckBox;
    CheckBoxIsAddTowns: TCheckBox;
    CheckBoxIsAddRoads: TCheckBox;
    EditVillageRoadName: TEdit;
    LabelVillageRoadName: TLabel;
    EditRandomKey: TEdit;
    LabelRandomKey: TLabel;
    CheckBoxNoIntersect: TCheckBox;
    EditRoadFactor: TEdit;
    LabelRoadFactor: TLabel;
    CheckBoxUpdateTerrain: TCheckBox;
    EditDepthDataFileName: TEdit;
    LabelDepthDataFileName: TLabel;
    ButtonOpenDepthDataFile: TButton;
    EditWaterBlocks: TEdit;
    LabelWaterBlocks: TLabel;
    EditWaterOffset: TEdit;
    LabelWaterOffset: TLabel;
    EditWaterSmoothPasses: TEdit;
    LabelWaterSmoothPasses: TLabel;
    EditWaterSmoothFactor: TEdit;
    LabelWaterSmoothFactor: TLabel;
    EditWaterSmoothRadius: TEdit;
    LabelWaterSmoothRadius: TLabel;
    ButtonPrepareRivers: TButton;
    CheckBoxIsAddRivers: TCheckBox;
    EditRiverPointsDistance: TEdit;
    LabelRiverPointsDistance: TLabel;
    EditWaterCollisionTag: TEdit;
    LabelWaterCollisionTag: TLabel;
    EditRiverPlateauFactor: TEdit;
    LabelRiverPlateauFactor: TLabel;
    LabelRiverDepthFactor: TLabel;
    EditRiverDepthFactor: TEdit;
    EditRiverSmRadiusFactor: TEdit;
    LabelRiverSmRadiusFactor: TLabel;
    EditRiverSmPassesFactor: TEdit;
    LabelRiverSmPassesFactor: TLabel;
    CheckBoxIsResetHeightField: TCheckBox;
    EditRiverMinPlateauRadius: TEdit;
    LabelRiverMinPlateauRadius: TLabel;
    LabelGlobalCoverFileName: TLabel;
    EditGlobalCoverFileName: TEdit;
    ButtonGlobalCoverFileName: TButton;
    LabelRiverMapFileName: TLabel;
    EditRiverMapFileName: TEdit;
    ButtonRiversFileName: TButton;
    LabelForestPatternsFileName: TLabel;
    EditForestPatternsFileName: TEdit;
    ButtonForestPatternsFileName: TButton;
    CheckBoxIsAddForest: TCheckBox;
    ButtonSaveAngleMap: TButton;
    EditTileChallengeFactor: TEdit;
    LabelTileChallengeFactor: TLabel;
    ButtonSaveRiverKeyPoints: TButton;
    CheckBoxGetRiverPoints: TCheckBox;
    CheckBoxLoadRivers: TCheckBox;
    EditForestMapFileName: TEdit;
    LabelForestMapFileName: TLabel;
    ButtonForestMapFileName: TButton;
    EditTileChallengeFileName: TEdit;
    LabelTileChallengeFileName: TLabel;
    ButtonTileChallengeFileName: TButton;
    LabelForestTileChallengeFileName: TLabel;
    EditForestTileChallengeFileName: TEdit;
    ButtonForestTileChallengeFileName: TButton;
    EditRiverKeyPointsFileName: TEdit;
    LabelRiverKeyPointsFileName: TLabel;
    ButtonRiverKeyPointsFileName: TButton;
    ButtonLoadPatterns: TButton;
    LabelTownSmoothFactor: TLabel;
    EditTownSmoothFactor: TEdit;
    LabelTownSmoothPasses: TLabel;
    EditTownSmoothPasses: TEdit;
    LabelTownSmoothRadiusFactor: TLabel;
    EditTownSmoothRadiusFactor: TEdit;
    ButtonSmoothTiles: TButton;
    EditStraightRoadDistance: TEdit;
    LabelStraightRoadDistance: TLabel;
    ButtonTipRiverKeyPoints: TButton;
    EditMinBridgeDistance: TEdit;
    LabelMinBridgeDistance: TLabel;
    EditRoadFailCount: TEdit;
    LabelRoadFailCount: TLabel;
    EditBridgeCollapseDist: TEdit;
    LabelBridgeCollapseDist: TLabel;
    EditMinBridgeAngle: TEdit;
    LabelMinBridgeAngle: TLabel;
    EditRiverDecalCurve: TEdit;
    LabelRiverDecalCurve: TLabel;
    EditRoadWaterFactor: TEdit;
    LabelRoadWaterFactor: TLabel;
    ButtonLoadData: TButton;
    ButtonClearBridgeCollision: TButton;
    procedure ButtonOpenTileCoverFileClick(Sender: TObject);
    procedure ButtonOpenHeightDataFileClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonLoadClick(Sender: TObject);
    procedure ButtonOpenSurfaceFileNameClick(Sender: TObject);
    procedure ButtonGenerateClick(Sender: TObject);
    procedure ButtonApplyClick(Sender: TObject);
    procedure EditChange(Sender: TObject);
    procedure ButtonTileSmoothListFileNameClick(Sender: TObject);
    procedure ButtonTownTypesFileNameClick(Sender: TObject);
    procedure ButtonTownListFileNameClick(Sender: TObject);
    procedure ButtonOpenDepthDataFileClick(Sender: TObject);
    procedure ButtonWaterSmoothClick(Sender: TObject);
    procedure ButtonPrepareRiversClick(Sender: TObject);
    procedure ButtonGlobalCoverFileNameClick(Sender: TObject);
    procedure ButtonRiversFileNameClick(Sender: TObject);
    procedure ButtonForestPatternsFileNameClick(Sender: TObject);
    procedure ButtonSaveAngleMapClick(Sender: TObject);
    procedure ButtonLoadRiverKeyPointsClick(Sender: TObject);
    procedure ButtonSaveRiverKeyPointsClick(Sender: TObject);
    procedure ButtonForestMapFileNameClick(Sender: TObject);
    procedure ButtonTileChallengeFileNameClick(Sender: TObject);
    procedure ButtonForestTileChallengeFileNameClick(Sender: TObject);
    procedure ButtonRiverKeyPointsFileNameClick(Sender: TObject);
    procedure ButtonLoadPatternsClick(Sender: TObject);
    procedure ButtonSmoothTilesClick(Sender: TObject);
    procedure ButtonTipRiverKeyPointsClick(Sender: TObject);
    procedure ButtonSmoothCollisionClick(Sender: TObject);
    procedure ButtonLoadDataClick(Sender: TObject);
    procedure ButtonClearBridgeCollisionClick(Sender: TObject);
  private
    FProject: TObject;
    procedure SetProject(Value: TObject);
  public
    procedure Update; reintroduce;
    procedure RestoreEditBackground;
  published
    property Project: TObject read FProject write SetProject;
  end;

function GlobalMapForm: TGlobalMapForm;

implementation

uses
  XGlobalMap, XHorizonRender, XMap, XMisc, XPattern, XProject, XRenderer, XResource, XTerrain, XTileSmooth, XTrackNode,
  XWorld;

{$R *.dfm}

var
  vGlobalMapForm: TGlobalMapForm;

function GlobalMapForm: TGlobalMapForm;
begin
  if vGlobalMapForm = nil then
    vGlobalMapForm := TGlobalMapForm.Create(nil);
  Result := vGlobalMapForm;
end;

procedure TGlobalMapForm.ButtonOpenTileCoverFileClick(Sender: TObject);
var
  FileName: string;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.TileCoverFileName := FileName;
    EditTileCoverFileName.Text := FileName;
  end;
end;

procedure TGlobalMapForm.SetProject(Value: TObject);
begin
  FProject := Value;
  Update;
end;

procedure TGlobalMapForm.Update;
begin
  with TXProject(FProject).GlobalMapGen do
  begin
    EditTileCoverFileName.Text := TileCoverFileName;
    EditHeightDataFileName.Text := HeightDataFileName;
    EditDepthDataFileName.Text := DepthDataFileName;
    EditSurfaceFileName.Text := SurfaceFileName;
    EditTileSmoothListFileName.Text := TileSmoothListFileName;
    EditTownTypesFileName.Text := TownTypesFileName;
    EditTownListFileName.Text := FractionsFileName;
    EditGlobalCoverFileName.Text := GlobalCoverFileName;
    EditRiverMapFileName.Text := RiverMapFileName;
    EditForestPatternsFileName.Text := ForestPatternsFileName;
    EditForestMapFileName.Text := ForestMapFileName;
    EditTileChallengeFileName.Text := TileChallengeFileName;
    EditForestTileChallengeFileName.Text := ForestTileChallengeFileName;
    EditRiverKeyPointsFileName.Text := RiverKeyPointsFileName;
    EditRandomKey.Text := IntToStr(RandKey);
    EditMinHeight.Text := FloatToStr(MinHeight);
    EditMaxHeight.Text := FloatToStr(MaxHeight);
    EditMaxDepth.Text := FloatToStr(MaxDepth);
    EditWidth.Text := IntToStr(MapWidth);
    EditHeight.Text := IntToStr(MapHeight);
    EditSharpFactor.Text := FloatToStr(SharpFactor);
    EditSmoothPasses.Text := FloatToStr(SmoothPasses);
    EditTileSmoothPasses.Text := FloatToStr(TileSmoothPasses);
    EditTownFailCount.Text := FloatToStr(TownFailCount);
    EditTownRoadName.Text := TownRoadName;
    EditVillageRoadName.Text := VillageRoadName;
    EditRoadFactor.Text := FloatToStr(RoadFactor);
    EditWaterBlocks.Text := IntToStr(WaterBlocks);
    EditWaterOffset.Text := FloatToStr(WaterOffset);
    EditWaterSmoothPasses.Text := IntToStr(WaterSmoothPasses);
    EditWaterSmoothFactor.Text := FloatToStr(WaterSmoothFactor);
    EditWaterSmoothRadius.Text := FloatToStr(WaterSmoothRadius);
    EditRiverPointsDistance.Text := FloatToStr(RiverPointsDistance);
    EditWaterCollisionTag.Text := IntToStr(WaterCollisionTag);
    EditRiverMinPlateauRadius.Text := FloatToStr(RiverMinPlateauRadius);
    EditRiverPlateauFactor.Text := FloatToStr(RiverPlateauFactor);
    EditRiverDepthFactor.Text := FloatToStr(RiverDepthFactor);
    EditRiverSmRadiusFactor.Text := FloatToStr(RiverSmRadiusFactor);
    EditRiverSmPassesFactor.Text := FloatToStr(RiverSmPassesFactor);
    EditTileChallengeFactor.Text := FloatToStr(TileChallengeFactor);
    EditTownSmoothRadiusFactor.Text := FloatToStr(TownSmoothRadiusFactor);
    EditTownSmoothFactor.Text := FloatToStr(TownSmoothFactor);
    EditTownSmoothPasses.Text := IntToStr(TownSmoothPasses);
    EditStraightRoadDistance.Text := FloatToStr(StraightRoadDistance);
    EditMinBridgeDistance.Text := FloatToStr(MinBridgeDistance);
    EditRoadFailCount.Text := IntToStr(RoadFailCount);
    EditBridgeCollapseDist.Text := FloatToStr(BridgeCollapseDist);
    EditMinBridgeAngle.Text := FloatToStr(MinBridgeAngle);
    EditRiverDecalCurve.Text := FloatToStr(RiverDecalCurve);
    EditRoadWaterFactor.Text := FloatToStr(RoadWaterFactor);
    CheckBoxAddWater.Checked := IsAddWater;
    CheckBoxIsGenerateTerrain.Checked := IsGenerateTerrain;
    CheckBoxIsAddPatterns.Checked := IsAddPatterns;
    CheckBoxIsAddTowns.Checked := IsAddTowns;
    CheckBoxIsAddRoads.Checked := IsAddRoads;
    CheckBoxIsAddRivers.Checked := IsAddRivers;
    CheckBoxIsAddForest.Checked := IsAddForest;
    CheckBoxIsResetHeightField.Checked := IsResetHeightField;
    CheckBoxNoIntersect.Checked := NoIntersect;
    CheckBoxUpdateTerrain.Checked := UpdateTerrain;
    CheckBoxLoadRivers.Checked := LoadRivers;
    CheckBoxGetRiverPoints.Checked := GetRiverPoints;
  end;
  RestoreEditBackground;
end;

procedure TGlobalMapForm.ButtonOpenHeightDataFileClick(Sender: TObject);
var
  FileName: string;
begin
  if OpenPictureDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenPictureDialog.FileName);
    TXProject(FProject).GlobalMapGen.HeightDataFileName := FileName;
    EditHeightDataFileName.Text := FileName;
  end;
end;

procedure TGlobalMapForm.ButtonSaveClick(Sender: TObject);
begin
  with TXProject(FProject) do
    GlobalMapGen.SaveToFile(Resource.GlobalMapSettingsFileName);
end;

procedure TGlobalMapForm.ButtonLoadClick(Sender: TObject);
begin
  TXProject(FProject).GlobalMapGen.LoadFromFile(TXProject(FProject).Resource.GlobalMapSettingsFileName);
  Update;
end;

procedure TGlobalMapForm.ButtonOpenSurfaceFileNameClick(Sender: TObject);
var
  FileName: string;
begin
  if OpenPictureDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenPictureDialog.FileName);
    TXProject(FProject).GlobalMapGen.SurfaceFileName := FileName;
    EditSurfaceFileName.Text := FileName;
  end;
end;

procedure TGlobalMapForm.ButtonGenerateClick(Sender: TObject);
begin
  EditRandomKey.Text := IntToStr(TXProject(FProject).GlobalMapGen.RandKey);
  EditRandomKey.Color := clSilver;
  TXProject(FProject).GlobalMapGen.GenerateMap;
end;

procedure TGlobalMapForm.ButtonApplyClick(Sender: TObject);
begin
  with TXProject(FProject).GlobalMapGen do
  begin
    RandKey := StrToInt64(EditRandomKey.Text);
    MinHeight := StrToFloat(EditMinHeight.Text);
    MaxHeight := StrToFloat(EditMaxHeight.Text);
    MaxDepth := StrToFloat(EditMaxDepth.Text);
    MapWidth := StrToInt(EditWidth.Text);
    MapHeight := StrToInt(EditHeight.Text);
    SharpFactor := StrToFloat(EditSharpFactor.Text);
    SmoothPasses := StrToInt(EditSmoothPasses.Text);
    TileSmoothPasses := StrToInt(EditTileSmoothPasses.Text);
    TownFailCount := StrToInt(EditTownFailCount.Text);
    TownRoadName := EditTownRoadName.Text;
    VillageRoadName := EditVillageRoadName.Text;
    RoadFactor := StrToFloat(EditRoadFactor.Text);
    WaterBlocks := StrToInt(EditWaterBlocks.Text);
    WaterOffset := StrToFloat(EditWaterOffset.Text);
    WaterSmoothPasses := StrToInt(EditWaterSmoothPasses.Text);
    WaterSmoothFactor := StrToFloat(EditWaterSmoothFactor.Text);
    WaterSmoothRadius := StrToFloat(EditWaterSmoothRadius.Text);
    RiverPointsDistance := StrToFloat(EditRiverPointsDistance.Text);
    WaterCollisionTag := StrToInt(EditWaterCollisionTag.Text);
    RiverMinPlateauRadius := StrToFloat(EditRiverMinPlateauRadius.Text);
    RiverPlateauFactor := StrToFloat(EditRiverPlateauFactor.Text);
    RiverDepthFactor := StrToFloat(EditRiverDepthFactor.Text);
    RiverSmRadiusFactor := StrToFloat(EditRiverSmRadiusFactor.Text);
    TileChallengeFactor := StrToFloat(EditTileChallengeFactor.Text);
    TownSmoothRadiusFactor := StrToFloat(EditTownSmoothRadiusFactor.Text);
    TownSmoothFactor := StrToFloat(EditTownSmoothFactor.Text);
    TownSmoothPasses := StrToInt(EditTownSmoothPasses.Text);
    StraightRoadDistance := StrToFloat(EditStraightRoadDistance.Text);
    MinBridgeDistance := StrToFloat(EditMinBridgeDistance.Text);
    RoadFailCount := StrToInt(EditRoadFailCount.Text);
    BridgeCollapseDist := StrToFloat(EditBridgeCollapseDist.Text);
    MinBridgeAngle := StrToFloat(EditMinBridgeAngle.Text);
    RiverDecalCurve := StrToFloat(EditRiverDecalCurve.Text);
    RoadWaterFactor := StrToFloat(EditRoadWaterFactor.Text);
    IsAddWater := CheckBoxAddWater.Checked;
    IsGenerateTerrain := CheckBoxIsGenerateTerrain.Checked;
    IsAddPatterns := CheckBoxIsAddPatterns.Checked;
    IsAddTowns := CheckBoxIsAddTowns.Checked;
    IsAddRoads := CheckBoxIsAddRoads.Checked;
    IsAddRivers := CheckBoxIsAddRivers.Checked;
    IsAddForest := CheckBoxIsAddForest.Checked;
    IsResetHeightField := CheckBoxIsResetHeightField.Checked;
    NoIntersect := CheckBoxNoIntersect.Checked;
    UpdateTerrain := CheckBoxUpdateTerrain.Checked;
    LoadRivers := CheckBoxLoadRivers.Checked;
    GetRiverPoints := CheckBoxGetRiverPoints.Checked;
  end;
  RestoreEditBackground;
end;

procedure TGlobalMapForm.RestoreEditBackground;
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
    if Components[I] is TEdit then
      TEdit(Components[I]).Color := clWindow;
end;

procedure TGlobalMapForm.EditChange(Sender: TObject);
begin
  TEdit(Sender).Color := clSilver;
end;

procedure TGlobalMapForm.ButtonTileSmoothListFileNameClick(Sender: TObject);
var
  FileName: string;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.TileSmoothListFileName := FileName;
    EditTileSmoothListFileName.Text := FileName;
  end;
end;

procedure TGlobalMapForm.ButtonTownTypesFileNameClick(Sender: TObject);
var
  FileName: string;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.TownTypesFileName := FileName;
    EditTownTypesFileName.Text := FileName;
  end;
end;

procedure TGlobalMapForm.ButtonTownListFileNameClick(Sender: TObject);
var
  FileName: string;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.FractionsFileName := FileName;
    EditTownListFileName.Text := FileName;
  end;
end;

procedure TGlobalMapForm.ButtonOpenDepthDataFileClick(Sender: TObject);
var
  FileName: string;
begin
  if OpenPictureDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenPictureDialog.FileName);
    TXProject(FProject).GlobalMapGen.DepthDataFileName := FileName;
    EditDepthDataFileName.Text := FileName;
  end;
end;

procedure TGlobalMapForm.ButtonWaterSmoothClick(Sender: TObject);
begin
  TXProject(FProject).GlobalMapGen.SmoothWaterLine;
  TXProject(FProject).Terrain.Update;
  if TXProject(FProject).RenderTree.HorizonRender.Enabled then
    TXProject(FProject).RenderTree.HorizonRender.UpdateHorizonTexture;
end;

procedure TGlobalMapForm.ButtonPrepareRiversClick(Sender: TObject);
begin
  TXProject(FProject).GlobalMapGen.PrepareRiversTexture;
end;

procedure TGlobalMapForm.ButtonGlobalCoverFileNameClick(Sender: TObject);
var
  FileName: string;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.GlobalCoverFileName := FileName;
    EditGlobalCoverFileName.Text := FileName;
  end;
end;

procedure TGlobalMapForm.ButtonRiversFileNameClick(Sender: TObject);
var
  FileName: string;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.RiverMapFileName := FileName;
    EditRiverMapFileName.Text := FileName;
  end;
end;

procedure TGlobalMapForm.ButtonForestPatternsFileNameClick(Sender: TObject);
var
  FileName: string;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.ForestPatternsFileName := FileName;
    EditForestPatternsFileName.Text := FileName;
  end;
end;

procedure TGlobalMapForm.ButtonSaveAngleMapClick(Sender: TObject);
begin
  if SaveDialog.Execute then
    TXProject(FProject).GlobalMapGen.SaveAngleMapToBMP(SaveDialog.FileName);
end;

procedure TGlobalMapForm.ButtonLoadRiverKeyPointsClick(Sender: TObject);
begin
  with TXProject(FProject).GlobalMapGen do
    RiverKeyPoints.LoadFromFile(RiverKeyPointsFileName);
end;

procedure TGlobalMapForm.ButtonSaveRiverKeyPointsClick(Sender: TObject);
begin
  with TXProject(FProject).GlobalMapGen do
    RiverKeyPoints.SaveToFile(RiverKeyPointsFileName);
end;

procedure TGlobalMapForm.ButtonForestMapFileNameClick(Sender: TObject);
var
  FileName: string;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.ForestMapFileName := FileName;
    EditForestMapFileName.Text := FileName;
  end;
end;

procedure TGlobalMapForm.ButtonTileChallengeFileNameClick(Sender: TObject);
var
  FileName: string;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.TileChallengeFileName := FileName;
    EditTileChallengeFileName.Text := FileName;
  end;
end;

procedure TGlobalMapForm.ButtonForestTileChallengeFileNameClick(Sender: TObject);
var
  FileName: string;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.ForestTileChallengeFileName := FileName;
    EditForestTileChallengeFileName.Text := FileName;
  end;
end;

procedure TGlobalMapForm.ButtonRiverKeyPointsFileNameClick(Sender: TObject);
var
  FileName: string;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.RiverKeyPointsFileName := FileName;
    EditRiverKeyPointsFileName.Text := FileName;
  end;
end;

procedure TGlobalMapForm.ButtonLoadPatternsClick(Sender: TObject);
begin
  TXProject(FProject).Resource.PatternCollection.LoadPatterns(True, True);
end;

procedure TGlobalMapForm.ButtonSmoothTilesClick(Sender: TObject);
begin
  with TXProject(FProject).GlobalMapGen do
  begin
    TileSmoothList.LoadFromFile(TileSmoothListFileName);
    GetTileDataFromTerrain;
    SmoothTiles;
    CopyTileDataToTerrain;
    if TXProject(Project).RenderTree.HorizonRender.Enabled then
      TXProject(Project).RenderTree.HorizonRender.UpdateHorizonTexture;
  end;
end;

procedure TGlobalMapForm.ButtonTipRiverKeyPointsClick(Sender: TObject);
begin
  TXProject(FProject).GlobalMapGen.TipRiverKeyPoints;
end;

procedure TGlobalMapForm.ButtonSmoothCollisionClick(Sender: TObject);
begin
  TXProject(FProject).Map.World.SmoothCollisionData(TXProject(FProject).Map);
end;

procedure TGlobalMapForm.ButtonLoadDataClick(Sender: TObject);
begin
  TXProject(FProject).GlobalMapGen.LoadData;
end;

procedure TGlobalMapForm.ButtonClearBridgeCollisionClick(Sender: TObject);
begin
  TXProject(FProject).GlobalMapGen.ClearBridgesCollision;
end;

end.
