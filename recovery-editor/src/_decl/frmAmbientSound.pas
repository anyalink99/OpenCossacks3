unit frmAmbientSound;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TFormAmbientSound.ButtonSoundAddClick(Sender: TObject); {@006281AC}
begin
end;

procedure TFormAmbientSound.ButtonSoundRemoveClick(Sender: TObject); {@006281F8}
begin
end;

procedure TFormAmbientSound.ButtonSoundLibraryEditClick(Sender: TObject); {@00628220}
begin
end;

procedure TFormAmbientSound.CheckBoxThreadPlayingClick(Sender: TObject); {@0062824C}
begin
end;

procedure TFormAmbientSound.EditThreadPriorityChange(Sender: TObject); {@00628288}
begin
end;

procedure TFormAmbientSound.ButtonAddThreadClick(Sender: TObject); {@006285DC}
begin
end;

procedure TFormAmbientSound.ButtonRemoveThreadClick(Sender: TObject); {@006285F8}
begin
end;

procedure TFormAmbientSound.ListBoxAmbientThreadsClick(Sender: TObject); {@00628714}
begin
end;

procedure TFormAmbientSound.CheckBoxThreadMuteClick(Sender: TObject); {@0062871C}
begin
end;

procedure TFormAmbientSound.CheckBoxThreadPauseClick(Sender: TObject); {@00628748}
begin
end;

procedure TFormAmbientSound.CheckBoxThreadLoopModeClick(Sender: TObject); {@00628774}
begin
end;

procedure TFormAmbientSound.EditThreadSoundVolumeChange(Sender: TObject); {@006287A0}
begin
end;

procedure TFormAmbientSound.EditThreadSoundFrequencyChange(Sender: TObject); {@006288A8}
begin
end;

procedure TFormAmbientSound.EditThreadSoundDelayChange(Sender: TObject); {@00628974}
begin
end;

procedure TFormAmbientSound.ListBoxThreadSoundsClick(Sender: TObject); {@00628D40}
begin
end;

procedure TFormAmbientSound.EditThreadNameExit(Sender: TObject); {@00628D60}
begin
end;

procedure TFormAmbientSound.EditThreadNameKeyPress(Sender: TObject; var Key: Char); {@00628E04}
begin
end;

procedure TFormAmbientSound.CheckBoxThreadDeferredDestroyClick(Sender: TObject); {@00628E14}
begin
end;

procedure TFormAmbientSound.SpeedButtonThreadSelActiveSoundClick(Sender: TObject); {@00628E40}
begin
end;

procedure TFormAmbientSound.EditLowRangeChange(Sender: TObject); {@00628E74}
begin
end;

procedure TFormAmbientSound.EditHighRangeChange(Sender: TObject); {@00628EE8}
begin
end;

procedure TFormAmbientSound.CheckBoxUseRangeClick(Sender: TObject); {@00628F5C}
begin
end;

procedure TFormAmbientSound.EditFloatPress(Sender: TObject; var Key: Char); {@00628F88}
begin
end;

procedure TFormAmbientSound.EditLowRangeMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); {@00628F9C}
begin
end;

procedure TFormAmbientSound.ButtonExprortClick(Sender: TObject); {@00629038}
begin
end;

procedure TFormAmbientSound.ButtonImportClick(Sender: TObject); {@006290CC}
begin
end;

procedure TFormAmbientSound.SetClassAmbientSound(Value: TXAmbientThreadCollection); {@00627C30}
begin
end;

function TFormAmbientSound.GetSelectedThread: TXAmbientThreadItem; {@006282F0}
begin
end;

function TFormAmbientSound.GetSelectedThreadSound: TXSoundItem; {@0062832C}
begin
end;

function TFormAmbientSound.GetSelectedLibSound: TOSWSoundSample; {@00628368}
begin
end;

procedure TFormAmbientSound.AmbientThreadEnable; {@00627C4C}
begin
end;

procedure TFormAmbientSound.AmbientThreadDisable; {@00627F8C}
begin
end;

procedure TFormAmbientSound.AmbientThreadSoundEnable; {@00628B68}
begin
end;

procedure TFormAmbientSound.AmbientThreadSoundDisable; {@00628A48}
begin
end;

procedure TFormAmbientSound.RefreshAmbientThreads(AThread: TXAmbientThreadItem); {@006284D0}
begin
end;

procedure TFormAmbientSound.RefreshThreadSounds(ASound: TXSoundItem); {@006283A4}
begin
end;

procedure TFormAmbientSound.RefreshLibSounds; {@00628620}
begin
end;

procedure TFormAmbientSound.RefreshSound; {@006284B0}
begin
end;

function FormAmbientSound: TFormAmbientSound; {@00627BF0}
begin
end;

procedure ReleaseFormAmbientSound; {@00627C14}
begin
end;

end.
