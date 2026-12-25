unit frmEnvironment;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XEnvironment;

type
  TEnvironmentForm = class(TForm)
    ButtonDateTimeManager: TButton;
    ButtonColorTableInterface: TButton;
    ButtonSkyDome: TButton;
    ButtonAir: TButton;
    ButtonCloudsBlock: TButton;
    ButtonLightSourceManager: TButton;
    CheckBoxVisible: TCheckBox;
    CheckBoxActive: TCheckBox;
    ButtonLensFlare: TButton;
    SaveDialog1: TSaveDialog;
    ButtonSaveAs: TButton;
    ButtonSave: TButton;
    ButtonOpen: TButton;
    OpenDialog1: TOpenDialog;
    ButtonMoon: TButton;
    ButtonParticleCubeManager: TButton;
    procedure ButtonDateTimeManagerClick(Sender: TObject);
    procedure ButtonColorTableInterfaceClick(Sender: TObject);
    procedure ButtonSkyDomeClick(Sender: TObject);
    procedure ButtonAirClick(Sender: TObject);
    procedure ButtonCloudsBlockClick(Sender: TObject);
    procedure ButtonLightSourceManagerClick(Sender: TObject);
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure CheckBoxActiveClick(Sender: TObject);
    procedure ButtonLensFlareClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonMoonClick(Sender: TObject);
    procedure ButtonParticleCubeManagerClick(Sender: TObject);
  private
    FEnvironment: TXEnvironment;
    procedure SetEnvironment(Value: TXEnvironment);
    procedure UpdateData;
  public
    property Environment: TXEnvironment read FEnvironment write SetEnvironment;
  end;

var
  vEnvironmentForm: TEnvironmentForm;

function EnvironmentForm: TEnvironmentForm;
procedure ReleaseEnvironmentForm;

implementation

uses
  frmDateTimeManager, frmColorTableInterface, frmSkyDome, frmAir, frmCloudsBlock, frmLightSourceManager,
  frmLensFlare, frmMoon, frmParticleCubeManager;

{$R *.dfm}

function EnvironmentForm: TEnvironmentForm;
begin
  if not Assigned(vEnvironmentForm) then
    vEnvironmentForm := TEnvironmentForm.Create(nil);
  Result := vEnvironmentForm;
end;

procedure ReleaseEnvironmentForm;
begin
  if Assigned(vEnvironmentForm) then
  begin
    vEnvironmentForm.Free;
    vEnvironmentForm := nil;
  end;
end;

procedure TEnvironmentForm.SetEnvironment(Value: TXEnvironment);
begin
  FEnvironment := Value;
  UpdateData;
end;

procedure TEnvironmentForm.UpdateData;
begin
  if Assigned(FEnvironment) then
  begin
    CheckBoxVisible.Checked := FEnvironment.Visible;
    CheckBoxActive.Checked := FEnvironment.Active;
  end;
end;

procedure TEnvironmentForm.ButtonDateTimeManagerClick(Sender: TObject);
begin
  if Assigned(FEnvironment) then
  begin
    DateTimeManagerForm.DateTimeManager := FEnvironment.DateTimeManager;
    DateTimeManagerForm.Show;
  end;
end;

procedure TEnvironmentForm.ButtonColorTableInterfaceClick(Sender: TObject);
begin
  if Assigned(FEnvironment) then
  begin
    ColorTableInterfaceForm.Environment := FEnvironment;
    ColorTableInterfaceForm.Show;
  end;
end;

procedure TEnvironmentForm.ButtonSkyDomeClick(Sender: TObject);
begin
  if Assigned(FEnvironment) then
  begin
    SkyDomeForm.SkyDome := FEnvironment.SkyDome;
    SkyDomeForm.Show;
  end;
end;

procedure TEnvironmentForm.ButtonAirClick(Sender: TObject);
begin
  if Assigned(FEnvironment) then
  begin
    AirForm.Air := FEnvironment.Air;
    AirForm.Show;
  end;
end;

procedure TEnvironmentForm.ButtonCloudsBlockClick(Sender: TObject);
begin
  if Assigned(FEnvironment) then
  begin
    CloudsBlockForm.CloudsBlock := FEnvironment.CloudsBlock;
    CloudsBlockForm.Show;
  end;
end;

procedure TEnvironmentForm.ButtonLightSourceManagerClick(Sender: TObject);
begin
  if Assigned(FEnvironment) then
  begin
    LightSourceManagerForm.LightSourceManager := FEnvironment.LightSourceManager;
    LightSourceManagerForm.Show;
  end;
end;

procedure TEnvironmentForm.ButtonLensFlareClick(Sender: TObject);
begin
  if Assigned(FEnvironment) then
  begin
    LensFlareForm.LensFlare := FEnvironment.LensFlare;
    LensFlareForm.TextureLensFlare := FEnvironment.TexturedLensFlare;
    LensFlareForm.Environment := FEnvironment;
    LensFlareForm.Show;
  end;
end;

procedure TEnvironmentForm.CheckBoxVisibleClick(Sender: TObject);
begin
  if Assigned(FEnvironment) then
    FEnvironment.Visible := CheckBoxVisible.Checked;
end;

procedure TEnvironmentForm.CheckBoxActiveClick(Sender: TObject);
begin
  if Assigned(FEnvironment) then
    FEnvironment.Active := CheckBoxActive.Checked;
end;

procedure TEnvironmentForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(FEnvironment) then
    FEnvironment.SaveToFile(FEnvironment.FileName);
end;

procedure TEnvironmentForm.ButtonSaveAsClick(Sender: TObject);
begin
  if Assigned(FEnvironment) then
  begin
    if SaveDialog1.Execute then
      FEnvironment.SaveToFile(SaveDialog1.FileName);
  end;
end;

procedure TEnvironmentForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(FEnvironment) then
  begin
    if OpenDialog1.Execute then
    begin
      FEnvironment.LoadFromFile(OpenDialog1.FileName);
      UpdateData;
    end;
  end;
end;

procedure TEnvironmentForm.ButtonMoonClick(Sender: TObject);
begin
  if Assigned(FEnvironment) then
  begin
    MoonForm.Moon := FEnvironment.Moon;
    MoonForm.Environment := FEnvironment;
    MoonForm.Show;
  end;
end;

procedure TEnvironmentForm.ButtonParticleCubeManagerClick(Sender: TObject);
begin
  if Assigned(FEnvironment) then
  begin
    ParticleCubeManagerForm.ParticleCubeManager := FEnvironment.ParticleCubeManager;
    ParticleCubeManagerForm.Show;
  end;
end;

initialization

finalization
  ReleaseEnvironmentForm;

end.
