unit frmCadencerSetup;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TFormCandencerSetup.TrackBarCadencerTimeChange(Sender: TObject); {@00726A14}
begin
end;

procedure TFormCandencerSetup.CheckBoxEnabledCadencerClick(Sender: TObject); {@00726C2C}
begin
end;

procedure TFormCandencerSetup.CheckBoxPauseCadencerClick(Sender: TObject); {@00726D58}
begin
end;

procedure TFormCandencerSetup.SpeedButtonTimeSlotClick(Sender: TObject); {@00726C50}
begin
end;

procedure TFormCandencerSetup.SpeedButtonTimeSlotMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); {@00726C90}
begin
end;

procedure TFormCandencerSetup.ButtonUnlockSceneClick(Sender: TObject); {@00726D78}
begin
end;

procedure TFormCandencerSetup.EditSleepLengthChange(Sender: TObject); {@00726DCC}
begin
end;

procedure TFormCandencerSetup.SetProject(AProject: TXProject); {@00726AEC}
begin
end;

function FormCandencerSetup: TFormCandencerSetup; {@007269F0}
begin
end;

end.
