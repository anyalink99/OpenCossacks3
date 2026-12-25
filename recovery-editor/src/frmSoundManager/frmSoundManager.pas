unit frmSoundManager;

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

uses
  OSWSound;

{$R *.dfm}

var
  vFormSoundManager: TFormSoundManager;

function FormSoundManager: TFormSoundManager;
begin
  if vFormSoundManager = nil then
    vFormSoundManager := TFormSoundManager.Create(nil);
  Result := vFormSoundManager;
end;

procedure ReleaseFormSoundManager;
begin
  if vFormSoundManager <> nil then
  begin
    vFormSoundManager.Free;
    vFormSoundManager := nil;
  end;
end;

procedure TFormSoundManager.SetSoundManager(Value: TXSoundManager);
begin
  FSoundManager := Value;
  if FSoundManager <> nil then
  begin
    case FSoundManager.SoundInterface of
      smiNone: ComboBoxSoundInterface.ItemIndex := 0;
      smiFMOD: ComboBoxSoundInterface.ItemIndex := 1;
      smiBASS: ComboBoxSoundInterface.ItemIndex := 2;
      smiOpenAL: ComboBoxSoundInterface.ItemIndex := 3;
    end;
    case FSoundManager.SoundEnvironment of
      seDefault: ComboBoxEnvironment.ItemIndex := 0;
      sePaddedCell: ComboBoxEnvironment.ItemIndex := 1;
      seRoom: ComboBoxEnvironment.ItemIndex := 2;
      seBathroom: ComboBoxEnvironment.ItemIndex := 3;
      seLivingRoom: ComboBoxEnvironment.ItemIndex := 4;
      seStoneroom: ComboBoxEnvironment.ItemIndex := 5;
      seAuditorium: ComboBoxEnvironment.ItemIndex := 6;
      seConcertHall: ComboBoxEnvironment.ItemIndex := 7;
      seCave: ComboBoxEnvironment.ItemIndex := 8;
      seArena: ComboBoxEnvironment.ItemIndex := 9;
      seHangar: ComboBoxEnvironment.ItemIndex := 10;
      seCarpetedHallway: ComboBoxEnvironment.ItemIndex := 11;
      seHallway: ComboBoxEnvironment.ItemIndex := 12;
      seStoneCorridor: ComboBoxEnvironment.ItemIndex := 13;
      seAlley: ComboBoxEnvironment.ItemIndex := 14;
      seForest: ComboBoxEnvironment.ItemIndex := 15;
      seCity: ComboBoxEnvironment.ItemIndex := 16;
      seMountains: ComboBoxEnvironment.ItemIndex := 17;
      seQuarry: ComboBoxEnvironment.ItemIndex := 18;
      sePlain: ComboBoxEnvironment.ItemIndex := 19;
      seParkingLot: ComboBoxEnvironment.ItemIndex := 20;
      seSewerPipe: ComboBoxEnvironment.ItemIndex := 21;
      seUnderWater: ComboBoxEnvironment.ItemIndex := 22;
      seDrugged: ComboBoxEnvironment.ItemIndex := 23;
      seDizzy: ComboBoxEnvironment.ItemIndex := 24;
      sePsychotic: ComboBoxEnvironment.ItemIndex := 25;
    end;
    CheckBoxActive.Checked := FSoundManager.Active;
    if FSoundManager.ActiveManager <> nil then
    begin
      TrackBarSFXVolume.Position := Round(FSoundManager.ActiveManager.SFXVolume * 100);
      TrackBarMusicVolume.Position := Round(FSoundManager.ActiveManager.MusicVolume * 100);
      TrackBarAmbientVolume.Position := Round(FSoundManager.ActiveManager.AmbientVolume * 100);
      TrackBarInterfaceVolume.Position := Round(FSoundManager.ActiveManager.InterfaceVolume * 100);
    end;
    EditMaxChannels.OnChange := nil;
    EditMaxChannels.Text := IntToStr(FSoundManager.MaxChannels);
    EditMaxChannels.OnChange := EditMaxChannelsChange;
    EditMasterVolume.OnChange := nil;
    EditMasterVolume.Text := FloatToStr(FSoundManager.MasterVolume);
    EditMasterVolume.OnChange := EditMasterVolumeChange;
    EditOutputFrequency.OnChange := nil;
    EditOutputFrequency.Text := IntToStr(FSoundManager.OutputFrequency);
    EditOutputFrequency.OnChange := EditOutputFrequencyChange;
    EditUpdateFrequency.OnChange := nil;
    EditUpdateFrequency.Text := FloatToStr(FSoundManager.UpdateFrequency);
    EditUpdateFrequency.OnChange := EditUpdateFrequencyChange;
    EditDistanceFactor.OnChange := nil;
    EditDistanceFactor.Text := FloatToStr(FSoundManager.DistanceFactor);
    EditDistanceFactor.OnChange := EditDistanceFactorChange;
    EditRollOffFactor.OnChange := nil;
    EditRollOffFactor.Text := FloatToStr(FSoundManager.RollOffFactor);
    EditRollOffFactor.OnChange := EditRollOffFactorChange;
    EditDopplerFactor.OnChange := nil;
    EditDopplerFactor.Text := FloatToStr(FSoundManager.DopplerFactor);
    EditDopplerFactor.OnChange := EditDopplerFactorChange;
    EditHeightFactor.OnChange := nil;
    EditHeightFactor.Text := FloatToStr(FSoundManager.HeightFactor);
    EditHeightFactor.OnChange := EditHeightFactorChange;
    EditScaleFactor.OnChange := nil;
    EditScaleFactor.Text := FloatToStr(FSoundManager.ScaleFactor);
    EditScaleFactor.OnChange := EditScaleFactorChange;
  end;
end;

procedure TFormSoundManager.ComboBoxSoundInterfaceChange(Sender: TObject);
begin
  if FSoundManager <> nil then
  begin
    case ComboBoxSoundInterface.ItemIndex of
      0: FSoundManager.SoundInterface := smiNone;
      1: FSoundManager.SoundInterface := smiFMOD;
      2: FSoundManager.SoundInterface := smiBASS;
      3: FSoundManager.SoundInterface := smiOpenAL;
    end;
  end;
end;

procedure TFormSoundManager.ComboBoxEnvironmentChange(Sender: TObject);
begin
  if FSoundManager <> nil then
  begin
    case ComboBoxEnvironment.ItemIndex of
      0: FSoundManager.SoundEnvironment := seDefault;
      1: FSoundManager.SoundEnvironment := sePaddedCell;
      2: FSoundManager.SoundEnvironment := seRoom;
      3: FSoundManager.SoundEnvironment := seBathroom;
      4: FSoundManager.SoundEnvironment := seLivingRoom;
      5: FSoundManager.SoundEnvironment := seStoneroom;
      6: FSoundManager.SoundEnvironment := seAuditorium;
      7: FSoundManager.SoundEnvironment := seConcertHall;
      8: FSoundManager.SoundEnvironment := seCave;
      9: FSoundManager.SoundEnvironment := seArena;
      10: FSoundManager.SoundEnvironment := seHangar;
      11: FSoundManager.SoundEnvironment := seCarpetedHallway;
      12: FSoundManager.SoundEnvironment := seHallway;
      13: FSoundManager.SoundEnvironment := seStoneCorridor;
      14: FSoundManager.SoundEnvironment := seAlley;
      15: FSoundManager.SoundEnvironment := seForest;
      16: FSoundManager.SoundEnvironment := seCity;
      17: FSoundManager.SoundEnvironment := seMountains;
      18: FSoundManager.SoundEnvironment := seQuarry;
      19: FSoundManager.SoundEnvironment := sePlain;
      20: FSoundManager.SoundEnvironment := seParkingLot;
      21: FSoundManager.SoundEnvironment := seSewerPipe;
      22: FSoundManager.SoundEnvironment := seUnderWater;
      23: FSoundManager.SoundEnvironment := seDrugged;
      24: FSoundManager.SoundEnvironment := seDizzy;
      25: FSoundManager.SoundEnvironment := sePsychotic;
    end;
  end;
end;

procedure TFormSoundManager.CheckBoxActiveClick(Sender: TObject);
begin
  if FSoundManager <> nil then
    FSoundManager.Active := CheckBoxActive.Checked;
end;

procedure TFormSoundManager.EditMaxChannelsChange(Sender: TObject);
begin
  if FSoundManager <> nil then
    FSoundManager.MaxChannels := StrToIntDef(EditMaxChannels.Text, 32);
end;

procedure TFormSoundManager.EditMasterVolumeChange(Sender: TObject);
begin
  if FSoundManager <> nil then
    FSoundManager.MasterVolume := StrToFloatDef(EditMasterVolume.Text, 1);
end;

procedure TFormSoundManager.EditOutputFrequencyChange(Sender: TObject);
begin
  if FSoundManager <> nil then
    FSoundManager.OutputFrequency := StrToIntDef(EditOutputFrequency.Text, 44100);
end;

procedure TFormSoundManager.EditUpdateFrequencyChange(Sender: TObject);
begin
  if FSoundManager <> nil then
    FSoundManager.UpdateFrequency := StrToFloatDef(EditUpdateFrequency.Text, 10);
end;

procedure TFormSoundManager.EditDistanceFactorChange(Sender: TObject);
begin
  if FSoundManager <> nil then
    FSoundManager.DistanceFactor := StrToFloatDef(EditDistanceFactor.Text, 1);
end;

procedure TFormSoundManager.EditRollOffFactorChange(Sender: TObject);
begin
  if FSoundManager <> nil then
    FSoundManager.RollOffFactor := StrToFloatDef(EditRollOffFactor.Text, 1);
end;

procedure TFormSoundManager.EditDopplerFactorChange(Sender: TObject);
begin
  if FSoundManager <> nil then
    FSoundManager.DopplerFactor := StrToFloatDef(EditDopplerFactor.Text, 1);
end;

procedure TFormSoundManager.TrackBarSFXVolumeChange(Sender: TObject);
begin
  if FSoundManager <> nil then
    FSoundManager.ActiveManager.SFXVolume := TrackBarSFXVolume.Position / 100;
end;

procedure TFormSoundManager.TrackBarMusicVolumeChange(Sender: TObject);
begin
  if FSoundManager <> nil then
    FSoundManager.ActiveManager.MusicVolume := TrackBarMusicVolume.Position / 100;
end;

procedure TFormSoundManager.TrackBarAmbientVolumeChange(Sender: TObject);
begin
  if FSoundManager <> nil then
    FSoundManager.ActiveManager.AmbientVolume := TrackBarAmbientVolume.Position / 100;
end;

procedure TFormSoundManager.TrackBarInterfaceVolumeChange(Sender: TObject);
begin
  if FSoundManager <> nil then
    FSoundManager.ActiveManager.InterfaceVolume := TrackBarInterfaceVolume.Position / 100;
end;

procedure TFormSoundManager.EditHeightFactorChange(Sender: TObject);
begin
  if FSoundManager <> nil then
    FSoundManager.HeightFactor := StrToFloatDef(EditHeightFactor.Text, 1);
end;

procedure TFormSoundManager.EditScaleFactorChange(Sender: TObject);
begin
  if FSoundManager <> nil then
    FSoundManager.ScaleFactor := StrToFloatDef(EditScaleFactor.Text, 1);
end;

initialization

finalization
  ReleaseFormSoundManager;

end.
