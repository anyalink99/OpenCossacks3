unit frmGlobalMap;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TGlobalMapForm.ButtonOpenTileCoverFileClick(Sender: TObject); {@00745E58}
begin
end;

procedure TGlobalMapForm.ButtonOpenHeightDataFileClick(Sender: TObject); {@007465B0}
begin
end;

procedure TGlobalMapForm.ButtonSaveClick(Sender: TObject); {@00746660}
begin
end;

procedure TGlobalMapForm.ButtonLoadClick(Sender: TObject); {@0074667C}
begin
end;

procedure TGlobalMapForm.ButtonOpenSurfaceFileNameClick(Sender: TObject); {@007466A4}
begin
end;

procedure TGlobalMapForm.ButtonGenerateClick(Sender: TObject); {@00746754}
begin
end;

procedure TGlobalMapForm.ButtonApplyClick(Sender: TObject); {@007467DC}
begin
end;

procedure TGlobalMapForm.EditChange(Sender: TObject); {@00746D60}
begin
end;

procedure TGlobalMapForm.ButtonTileSmoothListFileNameClick(Sender: TObject); {@00746D70}
begin
end;

procedure TGlobalMapForm.ButtonTownTypesFileNameClick(Sender: TObject); {@00746E20}
begin
end;

procedure TGlobalMapForm.ButtonTownListFileNameClick(Sender: TObject); {@00746ED0}
begin
end;

procedure TGlobalMapForm.ButtonOpenDepthDataFileClick(Sender: TObject); {@00746F80}
begin
end;

procedure TGlobalMapForm.ButtonWaterSmoothClick(Sender: TObject); {@00747030}
begin
end;

procedure TGlobalMapForm.ButtonPrepareRiversClick(Sender: TObject); {@00747088}
begin
end;

procedure TGlobalMapForm.ButtonGlobalCoverFileNameClick(Sender: TObject); {@0074709C}
begin
end;

procedure TGlobalMapForm.ButtonRiversFileNameClick(Sender: TObject); {@0074714C}
begin
end;

procedure TGlobalMapForm.ButtonForestPatternsFileNameClick(Sender: TObject); {@007471FC}
begin
end;

procedure TGlobalMapForm.ButtonSaveAngleMapClick(Sender: TObject); {@007472AC}
begin
end;

procedure TGlobalMapForm.ButtonLoadRiverKeyPointsClick(Sender: TObject); {@00747314}
begin
end;

procedure TGlobalMapForm.ButtonSaveRiverKeyPointsClick(Sender: TObject); {@00747330}
begin
end;

procedure TGlobalMapForm.ButtonForestMapFileNameClick(Sender: TObject); {@0074734C}
begin
end;

procedure TGlobalMapForm.ButtonTileChallengeFileNameClick(Sender: TObject); {@007473FC}
begin
end;

procedure TGlobalMapForm.ButtonForestTileChallengeFileNameClick(Sender: TObject); {@007474AC}
begin
end;

procedure TGlobalMapForm.ButtonRiverKeyPointsFileNameClick(Sender: TObject); {@0074755C}
begin
end;

procedure TGlobalMapForm.ButtonLoadPatternsClick(Sender: TObject); {@0074760C}
begin
end;

procedure TGlobalMapForm.ButtonSmoothTilesClick(Sender: TObject); {@00747628}
begin
end;

procedure TGlobalMapForm.ButtonTipRiverKeyPointsClick(Sender: TObject); {@00747684}
begin
end;

procedure TGlobalMapForm.ButtonSmoothCollisionClick(Sender: TObject); {@00747698}
begin
end;

procedure TGlobalMapForm.ButtonLoadDataClick(Sender: TObject); {@007476AC}
begin
end;

procedure TGlobalMapForm.ButtonClearBridgeCollisionClick(Sender: TObject); {@007476C0}
begin
end;

procedure TGlobalMapForm.SetProject(Value: TObject); {@00745F08}
begin
end;

procedure TGlobalMapForm.Update; {@00745F14}
begin
end;

procedure TGlobalMapForm.RestoreEditBackground; {@00746D14}
begin
end;

function GlobalMapForm: TGlobalMapForm; {@00745E34}
begin
end;

end.
