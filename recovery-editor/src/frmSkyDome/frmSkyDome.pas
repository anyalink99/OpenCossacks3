unit frmSkyDome;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XSkyDome;

type
  TSkyDomeForm = class(TForm)
    CheckBoxVisible: TCheckBox;
    CheckBoxActive: TCheckBox;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    ButtonSaveAs: TButton;
    GroupBoxUpSkyDomeBand: TGroupBox;
    EditStartAngleUp: TEdit;
    EditStopAngleUp: TEdit;
    EditSlicesUp: TEdit;
    EditStacksUp: TEdit;
    LabelStartAngleUp: TLabel;
    LabelStopAngleUp: TLabel;
    LabelSlicesUp: TLabel;
    LabelStacksUp: TLabel;
    GroupBoxDownSkyDomeBand: TGroupBox;
    LabelStartAngleDown: TLabel;
    LabelStopAngleDown: TLabel;
    LabelSlicesDown: TLabel;
    LabelStacksDown: TLabel;
    EditStartAngleDown: TEdit;
    EditStopAngleDown: TEdit;
    EditSlicesDown: TEdit;
    EditStacksDown: TEdit;
    ButtonStars: TButton;
    ButtonMaterialLibrary: TButton;
    LabelStartAngleUVUp: TLabel;
    EditStartAngleUVUp: TEdit;
    LabelStopAngleUVUp: TLabel;
    EditStopAngleUVUp: TEdit;
    LabelStartAngleUVDown: TLabel;
    EditStartAngleUVDown: TEdit;
    LabelStopAngleUVDown: TLabel;
    EditStopAngleUVDown: TEdit;
    ComboBoxLibMaterial: TComboBox;
    EditScaleFactor: TEdit;
    ComboBoxCamInvarianceMode: TComboBox;
    EditFocalLength: TEdit;
    EditSceneScaleX: TEdit;
    EditSceneScaleY: TEdit;
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure CheckBoxActiveClick(Sender: TObject);
    procedure EditStartAngleUpChange(Sender: TObject);
    procedure EditStopAngleUpChange(Sender: TObject);
    procedure EditSlicesUpChange(Sender: TObject);
    procedure EditStacksUpChange(Sender: TObject);
    procedure ButtonStarsClick(Sender: TObject);
    procedure EditStartAngleDownChange(Sender: TObject);
    procedure EditStopAngleDownChange(Sender: TObject);
    procedure EditSlicesDownChange(Sender: TObject);
    procedure EditStacksDownChange(Sender: TObject);
    procedure ButtonMaterialLibraryClick(Sender: TObject);
    procedure EditStartAngleUVUpChange(Sender: TObject);
    procedure EditStopAngleUVUpChange(Sender: TObject);
    procedure EditStartAngleUVDownChange(Sender: TObject);
    procedure EditStopAngleUVDownChange(Sender: TObject);
    procedure ComboBoxLibMaterialChange(Sender: TObject);
    procedure EditScaleFactorDblClick(Sender: TObject);
    procedure ComboBoxCamInvarianceModeChange(Sender: TObject);
    procedure EditFocalLengthChange(Sender: TObject);
    procedure EditSceneScaleXChange(Sender: TObject);
    procedure EditSceneScaleYChange(Sender: TObject);
  private
    FSkyDome: TXSkyDome;
    procedure SetSkyDome(Value: TXSkyDome);
    procedure UpdateData;
  public
    property SkyDome: TXSkyDome read FSkyDome write SetSkyDome;
  end;

var
  vSkyDomeForm: TSkyDomeForm;

function SkyDomeForm: TSkyDomeForm;
procedure ReleaseSkyDomeForm;

implementation

uses
  frmStars, frmOSWMaterialLibrary, FVectorEditor, OSWScene;

{$R *.dfm}

procedure ReleaseSkyDomeForm;
begin
  if Assigned(vSkyDomeForm) then
  begin
    vSkyDomeForm.Free;
    vSkyDomeForm := nil;
  end;
end;

function SkyDomeForm: TSkyDomeForm;
begin
  if not Assigned(vSkyDomeForm) then
    vSkyDomeForm := TSkyDomeForm.Create(nil);
  Result := vSkyDomeForm;
end;

procedure TSkyDomeForm.SetSkyDome(Value: TXSkyDome);
begin
  FSkyDome := Value;
  if Assigned(FSkyDome) then
    UpdateData;
end;

procedure TSkyDomeForm.UpdateData;
var
  I, Index: Integer;
begin
  if Assigned(FSkyDome) then
  begin
    CheckBoxVisible.Checked := FSkyDome.Visible;
    CheckBoxActive.Checked := FSkyDome.Active;
    EditStartAngleUp.Text := FloatToStr(FSkyDome.UpSkyDomeBand.StartAngle);
    EditStopAngleUp.Text := FloatToStr(FSkyDome.UpSkyDomeBand.StopAngle);
    EditSlicesUp.Text := FloatToStr(FSkyDome.UpSkyDomeBand.Slices);
    EditStacksUp.Text := FloatToStr(FSkyDome.UpSkyDomeBand.Stacks);
    EditStartAngleUVUp.Text := FloatToStr(FSkyDome.UpSkyDomeBand.StartAngleUV);
    EditStopAngleUVUp.Text := FloatToStr(FSkyDome.UpSkyDomeBand.StopAngleUV);
    EditStartAngleDown.Text := FloatToStr(FSkyDome.DownSkyDomeBand.StartAngle);
    EditStopAngleDown.Text := FloatToStr(FSkyDome.DownSkyDomeBand.StopAngle);
    EditSlicesDown.Text := FloatToStr(FSkyDome.DownSkyDomeBand.Slices);
    EditStacksDown.Text := FloatToStr(FSkyDome.DownSkyDomeBand.Stacks);
    EditStartAngleUVDown.Text := FloatToStr(FSkyDome.DownSkyDomeBand.StartAngleUV);
    EditStopAngleUVDown.Text := FloatToStr(FSkyDome.DownSkyDomeBand.StopAngleUV);
    EditScaleFactor.Text := FSkyDome.ScaleFactor.AsString;
    Index := -1;
    ComboBoxLibMaterial.Clear;
    ComboBoxLibMaterial.Items.Add('');
    for I := 0 to FSkyDome.Material.MaterialLibrary.Materials.Count - 1 do
    begin
      ComboBoxLibMaterial.Items.Add(FSkyDome.Material.MaterialLibrary.Materials[I].Name);
      if FSkyDome.Material.MaterialLibrary.Materials[I] = FSkyDome.Material.LibMaterial then
      begin
        Index := I;
        Break;
      end;
    end;
    ComboBoxLibMaterial.ItemIndex := Index + 1;
    ComboBoxCamInvarianceMode.ItemIndex := Integer(FSkyDome.CamInvarianceMode);
    EditFocalLength.Text := FloatToStr(FSkyDome.FocalLength);
    EditSceneScaleX.Text := FloatToStr(FSkyDome.SceneScaleX);
    EditSceneScaleY.Text := FloatToStr(FSkyDome.SceneScaleY);
  end;
end;

procedure TSkyDomeForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(FSkyDome) then
  begin
    if OpenDialog1.Execute then
    begin
      FSkyDome.LoadFromFile(OpenDialog1.FileName);
      UpdateData;
    end;
  end;
end;

procedure TSkyDomeForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.SaveToFile(FSkyDome.FileName);
end;

procedure TSkyDomeForm.ButtonSaveAsClick(Sender: TObject);
begin
  if Assigned(FSkyDome) then
  begin
    if SaveDialog1.Execute then
      FSkyDome.SaveToFile(SaveDialog1.FileName);
  end;
end;

procedure TSkyDomeForm.CheckBoxVisibleClick(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.Visible := CheckBoxVisible.Checked;
end;

procedure TSkyDomeForm.CheckBoxActiveClick(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.Active := CheckBoxActive.Checked;
end;

procedure TSkyDomeForm.EditStartAngleUpChange(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.UpSkyDomeBand.StartAngle := StrToFloatDef(EditStartAngleUp.Text, 0);
end;

procedure TSkyDomeForm.EditStopAngleUpChange(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.UpSkyDomeBand.StopAngle := StrToFloatDef(EditStopAngleUp.Text, 90);
end;

procedure TSkyDomeForm.EditSlicesUpChange(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.UpSkyDomeBand.Slices := StrToIntDef(EditSlicesUp.Text, 20);
end;

procedure TSkyDomeForm.EditStacksUpChange(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.UpSkyDomeBand.Stacks := StrToIntDef(EditStacksUp.Text, 5);
end;

procedure TSkyDomeForm.ButtonStarsClick(Sender: TObject);
begin
  if Assigned(FSkyDome) then
  begin
    StarsForm.Stars := FSkyDome.Stars;
    StarsForm.Show;
  end;
end;

procedure TSkyDomeForm.EditStartAngleDownChange(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.DownSkyDomeBand.StartAngle := StrToFloatDef(EditStartAngleDown.Text, 0);
end;

procedure TSkyDomeForm.EditStopAngleDownChange(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.DownSkyDomeBand.StopAngle := StrToFloatDef(EditStopAngleDown.Text, 0);
end;

procedure TSkyDomeForm.EditSlicesDownChange(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.DownSkyDomeBand.Slices := StrToIntDef(EditSlicesDown.Text, 20);
end;

procedure TSkyDomeForm.EditStacksDownChange(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.DownSkyDomeBand.Stacks := StrToIntDef(EditStacksDown.Text, 5);
end;

procedure TSkyDomeForm.ButtonMaterialLibraryClick(Sender: TObject);
begin
  if Assigned(FSkyDome) then
  begin
    FormOSWMaterialLibrary.ClassMaterialLibrary := FSkyDome.Material.MaterialLibrary;
    FormOSWMaterialLibrary.Show;
  end;
end;

procedure TSkyDomeForm.EditStartAngleUVUpChange(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.UpSkyDomeBand.StartAngleUV := StrToFloatDef(EditStartAngleUVUp.Text, 270);
end;

procedure TSkyDomeForm.EditStopAngleUVUpChange(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.UpSkyDomeBand.StopAngleUV := StrToFloatDef(EditStopAngleUVUp.Text, 90);
end;

procedure TSkyDomeForm.EditStartAngleUVDownChange(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.DownSkyDomeBand.StartAngleUV := StrToFloatDef(EditStartAngleUVDown.Text, 270);
end;

procedure TSkyDomeForm.EditStopAngleUVDownChange(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.DownSkyDomeBand.StopAngleUV := StrToFloatDef(EditStopAngleUVDown.Text, 90);
end;

procedure TSkyDomeForm.ComboBoxLibMaterialChange(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.Material.LibMaterialName := ComboBoxLibMaterial.Text;
end;

procedure TSkyDomeForm.EditScaleFactorDblClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if Assigned(FSkyDome) then
  begin
    X := FSkyDome.ScaleFactor.X;
    Y := FSkyDome.ScaleFactor.Y;
    Z := FSkyDome.ScaleFactor.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FSkyDome.ScaleFactor.X := X;
      FSkyDome.ScaleFactor.Y := Y;
      FSkyDome.ScaleFactor.Z := Z;
      EditScaleFactor.Text := FSkyDome.ScaleFactor.AsString;
    end;
  end;
end;

procedure TSkyDomeForm.ComboBoxCamInvarianceModeChange(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.CamInvarianceMode := TOSWCameraInvarianceMode(ComboBoxCamInvarianceMode.ItemIndex);
end;

procedure TSkyDomeForm.EditFocalLengthChange(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.FocalLength := StrToFloatDef(EditFocalLength.Text, 0);
end;

procedure TSkyDomeForm.EditSceneScaleXChange(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.SceneScaleX := StrToFloatDef(EditSceneScaleX.Text, 0);
end;

procedure TSkyDomeForm.EditSceneScaleYChange(Sender: TObject);
begin
  if Assigned(FSkyDome) then
    FSkyDome.SceneScaleY := StrToFloatDef(EditSceneScaleY.Text, 0);
end;

initialization

finalization
  ReleaseSkyDomeForm;

end.
