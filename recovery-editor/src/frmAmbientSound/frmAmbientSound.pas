unit frmAmbientSound;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, ExtCtrls, Spin,
  ComCtrls, OSWSound, XSound;

type
  TFormAmbientSound = class(TForm)
    ListBoxThreadSounds: TListBox;
    LabelAmbientSound: TLabel;
    ListBoxSoundLibrarySamples: TListBox;
    LabelSoundLibrarySounds: TLabel;
    ListBoxAmbientThreads: TListBox;
    LabelAmbientThreads: TLabel;
    ButtonSoundAdd: TSpeedButton;
    ButtonSoundRemove: TSpeedButton;
    ButtonAddThread: TButton;
    ButtonRemoveThread: TButton;
    Bevel1: TBevel;
    ButtonSoundLibraryEdit: TSpeedButton;
    PanelThreadOptions: TPanel;
    PanelThread: TPanel;
    PanelThreadSound: TPanel;
    StaticText1: TStaticText;
    LabelThreadPriority: TLabel;
    EditThreadPriority: TSpinEdit;
    CheckBoxThreadPlaying: TCheckBox;
    CheckBoxThreadPause: TCheckBox;
    CheckBoxThreadMute: TCheckBox;
    CheckBoxThreadLoopMode: TCheckBox;
    StaticText2: TStaticText;
    LabelThreadSoundDelay: TLabel;
    EditThreadSoundDelay: TEdit;
    LabelThreadSoundVolume: TLabel;
    EditThreadSoundVolume: TTrackBar;
    LabelThreadSoundVolumeValue: TLabel;
    EditThreadSoundFrequency: TSpinEdit;
    LabelThreadSoundFrequency: TLabel;
    LabelThreadName: TLabel;
    EditThreadName: TEdit;
    CheckBoxThreadDeferredDestroy: TCheckBox;
    StaticTextThreadActiveSound: TStaticText;
    LabelThreadActiveSound: TLabel;
    SpeedButtonThreadSelActiveSound: TSpeedButton;
    LabelLowRange: TLabel;
    CheckBoxUseRange: TCheckBox;
    EditLowRange: TEdit;
    LabelHighRange: TLabel;
    EditHighRange: TEdit;
    Bevel2: TBevel;
    ButtonExprort: TButton;
    ButtonImport: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    procedure ButtonSoundAddClick(Sender: TObject);
    procedure ButtonSoundRemoveClick(Sender: TObject);
    procedure ButtonSoundLibraryEditClick(Sender: TObject);
    procedure CheckBoxThreadPlayingClick(Sender: TObject);
    procedure EditThreadPriorityChange(Sender: TObject);
    procedure ButtonAddThreadClick(Sender: TObject);
    procedure ButtonRemoveThreadClick(Sender: TObject);
    procedure ListBoxAmbientThreadsClick(Sender: TObject);
    procedure CheckBoxThreadMuteClick(Sender: TObject);
    procedure CheckBoxThreadPauseClick(Sender: TObject);
    procedure CheckBoxThreadLoopModeClick(Sender: TObject);
    procedure EditThreadSoundVolumeChange(Sender: TObject);
    procedure EditThreadSoundFrequencyChange(Sender: TObject);
    procedure EditThreadSoundDelayChange(Sender: TObject);
    procedure ListBoxThreadSoundsClick(Sender: TObject);
    procedure EditThreadNameExit(Sender: TObject);
    procedure EditThreadNameKeyPress(Sender: TObject; var Key: Char);
    procedure CheckBoxThreadDeferredDestroyClick(Sender: TObject);
    procedure SpeedButtonThreadSelActiveSoundClick(Sender: TObject);
    procedure EditLowRangeChange(Sender: TObject);
    procedure EditHighRangeChange(Sender: TObject);
    procedure CheckBoxUseRangeClick(Sender: TObject);
    procedure EditFloatPress(Sender: TObject; var Key: Char);
    procedure EditLowRangeMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ButtonExprortClick(Sender: TObject);
    procedure ButtonImportClick(Sender: TObject);
  private
    FClassAmbientSound: TXAmbientThreadCollection;
    procedure SetClassAmbientSound(Value: TXAmbientThreadCollection);
    function GetSelectedThread: TXAmbientThreadItem;
    function GetSelectedThreadSound: TXSoundItem;
    function GetSelectedLibSound: TOSWSoundSample;
  public
    procedure AmbientThreadEnable;
    procedure AmbientThreadDisable;
    procedure AmbientThreadSoundEnable;
    procedure AmbientThreadSoundDisable;
    procedure RefreshAmbientThreads(AThread: TXAmbientThreadItem);
    procedure RefreshThreadSounds(ASound: TXSoundItem);
    procedure RefreshLibSounds;
    procedure RefreshSound;
    property SelectedThread: TXAmbientThreadItem read GetSelectedThread;
    property SelectedThreadSound: TXSoundItem read GetSelectedThreadSound;
    property SelectedLibSound: TOSWSoundSample read GetSelectedLibSound;
  published
    property ClassAmbientSound: TXAmbientThreadCollection read FClassAmbientSound write SetClassAmbientSound;
  end;

function FormAmbientSound: TFormAmbientSound;
procedure ReleaseFormAmbientSound;

implementation

uses
  Math, OSWSerializer, XProject, frmTools, frmSoundLibrary;

{$R *.dfm}

var
  vFormAmbientSound: TFormAmbientSound;

function FormAmbientSound: TFormAmbientSound;
begin
  if vFormAmbientSound = nil then
    vFormAmbientSound := TFormAmbientSound.Create(nil);
  Result := vFormAmbientSound;
end;

procedure ReleaseFormAmbientSound;
begin
  if vFormAmbientSound <> nil then
  begin
    vFormAmbientSound.Free;
    vFormAmbientSound := nil;
  end;
end;

procedure TFormAmbientSound.SetClassAmbientSound(Value: TXAmbientThreadCollection);
begin
  FClassAmbientSound := Value;
  RefreshLibSounds;
  RefreshAmbientThreads(nil);
end;

procedure TFormAmbientSound.AmbientThreadEnable;
begin
  if SelectedThread <> nil then
  begin
    ButtonSoundRemove.Enabled := True;
    ButtonSoundLibraryEdit.Enabled := True;
    EditThreadName.Text := SelectedThread.Name;
    EditThreadName.Enabled := True;
    CheckBoxThreadPlaying.OnClick := nil;
    CheckBoxThreadPlaying.Checked := SelectedThread.Playing;
    CheckBoxThreadPlaying.OnClick := CheckBoxThreadPlayingClick;
    CheckBoxThreadPlaying.Enabled := True;
    CheckBoxThreadDeferredDestroy.OnClick := nil;
    CheckBoxThreadDeferredDestroy.Checked := SelectedThread.DeferredDestroying;
    CheckBoxThreadDeferredDestroy.OnClick := CheckBoxThreadDeferredDestroyClick;
    CheckBoxThreadDeferredDestroy.Enabled := True;
    CheckBoxThreadMute.OnClick := nil;
    CheckBoxThreadMute.Checked := SelectedThread.Mute;
    CheckBoxThreadMute.OnClick := CheckBoxThreadMuteClick;
    CheckBoxThreadMute.Enabled := True;
    CheckBoxThreadPause.OnClick := nil;
    CheckBoxThreadPause.Checked := SelectedThread.Pause;
    CheckBoxThreadPause.OnClick := CheckBoxThreadPauseClick;
    CheckBoxThreadPause.Enabled := True;
    CheckBoxThreadLoopMode.OnClick := nil;
    CheckBoxThreadLoopMode.Checked := SelectedThread.Loop;
    CheckBoxThreadLoopMode.OnClick := CheckBoxThreadLoopModeClick;
    CheckBoxThreadLoopMode.Enabled := True;
    LabelThreadPriority.Enabled := True;
    EditThreadPriority.Enabled := True;
    EditThreadPriority.OnChange := nil;
    EditThreadPriority.Text := IntToStr(SelectedThread.Priority);
    EditThreadPriority.OnChange := EditThreadPriorityChange;
    LabelThreadActiveSound.Enabled := True;
    SpeedButtonThreadSelActiveSound.Enabled := True;
    StaticTextThreadActiveSound.Caption := SelectedThread.ActiveSoundName;
    TXFrmTools.SetValue(CheckBoxUseRange, SelectedThread.UseRanges);
    CheckBoxUseRange.Enabled := True;
    TXFrmTools.SetValue(EditLowRange, SelectedThread.RangeLow, '%0.4f');
    EditLowRange.Enabled := True;
    TXFrmTools.SetValue(EditHighRange, SelectedThread.RangeHigh, '%0.4f');
    EditHighRange.Enabled := True;
    if SelectedThreadSound <> nil then
      AmbientThreadSoundEnable
    else
      AmbientThreadSoundDisable;
  end;
end;

procedure TFormAmbientSound.AmbientThreadDisable;
begin
  ButtonSoundRemove.Enabled := False;
  EditThreadName.Text := '';
  EditThreadName.Enabled := False;
  CheckBoxThreadDeferredDestroy.OnClick := nil;
  CheckBoxThreadDeferredDestroy.Checked := False;
  CheckBoxThreadDeferredDestroy.Enabled := False;
  CheckBoxThreadPlaying.OnClick := nil;
  CheckBoxThreadPlaying.Checked := False;
  CheckBoxThreadPlaying.OnClick := CheckBoxThreadPlayingClick;
  CheckBoxThreadPlaying.Enabled := False;
  CheckBoxThreadMute.OnClick := nil;
  CheckBoxThreadMute.Checked := False;
  CheckBoxThreadMute.OnClick := CheckBoxThreadMuteClick;
  CheckBoxThreadMute.Enabled := False;
  CheckBoxThreadPause.OnClick := nil;
  CheckBoxThreadPause.Checked := False;
  CheckBoxThreadPause.OnClick := CheckBoxThreadPauseClick;
  CheckBoxThreadPause.Enabled := False;
  CheckBoxThreadLoopMode.OnClick := nil;
  CheckBoxThreadLoopMode.Checked := False;
  CheckBoxThreadLoopMode.OnClick := CheckBoxThreadLoopModeClick;
  CheckBoxThreadLoopMode.Enabled := False;
  LabelThreadPriority.Enabled := False;
  EditThreadPriority.OnChange := nil;
  EditThreadPriority.Text := '';
  EditThreadPriority.OnChange := EditThreadPriorityChange;
  EditThreadPriority.Enabled := False;
  LabelThreadActiveSound.Enabled := False;
  SpeedButtonThreadSelActiveSound.Enabled := False;
  StaticTextThreadActiveSound.Caption := '';
  TXFrmTools.SetValue(CheckBoxUseRange, False);
  CheckBoxUseRange.Enabled := False;
  TXFrmTools.SetValue(EditLowRange, 0);
  EditLowRange.Enabled := False;
  TXFrmTools.SetValue(EditHighRange, 0);
  EditHighRange.Enabled := False;
  AmbientThreadSoundDisable;
end;

procedure TFormAmbientSound.ButtonSoundAddClick(Sender: TObject);
var
  SoundItem: TXSoundItem;
begin
  if (SelectedThread <> nil) and (SelectedLibSound <> nil) then
  begin
    SoundItem := SelectedThread.Sounds.Add('');
    SoundItem.SoundName := SelectedLibSound.Name;
    RefreshThreadSounds(SoundItem);
  end;
end;

procedure TFormAmbientSound.ButtonSoundRemoveClick(Sender: TObject);
begin
  if SelectedThreadSound <> nil then
  begin
    SelectedThreadSound.Free;
    RefreshThreadSounds(nil);
  end;
end;

procedure TFormAmbientSound.ButtonSoundLibraryEditClick(Sender: TObject);
begin
  FormSoundLibrary.ClassSoundLibrary := ClassAmbientSound.SoundLibrary;
  FormSoundLibrary.ShowModal;
  RefreshLibSounds;
end;

procedure TFormAmbientSound.CheckBoxThreadPlayingClick(Sender: TObject);
begin
  if SelectedThread <> nil then
  begin
    SelectedThread.SetPlaying(CheckBoxThreadPlaying.Checked, False, 0);
    RefreshAmbientThreads(nil);
  end;
end;

procedure TFormAmbientSound.EditThreadPriorityChange(Sender: TObject);
begin
  if SelectedThread <> nil then
    SelectedThread.Priority := StrToIntDef(EditThreadPriority.Text, 0);
end;

function TFormAmbientSound.GetSelectedThread: TXAmbientThreadItem;
begin
  Result := nil;
  if ListBoxAmbientThreads.ItemIndex >= 0 then
    Result := TXAmbientThreadItem(ListBoxAmbientThreads.Items.Objects[ListBoxAmbientThreads.ItemIndex]);
end;

function TFormAmbientSound.GetSelectedThreadSound: TXSoundItem;
begin
  Result := nil;
  if ListBoxThreadSounds.ItemIndex >= 0 then
    Result := TXSoundItem(ListBoxThreadSounds.Items.Objects[ListBoxThreadSounds.ItemIndex]);
end;

function TFormAmbientSound.GetSelectedLibSound: TOSWSoundSample;
begin
  Result := nil;
  if ListBoxSoundLibrarySamples.ItemIndex >= 0 then
    Result := TOSWSoundSample(ListBoxSoundLibrarySamples.Items.Objects[ListBoxSoundLibrarySamples.ItemIndex]);
end;

procedure TFormAmbientSound.RefreshThreadSounds(ASound: TXSoundItem);
var
  I, Index, Top: Integer;
  Thread: TXAmbientThreadItem;
begin
  Top := ListBoxThreadSounds.TopIndex;
  if ASound <> nil then
    Index := ASound.Index
  else
    Index := ListBoxThreadSounds.ItemIndex;
  Index := Max(0, Index);
  ListBoxThreadSounds.Items.BeginUpdate;
  ListBoxThreadSounds.Clear;
  Thread := SelectedThread;
  if Thread <> nil then
    for I := 0 to Thread.Sounds.Count - 1 do
      ListBoxThreadSounds.AddItem(Thread.Sounds[I].SoundName, Thread.Sounds[I]);
  ListBoxThreadSounds.ItemIndex := Min(Index, ListBoxThreadSounds.Count - 1);
  ListBoxThreadSounds.TopIndex := Top;
  ListBoxThreadSounds.Items.EndUpdate;
  RefreshSound;
end;

procedure TFormAmbientSound.RefreshSound;
begin
  if SelectedThread <> nil then
    AmbientThreadEnable
  else
    AmbientThreadDisable;
end;

procedure TFormAmbientSound.RefreshAmbientThreads(AThread: TXAmbientThreadItem);
var
  I, Index, Top: Integer;
begin
  Top := ListBoxAmbientThreads.TopIndex;
  if AThread <> nil then
    Index := AThread.Index
  else
    Index := ListBoxAmbientThreads.ItemIndex;
  Index := Max(0, Index);
  ListBoxAmbientThreads.Items.BeginUpdate;
  ListBoxAmbientThreads.Clear;
  if ClassAmbientSound <> nil then
    for I := 0 to ClassAmbientSound.Count - 1 do
      ListBoxAmbientThreads.AddItem(ClassAmbientSound.Item[I].Name, ClassAmbientSound.Item[I]);
  ListBoxAmbientThreads.ItemIndex := Min(Index, ListBoxAmbientThreads.Count - 1);
  ListBoxAmbientThreads.TopIndex := Top;
  ListBoxAmbientThreads.Items.EndUpdate;
  RefreshThreadSounds(nil);
end;

procedure TFormAmbientSound.ButtonAddThreadClick(Sender: TObject);
begin
  RefreshAmbientThreads(ClassAmbientSound.AddThread(''));
end;

procedure TFormAmbientSound.ButtonRemoveThreadClick(Sender: TObject);
begin
  if SelectedThread <> nil then
  begin
    SelectedThread.Free;
    RefreshAmbientThreads(nil);
  end;
end;

procedure TFormAmbientSound.RefreshLibSounds;
var
  I, Index, Top: Integer;
begin
  Top := ListBoxSoundLibrarySamples.TopIndex;
  Index := Max(0, ListBoxSoundLibrarySamples.ItemIndex);
  ListBoxSoundLibrarySamples.Items.BeginUpdate;
  ListBoxSoundLibrarySamples.Clear;
  if ClassAmbientSound <> nil then
    for I := 0 to ClassAmbientSound.SoundLibrary.Count - 1 do
      ListBoxSoundLibrarySamples.AddItem(ClassAmbientSound.SoundLibrary.SoundSample[I].Name,
        ClassAmbientSound.SoundLibrary.SoundSample[I]);
  ListBoxSoundLibrarySamples.ItemIndex := Min(Index, ListBoxSoundLibrarySamples.Count - 1);
  ListBoxSoundLibrarySamples.TopIndex := Top;
  ListBoxSoundLibrarySamples.Items.EndUpdate;
end;

procedure TFormAmbientSound.ListBoxAmbientThreadsClick(Sender: TObject);
begin
  RefreshThreadSounds(nil);
end;

procedure TFormAmbientSound.CheckBoxThreadMuteClick(Sender: TObject);
begin
  if SelectedThread <> nil then
    SelectedThread.Mute := CheckBoxThreadMute.Checked;
end;

procedure TFormAmbientSound.CheckBoxThreadPauseClick(Sender: TObject);
begin
  if SelectedThread <> nil then
    SelectedThread.Pause := CheckBoxThreadPause.Checked;
end;

procedure TFormAmbientSound.CheckBoxThreadLoopModeClick(Sender: TObject);
begin
  if SelectedThread <> nil then
    SelectedThread.Loops := CheckBoxThreadLoopMode.Checked;
end;

procedure TFormAmbientSound.EditThreadSoundVolumeChange(Sender: TObject);
var
  I: Integer;
begin
  for I := 0 to ListBoxThreadSounds.Count - 1 do
    if ListBoxThreadSounds.Selected[I] or
      ((I = ListBoxThreadSounds.ItemIndex) and (ListBoxThreadSounds.SelCount <= 1)) then
    begin
      with TXSoundItem(ListBoxThreadSounds.Items.Objects[I]) do
        Volume := EditThreadSoundVolume.Position / EditThreadSoundVolume.Max;
      LabelThreadSoundVolumeValue.Caption := IntToStr(EditThreadSoundVolume.Position) + '%';
    end;
end;

procedure TFormAmbientSound.EditThreadSoundFrequencyChange(Sender: TObject);
var
  I: Integer;
begin
  for I := 0 to ListBoxThreadSounds.Count - 1 do
    if ListBoxThreadSounds.Selected[I] or
      ((I = ListBoxThreadSounds.ItemIndex) and (ListBoxThreadSounds.SelCount <= 1)) then
      with TXSoundItem(ListBoxThreadSounds.Items.Objects[I]) do
        Frequency := StrToIntDef(EditThreadSoundFrequency.Text, -1);
end;

procedure TFormAmbientSound.EditThreadSoundDelayChange(Sender: TObject);
var
  I: Integer;
begin
  for I := 0 to ListBoxThreadSounds.Count - 1 do
    if ListBoxThreadSounds.Selected[I] or
      ((I = ListBoxThreadSounds.ItemIndex) and (ListBoxThreadSounds.SelCount <= 1)) then
      with TXSoundItem(ListBoxThreadSounds.Items.Objects[I]) do
        Delay := StrToFloatDef(EditThreadSoundDelay.Text, 0);
end;

procedure TFormAmbientSound.AmbientThreadSoundDisable;
begin
  EditThreadSoundVolume.Enabled := False;
  EditThreadSoundVolume.OnChange := nil;
  EditThreadSoundVolume.Position := 0;
  EditThreadSoundVolume.OnChange := EditThreadSoundVolumeChange;
  LabelThreadSoundVolume.Enabled := False;
  LabelThreadSoundVolumeValue.Enabled := False;
  LabelThreadSoundVolumeValue.Caption := '0%';
  LabelThreadSoundFrequency.Enabled := False;
  EditThreadSoundFrequency.Enabled := False;
  EditThreadSoundFrequency.OnChange := nil;
  EditThreadSoundFrequency.Value := 0;
  EditThreadSoundFrequency.OnChange := EditThreadSoundFrequencyChange;
  LabelThreadSoundDelay.Enabled := False;
  EditThreadSoundDelay.Enabled := False;
  EditThreadSoundDelay.OnChange := nil;
  EditThreadSoundDelay.Text := '0';
  EditThreadSoundDelay.OnChange := EditThreadSoundDelayChange;
end;

procedure TFormAmbientSound.AmbientThreadSoundEnable;
begin
  EditThreadSoundVolume.Enabled := True;
  EditThreadSoundVolume.OnChange := nil;
  EditThreadSoundVolume.Position := Round(SelectedThreadSound.Volume * EditThreadSoundVolume.Max);
  EditThreadSoundVolume.OnChange := EditThreadSoundVolumeChange;
  LabelThreadSoundVolume.Enabled := True;
  LabelThreadSoundVolumeValue.Enabled := True;
  LabelThreadSoundVolumeValue.Caption := IntToStr(EditThreadSoundVolume.Position) + '%';
  LabelThreadSoundFrequency.Enabled := True;
  EditThreadSoundFrequency.Enabled := True;
  EditThreadSoundFrequency.OnChange := nil;
  EditThreadSoundFrequency.Value := SelectedThreadSound.Frequency;
  EditThreadSoundFrequency.OnChange := EditThreadSoundFrequencyChange;
  LabelThreadSoundDelay.Enabled := True;
  EditThreadSoundDelay.Enabled := True;
  EditThreadSoundDelay.OnChange := nil;
  EditThreadSoundDelay.Text := Format('%0.3f', [SelectedThreadSound.Delay]);
  EditThreadSoundDelay.OnChange := EditThreadSoundDelayChange;
end;

procedure TFormAmbientSound.ListBoxThreadSoundsClick(Sender: TObject);
begin
  if SelectedThreadSound <> nil then
    AmbientThreadSoundEnable
  else
    AmbientThreadSoundDisable;
end;

procedure TFormAmbientSound.EditThreadNameExit(Sender: TObject);
begin
  if SelectedThread <> nil then
  begin
    SelectedThread.Name := Trim(EditThreadName.Text);
    with ListBoxAmbientThreads do
      Items[ItemIndex] := SelectedThread.Name;
  end;
end;

procedure TFormAmbientSound.EditThreadNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    EditThreadNameExit(Sender);
  end;
end;

procedure TFormAmbientSound.CheckBoxThreadDeferredDestroyClick(Sender: TObject);
begin
  if SelectedThread <> nil then
    SelectedThread.DeferredDestroying := CheckBoxThreadDeferredDestroy.Checked;
end;

procedure TFormAmbientSound.SpeedButtonThreadSelActiveSoundClick(Sender: TObject);
begin
  if SelectedThread <> nil then
  begin
    SelectedThread.ActiveSoundIndex := ListBoxThreadSounds.ItemIndex;
    AmbientThreadEnable;
  end;
end;

procedure TFormAmbientSound.EditLowRangeChange(Sender: TObject);
begin
  if SelectedThread <> nil then
    SelectedThread.RangeLow := StrToFloatDef(EditLowRange.Text, -100);
end;

procedure TFormAmbientSound.EditHighRangeChange(Sender: TObject);
begin
  if SelectedThread <> nil then
    SelectedThread.RangeHigh := StrToFloatDef(EditHighRange.Text, 100);
end;

procedure TFormAmbientSound.CheckBoxUseRangeClick(Sender: TObject);
begin
  if SelectedThread <> nil then
    SelectedThread.UseRange := CheckBoxUseRange.Checked;
end;

procedure TFormAmbientSound.EditFloatPress(Sender: TObject; var Key: Char);
begin
  if Key in [','..'.'] then
    Key := DecimalSeparator;
end;

procedure TFormAmbientSound.EditLowRangeMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
begin
  if (Button = mbLeft) and (ssCtrl in Shift) then
    TEdit(Sender).Text := Format('%0.3f', [TXProject(ClassAmbientSound.Project).Camera.CurrentTrnHeight]);
end;

procedure TFormAmbientSound.ButtonExprortClick(Sender: TObject);
var
  Parser: TOSWParserEx;
begin
  if SaveDialog.Execute then
  begin
    Parser := TOSWParserEx.Create;
    ClassAmbientSound.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToFile(SaveDialog.FileName);
    Parser.Free;
  end;
end;

procedure TFormAmbientSound.ButtonImportClick(Sender: TObject);
var
  Parser: TOSWParserEx;
begin
  if OpenDialog.Execute then
  begin
    Parser := TOSWParserEx.Create;
    if Parser.LoadFromFile(OpenDialog.FileName) then
      ClassAmbientSound.LoadFromStruct(Parser.Section[0]);
    Parser.Free;
    ClassAmbientSound := ClassAmbientSound;
  end;
end;

initialization

finalization
  ReleaseFormAmbientSound;

end.
