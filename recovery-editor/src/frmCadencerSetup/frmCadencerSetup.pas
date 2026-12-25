unit frmCadencerSetup;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, Buttons, XProject;

type
  TFormCandencerSetup = class(TForm)
    TrackBarCadencerTime: TTrackBar;
    LabelCadencerTime: TLabel;
    CheckBoxEnabledCadencer: TCheckBox;
    LabelSlot1: TLabel;
    SpeedButtonTimeSlot1: TSpeedButton;
    LabelSlot2: TLabel;
    SpeedButtonTimeSlot2: TSpeedButton;
    LabelSlot3: TLabel;
    SpeedButtonTimeSlot3: TSpeedButton;
    SpeedButtonTimeSlot4: TSpeedButton;
    LabelSlot4: TLabel;
    LabelTimeSlotHint: TLabel;
    CheckBoxPauseCadencer: TCheckBox;
    ButtonUnlockScene: TButton;
    LabelSleepLength: TLabel;
    EditSleepLength: TEdit;
    procedure TrackBarCadencerTimeChange(Sender: TObject);
    procedure CheckBoxEnabledCadencerClick(Sender: TObject);
    procedure CheckBoxPauseCadencerClick(Sender: TObject);
    procedure SpeedButtonTimeSlotClick(Sender: TObject);
    procedure SpeedButtonTimeSlotMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ButtonUnlockSceneClick(Sender: TObject);
    procedure EditSleepLengthChange(Sender: TObject);
  private
    FProject: TXProject;
  public
    procedure SetProject(AProject: TXProject);
  end;

function FormCandencerSetup: TFormCandencerSetup;

implementation

uses
  frmTools;

{$R *.dfm}

var
  vFormCandencerSetup: TFormCandencerSetup;

function FormCandencerSetup: TFormCandencerSetup;
begin
  if vFormCandencerSetup = nil then
    vFormCandencerSetup := TFormCandencerSetup.Create(nil);
  Result := vFormCandencerSetup;
end;

procedure TFormCandencerSetup.TrackBarCadencerTimeChange(Sender: TObject);
begin
  FProject.Cadencer.TimeMultiplier := TrackBarCadencerTime.Position / TrackBarCadencerTime.Max * 2.0 + 0.0000001;
  LabelCadencerTime.Caption := Format('Time : %0.3f', [FProject.Cadencer.TimeMultiplier]);
end;

procedure TFormCandencerSetup.SetProject(AProject: TXProject);
begin
  FProject := AProject;
  LabelCadencerTime.Caption := Format('Time : %0.3f', [FProject.Cadencer.TimeMultiplier]);
  TrackBarCadencerTime.OnChange := nil;
  TrackBarCadencerTime.Position := Round(TrackBarCadencerTime.Max * FProject.Cadencer.TimeMultiplier / 2.0);
  TrackBarCadencerTime.OnChange := TrackBarCadencerTimeChange;
  TXFrmTools.SetValue(CheckBoxEnabledCadencer, FProject.Cadencer.Enabled);
  TXFrmTools.SetValue(CheckBoxPauseCadencer, FProject.ProgressPauseMode);
  TXFrmTools.SetValue(EditSleepLength, FProject.Cadencer.SleepLength);
end;

procedure TFormCandencerSetup.CheckBoxEnabledCadencerClick(Sender: TObject);
begin
  FProject.Cadencer.Enabled := CheckBoxEnabledCadencer.Checked;
end;

procedure TFormCandencerSetup.SpeedButtonTimeSlotClick(Sender: TObject);
begin
  TrackBarCadencerTime.OnChange := nil;
  TrackBarCadencerTime.Position := TSpeedButton(Sender).Tag;
  TrackBarCadencerTime.OnChange := TrackBarCadencerTimeChange;
  TrackBarCadencerTimeChange(TrackBarCadencerTime);
end;

procedure TFormCandencerSetup.SpeedButtonTimeSlotMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if Button = mbRight then
  begin
    TSpeedButton(Sender).Tag := Round(TrackBarCadencerTime.Max * FProject.Cadencer.TimeMultiplier / 2.0);
    TSpeedButton(Sender).Caption := Format('Time : %0.3f', [FProject.Cadencer.TimeMultiplier]);
  end;
end;

procedure TFormCandencerSetup.CheckBoxPauseCadencerClick(Sender: TObject);
begin
  FProject.ProgressPauseMode := CheckBoxPauseCadencer.Checked;
end;

procedure TFormCandencerSetup.ButtonUnlockSceneClick(Sender: TObject);
begin
  while FProject.Scene.IsLocking do
    FProject.Scene.EndLock;
  while FProject.Scene.IsUpdating do
    FProject.Scene.EndUpdate;
end;

procedure TFormCandencerSetup.EditSleepLengthChange(Sender: TObject);
begin
  FProject.Cadencer.SleepLength := StrToIntDef(EditSleepLength.Text, -1);
end;

initialization

finalization

end.
