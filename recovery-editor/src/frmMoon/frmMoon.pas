unit frmMoon;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, OSWLensFlare,
  XEnvironment;

type
  TMoonForm = class(TForm)
    ButtonOpen: TButton;
    ButtonSave: TButton;
    ButtonSaveAs: TButton;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    LabelSize: TLabel;
    LabelSeed: TLabel;
    EditSize: TEdit;
    UpDownSize: TUpDown;
    EditSeed: TEdit;
    UpDownSeed: TUpDown;
    UpDownNumSecs: TUpDown;
    EditNumSecs: TEdit;
    LabelNumSecs: TLabel;
    CheckBoxAutoZTest: TCheckBox;
    CheckBoxVisible: TCheckBox;
    CheckBox1: TCheckBox;
    CheckBoxActive: TCheckBox;
    GroupBoxMoonTime: TGroupBox;
    LabelSunriseHour: TLabel;
    LabelDawnHour: TLabel;
    EditSunriseHour: TEdit;
    UpDownSunriseHour: TUpDown;
    UpDownDawnHour: TUpDown;
    EditDawnHour: TEdit;
    LabelImgGlow: TLabel;
    LabelImgRays: TLabel;
    LabelImgRing: TLabel;
    LabelImgSecondaries: TLabel;
    ButtonImgRing: TButton;
    ButtonImgSecondaries: TButton;
    ButtonImgGlow: TButton;
    ButtonImgRays: TButton;
    PageControl1: TPageControl;
    TabSheetImgGlow: TTabSheet;
    TabSheetImgRays: TTabSheet;
    TabSheetImgRing: TTabSheet;
    TabSheetImgSecondaries: TTabSheet;
    EditZOffset: TEdit;
    LabelZOffset: TLabel;
    EditAngle: TEdit;
    LabelAngle: TLabel;
    UpDownAngle: TUpDown;
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure CheckBoxAutoZTestClick(Sender: TObject);
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure EditSizeChange(Sender: TObject);
    procedure EditSeedChange(Sender: TObject);
    procedure EditNumSecsChange(Sender: TObject);
    procedure EditSunriseHourChange(Sender: TObject);
    procedure EditDawnHourChange(Sender: TObject);
    procedure ButtonImgGlowClick(Sender: TObject);
    procedure ButtonImgRaysClick(Sender: TObject);
    procedure ButtonImgRingClick(Sender: TObject);
    procedure ButtonImgSecondariesClick(Sender: TObject);
    procedure PageControl1Changing(Sender: TObject; var AllowChange: Boolean);
    procedure EditAngleChange(Sender: TObject);
    procedure EditZOffsetChange(Sender: TObject);
  private
    FMoon: TOSWTextureLensFlare;
    FEnvironment: TXEnvironment;
    procedure SetMoon(Value: TOSWTextureLensFlare);
    procedure SetEnvironment(Value: TXEnvironment);
    procedure UpdateData;
  public
    property Moon: TOSWTextureLensFlare read FMoon write SetMoon;
    property Environment: TXEnvironment read FEnvironment write SetEnvironment;
  end;

var
  vMoonForm: TMoonForm;

function MoonForm: TMoonForm;
procedure ReleaseMoonForm;

implementation

{$R *.dfm}

procedure ReleaseMoonForm;
begin
  if Assigned(vMoonForm) then
  begin
    vMoonForm.Free;
    vMoonForm := nil;
  end;
end;

function MoonForm: TMoonForm;
begin
  if not Assigned(vMoonForm) then
    vMoonForm := TMoonForm.Create(nil);
  Result := vMoonForm;
end;

procedure TMoonForm.SetMoon(Value: TOSWTextureLensFlare);
begin
  if Assigned(Value) then
  begin
    FMoon := Value;
    UpdateData;
  end;
end;

procedure TMoonForm.SetEnvironment(Value: TXEnvironment);
begin
  if Assigned(Value) then
  begin
    FEnvironment := Value;
    UpdateData;
  end;
end;

procedure TMoonForm.UpdateData;
begin
  if Assigned(FMoon) then
  begin
    UpDownSize.Position := FMoon.Size;
    UpDownSeed.Position := FMoon.Seed;
    UpDownNumSecs.Position := FMoon.NumSecs;
    CheckBoxVisible.Checked := FMoon.Visible;
    CheckBoxAutoZTest.Checked := FMoon.AutoZTest;
  end;
  if Assigned(FEnvironment) then
  begin
    UpDownSunriseHour.Position := FEnvironment.MoonSunriseHour;
    UpDownDawnHour.Position := FEnvironment.MoonDawnHour;
    EditZOffset.Text := FloatToStr(FEnvironment.MoonZOffset);
    UpDownAngle.Position := Round(FEnvironment.MoonAngle);
  end;
end;

procedure TMoonForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(FEnvironment) then
  begin
    if OpenDialog1.Execute then
    begin
      FEnvironment.MoonLoadFromFile(OpenDialog1.FileName);
      UpdateData;
    end;
  end;
end;

procedure TMoonForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(FEnvironment) then
    FEnvironment.MoonSaveToFile(FEnvironment.LensFlareFileName);
end;

procedure TMoonForm.ButtonSaveAsClick(Sender: TObject);
begin
  if Assigned(FEnvironment) then
  begin
    if SaveDialog1.Execute then
      FEnvironment.MoonSaveToFile(SaveDialog1.FileName);
  end;
end;

procedure TMoonForm.CheckBoxAutoZTestClick(Sender: TObject);
begin
  if Assigned(FMoon) then
    FMoon.AutoZTest := CheckBoxAutoZTest.Checked;
end;

procedure TMoonForm.CheckBoxVisibleClick(Sender: TObject);
begin
  if Assigned(FMoon) then
    FMoon.Visible := CheckBoxVisible.Checked;
end;

procedure TMoonForm.EditSizeChange(Sender: TObject);
begin
  if Assigned(FMoon) then
    FMoon.Size := UpDownSize.Position;
end;

procedure TMoonForm.EditSeedChange(Sender: TObject);
begin
  if Assigned(FMoon) then
    FMoon.Seed := UpDownSeed.Position;
end;

procedure TMoonForm.EditNumSecsChange(Sender: TObject);
begin
  if Assigned(FMoon) then
    FMoon.NumSecs := UpDownNumSecs.Position;
end;

procedure TMoonForm.EditSunriseHourChange(Sender: TObject);
begin
  if Assigned(FEnvironment) then
    FEnvironment.MoonSunriseHour := UpDownSunriseHour.Position;
end;

procedure TMoonForm.EditDawnHourChange(Sender: TObject);
begin
  if Assigned(FEnvironment) then
    FEnvironment.MoonDawnHour := UpDownDawnHour.Position;
end;

procedure TMoonForm.ButtonImgGlowClick(Sender: TObject);
begin
  if Assigned(FMoon) then
    FMoon.ImgGlow.Image.Edit;
end;

procedure TMoonForm.ButtonImgRaysClick(Sender: TObject);
begin
  if Assigned(FMoon) then
    FMoon.ImgRays.Image.Edit;
end;

procedure TMoonForm.ButtonImgRingClick(Sender: TObject);
begin
  if Assigned(FMoon) then
    FMoon.ImgRing.Image.Edit;
end;

procedure TMoonForm.ButtonImgSecondariesClick(Sender: TObject);
begin
  if Assigned(FMoon) then
    FMoon.ImgSecondaries.Image.Edit;
end;

procedure TMoonForm.PageControl1Changing(Sender: TObject; var AllowChange: Boolean);
begin

end;

procedure TMoonForm.EditAngleChange(Sender: TObject);
begin
  if Assigned(FEnvironment) then
    FEnvironment.MoonAngle := UpDownAngle.Position;
end;

procedure TMoonForm.EditZOffsetChange(Sender: TObject);
begin
  if Assigned(FEnvironment) then
    FEnvironment.LensFlareZOffset := StrToFloatDef(EditZOffset.Text, 0);
end;

initialization

finalization
  ReleaseMoonForm;

end.
