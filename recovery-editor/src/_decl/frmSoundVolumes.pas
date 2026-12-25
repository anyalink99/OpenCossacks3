unit frmSoundVolumes;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Spin, ComCtrls, Buttons,
  XSound, XProject;

type
  TFormSoundVolumes = class(TForm)
    ListBoxSoundVolumes: TListBox;
    LabelSoundVolumes: TLabel;
    ButtonSoundVolumeAdd: TButton;
    ButtonSoundVolumeRemove: TButton;
    LabelSoundVolumesName: TLabel;
    ButtonSoundLibraryEdit: TButton;
    CheckBoxSoundVolumesPlaying: TCheckBox;
    CheckBoxSoundVolumesPause: TCheckBox;
    CheckBoxSoundVolumesMute: TCheckBox;
    LabelSoundVolumesPriority: TLabel;
    LabelSoundVolumesVolume: TLabel;
    LabelSoundVolumesMinDistance: TLabel;
    EditSoundVolumesMinDistance: TEdit;
    LabelSoundVolumesMaxDistance: TLabel;
    EditSoundVolumesMaxDistance: TEdit;
    LabelSoundVolumesInsideConeAngle: TLabel;
    EditSoundVolumesInsideConeAngle: TEdit;
    LabelSoundVolumesOutsideConeAngle: TLabel;
    EditSoundVolumesOutsideConeAngle: TEdit;
    LabelSoundVolumesConeOutsideVolume: TLabel;
    EditSoundVolumesConeOutsideVolume: TEdit;
    LabelSoundVolumesNbLoops: TLabel;
    LabelSoundVolumesFrequency: TLabel;
    ComboBoxSoundVolumesName: TComboBox;
    LabelSoundVolumesVolumeName: TLabel;
    EditSoundVolumesVolumeName: TEdit;
    LabelSoundVolumesPosition: TLabel;
    ButtontSoundVolumesPositionEdit: TButton;
    EditSoundVolumesPriority: TSpinEdit;
    EditSoundVolumesVolume: TTrackBar;
    LabelSoundVolumesVolumeValue: TLabel;
    EditSoundVolumesNbLoops: TSpinEdit;
    EditSoundVolumesFrequency: TSpinEdit;
    EditSoundVolumesPosition: TStaticText;
    LabelSoundVolumesRadius: TLabel;
    EditSoundVolumesRadius: TEdit;
    CheckBoxSoundVolumesKillSndOutOfRad: TCheckBox;
    LabelSoundMaxVolumesRadius: TLabel;
    EditSoundMaxVolumesRadius: TEdit;
    SpeedButtonGetAreaFromTerrain: TSpeedButton;
    LabelVolumeRandomOffset: TLabel;
    EditVolumeRandomOffset: TEdit;
    procedure ListBoxSoundVolumesClick(Sender: TObject);
    procedure ButtonSoundVolumeAddClick(Sender: TObject);
    procedure ButtonSoundVolumeRemoveClick(Sender: TObject);
    procedure ButtonSoundLibraryEditClick(Sender: TObject);
    procedure CheckBoxSoundVolumesPlayingClick(Sender: TObject);
    procedure CheckBoxSoundVolumesPauseClick(Sender: TObject);
    procedure CheckBoxSoundVolumesMuteClick(Sender: TObject);
    procedure EditSoundVolumesPriorityChange(Sender: TObject);
    procedure EditSoundVolumesVolumeChange(Sender: TObject);
    procedure EditSoundVolumesMinDistanceChange(Sender: TObject);
    procedure EditSoundVolumesMaxDistanceChange(Sender: TObject);
    procedure EditSoundVolumesInsideConeAngleChange(Sender: TObject);
    procedure EditSoundVolumesOutsideConeAngleChange(Sender: TObject);
    procedure EditSoundVolumesConeOutsideVolumeChange(Sender: TObject);
    procedure EditSoundVolumesNbLoopsChange(Sender: TObject);
    procedure EditSoundVolumesFrequencyChange(Sender: TObject);
    procedure ComboBoxSoundVolumesNameChange(Sender: TObject);
    procedure EditSoundVolumesVolumeNameChange(Sender: TObject);
    procedure ButtontSoundVolumesPositionEditClick(Sender: TObject);
    procedure EditSoundVolumesPositionDblClick(Sender: TObject);
    procedure EditSoundVolumesRadiusChange(Sender: TObject);
    procedure CheckBoxSoundVolumesKillSndOutOfRadClick(Sender: TObject);
    procedure EditSoundMaxVolumesRadiusChange(Sender: TObject);
    procedure SpeedButtonGetAreaFromTerrainClick(Sender: TObject);
    procedure EditVolumeRandomOffsetChange(Sender: TObject);
  private
    FClassSoundVolumes: TXSoundVolumes;
    FFileName: string;
    FChanged: Boolean;
    FProject: TXProject;
  public
    procedure SetClassSoundVolumes(Value: TXSoundVolumes);
    procedure SoundVolumesNameRefresh;
    procedure SoundVolumesEnable;
    procedure SoundVolumesDisable;
    procedure RefreshSoundVolumes;
    procedure OnGetArea(Sender: TObject);
    property ClassSoundVolumes: TXSoundVolumes read FClassSoundVolumes write SetClassSoundVolumes;
    property Project: TXProject read FProject write FProject;
  end;

function FormSoundVolumes: TFormSoundVolumes;
procedure ReleaseFormSoundVolume;

implementation

procedure TFormSoundVolumes.ListBoxSoundVolumesClick(Sender: TObject); {@0062639C}
begin
end;

procedure TFormSoundVolumes.ButtonSoundVolumeAddClick(Sender: TObject); {@00626468}
begin
end;

procedure TFormSoundVolumes.ButtonSoundVolumeRemoveClick(Sender: TObject); {@00626564}
begin
end;

procedure TFormSoundVolumes.ButtonSoundLibraryEditClick(Sender: TObject); {@006265A4}
begin
end;

procedure TFormSoundVolumes.CheckBoxSoundVolumesPlayingClick(Sender: TObject); {@006265EC}
begin
end;

procedure TFormSoundVolumes.CheckBoxSoundVolumesPauseClick(Sender: TObject); {@0062662C}
begin
end;

procedure TFormSoundVolumes.CheckBoxSoundVolumesMuteClick(Sender: TObject); {@0062666C}
begin
end;

procedure TFormSoundVolumes.EditSoundVolumesPriorityChange(Sender: TObject); {@006266EC}
begin
end;

procedure TFormSoundVolumes.EditSoundVolumesVolumeChange(Sender: TObject); {@00626768}
begin
end;

procedure TFormSoundVolumes.EditSoundVolumesMinDistanceChange(Sender: TObject); {@00626820}
begin
end;

procedure TFormSoundVolumes.EditSoundVolumesMaxDistanceChange(Sender: TObject); {@006268A8}
begin
end;

procedure TFormSoundVolumes.EditSoundVolumesInsideConeAngleChange(Sender: TObject); {@00626930}
begin
end;

procedure TFormSoundVolumes.EditSoundVolumesOutsideConeAngleChange(Sender: TObject); {@006269B8}
begin
end;

procedure TFormSoundVolumes.EditSoundVolumesConeOutsideVolumeChange(Sender: TObject); {@00626A40}
begin
end;

procedure TFormSoundVolumes.EditSoundVolumesNbLoopsChange(Sender: TObject); {@00626AC4}
begin
end;

procedure TFormSoundVolumes.EditSoundVolumesFrequencyChange(Sender: TObject); {@00626B40}
begin
end;

procedure TFormSoundVolumes.ComboBoxSoundVolumesNameChange(Sender: TObject); {@00626BBC}
begin
end;

procedure TFormSoundVolumes.EditSoundVolumesVolumeNameChange(Sender: TObject); {@00626C58}
begin
end;

procedure TFormSoundVolumes.ButtontSoundVolumesPositionEditClick(Sender: TObject); {@00626D0C}
begin
end;

procedure TFormSoundVolumes.EditSoundVolumesPositionDblClick(Sender: TObject); {@00626F2C}
begin
end;

procedure TFormSoundVolumes.EditSoundVolumesRadiusChange(Sender: TObject); {@00626F40}
begin
end;

procedure TFormSoundVolumes.CheckBoxSoundVolumesKillSndOutOfRadClick(Sender: TObject); {@006266AC}
begin
end;

procedure TFormSoundVolumes.EditSoundMaxVolumesRadiusChange(Sender: TObject); {@00626FC8}
begin
end;

procedure TFormSoundVolumes.SpeedButtonGetAreaFromTerrainClick(Sender: TObject); {@00627050}
begin
end;

procedure TFormSoundVolumes.EditVolumeRandomOffsetChange(Sender: TObject); {@006271BC}
begin
end;

procedure TFormSoundVolumes.SetClassSoundVolumes(Value: TXSoundVolumes); {@00625394}
begin
end;

procedure TFormSoundVolumes.SoundVolumesNameRefresh; {@006253BC}
begin
end;

procedure TFormSoundVolumes.SoundVolumesEnable; {@00625430}
begin
end;

procedure TFormSoundVolumes.SoundVolumesDisable; {@00625DD0}
begin
end;

procedure TFormSoundVolumes.RefreshSoundVolumes; {@0062633C}
begin
end;

procedure TFormSoundVolumes.OnGetArea(Sender: TObject); {@0062706C}
begin
end;

function FormSoundVolumes: TFormSoundVolumes; {@00625354}
begin
end;

procedure ReleaseFormSoundVolume; {@00625378}
begin
end;

end.
