unit frmResource;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TFormResource.EditNameChange(Sender: TObject); {@006FC278}
begin
end;

procedure TFormResource.EditRacesFileNameChange(Sender: TObject); {@006FC2DC}
begin
end;

procedure TFormResource.ButtonRacesFileNameClick(Sender: TObject); {@006FC398}
begin
end;

procedure TFormResource.EditEnvironmentFileNameChange(Sender: TObject); {@006FC3CC}
begin
end;

procedure TFormResource.ButtonEnvironmentFileNameClick(Sender: TObject); {@006FC488}
begin
end;

procedure TFormResource.EditDecalCollectionFileNameChange(Sender: TObject); {@006FC4C0}
begin
end;

procedure TFormResource.ButtonDecalCollectionFileNameClick(Sender: TObject); {@006FC57C}
begin
end;

procedure TFormResource.EditDecalCollectionMaterialFileNameChange(Sender: TObject); {@006FC5C8}
begin
end;

procedure TFormResource.ButtonDecalCollectionMaterialFileNameClick(Sender: TObject); {@006FC684}
begin
end;

procedure TFormResource.EditButtonCollectionFileNameChange(Sender: TObject); {@006FC6D0}
begin
end;

procedure TFormResource.ButtonButtonCollectionFileNameClick(Sender: TObject); {@006FC78C}
begin
end;

procedure TFormResource.EditButtonCollectionMaterialFileNameChange(Sender: TObject); {@006FC7D8}
begin
end;

procedure TFormResource.ButtonButtonCollectionMaterialFileNameClick(Sender: TObject); {@006FC894}
begin
end;

procedure TFormResource.EditTileBlockLibraryFileNameChange(Sender: TObject); {@006FC8E0}
begin
end;

procedure TFormResource.ButtonTileBlockLibraryFileNameClick(Sender: TObject); {@006FC99C}
begin
end;

procedure TFormResource.EditCliffBlockSetLibraryFileNameChange(Sender: TObject); {@006FC9A4}
begin
end;

procedure TFormResource.ButtonCliffBlockSetLibraryFileNameClick(Sender: TObject); {@006FCA60}
begin
end;

procedure TFormResource.EditCliffBlockSetLibraryMaterialsFileNameChange(Sender: TObject); {@006FCA68}
begin
end;

procedure TFormResource.ButtonCliffBlockSetLibraryMaterialsFileNameClick(Sender: TObject); {@006FCB24}
begin
end;

procedure TFormResource.EditTerrainSetlibraryFileNameChange(Sender: TObject); {@006FCB2C}
begin
end;

procedure TFormResource.ButtonTerrainSetlibraryFileNameClick(Sender: TObject); {@006FCBE8}
begin
end;

procedure TFormResource.EditSeasonSetLibraryFileNameChange(Sender: TObject); {@006FCBF0}
begin
end;

procedure TFormResource.ButtonSeasonSetLibraryFileNameClick(Sender: TObject); {@006FCCAC}
begin
end;

procedure TFormResource.EditSoundLibraryCollectionFileNameChange(Sender: TObject); {@006FCCB4}
begin
end;

procedure TFormResource.ButtonSoundLibraryCollectionFileNameClick(Sender: TObject); {@006FCD70}
begin
end;

procedure TFormResource.EditSoundLibraryAmbientNameChange(Sender: TObject); {@006FCDA4}
begin
end;

procedure TFormResource.EditSoundLibraryVolumesNameChange(Sender: TObject); {@006FCE00}
begin
end;

procedure TFormResource.EditPFXCollectionFileNameChange(Sender: TObject); {@006FCE5C}
begin
end;

procedure TFormResource.ButtonPFXCollectionFileNameClick(Sender: TObject); {@006FCF18}
begin
end;

procedure TFormResource.EditMaterialLibraryInterfaceCollectionFileNameChange(Sender: TObject); {@006FCF4C}
begin
end;

procedure TFormResource.ButtonMaterialLibraryInterfaceCollectionFileNameClick(Sender: TObject); {@006FD008}
begin
end;

procedure TFormResource.EditLODActorLibraryFileNameChange(Sender: TObject); {@006FD034}
begin
end;

procedure TFormResource.ButtonLODActorLibraryFileNameClick(Sender: TObject); {@006FD0F0}
begin
end;

procedure TFormResource.FormCreate(Sender: TObject); {@006FD11C}
begin
end;

procedure TFormResource.FormClose(Sender: TObject; var Action: TCloseAction); {@006FD124}
begin
end;

procedure TFormResource.ButtonOpenClick(Sender: TObject); {@006FD900}
begin
end;

procedure TFormResource.ButtonSaveClick(Sender: TObject); {@006FD9B4}
begin
end;

procedure TFormResource.FormShow(Sender: TObject); {@006FDA24}
begin
end;

procedure TFormResource.EditCursorCollectionFileNameChange(Sender: TObject); {@006FDA2C}
begin
end;

procedure TFormResource.EditFontCollectionFileNameChange(Sender: TObject); {@006FDB10}
begin
end;

procedure TFormResource.ButtonEditFontCollectionFileNameClick(Sender: TObject); {@006FDBF4}
begin
end;

procedure TFormResource.ButtonEditCursorsCollectionFileNameClick(Sender: TObject); {@006FDC44}
begin
end;

procedure TFormResource.EditProgressBarCollectionFileNameChange(Sender: TObject); {@006FDC94}
begin
end;

procedure TFormResource.ButtonProgressBarCollectionFileNameClick(Sender: TObject); {@006FDC98}
begin
end;

procedure TFormResource.EditSelectionBrushFileNameChange(Sender: TObject); {@006FDC9C}
begin
end;

procedure TFormResource.EditStretchBrushFileNameChange(Sender: TObject); {@006FDD60}
begin
end;

procedure TFormResource.EditArrowBrushFileNameChange(Sender: TObject); {@006FDE24}
begin
end;

procedure TFormResource.EditWaterLibraryFileNameChange(Sender: TObject); {@006FDEE8}
begin
end;

procedure TFormResource.ButtonReloadTileBlockLibraryFileNameClick(Sender: TObject); {@006FDEEC}
begin
end;

procedure TFormResource.SetProject(Value: TXProject); {@006FD1AC}
begin
end;

function FormResource: TFormResource; {@006FC238}
begin
end;

procedure ReleaseFormResource; {@006FC25C}
begin
end;

end.
