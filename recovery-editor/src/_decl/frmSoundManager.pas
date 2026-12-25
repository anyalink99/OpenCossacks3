unit frmSoundManager;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, XSound;

type
  TFormSoundManager = class(TForm)
    LabelSoundInterface: TLabel;
    ComboBoxSoundInterface: TComboBox;
    CheckBoxActive: TCheckBox;
    LabelMaxChannels: TLabel;
    EditMaxChannels: TEdit;
    LabelMasterVolume: TLabel;
    EditMasterVolume: TEdit;
    LabelEnvironment: TLabel;
    ComboBoxEnvironment: TComboBox;
    LabelOutputFrequency: TLabel;
    EditOutputFrequency: TEdit;
    LabelUpdateFrequency: TLabel;
    EditUpdateFrequency: TEdit;
    LabelDistanceFactor: TLabel;
    EditDistanceFactor: TEdit;
    LabelRollOffFactor: TLabel;
    EditRollOffFactor: TEdit;
    EditDopplerFactor: TEdit;
    LabelDopplerFactor: TLabel;
    LabelSFXVolume: TLabel;
    TrackBarSFXVolume: TTrackBar;
    Label1: TLabel;
    TrackBarMusicVolume: TTrackBar;
    Label2: TLabel;
    TrackBarAmbientVolume: TTrackBar;
    Label3: TLabel;
    TrackBarInterfaceVolume: TTrackBar;
    LabelHeightFactor: TLabel;
    EditHeightFactor: TEdit;
    LabelScaleFactor: TLabel;
    EditScaleFactor: TEdit;
    procedure ComboBoxSoundInterfaceChange(Sender: TObject);
    procedure ComboBoxEnvironmentChange(Sender: TObject);
    procedure CheckBoxActiveClick(Sender: TObject);
    procedure EditMaxChannelsChange(Sender: TObject);
    procedure EditMasterVolumeChange(Sender: TObject);
    procedure EditOutputFrequencyChange(Sender: TObject);
    procedure EditUpdateFrequencyChange(Sender: TObject);
    procedure EditDistanceFactorChange(Sender: TObject);
    procedure EditRollOffFactorChange(Sender: TObject);
    procedure EditDopplerFactorChange(Sender: TObject);
    procedure TrackBarSFXVolumeChange(Sender: TObject);
    procedure TrackBarMusicVolumeChange(Sender: TObject);
    procedure TrackBarAmbientVolumeChange(Sender: TObject);
    procedure TrackBarInterfaceVolumeChange(Sender: TObject);
    procedure EditHeightFactorChange(Sender: TObject);
    procedure EditScaleFactorChange(Sender: TObject);
  private
    FSoundManager: TXSoundManager;
    procedure SetSoundManager(Value: TXSoundManager);
  published
    property SoundManager: TXSoundManager read FSoundManager write SetSoundManager;
  end;

function FormSoundManager: TFormSoundManager;
procedure ReleaseFormSoundManager;

implementation

procedure TFormSoundManager.ComboBoxSoundInterfaceChange(Sender: TObject); {@0062ACB4}
begin
end;

procedure TFormSoundManager.ComboBoxEnvironmentChange(Sender: TObject); {@0062AD1C}
begin
end;

procedure TFormSoundManager.CheckBoxActiveClick(Sender: TObject); {@0062AF6C}
begin
end;

procedure TFormSoundManager.EditMaxChannelsChange(Sender: TObject); {@0062AF94}
begin
end;

procedure TFormSoundManager.EditMasterVolumeChange(Sender: TObject); {@0062AFFC}
begin
end;

procedure TFormSoundManager.EditOutputFrequencyChange(Sender: TObject); {@0062B070}
begin
end;

procedure TFormSoundManager.EditUpdateFrequencyChange(Sender: TObject); {@0062B0D8}
begin
end;

procedure TFormSoundManager.EditDistanceFactorChange(Sender: TObject); {@0062B14C}
begin
end;

procedure TFormSoundManager.EditRollOffFactorChange(Sender: TObject); {@0062B1C0}
begin
end;

procedure TFormSoundManager.EditDopplerFactorChange(Sender: TObject); {@0062B234}
begin
end;

procedure TFormSoundManager.TrackBarSFXVolumeChange(Sender: TObject); {@0062B2A8}
begin
end;

procedure TFormSoundManager.TrackBarMusicVolumeChange(Sender: TObject); {@0062B2E4}
begin
end;

procedure TFormSoundManager.TrackBarAmbientVolumeChange(Sender: TObject); {@0062B320}
begin
end;

procedure TFormSoundManager.TrackBarInterfaceVolumeChange(Sender: TObject); {@0062B35C}
begin
end;

procedure TFormSoundManager.EditHeightFactorChange(Sender: TObject); {@0062B398}
begin
end;

procedure TFormSoundManager.EditScaleFactorChange(Sender: TObject); {@0062B40C}
begin
end;

procedure TFormSoundManager.SetSoundManager(Value: TXSoundManager); {@0062A598}
begin
end;

function FormSoundManager: TFormSoundManager; {@0062A558}
begin
end;

procedure ReleaseFormSoundManager; {@0062A57C}
begin
end;

end.
