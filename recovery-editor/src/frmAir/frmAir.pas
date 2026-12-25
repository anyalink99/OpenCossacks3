unit frmAir;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, XAir;

type
  TAirForm = class(TForm)
    TimerActive: TTimer;
    CheckBoxActive: TCheckBox;
    GroupBoxWeather: TGroupBox;
    LabelWeather: TLabel;
    LabelWeatherTarget: TLabel;
    LabelWeatherIntervalTarget: TLabel;
    UpDownWeather: TUpDown;
    EditWeather: TEdit;
    CheckBoxWeatherRandom: TCheckBox;
    EditWeatherTarget: TEdit;
    UpDownWeatherTarget: TUpDown;
    EditWeatherIntervalTarget: TEdit;
    UpDownWeatherIntervalTarget: TUpDown;
    GroupBoxWind: TGroupBox;
    Label1: TLabel;
    EditWindVector: TEdit;
    ButtonWindVector: TButton;
    LabelWindVectorTarget: TLabel;
    EditWindVectorTarget: TEdit;
    ButtonWindVectorTarget: TButton;
    UpDownWindIntervalTarget: TUpDown;
    EditWindIntervalTarget: TEdit;
    LabelWindIntervalTarget: TLabel;
    CheckBoxWindRandom: TCheckBox;
    OpenDialog1: TOpenDialog;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    ButtonSaveAs: TButton;
    SaveDialog1: TSaveDialog;
    LabelRandomStart: TLabel;
    EditRandomStart: TEdit;
    UpDownRandomStart: TUpDown;
    UpDownRandomEnd: TUpDown;
    EditRandomEnd: TEdit;
    LabelRandomEnd: TLabel;
    procedure TimerActiveTimer(Sender: TObject);
    procedure EditWeatherChange(Sender: TObject);
    procedure CheckBoxWeatherRandomClick(Sender: TObject);
    procedure EditWeatherTargetChange(Sender: TObject);
    procedure EditWeatherIntervalTargetChange(Sender: TObject);
    procedure CheckBoxActiveClick(Sender: TObject);
    procedure ButtonWindVectorClick(Sender: TObject);
    procedure ButtonWindVectorTargetClick(Sender: TObject);
    procedure EditWindIntervalTargetChange(Sender: TObject);
    procedure CheckBoxWindRandomClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure EditRandomStartChange(Sender: TObject);
    procedure EditRandomEndChange(Sender: TObject);
  private
    FAir: TXAir;
    procedure SetAir(Value: TXAir);
    procedure UpdateData;
  public
    property Air: TXAir read FAir write SetAir;
  end;

var
  vAirForm: TAirForm;

function AirForm: TAirForm;
procedure ReleaseAirForm;

implementation

uses
  XMisc, OSWVectorTypes, FVectorEditor, OSWGeometry;

{$R *.dfm}

procedure ReleaseAirForm;
begin
  if Assigned(vAirForm) then
  begin
    vAirForm.Free;
    vAirForm := nil;
  end;
end;

function AirForm: TAirForm;
begin
  if not Assigned(vAirForm) then
    vAirForm := TAirForm.Create(nil);
  Result := vAirForm;
end;

procedure TAirForm.SetAir(Value: TXAir);
begin
  FAir := Value;
  UpdateData;
end;

procedure TAirForm.UpdateData;
begin
  if Assigned(FAir) then
  begin
    CheckBoxActive.Checked := FAir.Active;
    EditWeather.OnChange := nil;
    UpDownWeather.Position := FAir.Weather;
    EditWeather.OnChange := EditWeatherChange;
    EditWeatherTarget.OnChange := nil;
    UpDownWeatherTarget.Position := FAir.WeatherTarget;
    EditWeatherTarget.OnChange := EditWeatherTargetChange;
    EditRandomStart.OnChange := nil;
    UpDownRandomStart.Position := FAir.WeatherRandomStart;
    EditRandomStart.OnChange := EditRandomStartChange;
    EditRandomEnd.OnChange := nil;
    UpDownRandomEnd.Position := FAir.WeatherRandomEnd;
    EditRandomEnd.OnChange := EditRandomEndChange;
    EditWeatherIntervalTarget.OnChange := nil;
    UpDownWeatherIntervalTarget.Position := FAir.WeatherIntervalTarget;
    EditWeatherIntervalTarget.OnChange := EditWeatherIntervalTargetChange;
    CheckBoxWeatherRandom.Checked := FAir.WeatherRandom;
    EditWindVector.Text := VectorAsString(FAir.WindVector);
    EditWindVectorTarget.Text := VectorAsString(FAir.WindVectorTarget);
    EditWindIntervalTarget.OnChange := nil;
    UpDownWindIntervalTarget.Position := FAir.WindIntervalTarget;
    EditWindIntervalTarget.OnChange := EditWindIntervalTargetChange;
    CheckBoxWindRandom.Checked := FAir.WindRandom;
  end;
end;

procedure TAirForm.TimerActiveTimer(Sender: TObject);
begin
  UpdateData;
end;

procedure TAirForm.EditWeatherChange(Sender: TObject);
begin
  if Assigned(FAir) then
    FAir.Weather := UpDownWeather.Position;
end;

procedure TAirForm.EditWeatherTargetChange(Sender: TObject);
begin
  if Assigned(FAir) then
    FAir.WeatherTarget := UpDownWeatherTarget.Position;
end;

procedure TAirForm.EditWeatherIntervalTargetChange(Sender: TObject);
begin
  if Assigned(FAir) then
    FAir.WeatherIntervalTarget := UpDownWeatherIntervalTarget.Position;
end;

procedure TAirForm.CheckBoxWeatherRandomClick(Sender: TObject);
begin
  if Assigned(FAir) then
    FAir.WeatherRandom := CheckBoxWeatherRandom.Checked;
end;

procedure TAirForm.CheckBoxActiveClick(Sender: TObject);
begin
  if Assigned(FAir) then
    FAir.Active := CheckBoxActive.Checked;
end;

procedure TAirForm.ButtonWindVectorClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TVector;
begin
  if Assigned(FAir) then
  begin
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      SetVector(V, X, Y, Z, 1);
      FAir.WindVector := V;
    end;
  end;
end;

procedure TAirForm.ButtonWindVectorTargetClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TVector;
begin
  if Assigned(FAir) then
  begin
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      SetVector(V, X, Y, Z, 1);
      FAir.WindVectorTarget := V;
    end;
  end;
end;

procedure TAirForm.EditWindIntervalTargetChange(Sender: TObject);
begin
  if Assigned(FAir) then
    FAir.WindIntervalTarget := UpDownWindIntervalTarget.Position;
end;

procedure TAirForm.CheckBoxWindRandomClick(Sender: TObject);
begin
  if Assigned(FAir) then
    FAir.WindRandom := CheckBoxWindRandom.Checked;
end;

procedure TAirForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(FAir) then
  begin
    if OpenDialog1.Execute then
    begin
      FAir.LoadFromFile(OpenDialog1.FileName);
      UpdateData;
    end;
  end;
end;

procedure TAirForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(FAir) then
    FAir.SaveToFile(FAir.FileName);
end;

procedure TAirForm.ButtonSaveAsClick(Sender: TObject);
begin
  if Assigned(FAir) then
  begin
    if SaveDialog1.Execute then
      FAir.SaveToFile(SaveDialog1.FileName);
  end;
end;

procedure TAirForm.EditRandomStartChange(Sender: TObject);
begin
  if Assigned(FAir) then
    FAir.WeatherRandomStart := UpDownRandomStart.Position;
end;

procedure TAirForm.EditRandomEndChange(Sender: TObject);
begin
  if Assigned(FAir) then
    FAir.WeatherRandomEnd := UpDownRandomEnd.Position;
end;

initialization

finalization
  ReleaseAirForm;

end.
