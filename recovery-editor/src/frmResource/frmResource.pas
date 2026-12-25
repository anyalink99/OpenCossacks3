unit frmResource;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Buttons,
  XProject;

type
  TFormResource = class(TForm)
    LabelName: TLabel;
    EditName: TEdit;
    LabelRacesFileName: TLabel;
    EditRacesFileName: TEdit;
    LabelEnvironmentFileName: TLabel;
    EditEnvironmentFileName: TEdit;
    LabelDecalCollectionFileName: TLabel;
    EditDecalCollectionFileName: TEdit;
    LabelDecalCollectionMaterialFileName: TLabel;
    EditDecalCollectionMaterialFileName: TEdit;
    LabelButtonCollectionFileName: TLabel;
    EditButtonCollectionFileName: TEdit;
    LabelButtonCollectionMaterialFileName: TLabel;
    EditButtonCollectionMaterialFileName: TEdit;
    LabelTileBlockLibraryFileName: TLabel;
    EditTileBlockLibraryFileName: TEdit;
    LabelCliffBlockSetLibraryFileName: TLabel;
    EditCliffBlockSetLibraryFileName: TEdit;
    LabelCliffBlockSetLibraryMaterialsFileName: TLabel;
    EditCliffBlockSetLibraryMaterialsFileName: TEdit;
    LabelTerrainSetlibraryFileName: TLabel;
    EditTerrainSetlibraryFileName: TEdit;
    LabelSeasonSetLibraryFileName: TLabel;
    EditSeasonSetLibraryFileName: TEdit;
    LabelSoundLibraryCollectionFileName: TLabel;
    EditSoundLibraryCollectionFileName: TEdit;
    LabelSoundLibraryAmbientName: TLabel;
    EditSoundLibraryAmbientName: TEdit;
    LabelSoundLibraryVolumesName: TLabel;
    EditSoundLibraryVolumesName: TEdit;
    LabelPFXCollectionFileName: TLabel;
    EditPFXCollectionFileName: TEdit;
    LabelMaterialLibraryInterfaceCollectionFileName: TLabel;
    EditMaterialLibraryInterfaceCollectionFileName: TEdit;
    LabelLODActorLibraryFileName: TLabel;
    EditLODActorLibraryFileName: TEdit;
    ButtonRacesFileName: TButton;
    ButtonEnvironmentFileName: TButton;
    ButtonDecalCollectionFileName: TButton;
    ButtonDecalCollectionMaterialFileName: TButton;
    ButtonButtonCollectionFileName: TButton;
    ButtonButtonCollectionMaterialFileName: TButton;
    ButtonTileBlockLibraryFileName: TButton;
    ButtonCliffBlockSetLibraryFileName: TButton;
    ButtonCliffBlockSetLibraryMaterialsFileName: TButton;
    ButtonTerrainSetlibraryFileName: TButton;
    ButtonSeasonSetLibraryFileName: TButton;
    ButtonSoundLibraryCollectionFileName: TButton;
    ButtonPFXCollectionFileName: TButton;
    ButtonMaterialLibraryInterfaceCollectionFileName: TButton;
    ButtonLODActorLibraryFileName: TButton;
    LabelFileName: TLabel;
    LabelDirPath: TLabel;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    LabelCursorCollectionFileName: TLabel;
    EditCursorCollectionFileName: TEdit;
    LabelFontCollectionFileName: TLabel;
    EditFontCollectionFileName: TEdit;
    ButtonEditFontCollectionFileName: TButton;
    ButtonEditCursorsCollectionFileName: TButton;
    LabelProgressBarCollectionFileName: TLabel;
    EditProgressBarCollectionFileName: TEdit;
    ButtonProgressBarCollectionFileName: TButton;
    LabelSelectionBrushFileName: TLabel;
    EditSelectionBrushFileName: TEdit;
    LabelStretchBrushFileName: TLabel;
    EditStretchBrushFileName: TEdit;
    LabelArrowBrushFileName: TLabel;
    EditArrowBrushFileName: TEdit;
    LabelWaterLibraryFileName: TLabel;
    EditWaterLibraryFileName: TEdit;
    ButtonReloadTileBlockLibraryFileName: TSpeedButton;
    procedure EditNameChange(Sender: TObject);
    procedure EditRacesFileNameChange(Sender: TObject);
    procedure ButtonRacesFileNameClick(Sender: TObject);
    procedure EditEnvironmentFileNameChange(Sender: TObject);
    procedure ButtonEnvironmentFileNameClick(Sender: TObject);
    procedure EditDecalCollectionFileNameChange(Sender: TObject);
    procedure ButtonDecalCollectionFileNameClick(Sender: TObject);
    procedure EditDecalCollectionMaterialFileNameChange(Sender: TObject);
    procedure ButtonDecalCollectionMaterialFileNameClick(Sender: TObject);
    procedure EditButtonCollectionFileNameChange(Sender: TObject);
    procedure ButtonButtonCollectionFileNameClick(Sender: TObject);
    procedure EditButtonCollectionMaterialFileNameChange(Sender: TObject);
    procedure ButtonButtonCollectionMaterialFileNameClick(Sender: TObject);
    procedure EditTileBlockLibraryFileNameChange(Sender: TObject);
    procedure ButtonTileBlockLibraryFileNameClick(Sender: TObject);
    procedure EditCliffBlockSetLibraryFileNameChange(Sender: TObject);
    procedure ButtonCliffBlockSetLibraryFileNameClick(Sender: TObject);
    procedure EditCliffBlockSetLibraryMaterialsFileNameChange(Sender: TObject);
    procedure ButtonCliffBlockSetLibraryMaterialsFileNameClick(Sender: TObject);
    procedure EditTerrainSetlibraryFileNameChange(Sender: TObject);
    procedure ButtonTerrainSetlibraryFileNameClick(Sender: TObject);
    procedure EditSeasonSetLibraryFileNameChange(Sender: TObject);
    procedure ButtonSeasonSetLibraryFileNameClick(Sender: TObject);
    procedure EditSoundLibraryCollectionFileNameChange(Sender: TObject);
    procedure ButtonSoundLibraryCollectionFileNameClick(Sender: TObject);
    procedure EditSoundLibraryAmbientNameChange(Sender: TObject);
    procedure EditSoundLibraryVolumesNameChange(Sender: TObject);
    procedure EditPFXCollectionFileNameChange(Sender: TObject);
    procedure ButtonPFXCollectionFileNameClick(Sender: TObject);
    procedure EditMaterialLibraryInterfaceCollectionFileNameChange(Sender: TObject);
    procedure ButtonMaterialLibraryInterfaceCollectionFileNameClick(Sender: TObject);
    procedure EditLODActorLibraryFileNameChange(Sender: TObject);
    procedure ButtonLODActorLibraryFileNameClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure EditCursorCollectionFileNameChange(Sender: TObject);
    procedure EditFontCollectionFileNameChange(Sender: TObject);
    procedure ButtonEditFontCollectionFileNameClick(Sender: TObject);
    procedure ButtonEditCursorsCollectionFileNameClick(Sender: TObject);
    procedure EditProgressBarCollectionFileNameChange(Sender: TObject);
    procedure ButtonProgressBarCollectionFileNameClick(Sender: TObject);
    procedure EditSelectionBrushFileNameChange(Sender: TObject);
    procedure EditStretchBrushFileNameChange(Sender: TObject);
    procedure EditArrowBrushFileNameChange(Sender: TObject);
    procedure EditWaterLibraryFileNameChange(Sender: TObject);
    procedure ButtonReloadTileBlockLibraryFileNameClick(Sender: TObject);
  private
    FProject: TXProject;
    procedure SetProject(Value: TXProject);
  public
    property Project: TXProject read FProject write SetProject;
  end;

function FormResource: TFormResource;
procedure ReleaseFormResource;

implementation

uses
  XMisc, XResource, XTerrain, XEnvironment, frmTools, frmRaceList, frmEnvironment, frmDecalCollection,
    frmMaterialLibrary,
  frmButtonCollection, frmSoundCollection, frmPFXManager, frmMaterialLibraryInterfaceCollection, frmLODActorLibrary,
  frmFontCollection, frmCursorCollection;

{$R *.dfm}

resourcestring
  SSaveChanges = 'Save changes to project ?';

var
  vFormResource: TFormResource = nil;

function FormResource: TFormResource;
begin
  if vFormResource = nil then
    vFormResource := TFormResource.Create(nil);
  Result := vFormResource;
end;

procedure ReleaseFormResource;
begin
  if vFormResource <> nil then
  begin
    vFormResource.Free;
    vFormResource := nil;
  end;
end;

procedure TFormResource.EditNameChange(Sender: TObject);
begin
  if FProject <> nil then
    FProject.Resource.Name := EditName.Text;
end;

procedure TFormResource.EditRacesFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.RacesFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      EditRacesFileName.Text := FProject.Resource.RacesFileName;
    end;
end;

procedure TFormResource.ButtonRacesFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormRaceList.ClassRaces := FProject.Resource.Races;
    FormRaceList.ShowModal;
  end;
end;

procedure TFormResource.EditEnvironmentFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.EnvironmentFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      EditEnvironmentFileName.Text := FProject.Resource.EnvironmentFileName;
    end;
end;

procedure TFormResource.ButtonEnvironmentFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    EnvironmentForm.Environment := FProject.Resource.Environment;
    EnvironmentForm.ShowModal;
  end;
end;

procedure TFormResource.EditDecalCollectionFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.DecalCollectionFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      EditDecalCollectionFileName.Text := FProject.Resource.DecalCollectionFileName;
    end;
end;

procedure TFormResource.ButtonDecalCollectionFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormDecalCollection.DecalCollection := FProject.Resource.DecalCollection;
    FormDecalCollection.Filename := FProject.Resource.DecalCollectionFileName;
    FormDecalCollection.Show;
  end;
end;

procedure TFormResource.EditDecalCollectionMaterialFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.DecalCollectionMaterialFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      EditDecalCollectionMaterialFileName.Text := FProject.Resource.DecalCollectionMaterialFileName;
    end;
end;

procedure TFormResource.ButtonDecalCollectionMaterialFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormMaterialLibrary.Filename := FProject.Resource.DecalCollectionMaterialFileName;
    FormMaterialLibrary.ClassMaterialLibrary := FProject.Resource.DecalCollection.MaterialLibraryInterface;
    FormMaterialLibrary.ShowModal;
  end;
end;

procedure TFormResource.EditButtonCollectionFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.ButtonCollectionFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      EditButtonCollectionFileName.Text := FProject.Resource.ButtonCollectionFileName;
    end;
end;

procedure TFormResource.ButtonButtonCollectionFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormButtonCollection.Filename := FProject.Resource.ButtonCollectionFileName;
    FormButtonCollection.Classbuttoncollection := FProject.Resource.FButtonCollection;
    FormButtonCollection.ShowModal;
  end;
end;

procedure TFormResource.EditButtonCollectionMaterialFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.ButtonCollectionMaterialFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      EditButtonCollectionMaterialFileName.Text := FProject.Resource.ButtonCollectionMaterialFileName;
    end;
end;

procedure TFormResource.ButtonButtonCollectionMaterialFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormMaterialLibrary.Filename := FProject.Resource.ButtonCollectionMaterialFileName;
    FormMaterialLibrary.ClassMaterialLibrary := FProject.Resource.FButtonCollection.MaterialLibraryInterface;
    FormMaterialLibrary.ShowModal;
  end;
end;

procedure TFormResource.EditTileBlockLibraryFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.TileBlockLibraryFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      EditTileBlockLibraryFileName.Text := FProject.Resource.TileBlockLibraryFileName;
    end;
end;

procedure TFormResource.ButtonTileBlockLibraryFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
  end;
end;

procedure TFormResource.EditCliffBlockSetLibraryFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.CliffBlockSetLibraryFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      EditCliffBlockSetLibraryFileName.Text := FProject.Resource.CliffBlockSetLibraryFileName;
    end;
end;

procedure TFormResource.ButtonCliffBlockSetLibraryFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
  end;
end;

procedure TFormResource.EditCliffBlockSetLibraryMaterialsFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.CliffBlockSetLibraryMaterialsFileName :=
        OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      EditCliffBlockSetLibraryMaterialsFileName.Text := FProject.Resource.CliffBlockSetLibraryMaterialsFileName;
    end;
end;

procedure TFormResource.ButtonCliffBlockSetLibraryMaterialsFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
  end;
end;

procedure TFormResource.EditTerrainSetlibraryFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.TerrainSetlibraryFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      EditTerrainSetlibraryFileName.Text := FProject.Resource.TerrainSetlibraryFileName;
    end;
end;

procedure TFormResource.ButtonTerrainSetlibraryFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
  end;
end;

procedure TFormResource.EditSeasonSetLibraryFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.SeasonSetLibraryFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      EditSeasonSetLibraryFileName.Text := FProject.Resource.SeasonSetLibraryFileName;
    end;
end;

procedure TFormResource.ButtonSeasonSetLibraryFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
  end;
end;

procedure TFormResource.EditSoundLibraryCollectionFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.SoundLibraryCollectionFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      EditSoundLibraryCollectionFileName.Text := FProject.Resource.SoundLibraryCollectionFileName;
    end;
end;

procedure TFormResource.ButtonSoundLibraryCollectionFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormSoundCollection.ClassSoundCollection := FProject.Resource.FSoundLibraryCollection;
    FormSoundCollection.ShowModal;
  end;
end;

procedure TFormResource.EditSoundLibraryAmbientNameChange(Sender: TObject);
begin
  if FProject <> nil then
    FProject.Resource.SoundLibraryAmbientName := EditSoundLibraryAmbientName.Text;
end;

procedure TFormResource.EditSoundLibraryVolumesNameChange(Sender: TObject);
begin
  if FProject <> nil then
    FProject.Resource.SoundLibraryVolumesName := EditSoundLibraryVolumesName.Text;
end;

procedure TFormResource.EditPFXCollectionFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.PFXCollectionFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      EditPFXCollectionFileName.Text := FProject.Resource.PFXCollectionFileName;
    end;
end;

procedure TFormResource.ButtonPFXCollectionFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormPFXManager.PFXCollection := FProject.Resource.FPFXCollection;
    FormPFXManager.ShowModal;
  end;
end;

procedure TFormResource.EditMaterialLibraryInterfaceCollectionFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.MaterialLibraryInterfaceCollectionFileName :=
        OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      EditMaterialLibraryInterfaceCollectionFileName.Text :=
        FProject.Resource.MaterialLibraryInterfaceCollectionFileName;
    end;
end;

procedure TFormResource.ButtonMaterialLibraryInterfaceCollectionFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormMaterialLibraryInterfaceCollection.Project := FProject;
    FormMaterialLibraryInterfaceCollection.ShowModal;
  end;
end;

procedure TFormResource.EditLODActorLibraryFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.LODActorLibraryFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      EditLODActorLibraryFileName.Text := FProject.Resource.LODActorLibraryFileName;
    end;
end;

procedure TFormResource.ButtonLODActorLibraryFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormLODActorLibrary.Project := FProject;
    FormLODActorLibrary.ShowModal;
  end;
end;

procedure TFormResource.FormCreate(Sender: TObject);
begin
  Project := nil;
end;

procedure TFormResource.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FProject <> nil then
    case MessageDlg(SSaveChanges, mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
      mrYes:
        FProject.Resource.SaveToFile(FProject.Resource.FileName);
      mrCancel:
        Action := caNone;
    end;
end;

procedure TFormResource.SetProject(Value: TXProject);
begin
  FProject := nil;
  EditName.Enabled := False;
  EditRacesFileName.Enabled := False;
  EditEnvironmentFileName.Enabled := False;
  EditDecalCollectionFileName.Enabled := False;
  EditDecalCollectionMaterialFileName.Enabled := False;
  EditButtonCollectionFileName.Enabled := False;
  EditButtonCollectionMaterialFileName.Enabled := False;
  EditTileBlockLibraryFileName.Enabled := False;
  EditCliffBlockSetLibraryFileName.Enabled := False;
  EditCliffBlockSetLibraryMaterialsFileName.Enabled := False;
  EditTerrainSetlibraryFileName.Enabled := False;
  EditSeasonSetLibraryFileName.Enabled := False;
  EditSoundLibraryCollectionFileName.Enabled := False;
  EditSoundLibraryAmbientName.Enabled := False;
  EditSoundLibraryVolumesName.Enabled := False;
  EditPFXCollectionFileName.Enabled := False;
  EditMaterialLibraryInterfaceCollectionFileName.Enabled := False;
  EditLODActorLibraryFileName.Enabled := False;
  EditCursorCollectionFileName.Enabled := False;
  EditFontCollectionFileName.Enabled := False;
  EditSelectionBrushFileName.Enabled := False;
  EditStretchBrushFileName.Enabled := False;
  EditArrowBrushFileName.Enabled := False;
  EditWaterLibraryFileName.Enabled := False;
  EditName.Text := '';
  EditRacesFileName.Text := '';
  EditEnvironmentFileName.Text := '';
  EditDecalCollectionFileName.Text := '';
  EditDecalCollectionMaterialFileName.Text := '';
  EditButtonCollectionFileName.Text := '';
  EditButtonCollectionMaterialFileName.Text := '';
  EditTileBlockLibraryFileName.Text := '';
  EditCliffBlockSetLibraryFileName.Text := '';
  EditCliffBlockSetLibraryMaterialsFileName.Text := '';
  EditTerrainSetlibraryFileName.Text := '';
  EditSeasonSetLibraryFileName.Text := '';
  EditSoundLibraryCollectionFileName.Text := '';
  EditSoundLibraryAmbientName.Text := '';
  EditSoundLibraryVolumesName.Text := '';
  EditPFXCollectionFileName.Text := '';
  EditMaterialLibraryInterfaceCollectionFileName.Text := '';
  EditLODActorLibraryFileName.Text := '';
  EditCursorCollectionFileName.Text := '';
  EditFontCollectionFileName.Text := '';
  LabelFileName.Caption := '';
  LabelDirPath.Caption := '';
  EditSelectionBrushFileName.Text := '';
  EditStretchBrushFileName.Text := '';
  EditArrowBrushFileName.Text := '';
  EditWaterLibraryFileName.Text := '';
  ButtonRacesFileName.Enabled := False;
  ButtonEnvironmentFileName.Enabled := False;
  ButtonDecalCollectionFileName.Enabled := False;
  ButtonDecalCollectionMaterialFileName.Enabled := False;
  ButtonButtonCollectionFileName.Enabled := False;
  ButtonButtonCollectionMaterialFileName.Enabled := False;
  ButtonTileBlockLibraryFileName.Enabled := False;
  ButtonCliffBlockSetLibraryFileName.Enabled := False;
  ButtonCliffBlockSetLibraryMaterialsFileName.Enabled := False;
  ButtonTerrainSetlibraryFileName.Enabled := False;
  ButtonSeasonSetLibraryFileName.Enabled := False;
  ButtonSoundLibraryCollectionFileName.Enabled := False;
  ButtonPFXCollectionFileName.Enabled := False;
  ButtonMaterialLibraryInterfaceCollectionFileName.Enabled := False;
  ButtonLODActorLibraryFileName.Enabled := False;
  if Value <> nil then
  begin
    EditName.Enabled := True;
    EditRacesFileName.Enabled := True;
    EditEnvironmentFileName.Enabled := True;
    EditDecalCollectionFileName.Enabled := True;
    EditDecalCollectionMaterialFileName.Enabled := True;
    EditButtonCollectionFileName.Enabled := True;
    EditButtonCollectionMaterialFileName.Enabled := True;
    EditTileBlockLibraryFileName.Enabled := True;
    EditCliffBlockSetLibraryFileName.Enabled := True;
    EditCliffBlockSetLibraryMaterialsFileName.Enabled := True;
    EditTerrainSetlibraryFileName.Enabled := True;
    EditSeasonSetLibraryFileName.Enabled := True;
    EditSoundLibraryCollectionFileName.Enabled := True;
    EditSoundLibraryAmbientName.Enabled := True;
    EditSoundLibraryVolumesName.Enabled := True;
    EditPFXCollectionFileName.Enabled := True;
    EditMaterialLibraryInterfaceCollectionFileName.Enabled := True;
    EditLODActorLibraryFileName.Enabled := True;
    EditCursorCollectionFileName.Enabled := True;
    EditFontCollectionFileName.Enabled := True;
    EditSelectionBrushFileName.Enabled := True;
    EditStretchBrushFileName.Enabled := True;
    EditArrowBrushFileName.Enabled := True;
    EditWaterLibraryFileName.Enabled := True;
    EditName.Text := Value.Resource.Name;
    EditRacesFileName.Text := Value.Resource.RacesFileName;
    EditEnvironmentFileName.Text := Value.Resource.EnvironmentFileName;
    EditDecalCollectionFileName.Text := Value.Resource.DecalCollectionFileName;
    EditDecalCollectionMaterialFileName.Text := Value.Resource.DecalCollectionMaterialFileName;
    EditButtonCollectionFileName.Text := Value.Resource.ButtonCollectionFileName;
    EditButtonCollectionMaterialFileName.Text := Value.Resource.ButtonCollectionMaterialFileName;
    EditTileBlockLibraryFileName.Text := Value.Resource.TileBlockLibraryFileName;
    EditCliffBlockSetLibraryFileName.Text := Value.Resource.CliffBlockSetLibraryFileName;
    EditCliffBlockSetLibraryMaterialsFileName.Text := Value.Resource.CliffBlockSetLibraryMaterialsFileName;
    EditTerrainSetlibraryFileName.Text := Value.Resource.TerrainSetlibraryFileName;
    EditSeasonSetLibraryFileName.Text := Value.Resource.SeasonSetLibraryFileName;
    EditSoundLibraryCollectionFileName.Text := Value.Resource.SoundLibraryCollectionFileName;
    EditSoundLibraryAmbientName.Text := Value.Resource.SoundLibraryAmbientName;
    EditSoundLibraryVolumesName.Text := Value.Resource.SoundLibraryVolumesName;
    EditPFXCollectionFileName.Text := Value.Resource.PFXCollectionFileName;
    EditMaterialLibraryInterfaceCollectionFileName.Text := Value.Resource.MaterialLibraryInterfaceCollectionFileName;
    EditLODActorLibraryFileName.Text := Value.Resource.LODActorLibraryFileName;
    LabelFileName.Caption := Value.Resource.FileName;
    LabelDirPath.Caption := Value.Resource.DirPath;
    EditCursorCollectionFileName.Text := Value.Resource.CursorsFileName;
    EditFontCollectionFileName.Text := Value.Resource.FontCollectionFileName;
    TXFrmTools.SetValue(EditSelectionBrushFileName, Value.Resource.SelectionBrushFileName);
    TXFrmTools.SetValue(EditStretchBrushFileName, Value.Resource.StretchBrushFileName);
    TXFrmTools.SetValue(EditArrowBrushFileName, Value.Resource.ArrowBrushFileName);
    TXFrmTools.SetValue(EditWaterLibraryFileName, Value.Resource.WaterLibraryFileName);
    ButtonRacesFileName.Enabled := True;
    ButtonEnvironmentFileName.Enabled := True;
    ButtonDecalCollectionFileName.Enabled := True;
    ButtonDecalCollectionMaterialFileName.Enabled := True;
    ButtonButtonCollectionFileName.Enabled := True;
    ButtonButtonCollectionMaterialFileName.Enabled := True;
    ButtonTileBlockLibraryFileName.Enabled := True;
    ButtonCliffBlockSetLibraryFileName.Enabled := True;
    ButtonCliffBlockSetLibraryMaterialsFileName.Enabled := True;
    ButtonTerrainSetlibraryFileName.Enabled := True;
    ButtonSeasonSetLibraryFileName.Enabled := True;
    ButtonSoundLibraryCollectionFileName.Enabled := True;
    ButtonPFXCollectionFileName.Enabled := True;
    ButtonMaterialLibraryInterfaceCollectionFileName.Enabled := True;
    ButtonLODActorLibraryFileName.Enabled := True;
    FProject := Value;
  end;
end;

procedure TFormResource.ButtonOpenClick(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      Project := FProject;
    end;
end;

procedure TFormResource.ButtonSaveClick(Sender: TObject);
begin
  if FProject <> nil then
    if SaveDialog.Execute then
      FProject.Resource.SaveToFile(SaveDialog.FileName);
end;

procedure TFormResource.FormShow(Sender: TObject);
begin
  if FProject <> nil then
  begin
  end;
end;

procedure TFormResource.EditCursorCollectionFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.CursorsCollectionFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      EditCursorCollectionFileName.OnChange := nil;
      EditCursorCollectionFileName.Text := FProject.Resource.CursorsFileName;
      EditCursorCollectionFileName.OnChange := EditCursorCollectionFileNameChange;
    end;
end;

procedure TFormResource.EditFontCollectionFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.FontCollectionFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      EditFontCollectionFileName.OnChange := nil;
      EditFontCollectionFileName.Text := FProject.Resource.FontCollectionFileName;
      EditFontCollectionFileName.OnChange := EditFontCollectionFileNameChange;
    end;
end;

procedure TFormResource.ButtonEditFontCollectionFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormFontCollection.FontCollection := FProject.Resource.FFontCollection;
    FormFontCollection.FileName := FProject.Resource.FontCollectionFileName;
    FormFontCollection.Show;
  end;
end;

procedure TFormResource.ButtonEditCursorsCollectionFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormCursorCollection.CursorCollection := FProject.Resource.CursorsCollection;
    FormCursorCollection.FileName := FProject.Resource.CursorsFileName;
    FormCursorCollection.Show;
  end;
end;

procedure TFormResource.EditProgressBarCollectionFileNameChange(Sender: TObject);
begin
end;

procedure TFormResource.ButtonProgressBarCollectionFileNameClick(Sender: TObject);
begin
end;

procedure TFormResource.EditSelectionBrushFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.SelectionBrushFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      TXFrmTools.SetValue(EditSelectionBrushFileName, FProject.Resource.SelectionBrushFileName);
    end;
end;

procedure TFormResource.EditStretchBrushFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.StretchBrushFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      TXFrmTools.SetValue(EditStretchBrushFileName, FProject.Resource.StretchBrushFileName);
    end;
end;

procedure TFormResource.EditArrowBrushFileNameChange(Sender: TObject);
begin
  if FProject <> nil then
    if OpenDialog.Execute then
    begin
      FProject.Resource.ArrowBrushFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
      TXFrmTools.SetValue(EditArrowBrushFileName, FProject.Resource.ArrowBrushFileName);
    end;
end;

procedure TFormResource.EditWaterLibraryFileNameChange(Sender: TObject);
begin
end;

procedure TFormResource.ButtonReloadTileBlockLibraryFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.Resource.TileBlockLibrary.LoadFromFile(FProject.Resource.DirPath +
      FProject.Resource.TileBlockLibraryFileName, True);
    FProject.Terrain.Update;
  end;
end;

initialization

finalization
  ReleaseFormResource;

end.
