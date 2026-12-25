unit frmSoundVolumes;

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

uses
  OSWVectorTypes, OSWGeometry, XManager, FVectorEditor, frmSoundLibrary;

{$R *.dfm}

var
  vFormSoundVolume: TFormSoundVolumes;

function FormSoundVolumes: TFormSoundVolumes;
begin
  if vFormSoundVolume = nil then
    vFormSoundVolume := TFormSoundVolumes.Create(nil);
  Result := vFormSoundVolume;
end;

procedure ReleaseFormSoundVolume;
begin
  if vFormSoundVolume <> nil then
  begin
    vFormSoundVolume.Free;
    vFormSoundVolume := nil;
  end;
end;

procedure TFormSoundVolumes.SetClassSoundVolumes(Value: TXSoundVolumes);
begin
  FClassSoundVolumes := Value;
  if FClassSoundVolumes <> nil then
  begin
    RefreshSoundVolumes;
    SoundVolumesDisable;
    SoundVolumesNameRefresh;
  end;
end;

procedure TFormSoundVolumes.SoundVolumesNameRefresh;
var
  I: Integer;
begin
  if ClassSoundVolumes <> nil then
  begin
    ComboBoxSoundVolumesName.Clear;
    if ClassSoundVolumes.SoundLibrary <> nil then
    begin
      for I := 0 to ClassSoundVolumes.SoundLibrary.Count - 1 do
        ComboBoxSoundVolumesName.Items.Add(ClassSoundVolumes.SoundLibrary.SoundSample[I].Name);
    end;
  end;
end;

procedure TFormSoundVolumes.SoundVolumesEnable;
begin
  ButtonSoundVolumeRemove.Enabled := True;
  LabelSoundVolumesName.Enabled := True;
  ButtonSoundLibraryEdit.Enabled := True;
  EditVolumeRandomOffset.OnChange := nil;
  EditVolumeRandomOffset.Text :=
    IntToStr(ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].RandomOffset);
  EditVolumeRandomOffset.OnChange := EditVolumeRandomOffsetChange;
  EditVolumeRandomOffset.Enabled := True;
  CheckBoxSoundVolumesPlaying.OnClick := nil;
  CheckBoxSoundVolumesPlaying.Checked := ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Playing;
  CheckBoxSoundVolumesPlaying.OnClick := CheckBoxSoundVolumesPlayingClick;
  CheckBoxSoundVolumesPlaying.Enabled := True;
  CheckBoxSoundVolumesPause.OnClick := nil;
  CheckBoxSoundVolumesPause.Checked := ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Pause;
  CheckBoxSoundVolumesPause.OnClick := CheckBoxSoundVolumesPauseClick;
  CheckBoxSoundVolumesPause.Enabled := True;
  CheckBoxSoundVolumesMute.OnClick := nil;
  CheckBoxSoundVolumesMute.Checked := ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Mute;
  CheckBoxSoundVolumesMute.OnClick := CheckBoxSoundVolumesMuteClick;
  CheckBoxSoundVolumesMute.Enabled := True;
  CheckBoxSoundVolumesKillSndOutOfRad.OnClick := nil;
  CheckBoxSoundVolumesKillSndOutOfRad.Checked :=
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].KillSndOutOfRad;
  CheckBoxSoundVolumesKillSndOutOfRad.OnClick := CheckBoxSoundVolumesKillSndOutOfRadClick;
  CheckBoxSoundVolumesKillSndOutOfRad.Enabled := True;
  LabelSoundVolumesPriority.Enabled := True;
  EditSoundVolumesPriority.Enabled := True;
  EditSoundVolumesPriority.OnChange := nil;
  EditSoundVolumesPriority.Text :=
    IntToStr(ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Priority);
  EditSoundVolumesPriority.OnChange := EditSoundVolumesPriorityChange;
  LabelSoundVolumesVolume.Enabled := True;
  LabelSoundVolumesVolumeValue.Enabled := True;
  EditSoundVolumesVolume.Enabled := True;
  EditSoundVolumesVolume.OnChange := nil;
  EditSoundVolumesVolume.Position :=
    Round(ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Volume *
    EditSoundVolumesVolume.Max);
  LabelSoundVolumesVolumeValue.Caption := IntToStr(EditSoundVolumesVolume.Position) + '%';
  EditSoundVolumesVolume.OnChange := EditSoundVolumesVolumeChange;
  LabelSoundVolumesMinDistance.Enabled := True;
  EditSoundVolumesMinDistance.Enabled := True;
  EditSoundVolumesMinDistance.OnChange := nil;
  EditSoundVolumesMinDistance.Text :=
    FloatToStr(ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].MinDistance);
  EditSoundVolumesMinDistance.OnChange := EditSoundVolumesMinDistanceChange;
  LabelSoundVolumesMaxDistance.Enabled := True;
  EditSoundVolumesMaxDistance.Enabled := True;
  EditSoundVolumesMaxDistance.OnChange := nil;
  EditSoundVolumesMaxDistance.Text :=
    FloatToStr(ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].MaxDistance);
  EditSoundVolumesMaxDistance.OnChange := EditSoundVolumesMaxDistanceChange;
  LabelSoundVolumesInsideConeAngle.Enabled := True;
  EditSoundVolumesInsideConeAngle.Enabled := True;
  EditSoundVolumesInsideConeAngle.OnChange := nil;
  EditSoundVolumesInsideConeAngle.Text :=
    FloatToStr(ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].InsideConeAngle);
  EditSoundVolumesInsideConeAngle.OnChange := EditSoundVolumesInsideConeAngleChange;
  LabelSoundVolumesOutsideConeAngle.Enabled := True;
  EditSoundVolumesOutsideConeAngle.Enabled := True;
  EditSoundVolumesOutsideConeAngle.OnChange := nil;
  EditSoundVolumesOutsideConeAngle.Text :=
    FloatToStr(ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].OutsideConeAngle);
  EditSoundVolumesOutsideConeAngle.OnChange := EditSoundVolumesOutsideConeAngleChange;
  LabelSoundVolumesConeOutsideVolume.Enabled := True;
  EditSoundVolumesConeOutsideVolume.Enabled := True;
  EditSoundVolumesConeOutsideVolume.OnChange := nil;
  EditSoundVolumesConeOutsideVolume.Text :=
    FloatToStr(ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].ConeOutsideVolume);
  EditSoundVolumesConeOutsideVolume.OnChange := EditSoundVolumesConeOutsideVolumeChange;
  LabelSoundVolumesNbLoops.Enabled := True;
  EditSoundVolumesNbLoops.Enabled := True;
  EditSoundVolumesNbLoops.OnChange := nil;
  EditSoundVolumesNbLoops.Text :=
    IntToStr(ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].NbLoops);
  EditSoundVolumesNbLoops.OnChange := EditSoundVolumesNbLoopsChange;
  LabelSoundVolumesFrequency.Enabled := True;
  EditSoundVolumesFrequency.Enabled := True;
  EditSoundVolumesFrequency.OnChange := nil;
  EditSoundVolumesFrequency.Text :=
    IntToStr(ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Frequency);
  EditSoundVolumesFrequency.OnChange := EditSoundVolumesFrequencyChange;
  ComboBoxSoundVolumesName.Enabled := True;
  LabelSoundVolumesVolumeName.Enabled := True;
  EditSoundVolumesVolumeName.Enabled := True;
  EditSoundVolumesVolumeName.OnChange := nil;
  EditSoundVolumesVolumeName.Text := ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].VolumeName;
  EditSoundVolumesVolumeName.OnChange := EditSoundVolumesVolumeNameChange;
  LabelSoundVolumesPosition.Enabled := True;
  EditSoundVolumesPosition.Enabled := True;
  EditSoundVolumesPosition.Caption := Format('%0.3f, %0.3f, %0.3f',
    [ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Position.X,
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Position.Y,
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Position.Z]);
  ButtontSoundVolumesPositionEdit.Enabled := True;
  LabelSoundVolumesRadius.Enabled := True;
  EditSoundVolumesRadius.Enabled := True;
  EditSoundVolumesRadius.OnChange := nil;
  EditSoundVolumesRadius.Text := Format('%0.3f',
    [ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].VolumeRadius]);
  EditSoundVolumesRadius.OnChange := EditSoundVolumesRadiusChange;
  LabelSoundMaxVolumesRadius.Enabled := True;
  EditSoundMaxVolumesRadius.Enabled := True;
  EditSoundMaxVolumesRadius.OnChange := nil;
  EditSoundMaxVolumesRadius.Text := Format('%0.3f',
    [ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].MaxVolumeRadius]);
  EditSoundMaxVolumesRadius.OnChange := EditSoundMaxVolumesRadiusChange;
end;

procedure TFormSoundVolumes.SoundVolumesDisable;
begin
  ButtonSoundVolumeRemove.Enabled := False;
  LabelSoundVolumesName.Enabled := False;
  ButtonSoundLibraryEdit.Enabled := False;
  EditVolumeRandomOffset.OnChange := nil;
  EditVolumeRandomOffset.Text := '0';
  EditVolumeRandomOffset.OnChange := EditVolumeRandomOffsetChange;
  EditVolumeRandomOffset.Enabled := False;
  CheckBoxSoundVolumesPlaying.OnClick := nil;
  CheckBoxSoundVolumesPlaying.Checked := False;
  CheckBoxSoundVolumesPlaying.OnClick := CheckBoxSoundVolumesPlayingClick;
  CheckBoxSoundVolumesPlaying.Enabled := False;
  CheckBoxSoundVolumesPause.OnClick := nil;
  CheckBoxSoundVolumesPause.Checked := False;
  CheckBoxSoundVolumesPause.OnClick := CheckBoxSoundVolumesPauseClick;
  CheckBoxSoundVolumesPause.Enabled := False;
  CheckBoxSoundVolumesMute.OnClick := nil;
  CheckBoxSoundVolumesMute.Checked := False;
  CheckBoxSoundVolumesMute.OnClick := CheckBoxSoundVolumesMuteClick;
  CheckBoxSoundVolumesMute.Enabled := False;
  CheckBoxSoundVolumesKillSndOutOfRad.OnClick := nil;
  CheckBoxSoundVolumesKillSndOutOfRad.Checked := False;
  CheckBoxSoundVolumesKillSndOutOfRad.OnClick := CheckBoxSoundVolumesKillSndOutOfRadClick;
  CheckBoxSoundVolumesKillSndOutOfRad.Enabled := False;
  LabelSoundVolumesPriority.Enabled := False;
  EditSoundVolumesPriority.OnChange := nil;
  EditSoundVolumesPriority.Text := '';
  EditSoundVolumesPriority.OnChange := EditSoundVolumesPriorityChange;
  EditSoundVolumesPriority.Enabled := False;
  LabelSoundVolumesVolume.Enabled := False;
  LabelSoundVolumesVolumeValue.Enabled := False;
  EditSoundVolumesVolume.OnChange := nil;
  EditSoundVolumesVolume.Position := 0;
  LabelSoundVolumesVolumeValue.Caption := '0%';
  EditSoundVolumesVolume.OnChange := EditSoundVolumesVolumeChange;
  EditSoundVolumesVolume.Enabled := False;
  LabelSoundVolumesMinDistance.Enabled := False;
  EditSoundVolumesMinDistance.OnChange := nil;
  EditSoundVolumesMinDistance.Text := '';
  EditSoundVolumesMinDistance.OnChange := EditSoundVolumesMinDistanceChange;
  EditSoundVolumesMinDistance.Enabled := False;
  LabelSoundVolumesMaxDistance.Enabled := False;
  EditSoundVolumesMaxDistance.OnChange := nil;
  EditSoundVolumesMaxDistance.Text := '';
  EditSoundVolumesMaxDistance.OnChange := EditSoundVolumesMaxDistanceChange;
  EditSoundVolumesMaxDistance.Enabled := False;
  LabelSoundVolumesInsideConeAngle.Enabled := False;
  EditSoundVolumesInsideConeAngle.OnChange := nil;
  EditSoundVolumesInsideConeAngle.Text := '';
  EditSoundVolumesInsideConeAngle.OnChange := EditSoundVolumesInsideConeAngleChange;
  EditSoundVolumesInsideConeAngle.Enabled := False;
  LabelSoundVolumesOutsideConeAngle.Enabled := False;
  EditSoundVolumesOutsideConeAngle.OnChange := nil;
  EditSoundVolumesOutsideConeAngle.Text := '';
  EditSoundVolumesOutsideConeAngle.OnChange := EditSoundVolumesOutsideConeAngleChange;
  EditSoundVolumesOutsideConeAngle.Enabled := False;
  LabelSoundVolumesConeOutsideVolume.Enabled := False;
  EditSoundVolumesConeOutsideVolume.OnChange := nil;
  EditSoundVolumesConeOutsideVolume.Text := '';
  EditSoundVolumesConeOutsideVolume.OnChange := EditSoundVolumesConeOutsideVolumeChange;
  EditSoundVolumesConeOutsideVolume.Enabled := False;
  LabelSoundVolumesNbLoops.Enabled := False;
  EditSoundVolumesNbLoops.OnChange := nil;
  EditSoundVolumesNbLoops.Text := '';
  EditSoundVolumesNbLoops.OnChange := EditSoundVolumesNbLoopsChange;
  EditSoundVolumesNbLoops.Enabled := False;
  LabelSoundVolumesFrequency.Enabled := False;
  EditSoundVolumesFrequency.OnChange := nil;
  EditSoundVolumesFrequency.Text := '';
  EditSoundVolumesFrequency.OnChange := EditSoundVolumesFrequencyChange;
  EditSoundVolumesFrequency.Enabled := False;
  ComboBoxSoundVolumesName.Enabled := False;
  LabelSoundVolumesVolumeName.Enabled := False;
  EditSoundVolumesVolumeName.OnChange := nil;
  EditSoundVolumesVolumeName.Text := '';
  EditSoundVolumesVolumeName.OnChange := EditSoundVolumesVolumeNameChange;
  EditSoundVolumesVolumeName.Enabled := False;
  LabelSoundVolumesPosition.Enabled := False;
  EditSoundVolumesPosition.Caption := '<not defined>';
  EditSoundVolumesPosition.Enabled := False;
  ButtontSoundVolumesPositionEdit.Enabled := False;
  LabelSoundVolumesRadius.Enabled := False;
  EditSoundVolumesRadius.Enabled := False;
  EditSoundVolumesRadius.OnChange := nil;
  EditSoundVolumesRadius.Text := '0.0';
  EditSoundVolumesRadius.OnChange := EditSoundVolumesRadiusChange;
  LabelSoundMaxVolumesRadius.Enabled := False;
  EditSoundMaxVolumesRadius.Enabled := False;
  EditSoundMaxVolumesRadius.OnChange := nil;
  EditSoundMaxVolumesRadius.Text := '0.0';
  EditSoundMaxVolumesRadius.OnChange := EditSoundMaxVolumesRadiusChange;
end;

procedure TFormSoundVolumes.RefreshSoundVolumes;
var
  I: Integer;
begin
  if ClassSoundVolumes <> nil then
  begin
    ListBoxSoundVolumes.Clear;
    for I := 0 to ClassSoundVolumes.Count - 1 do
      ListBoxSoundVolumes.Items.Add(ClassSoundVolumes.SoundVolumeByIndex[I].VolumeName);
  end;
end;

procedure TFormSoundVolumes.ListBoxSoundVolumesClick(Sender: TObject);
begin
  if (ClassSoundVolumes <> nil) and (ListBoxSoundVolumes.ItemIndex >= 0) and
    (ListBoxSoundVolumes.ItemIndex < ListBoxSoundVolumes.Count) then
  begin
    SoundVolumesNameRefresh;
    SoundVolumesEnable;
    ComboBoxSoundVolumesName.ItemIndex :=
      ComboBoxSoundVolumesName.Items.IndexOf(ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].SoundName);
  end;
end;

procedure TFormSoundVolumes.ButtonSoundVolumeAddClick(Sender: TObject);
var
  S: string;
begin
  if ClassSoundVolumes <> nil then
    S := 'Default String';
  if InputQuery('Input Box', 'Prompt', S) then
  begin
    ClassSoundVolumes.AddSoundVolume;
    ClassSoundVolumes.SoundVolumeByIndex[ClassSoundVolumes.CountOfSoundVolume - 1].VolumeName := S;
    RefreshSoundVolumes;
    ListBoxSoundVolumes.ItemIndex := ClassSoundVolumes.CountOfSoundVolume - 1;
    ListBoxSoundVolumesClick(nil);
  end;
end;

procedure TFormSoundVolumes.ButtonSoundVolumeRemoveClick(Sender: TObject);
begin
  if ClassSoundVolumes <> nil then
  begin
    ClassSoundVolumes.RemoveSoundVolume(ListBoxSoundVolumes.ItemIndex);
    RefreshSoundVolumes;
    SoundVolumesDisable;
    SoundVolumesNameRefresh;
  end;
end;

procedure TFormSoundVolumes.ButtonSoundLibraryEditClick(Sender: TObject);
begin
  FormSoundLibrary.ClassSoundLibrary := ClassSoundVolumes.SoundLibrary;
  FormSoundLibrary.ShowModal;
  SoundVolumesNameRefresh;
  SoundVolumesDisable;
  ListBoxSoundVolumes.ItemIndex := -1;
end;

procedure TFormSoundVolumes.CheckBoxSoundVolumesPlayingClick(Sender: TObject);
begin
  if ClassSoundVolumes <> nil then
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Playing :=
      CheckBoxSoundVolumesPlaying.Checked;
end;

procedure TFormSoundVolumes.CheckBoxSoundVolumesPauseClick(Sender: TObject);
begin
  if ClassSoundVolumes <> nil then
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Pause := CheckBoxSoundVolumesPause.Checked;
end;

procedure TFormSoundVolumes.CheckBoxSoundVolumesMuteClick(Sender: TObject);
begin
  if ClassSoundVolumes <> nil then
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Mute := CheckBoxSoundVolumesMute.Checked;
end;

procedure TFormSoundVolumes.CheckBoxSoundVolumesKillSndOutOfRadClick(Sender: TObject);
begin
  if ClassSoundVolumes <> nil then
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].KillSndOutOfRad :=
      CheckBoxSoundVolumesKillSndOutOfRad.Checked;
end;

procedure TFormSoundVolumes.EditSoundVolumesPriorityChange(Sender: TObject);
begin
  if ClassSoundVolumes <> nil then
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Priority :=
      StrToIntDef(EditSoundVolumesPriority.Text, 0);
end;

procedure TFormSoundVolumes.EditSoundVolumesVolumeChange(Sender: TObject);
begin
  if ClassSoundVolumes <> nil then
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Volume :=
      EditSoundVolumesVolume.Position / EditSoundVolumesVolume.Max;
  LabelSoundVolumesVolumeValue.Caption := IntToStr(EditSoundVolumesVolume.Position) + '%';
end;

procedure TFormSoundVolumes.EditSoundVolumesMinDistanceChange(Sender: TObject);
begin
  if ClassSoundVolumes <> nil then
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].MinDistance :=
      StrToFloatDef(EditSoundVolumesMinDistance.Text, 1);
end;

procedure TFormSoundVolumes.EditSoundVolumesMaxDistanceChange(Sender: TObject);
begin
  if ClassSoundVolumes <> nil then
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].MaxDistance :=
      StrToFloatDef(EditSoundVolumesMaxDistance.Text, 100);
end;

procedure TFormSoundVolumes.EditSoundVolumesInsideConeAngleChange(Sender: TObject);
begin
  if ClassSoundVolumes <> nil then
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].InsideConeAngle :=
      StrToFloatDef(EditSoundVolumesInsideConeAngle.Text, 360);
end;

procedure TFormSoundVolumes.EditSoundVolumesOutsideConeAngleChange(Sender: TObject);
begin
  if ClassSoundVolumes <> nil then
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].OutsideConeAngle :=
      StrToFloatDef(EditSoundVolumesOutsideConeAngle.Text, 360);
end;

procedure TFormSoundVolumes.EditSoundVolumesConeOutsideVolumeChange(Sender: TObject);
begin
  if ClassSoundVolumes <> nil then
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].ConeOutsideVolume :=
      StrToFloatDef(EditSoundVolumesConeOutsideVolume.Text, 0);
end;

procedure TFormSoundVolumes.EditSoundVolumesNbLoopsChange(Sender: TObject);
begin
  if ClassSoundVolumes <> nil then
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].NbLoops :=
      StrToIntDef(EditSoundVolumesNbLoops.Text, 1);
end;

procedure TFormSoundVolumes.EditSoundVolumesFrequencyChange(Sender: TObject);
begin
  if ClassSoundVolumes <> nil then
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Frequency :=
      StrToIntDef(EditSoundVolumesFrequency.Text, -1);
end;

procedure TFormSoundVolumes.ComboBoxSoundVolumesNameChange(Sender: TObject);
begin
  if (ClassSoundVolumes <> nil) and (ComboBoxSoundVolumesName.ItemIndex >= 0) then
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].SoundName :=
      ComboBoxSoundVolumesName.Items[ComboBoxSoundVolumesName.ItemIndex];
end;

procedure TFormSoundVolumes.EditSoundVolumesVolumeNameChange(Sender: TObject);
begin
  if ClassSoundVolumes <> nil then
  begin
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].VolumeName := EditSoundVolumesVolumeName.Text;
    ListBoxSoundVolumes.Items[ListBoxSoundVolumes.ItemIndex] := EditSoundVolumesVolumeName.Text;
  end;
end;

procedure TFormSoundVolumes.ButtontSoundVolumesPositionEditClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if ClassSoundVolumes <> nil then
  begin
    X := ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Position.X;
    Y := ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Position.Y;
    Z := ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Position.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Position.X := X;
      ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Position.Y := Y;
      ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Position.Z := Z;
      EditSoundVolumesPosition.Caption := Format('%0.3f, %0.3f, %0.3f',
        [ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Position.X,
        ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Position.Y,
        ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Position.Z]);
    end;
  end;
end;

procedure TFormSoundVolumes.EditSoundVolumesPositionDblClick(Sender: TObject);
begin
  ButtontSoundVolumesPositionEdit.Click;
end;

procedure TFormSoundVolumes.EditSoundVolumesRadiusChange(Sender: TObject);
begin
  if ClassSoundVolumes <> nil then
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].VolumeRadius :=
      StrToFloatDef(EditSoundVolumesRadius.Text, 1);
end;

procedure TFormSoundVolumes.EditSoundMaxVolumesRadiusChange(Sender: TObject);
begin
  if ClassSoundVolumes <> nil then
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].MaxVolumeRadius :=
      StrToFloatDef(EditSoundMaxVolumesRadius.Text, 1);
end;

procedure TFormSoundVolumes.SpeedButtonGetAreaFromTerrainClick(Sender: TObject);
begin
  if Project <> nil then
    Project.EditManager.OnGetAreaNotify := OnGetArea;
end;

procedure TFormSoundVolumes.OnGetArea(Sender: TObject);
var
  P1, P2, Center: TAffineVector;
  Radius: Single;
begin
  if (ClassSoundVolumes <> nil) and (Sender is TXEditManager) then
  begin
    with TXEditManager(Sender) do
    begin
      P1 := Self.Project.PixelRayToWorld(X1, Y1);
      P2 := Self.Project.PixelRayToWorld(X2, Y2);
    end;
    Center := VectorLerp(P1, P2, 0.5);
    Radius := VectorLength(VectorSubtract(Center, P1));
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Position.X := Center[0];
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Position.Y := Center[1];
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].Position.Z := -Center[2];
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].VolumeRadius := Radius;
    ListBoxSoundVolumesClick(ListBoxSoundVolumes);
  end;
end;

procedure TFormSoundVolumes.EditVolumeRandomOffsetChange(Sender: TObject);
begin
  if ClassSoundVolumes <> nil then
    ClassSoundVolumes.SoundVolumeByIndex[ListBoxSoundVolumes.ItemIndex].RandomOffset :=
      StrToIntDef(EditVolumeRandomOffset.Text, 0);
end;

initialization

finalization
  ReleaseFormSoundVolume;

end.
