unit frmSoundLibrary;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Menus, StdCtrls, XSoundLibrary;

type
  TFormSoundLibrary = class(TForm)
    MainMenuSoundLibrary: TMainMenu;
    MainMenuSoundLibraryFile: TMenuItem;
    MainMenuSoundLibraryOpen: TMenuItem;
    MainMenuSoundLibrarySaveAs: TMenuItem;
    OpenDialogSoundLibrary: TOpenDialog;
    SaveDialogSoundLibrary: TSaveDialog;
    ListBoxSoundLibrary: TListBox;
    LabelSound: TLabel;
    ButtonSoundNameAdd: TButton;
    ButtonSoundNameRemove: TButton;
    LabelSoundPath: TLabel;
    EditSoundPath: TEdit;
    LabelSoundDefPriority: TLabel;
    EditSoundDefPriority: TEdit;
    LabelSoundDefVolume: TLabel;
    EditSoundDefVolume: TEdit;
    LabelSoundDefMinDistance: TLabel;
    EditSoundDefMinDistance: TEdit;
    LabelSoundDefMaxDistance: TLabel;
    EditSoundDefMaxDistance: TEdit;
    LabelSoundDefInsideConeAngle: TLabel;
    EditSoundDefInsideConeAngle: TEdit;
    LabelSoundDefOutsideConeAngle: TLabel;
    EditSoundDefOutsideConeAngle: TEdit;
    LabelSoundDefConeOutsideVolume: TLabel;
    EditSoundDefConeOutsideVolume: TEdit;
    LabelSoundDefNbLoops: TLabel;
    EditSoundDefNbLoops: TEdit;
    LabelSoundDefFrequency: TLabel;
    EditSoundDefFrequency: TEdit;
    LabelSoundName: TLabel;
    EditSoundName: TEdit;
    CheckBoxDefKillSndOutOfRad: TCheckBox;
    LabelVolumeMode: TLabel;
    ComboBoxVolumeMode: TComboBox;
    LabelSoundDefRandomOffset: TLabel;
    EditSoundDefRandomOffset: TEdit;
    procedure MainMenuSoundLibraryOpenClick(Sender: TObject);
    procedure MainMenuSoundLibrarySaveAsClick(Sender: TObject);
    procedure ButtonSoundNameAddClick(Sender: TObject);
    procedure ListBoxSoundLibraryClick(Sender: TObject);
    procedure ButtonSoundNameRemoveClick(Sender: TObject);
    procedure EditSoundPathChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure EditSoundDefPriorityChange(Sender: TObject);
    procedure EditSoundDefVolumeChange(Sender: TObject);
    procedure EditSoundDefMinDistanceChange(Sender: TObject);
    procedure EditSoundDefMaxDistanceChange(Sender: TObject);
    procedure EditSoundDefInsideConeAngleChange(Sender: TObject);
    procedure EditSoundDefOutsideConeAngleChange(Sender: TObject);
    procedure EditSoundDefConeOutsideVolumeChange(Sender: TObject);
    procedure EditSoundDefNbLoopsChange(Sender: TObject);
    procedure EditSoundDefFrequencyChange(Sender: TObject);
    procedure EditSoundNameChange(Sender: TObject);
    procedure CheckBoxDefKillSndOutOfRadClick(Sender: TObject);
    procedure ComboBoxVolumeModeChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure EditSoundDefRandomOffsetChange(Sender: TObject);
  private
    FClassSoundLibrary: TXSoundLibrary;
    FFilename: string;
    FChanged: Boolean;
    procedure SetClassSoundLibrary(Value: TXSoundLibrary);
    procedure RefreshSoundLibraryList;
    procedure SampleEnable;
    procedure SampleDisable;
    procedure SaveAs;
    procedure Save;
  published
    property ClassSoundLibrary: TXSoundLibrary read FClassSoundLibrary write SetClassSoundLibrary;
    property Filename: string read FFilename write FFilename;
  end;

function FormSoundLibrary: TFormSoundLibrary;
procedure ReleaseFormSoundLibrary;

implementation

uses
  frmTools, OSWSound;

{$R *.dfm}

var
  vFormSoundLibrary: TFormSoundLibrary;

function FormSoundLibrary: TFormSoundLibrary;
begin
  if vFormSoundLibrary = nil then
    vFormSoundLibrary := TFormSoundLibrary.Create(nil);
  Result := vFormSoundLibrary;
end;

procedure ReleaseFormSoundLibrary;
begin
  if vFormSoundLibrary <> nil then
  begin
    vFormSoundLibrary.Free;
    vFormSoundLibrary := nil;
  end;
end;

procedure TFormSoundLibrary.SetClassSoundLibrary(Value: TXSoundLibrary);
begin
  FClassSoundLibrary := Value;
  if FClassSoundLibrary <> nil then
  begin
    MainMenuSoundLibrarySaveAs.Enabled := False;
    RefreshSoundLibraryList;
    SampleDisable;
  end;
end;

procedure TFormSoundLibrary.RefreshSoundLibraryList;
var
  I: Integer;
begin
  ListBoxSoundLibrary.Clear;
  for I := 0 to FClassSoundLibrary.Count - 1 do
    ListBoxSoundLibrary.Items.Add(FClassSoundLibrary.SoundSample[I].Name);
end;

procedure TFormSoundLibrary.SampleEnable;
begin
  ButtonSoundNameRemove.Enabled := True;
  CheckBoxDefKillSndOutOfRad.Enabled := True;
  CheckBoxDefKillSndOutOfRad.OnClick := nil;
  CheckBoxDefKillSndOutOfRad.Checked := FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefKillSndOutOfRad;
  CheckBoxDefKillSndOutOfRad.OnClick := CheckBoxDefKillSndOutOfRadClick;
  EditSoundDefRandomOffset.Enabled := True;
  EditSoundDefRandomOffset.OnChange := nil;
  EditSoundDefRandomOffset.Text := IntToStr(FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefRandomOffset);
  EditSoundDefRandomOffset.OnChange := EditSoundDefRandomOffsetChange;
  TXFrmTools.SetValue(ComboBoxVolumeMode, Integer(FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].VolumeGroup));
  ComboBoxVolumeMode.Enabled := True;
  LabelVolumeMode.Enabled := True;
  LabelSoundName.Enabled := True;
  EditSoundName.Enabled := True;
  EditSoundName.OnChange := nil;
  EditSoundName.Text := FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].Name;
  EditSoundName.OnChange := EditSoundNameChange;
  LabelSoundPath.Enabled := True;
  EditSoundPath.Enabled := True;
  EditSoundPath.OnChange := nil;
  EditSoundPath.Text := FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].Path;
  EditSoundPath.OnChange := EditSoundPathChange;
  LabelSoundDefPriority.Enabled := True;
  EditSoundDefPriority.Enabled := True;
  EditSoundDefPriority.OnChange := nil;
  EditSoundDefPriority.Text := IntToStr(FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefPriority);
  EditSoundDefPriority.OnChange := EditSoundDefPriorityChange;
  LabelSoundDefVolume.Enabled := True;
  EditSoundDefVolume.Enabled := True;
  EditSoundDefVolume.OnChange := nil;
  EditSoundDefVolume.Text := FloatToStr(FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefVolume);
  EditSoundDefVolume.OnChange := EditSoundDefVolumeChange;
  LabelSoundDefMinDistance.Enabled := True;
  EditSoundDefMinDistance.Enabled := True;
  EditSoundDefMinDistance.OnChange := nil;
  EditSoundDefMinDistance.Text := FloatToStr(FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefMinDistance);
  EditSoundDefMinDistance.OnChange := EditSoundDefMinDistanceChange;
  LabelSoundDefMaxDistance.Enabled := True;
  EditSoundDefMaxDistance.Enabled := True;
  EditSoundDefMaxDistance.OnChange := nil;
  EditSoundDefMaxDistance.Text := FloatToStr(FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefMaxDistance);
  EditSoundDefMaxDistance.OnChange := EditSoundDefMaxDistanceChange;
  LabelSoundDefInsideConeAngle.Enabled := True;
  EditSoundDefInsideConeAngle.Enabled := True;
  EditSoundDefInsideConeAngle.OnChange := nil;
  EditSoundDefInsideConeAngle.Text := FloatToStr(FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefInsideConeAngle);
  EditSoundDefInsideConeAngle.OnChange := EditSoundDefInsideConeAngleChange;
  LabelSoundDefOutsideConeAngle.Enabled := True;
  EditSoundDefOutsideConeAngle.Enabled := True;
  EditSoundDefOutsideConeAngle.OnChange := nil;
  EditSoundDefOutsideConeAngle.Text := FloatToStr(FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefOutsideConeAngle);
  EditSoundDefOutsideConeAngle.OnChange := EditSoundDefOutsideConeAngleChange;
  LabelSoundDefConeOutsideVolume.Enabled := True;
  EditSoundDefConeOutsideVolume.Enabled := True;
  EditSoundDefConeOutsideVolume.OnChange := nil;
  EditSoundDefConeOutsideVolume.Text := FloatToStr(FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefConeOutsideVolume);
  EditSoundDefConeOutsideVolume.OnChange := EditSoundDefConeOutsideVolumeChange;
  LabelSoundDefNbLoops.Enabled := True;
  EditSoundDefNbLoops.Enabled := True;
  EditSoundDefNbLoops.OnChange := nil;
  EditSoundDefNbLoops.Text := IntToStr(FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefNbLoops);
  EditSoundDefNbLoops.OnChange := EditSoundDefNbLoopsChange;
  LabelSoundDefFrequency.Enabled := True;
  EditSoundDefFrequency.Enabled := True;
  EditSoundDefFrequency.OnChange := nil;
  EditSoundDefFrequency.Text := IntToStr(FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefFrequency);
  EditSoundDefFrequency.OnChange := EditSoundDefFrequencyChange;
end;

procedure TFormSoundLibrary.SampleDisable;
begin
  ButtonSoundNameRemove.Enabled := False;
  CheckBoxDefKillSndOutOfRad.Enabled := False;
  CheckBoxDefKillSndOutOfRad.OnClick := nil;
  CheckBoxDefKillSndOutOfRad.Checked := False;
  CheckBoxDefKillSndOutOfRad.OnClick := CheckBoxDefKillSndOutOfRadClick;
  EditSoundDefRandomOffset.Enabled := False;
  EditSoundDefRandomOffset.OnChange := nil;
  EditSoundDefRandomOffset.Text := '0';
  EditSoundDefRandomOffset.OnChange := EditSoundDefRandomOffsetChange;
  TXFrmTools.SetValue(ComboBoxVolumeMode, 0);
  ComboBoxVolumeMode.Enabled := False;
  LabelVolumeMode.Enabled := False;
  LabelSoundName.Enabled := False;
  EditSoundName.OnChange := nil;
  EditSoundName.Text := '';
  EditSoundName.OnChange := EditSoundNameChange;
  EditSoundName.Enabled := False;
  LabelSoundPath.Enabled := False;
  EditSoundPath.OnChange := nil;
  EditSoundPath.Text := '';
  EditSoundPath.OnChange := EditSoundPathChange;
  EditSoundPath.Enabled := False;
  LabelSoundDefPriority.Enabled := False;
  EditSoundDefPriority.OnChange := nil;
  EditSoundDefPriority.Text := '';
  EditSoundDefPriority.OnChange := EditSoundDefPriorityChange;
  EditSoundDefPriority.Enabled := False;
  LabelSoundDefVolume.Enabled := False;
  EditSoundDefVolume.OnChange := nil;
  EditSoundDefVolume.Text := '';
  EditSoundDefVolume.OnChange := EditSoundDefVolumeChange;
  EditSoundDefVolume.Enabled := False;
  LabelSoundDefMinDistance.Enabled := False;
  EditSoundDefMinDistance.OnChange := nil;
  EditSoundDefMinDistance.Text := '';
  EditSoundDefMinDistance.OnChange := EditSoundDefMinDistanceChange;
  EditSoundDefMinDistance.Enabled := False;
  LabelSoundDefMaxDistance.Enabled := False;
  EditSoundDefMaxDistance.OnChange := nil;
  EditSoundDefMaxDistance.Text := '';
  EditSoundDefMaxDistance.OnChange := EditSoundDefMaxDistanceChange;
  EditSoundDefMaxDistance.Enabled := False;
  LabelSoundDefInsideConeAngle.Enabled := False;
  EditSoundDefInsideConeAngle.OnChange := nil;
  EditSoundDefInsideConeAngle.Text := '';
  EditSoundDefInsideConeAngle.OnChange := EditSoundDefInsideConeAngleChange;
  EditSoundDefInsideConeAngle.Enabled := False;
  LabelSoundDefOutsideConeAngle.Enabled := False;
  EditSoundDefOutsideConeAngle.OnChange := nil;
  EditSoundDefOutsideConeAngle.Text := '';
  EditSoundDefOutsideConeAngle.OnChange := EditSoundDefOutsideConeAngleChange;
  EditSoundDefOutsideConeAngle.Enabled := False;
  LabelSoundDefConeOutsideVolume.Enabled := False;
  EditSoundDefConeOutsideVolume.OnChange := nil;
  EditSoundDefConeOutsideVolume.Text := '';
  EditSoundDefConeOutsideVolume.OnChange := EditSoundDefConeOutsideVolumeChange;
  EditSoundDefConeOutsideVolume.Enabled := False;
  LabelSoundDefNbLoops.Enabled := False;
  EditSoundDefNbLoops.OnChange := nil;
  EditSoundDefNbLoops.Text := '';
  EditSoundDefNbLoops.OnChange := EditSoundDefNbLoopsChange;
  EditSoundDefNbLoops.Enabled := False;
  LabelSoundDefFrequency.Enabled := False;
  EditSoundDefFrequency.OnChange := nil;
  EditSoundDefFrequency.Text := '';
  EditSoundDefFrequency.OnChange := EditSoundDefFrequencyChange;
  EditSoundDefFrequency.Enabled := False;
end;

procedure TFormSoundLibrary.SaveAs;
var
  Dir: string;
begin
  if (FClassSoundLibrary <> nil) and SaveDialogSoundLibrary.Execute then
  begin
    FFilename := SaveDialogSoundLibrary.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFilename, Dir) >= 0 then
      Delete(FFilename, 1, Length(Dir));
    FFilename := '.\' + FFilename;
    FClassSoundLibrary.SaveToFile(FFilename);
    ClassSoundLibrary := FClassSoundLibrary;
  end;
end;

procedure TFormSoundLibrary.Save;
begin
  if FClassSoundLibrary <> nil then
    FClassSoundLibrary.SaveToFile(FFilename);
end;

procedure TFormSoundLibrary.MainMenuSoundLibraryOpenClick(Sender: TObject);
var
  Dir: string;
begin
  if (FClassSoundLibrary <> nil) and OpenDialogSoundLibrary.Execute then
  begin
    FFilename := OpenDialogSoundLibrary.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFilename, Dir) >= 0 then
      Delete(FFilename, 1, Length(Dir));
    FFilename := '.\' + FFilename;
    FClassSoundLibrary.LoadFromFile(FFilename);
    ClassSoundLibrary := FClassSoundLibrary;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.MainMenuSoundLibrarySaveAsClick(Sender: TObject);
begin
  SaveAs;
end;

procedure TFormSoundLibrary.ButtonSoundNameAddClick(Sender: TObject);
var
  Name: string;
begin
  if FClassSoundLibrary <> nil then
    Name := 'Default String';
  if InputQuery('Input Box', 'Prompt', Name) then
  begin
    FClassSoundLibrary.Samples.Add;
    FClassSoundLibrary.SoundSample[FClassSoundLibrary.Count - 1].Name := Name;
    RefreshSoundLibraryList;
    MainMenuSoundLibrarySaveAs.Enabled := True;
    FChanged := True;
  end;
end;

procedure TFormSoundLibrary.ListBoxSoundLibraryClick(Sender: TObject);
begin
  if (FClassSoundLibrary <> nil) and (ListBoxSoundLibrary.ItemIndex >= 0) and
    (ListBoxSoundLibrary.ItemIndex < ListBoxSoundLibrary.Count) then
    SampleEnable;
end;

procedure TFormSoundLibrary.ButtonSoundNameRemoveClick(Sender: TObject);
begin
  if FClassSoundLibrary <> nil then
  begin
    FChanged := True;
    FClassSoundLibrary.Samples.Delete(ListBoxSoundLibrary.ItemIndex);
    RefreshSoundLibraryList;
    SampleDisable;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundPathChange(Sender: TObject);
begin
  if FClassSoundLibrary <> nil then
  begin
    FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].Path := EditSoundPath.Text;
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (FClassSoundLibrary <> nil) and (FChanged = True) then
    if Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES then
      if FFilename = '' then
        SaveAs
      else
        Save;
end;

procedure TFormSoundLibrary.EditSoundDefPriorityChange(Sender: TObject);
begin
  if FClassSoundLibrary <> nil then
  begin
    FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefPriority := StrToIntDef(EditSoundDefPriority.Text, 100);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundDefVolumeChange(Sender: TObject);
begin
  if FClassSoundLibrary <> nil then
  begin
    FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefVolume := StrToFloatDef(EditSoundDefVolume.Text, 1);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundDefMinDistanceChange(Sender: TObject);
begin
  if FClassSoundLibrary <> nil then
  begin
    FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefMinDistance := StrToFloatDef(EditSoundDefMinDistance.Text, 1);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundDefMaxDistanceChange(Sender: TObject);
begin
  if FClassSoundLibrary <> nil then
  begin
    FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefMaxDistance := StrToFloatDef(EditSoundDefMaxDistance.Text, 100);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundDefInsideConeAngleChange(Sender: TObject);
begin
  if FClassSoundLibrary <> nil then
  begin
    FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefInsideConeAngle := StrToFloatDef(EditSoundDefInsideConeAngle.Text, 360);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundDefOutsideConeAngleChange(Sender: TObject);
begin
  if FClassSoundLibrary <> nil then
  begin
    FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefOutsideConeAngle := StrToFloatDef(EditSoundDefOutsideConeAngle.Text, 360);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundDefConeOutsideVolumeChange(Sender: TObject);
begin
  if FClassSoundLibrary <> nil then
  begin
    FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefConeOutsideVolume := StrToFloatDef(EditSoundDefConeOutsideVolume.Text, 0);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundDefNbLoopsChange(Sender: TObject);
begin
  if FClassSoundLibrary <> nil then
  begin
    FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefNbLoops := StrToIntDef(EditSoundDefNbLoops.Text, 1);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundDefFrequencyChange(Sender: TObject);
begin
  if FClassSoundLibrary <> nil then
  begin
    FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefFrequency := StrToIntDef(EditSoundDefFrequency.Text, -1);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundNameChange(Sender: TObject);
begin
  if FClassSoundLibrary <> nil then
  begin
    FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].Name := EditSoundName.Text;
    ListBoxSoundLibrary.Items[ListBoxSoundLibrary.ItemIndex] := EditSoundName.Text;
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.CheckBoxDefKillSndOutOfRadClick(Sender: TObject);
begin
  if FClassSoundLibrary <> nil then
  begin
    FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefKillSndOutOfRad := CheckBoxDefKillSndOutOfRad.Checked;
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.ComboBoxVolumeModeChange(Sender: TObject);
begin
  if (FClassSoundLibrary <> nil) and (ComboBoxVolumeMode.ItemIndex >= 0) then
  begin
    FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].VolumeGroup := TOSWSoundVolumeGroup(ComboBoxVolumeMode.ItemIndex);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.FormCreate(Sender: TObject);
var
  Group: TOSWSoundVolumeGroup;
begin
  ComboBoxVolumeMode.Clear;
  for Group := Low(TOSWSoundVolumeGroup) to High(TOSWSoundVolumeGroup) do
    ComboBoxVolumeMode.Items.Add(cOSWSoundVolumeGroupNames[Group]);
end;

procedure TFormSoundLibrary.EditSoundDefRandomOffsetChange(Sender: TObject);
begin
  if FClassSoundLibrary <> nil then
  begin
    FClassSoundLibrary.SoundSample[ListBoxSoundLibrary.ItemIndex].DefRandomOffset := StrToIntDef(EditSoundDefRandomOffset.Text, 0);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

initialization

finalization
  ReleaseFormSoundLibrary;

end.
