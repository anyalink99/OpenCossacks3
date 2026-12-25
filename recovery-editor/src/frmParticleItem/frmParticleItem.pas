unit frmParticleItem;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls,
  XMaterialLibraryInterface, XSedimentInterface;

type
  TParticleItemForm = class(TForm)
    EditName: TEdit;
    LabelName: TLabel;
    EditWidth: TEdit;
    LabelWidth: TLabel;
    EditHeight: TEdit;
    LabelHeight: TLabel;
    EditAlphaChannel: TEdit;
    LabelAlphaChannel: TLabel;
    CheckBoxNoZWrite: TCheckBox;
    CheckBoxMirrorU: TCheckBox;
    CheckBoxMirrorV: TCheckBox;
    CheckBoxWindInteraction: TCheckBox;
    CheckBoxWeatherInteraction: TCheckBox;
    EditRotation: TEdit;
    LabelRotation: TLabel;
    EditRotationSpeed: TEdit;
    LabelRotationSpeed: TLabel;
    LabelSpiralRotatingRadius: TLabel;
    EditSpiralRotatingRadius: TEdit;
    EditSpiralRotatingSpeed: TEdit;
    LabelSpiralRotatingSpeed: TLabel;
    LabelWeatherStart: TLabel;
    EditWeatherStart: TEdit;
    UpDownWeatherStart: TUpDown;
    LabelWeatherEnd: TLabel;
    EditWeatherEnd: TEdit;
    UpDownWeatherEnd: TUpDown;
    LabelMonthStart: TLabel;
    EditMonthStart: TEdit;
    UpDownMonthStart: TUpDown;
    LabelMonthEnd: TLabel;
    EditMonthEnd: TEdit;
    UpDownMonthEnd: TUpDown;
    LabelSpeed: TLabel;
    EditSpeed: TEdit;
    LabelCount: TLabel;
    EditCount: TEdit;
    UpDownCount: TUpDown;
    LabelCreatingCubeStart: TLabel;
    EditCreatingCubeStart: TEdit;
    ButtonCreatingCubeStart: TButton;
    LabelCreatingCubeEnd: TLabel;
    EditCreatingCubeEnd: TEdit;
    ButtonCreatingCubeEnd: TButton;
    LabelMoveDirection: TLabel;
    EditMoveDirection: TEdit;
    ButtonMoveDirection: TButton;
    LabelCurrentDirection: TLabel;
    EditCurrentDirection: TEdit;
    ButtonCurrentDirection: TButton;
    ComboBoxLibMaterialName: TComboBox;
    LabelLibMaterialName: TLabel;
    LabelBillboardType: TLabel;
    ComboBoxBillboardType: TComboBox;
    LabelCameraSpeedFactor: TLabel;
    EditCameraSpeedFactor: TEdit;
    procedure EditNameChange(Sender: TObject);
    procedure ComboBoxLibMaterialNameChange(Sender: TObject);
    procedure EditWidthChange(Sender: TObject);
    procedure EditHeightChange(Sender: TObject);
    procedure EditAlphaChannelChange(Sender: TObject);
    procedure CheckBoxNoZWriteClick(Sender: TObject);
    procedure CheckBoxMirrorUClick(Sender: TObject);
    procedure CheckBoxMirrorVClick(Sender: TObject);
    procedure CheckBoxWindInteractionClick(Sender: TObject);
    procedure CheckBoxWeatherInteractionClick(Sender: TObject);
    procedure EditRotationChange(Sender: TObject);
    procedure EditRotationSpeedChange(Sender: TObject);
    procedure EditSpiralRotatingRadiusChange(Sender: TObject);
    procedure EditSpiralRotatingSpeedChange(Sender: TObject);
    procedure ComboBoxBillboardTypeChange(Sender: TObject);
    procedure EditWeatherStartChange(Sender: TObject);
    procedure EditWeatherEndChange(Sender: TObject);
    procedure EditMonthStartChange(Sender: TObject);
    procedure EditMonthEndChange(Sender: TObject);
    procedure EditSpeedChange(Sender: TObject);
    procedure EditCountChange(Sender: TObject);
    procedure ButtonCreatingCubeStartClick(Sender: TObject);
    procedure ButtonCreatingCubeEndClick(Sender: TObject);
    procedure ButtonMoveDirectionClick(Sender: TObject);
    procedure ButtonCurrentDirectionClick(Sender: TObject);
    procedure EditCameraSpeedFactorChange(Sender: TObject);
  private
    FParticleItem: TXParticleItem;
    FMaterialLibraryInterface: TXMaterialLibraryInterface;
  public
    procedure SetParticleItem(AParticleItem: TXParticleItem);
    procedure SetMaterialLibraryInterface(AMaterialLibraryInterface: TXMaterialLibraryInterface);
    procedure UpdateData;
  end;

procedure ReleaseParticleItemForm;
function ParticleItemForm: TParticleItemForm;

implementation

uses
  OSWVectorTypes, OSWGeometry, XMisc, FVectorEditor, frmParticleCube;

{$R *.dfm}

var
  vParticleItemForm: TParticleItemForm;

procedure ReleaseParticleItemForm;
begin
  if vParticleItemForm <> nil then
  begin
    vParticleItemForm.Free;
    vParticleItemForm := nil;
  end;
end;

function ParticleItemForm: TParticleItemForm;
begin
  if vParticleItemForm = nil then
    vParticleItemForm := TParticleItemForm.Create(nil);
  Result := vParticleItemForm;
end;

procedure TParticleItemForm.SetParticleItem(AParticleItem: TXParticleItem);
begin
  FParticleItem := AParticleItem;
  UpdateData;
end;

procedure TParticleItemForm.SetMaterialLibraryInterface(AMaterialLibraryInterface: TXMaterialLibraryInterface);
begin
  FMaterialLibraryInterface := AMaterialLibraryInterface;
  UpdateData;
end;

procedure TParticleItemForm.UpdateData;
var
  I: Integer;
begin
  if FMaterialLibraryInterface <> nil then
  begin
    ComboBoxLibMaterialName.Clear;
    for I := 0 to FMaterialLibraryInterface.MaterialLibrary.Materials.Count - 1 do
      ComboBoxLibMaterialName.Items.Add(FMaterialLibraryInterface.MaterialLibrary.Materials.GetItems(I).Name);
    ComboBoxLibMaterialName.ItemIndex := -1;
  end;
  if FParticleItem <> nil then
  begin
    EditName.Text := FParticleItem.Name;
    ComboBoxLibMaterialName.ItemIndex := ComboBoxLibMaterialName.Items.IndexOf(FParticleItem.LibMaterialName);
    EditWidth.Text := FloatToStr(FParticleItem.Width);
    EditHeight.Text := FloatToStr(FParticleItem.Height);
    EditAlphaChannel.Text := FloatToStr(FParticleItem.AlphaChannel);
    CheckBoxNoZWrite.Checked := FParticleItem.NoZWrite;
    CheckBoxMirrorU.Checked := FParticleItem.MirrorU;
    CheckBoxMirrorV.Checked := FParticleItem.MirrorV;
    CheckBoxWindInteraction.Checked := FParticleItem.WindInteraction;
    CheckBoxWeatherInteraction.Checked := FParticleItem.WeatherInteraction;
    EditRotation.Text := FloatToStr(FParticleItem.Rotation);
    EditRotationSpeed.Text := FloatToStr(FParticleItem.RotationSpeed);
    EditSpiralRotatingRadius.Text := FloatToStr(FParticleItem.SpiralRotatingRadius);
    EditSpiralRotatingSpeed.Text := FloatToStr(FParticleItem.SpiralRotatingSpeed);
    case FParticleItem.BillboardType of
      btNone: ComboBoxBillboardType.ItemIndex := 0;
      btBillboard: ComboBoxBillboardType.ItemIndex := 1;
      btYOnly: ComboBoxBillboardType.ItemIndex := 2;
    else
      ComboBoxBillboardType.ItemIndex := -1;
    end;
    UpDownWeatherStart.Position := FParticleItem.WeatherStart;
    UpDownWeatherEnd.Position := FParticleItem.WeatherEnd;
    UpDownMonthStart.Position := FParticleItem.MonthStart;
    UpDownMonthEnd.Position := FParticleItem.MonthEnd;
    EditSpeed.Text := FloatToStr(FParticleItem.Speed);
    EditCameraSpeedFactor.Text := FloatToStr(FParticleItem.CameraSpeedFactor);
    UpDownCount.Position := FParticleItem.Count;
    EditCreatingCubeStart.Text := VectorAsString(FParticleItem.CreatingCubeStart);
    EditCreatingCubeEnd.Text := VectorAsString(FParticleItem.CreatingCubeEnd);
    EditMoveDirection.Text := VectorAsString(FParticleItem.MoveDirection);
    EditCurrentDirection.Text := VectorAsString(FParticleItem.CurrentDirection);
  end;
end;

procedure TParticleItemForm.EditNameChange(Sender: TObject);
begin
  if FParticleItem <> nil then
  begin
    FParticleItem.Name := EditName.Text;
    UpdateData;
    ParticleCubeForm.UpdateData;
  end;
end;

procedure TParticleItemForm.ComboBoxLibMaterialNameChange(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.LibMaterialName := ComboBoxLibMaterialName.Items[ComboBoxLibMaterialName.ItemIndex];
end;

procedure TParticleItemForm.EditWidthChange(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.Width := StrToFloatDef(EditWidth.Text, FParticleItem.Width);
end;

procedure TParticleItemForm.EditHeightChange(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.Height := StrToFloatDef(EditHeight.Text, FParticleItem.Height);
end;

procedure TParticleItemForm.EditAlphaChannelChange(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.AlphaChannel := StrToFloatDef(EditAlphaChannel.Text, FParticleItem.AlphaChannel);
end;

procedure TParticleItemForm.CheckBoxNoZWriteClick(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.NoZWrite := CheckBoxNoZWrite.Checked;
end;

procedure TParticleItemForm.CheckBoxMirrorUClick(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.MirrorU := CheckBoxMirrorU.Checked;
end;

procedure TParticleItemForm.CheckBoxMirrorVClick(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.MirrorV := CheckBoxMirrorV.Checked;
end;

procedure TParticleItemForm.CheckBoxWindInteractionClick(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.WindInteraction := CheckBoxWindInteraction.Checked;
end;

procedure TParticleItemForm.CheckBoxWeatherInteractionClick(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.WeatherInteraction := CheckBoxWeatherInteraction.Checked;
end;

procedure TParticleItemForm.EditRotationChange(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.Rotation := StrToFloatDef(EditRotation.Text, FParticleItem.Rotation);
end;

procedure TParticleItemForm.EditRotationSpeedChange(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.RotationSpeed := StrToFloatDef(EditRotationSpeed.Text, FParticleItem.RotationSpeed);
end;

procedure TParticleItemForm.EditSpiralRotatingRadiusChange(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.SpiralRotatingRadius := StrToFloatDef(EditSpiralRotatingRadius.Text, FParticleItem.SpiralRotatingRadius);
end;

procedure TParticleItemForm.EditSpiralRotatingSpeedChange(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.SpiralRotatingSpeed := StrToFloatDef(EditSpiralRotatingSpeed.Text, FParticleItem.SpiralRotatingSpeed);
end;

procedure TParticleItemForm.ComboBoxBillboardTypeChange(Sender: TObject);
begin
  if FParticleItem <> nil then
    case ComboBoxBillboardType.ItemIndex of
      1: FParticleItem.BillboardType := btBillboard;
      2: FParticleItem.BillboardType := btYOnly;
    else
      FParticleItem.BillboardType := btNone;
    end;
end;

procedure TParticleItemForm.EditWeatherStartChange(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.WeatherStart := UpDownWeatherStart.Position;
end;

procedure TParticleItemForm.EditWeatherEndChange(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.WeatherEnd := UpDownWeatherEnd.Position;
end;

procedure TParticleItemForm.EditMonthStartChange(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.MonthStart := UpDownMonthStart.Position;
end;

procedure TParticleItemForm.EditMonthEndChange(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.MonthEnd := UpDownMonthEnd.Position;
end;

procedure TParticleItemForm.EditSpeedChange(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.Speed := StrToFloatDef(EditSpeed.Text, FParticleItem.Speed);
end;

procedure TParticleItemForm.EditCountChange(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.Count := UpDownCount.Position;
end;

procedure TParticleItemForm.ButtonCreatingCubeStartClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
begin
  if FParticleItem <> nil then
  begin
    X := FParticleItem.CreatingCubeStart[0];
    Y := FParticleItem.CreatingCubeStart[1];
    Z := FParticleItem.CreatingCubeStart[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      SetVector(V, X, Y, Z);
      FParticleItem.CreatingCubeStart := V;
      UpdateData;
    end;
  end;
end;

procedure TParticleItemForm.ButtonCreatingCubeEndClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
begin
  if FParticleItem <> nil then
  begin
    X := FParticleItem.CreatingCubeEnd[0];
    Y := FParticleItem.CreatingCubeEnd[1];
    Z := FParticleItem.CreatingCubeEnd[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      SetVector(V, X, Y, Z);
      FParticleItem.CreatingCubeEnd := V;
      UpdateData;
    end;
  end;
end;

procedure TParticleItemForm.ButtonMoveDirectionClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
begin
  if FParticleItem <> nil then
  begin
    X := FParticleItem.MoveDirection[0];
    Y := FParticleItem.MoveDirection[1];
    Z := FParticleItem.MoveDirection[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      SetVector(V, X, Y, Z);
      FParticleItem.MoveDirection := V;
      UpdateData;
    end;
  end;
end;

procedure TParticleItemForm.ButtonCurrentDirectionClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
begin
  if FParticleItem <> nil then
  begin
    X := FParticleItem.CurrentDirection[0];
    Y := FParticleItem.CurrentDirection[1];
    Z := FParticleItem.CurrentDirection[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      SetVector(V, X, Y, Z);
      FParticleItem.CurrentDirection := V;
      UpdateData;
    end;
  end;
end;

procedure TParticleItemForm.EditCameraSpeedFactorChange(Sender: TObject);
begin
  if FParticleItem <> nil then
    FParticleItem.CameraSpeedFactor := StrToFloatDef(EditCameraSpeedFactor.Text, FParticleItem.CameraSpeedFactor);
end;

initialization

finalization
  ReleaseParticleItemForm;

end.
