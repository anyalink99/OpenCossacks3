unit frmWaters;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, XWater;

type
  TFormWaters = class(TForm)
    ListBoxWaters: TListBox;
    LabelWaters: TLabel;
    LabelCurrentWater: TLabel;
    ComboBoxCurrentWater: TComboBox;
    ButtonAddWater: TButton;
    ButtonRemoveWater: TButton;
    GroupBoxWater: TGroupBox;
    LabelReflectionAmount: TLabel;
    EditReflectionAmount: TEdit;
    LabelWaterAmount: TLabel;
    EditWaterAmount: TEdit;
    LabelFresnelPower: TLabel;
    EditFresnelPower: TEdit;
    LabelFresnelBias: TLabel;
    EditFresnelBias: TEdit;
    LabelhdrMultiplier: TLabel;
    EdithdrMultiplier: TEdit;
    LabelWaveFreq: TLabel;
    EditWaveFreq: TEdit;
    LabelWaveAmp: TLabel;
    EditWaveAmp: TEdit;
    LabeldistFactor: TLabel;
    EditdistFactor: TEdit;
    LabelbumpFactor: TLabel;
    EditBumpFactor: TEdit;
    LabeltexScaleS: TLabel;
    EditTexScaleS: TEdit;
    LabeltexScaleT: TLabel;
    EditTexScaleT: TEdit;
    LabelWaveDir0_X: TLabel;
    EditWaveDir0_X: TEdit;
    LabelWaveDir0_Y: TLabel;
    EditWaveDir0_Y: TEdit;
    LabelWaveDir1_X: TLabel;
    EditWaveDir1_X: TEdit;
    LabelWaveDir1_Y: TLabel;
    EditWaveDir1_Y: TEdit;
    LabelSpeed: TLabel;
    EditSpeed: TEdit;
    LabelName: TLabel;
    EditName: TEdit;
    LabelMaxDepth: TLabel;
    EditMaxDepth: TEdit;
    LabelMinDepth: TLabel;
    EditMinDepth: TEdit;
    LabelMaxAlpha: TLabel;
    EditMaxAlpha: TEdit;
    LabelMinAlpha: TLabel;
    EditMinAlpha: TEdit;
    LabelDeepColor: TLabel;
    EditDeepColor: TEdit;
    ButtonDeepColor: TButton;
    EditShallowColor: TEdit;
    LabelShallowColor: TLabel;
    ButtonShallowColor: TButton;
    LabelNormalMapLibMaterialName: TLabel;
    EditNormalMapLibMaterialName: TEdit;
    LabelDiffuseMapLibMaterialName: TLabel;
    EditDiffuseMapLibMaterialName: TEdit;
    LabelWidth: TLabel;
    EditWidth: TEdit;
    LabelHeight: TLabel;
    EditHeight: TEdit;
    LabelOffset: TLabel;
    EditOffset: TEdit;
    LabelLayerCount: TLabel;
    EditLayerCount: TEdit;
    LabelClipPlane: TLabel;
    EditClipPlane: TEdit;
    ButtonClipPlane: TButton;
    CheckBoxClipPlaneEnable: TCheckBox;
    LabelMaterialLibraryFileName: TLabel;
    EditMaterialLibraryFileName: TEdit;
    ButtonMaterialLibrary: TButton;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ButtonVP: TButton;
    ButtonFP: TButton;
    ButtonSerialize: TButton;
    ButtonCode: TButton;
    ButtonReloadShader: TButton;
    ButtonReloadLib: TButton;
    SpeedButtonStayOnTop: TSpeedButton;
    procedure FormCreate(Sender: TObject);
    procedure ButtonAddWaterClick(Sender: TObject);
    procedure ListBoxWatersClick(Sender: TObject);
    procedure ButtonRemoveWaterClick(Sender: TObject);
    procedure ComboBoxCurrentWaterChange(Sender: TObject);
    procedure ButtonMaterialLibraryClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure EditMaterialLibraryFileNameChange(Sender: TObject);
    procedure EditNameChange(Sender: TObject);
    procedure EditReflectionAmountChange(Sender: TObject);
    procedure EditWaterAmountChange(Sender: TObject);
    procedure EditFresnelPowerChange(Sender: TObject);
    procedure EditFresnelBiasChange(Sender: TObject);
    procedure EdithdrMultiplierChange(Sender: TObject);
    procedure EditWaveFreqChange(Sender: TObject);
    procedure EditWaveAmpChange(Sender: TObject);
    procedure EditdistFactorChange(Sender: TObject);
    procedure EditBumpFactorChange(Sender: TObject);
    procedure EditTexScaleSChange(Sender: TObject);
    procedure EditTexScaleTChange(Sender: TObject);
    procedure ButtonDeepColorClick(Sender: TObject);
    procedure ButtonShallowColorClick(Sender: TObject);
    procedure EditWaveDir0_XChange(Sender: TObject);
    procedure EditWaveDir0_YChange(Sender: TObject);
    procedure EditWaveDir1_XChange(Sender: TObject);
    procedure EditWaveDir1_YChange(Sender: TObject);
    procedure EditSpeedChange(Sender: TObject);
    procedure EditMaxDepthChange(Sender: TObject);
    procedure EditMinDepthChange(Sender: TObject);
    procedure EditMaxAlphaChange(Sender: TObject);
    procedure EditMinAlphaChange(Sender: TObject);
    procedure EditLayerCountChange(Sender: TObject);
    procedure EditNormalMapLibMaterialNameChange(Sender: TObject);
    procedure EditDiffuseMapLibMaterialNameChange(Sender: TObject);
    procedure EditWidthChange(Sender: TObject);
    procedure EditHeightChange(Sender: TObject);
    procedure EditOffsetChange(Sender: TObject);
    procedure ButtonClipPlaneClick(Sender: TObject);
    procedure CheckBoxClipPlaneEnableClick(Sender: TObject);
    procedure ButtonVPClick(Sender: TObject);
    procedure ButtonFPClick(Sender: TObject);
    procedure ButtonSerializeClick(Sender: TObject);
    procedure ButtonCodeClick(Sender: TObject);
    procedure ButtonReloadShaderClick(Sender: TObject);
    procedure ButtonReloadLibClick(Sender: TObject);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
  private
    FWaterManager: TXWaterManager;
    procedure SetWaterManager(Value: TXWaterManager);
    function GetCurrentWater: TXWaterItem;
    procedure SetCurrentWater(Value: TXWaterItem);
    function GetCurrentWaterIndex: Integer;
    procedure SetCurrentWaterIndex(Value: Integer);
    procedure ResetGroupBoxWater;
    procedure ResetWaterManager;
    procedure FillGroupBoxWater;
    procedure FillWaterManager;
    procedure EnableGroupBoxWater;
    procedure EnableWaterManager;
    procedure DisableGroupBoxWater;
    procedure DisableWaterManager;
    function CurrentWaterEdit: TXWaterItem;
    procedure DoSerializeApply(Sender: TObject);
  published
    property WaterManager: TXWaterManager read FWaterManager write SetWaterManager;
    property CurrentWater: TXWaterItem read GetCurrentWater write SetCurrentWater;
    property CurrentWaterIndex: Integer read GetCurrentWaterIndex write SetCurrentWaterIndex;
  end;

var
  vFormWaters: TFormWaters;

function FormWaters: TFormWaters;
procedure ReleaseFormWaters;

implementation

uses
  frmTools, frmOSWMaterialLibrary, OSWVectorTypes, frmColorEditor, OSWGeometry, FVectorEditor, OSWSerializer,
  frmMemoEditor, frmCustomShader, XLightShader, XProject;

{$R *.dfm}

function FormWaters: TFormWaters;
begin
  if not Assigned(vFormWaters) then
    vFormWaters := TFormWaters.Create(nil);
  Result := vFormWaters;
end;

procedure ReleaseFormWaters;
begin
  if Assigned(vFormWaters) then
  begin
    vFormWaters.Free;
    vFormWaters := nil;
  end;
end;

procedure TFormWaters.FormCreate(Sender: TObject);
begin
  FWaterManager := nil;
  ResetGroupBoxWater;
  ResetWaterManager;
  DisableGroupBoxWater;
  DisableWaterManager;
end;

procedure TFormWaters.SetWaterManager(Value: TXWaterManager);
begin
  ResetGroupBoxWater;
  ResetWaterManager;
  DisableGroupBoxWater;
  DisableWaterManager;
  FWaterManager := Value;
  if Assigned(FWaterManager) then
  begin
    FillWaterManager;
    EnableWaterManager;
  end;
end;

function TFormWaters.GetCurrentWater: TXWaterItem;
begin
  if Assigned(FWaterManager) then
    Result := FWaterManager.CurrentWater
  else
    Result := nil;
end;

procedure TFormWaters.SetCurrentWater(Value: TXWaterItem);
begin
  if Assigned(FWaterManager) then
    CurrentWaterIndex := FWaterManager.Collection.IndexOf(Value);
end;

function TFormWaters.GetCurrentWaterIndex: Integer;
begin
  if Assigned(FWaterManager) then
    Result := FWaterManager.CurrentWaterIndex
  else
    Result := -1;
end;

procedure TFormWaters.SetCurrentWaterIndex(Value: Integer);
begin
  if Assigned(FWaterManager) and (FWaterManager.Collection.Get(Value) <> nil) then
  begin
    FWaterManager.CurrentWaterIndex := Value;
    TXFrmTools.SetValue(ComboBoxCurrentWater, Value);
  end
  else
    TXFrmTools.SetValue(ComboBoxCurrentWater, -1);
end;

procedure TFormWaters.ResetGroupBoxWater;
begin
  TXFrmTools.SetValue(EditName, '');
  TXFrmTools.SetValue(EditReflectionAmount, '');
  TXFrmTools.SetValue(EditWaterAmount, '');
  TXFrmTools.SetValue(EditFresnelPower, '');
  TXFrmTools.SetValue(EditFresnelBias, '');
  TXFrmTools.SetValue(EdithdrMultiplier, '');
  TXFrmTools.SetValue(EditWaveFreq, '');
  TXFrmTools.SetValue(EditWaveAmp, '');
  TXFrmTools.SetValue(EditdistFactor, '');
  TXFrmTools.SetValue(EditBumpFactor, '');
  TXFrmTools.SetValue(EditTexScaleS, '');
  TXFrmTools.SetValue(EditTexScaleT, '');
  TXFrmTools.SetValue(EditWaveDir0_X, '');
  TXFrmTools.SetValue(EditWaveDir0_Y, '');
  TXFrmTools.SetValue(EditWaveDir1_X, '');
  TXFrmTools.SetValue(EditWaveDir1_Y, '');
  TXFrmTools.SetValue(EditSpeed, '');
  TXFrmTools.SetValue(EditName, '');
  TXFrmTools.SetValue(EditMaxDepth, '');
  TXFrmTools.SetValue(EditMinDepth, '');
  TXFrmTools.SetValue(EditMaxAlpha, '');
  TXFrmTools.SetValue(EditMinAlpha, '');
  TXFrmTools.SetValue(EditDeepColor, '');
  TXFrmTools.SetValue(EditShallowColor, '');
  TXFrmTools.SetValue(EditNormalMapLibMaterialName, '');
  TXFrmTools.SetValue(EditDiffuseMapLibMaterialName, '');
  TXFrmTools.SetValue(EditWidth, '');
  TXFrmTools.SetValue(EditHeight, '');
  TXFrmTools.SetValue(EditOffset, '');
  TXFrmTools.SetValue(EditLayerCount, '');
  TXFrmTools.SetValue(EditClipPlane, '');
  TXFrmTools.SetValue(CheckBoxClipPlaneEnable, False);
end;

procedure TFormWaters.ResetWaterManager;
begin
  ListBoxWaters.Clear;
  ComboBoxCurrentWater.Clear;
  TXFrmTools.SetValue(EditMaterialLibraryFileName, '');
end;

procedure TFormWaters.FillGroupBoxWater;
begin
  if CurrentWaterEdit <> nil then
  begin
    TXFrmTools.SetValue(EditName, CurrentWaterEdit.Name);
    TXFrmTools.SetValue(EditReflectionAmount, FloatToStr(CurrentWaterEdit.ReflectionAmount));
    TXFrmTools.SetValue(EditWaterAmount, FloatToStr(CurrentWaterEdit.WaterAmount));
    TXFrmTools.SetValue(EditFresnelPower, FloatToStr(CurrentWaterEdit.FresnelPower));
    TXFrmTools.SetValue(EditFresnelBias, FloatToStr(CurrentWaterEdit.FresnelBias));
    TXFrmTools.SetValue(EdithdrMultiplier, FloatToStr(CurrentWaterEdit.HDRMultiplier));
    TXFrmTools.SetValue(EditWaveFreq, FloatToStr(CurrentWaterEdit.WaveFreq));
    TXFrmTools.SetValue(EditWaveAmp, FloatToStr(CurrentWaterEdit.WaveAmp));
    TXFrmTools.SetValue(EditdistFactor, FloatToStr(CurrentWaterEdit.DistFactor));
    TXFrmTools.SetValue(EditBumpFactor, FloatToStr(CurrentWaterEdit.BumpFactor));
    TXFrmTools.SetValue(EditTexScaleS, FloatToStr(CurrentWaterEdit.TexScaleS));
    TXFrmTools.SetValue(EditTexScaleT, FloatToStr(CurrentWaterEdit.TexScaleT));
    TXFrmTools.SetValue(EditWaveDir0_X, FloatToStr(CurrentWaterEdit.WaveDir0[0]));
    TXFrmTools.SetValue(EditWaveDir0_Y, FloatToStr(CurrentWaterEdit.WaveDir0[1]));
    TXFrmTools.SetValue(EditWaveDir1_X, FloatToStr(CurrentWaterEdit.WaveDir1[0]));
    TXFrmTools.SetValue(EditWaveDir1_Y, FloatToStr(CurrentWaterEdit.WaveDir1[1]));
    TXFrmTools.SetValue(EditSpeed, FloatToStr(CurrentWaterEdit.Speed));
    TXFrmTools.SetValue(EditName, CurrentWaterEdit.Name);
    TXFrmTools.SetValue(EditMaxDepth, FloatToStr(CurrentWaterEdit.MaxDepth));
    TXFrmTools.SetValue(EditMinDepth, FloatToStr(CurrentWaterEdit.MinDepth));
    TXFrmTools.SetValue(EditMaxAlpha, FloatToStr(CurrentWaterEdit.MaxAlpha));
    TXFrmTools.SetValue(EditMinAlpha, FloatToStr(CurrentWaterEdit.MinAlpha));
    TXFrmTools.SetValue(EditDeepColor,
      Format('(%g; %g; %g; %g)',
        [CurrentWaterEdit.DeepColor[0], CurrentWaterEdit.DeepColor[1], CurrentWaterEdit.DeepColor[2],
          CurrentWaterEdit.DeepColor[3]]));
    TXFrmTools.SetValue(EditShallowColor,
      Format('(%g; %g; %g; %g)',
        [CurrentWaterEdit.ShallowColor[0], CurrentWaterEdit.ShallowColor[1], CurrentWaterEdit.ShallowColor[2],
          CurrentWaterEdit.ShallowColor[3]]));
    TXFrmTools.SetValue(EditNormalMapLibMaterialName, CurrentWaterEdit.NormalMapLibMaterialName);
    TXFrmTools.SetValue(EditDiffuseMapLibMaterialName, CurrentWaterEdit.DiffuseMapLibMaterialName);
    TXFrmTools.SetValue(EditWidth, FloatToStr(CurrentWaterEdit.Width));
    TXFrmTools.SetValue(EditHeight, FloatToStr(CurrentWaterEdit.Height));
    TXFrmTools.SetValue(EditOffset, FloatToStr(CurrentWaterEdit.Offset));
    TXFrmTools.SetValue(EditLayerCount, IntToStr(CurrentWaterEdit.LayerCount));
  end;
end;

procedure TFormWaters.FillWaterManager;
var
  I: Integer;
begin
  if Assigned(FWaterManager) then
  begin
    for I := 0 to FWaterManager.Collection.Count - 1 do
    begin
      ListBoxWaters.Items.Add(FWaterManager.Collection.Get(I).Name);
      ComboBoxCurrentWater.Items.Add(FWaterManager.Collection.Get(I).Name);
    end;
    ComboBoxCurrentWater.ItemIndex := CurrentWaterIndex;
    TXFrmTools.SetValue(EditMaterialLibraryFileName, FWaterManager.Collection.MaterialLibraryFileName);
  end;
end;

procedure TFormWaters.EnableGroupBoxWater;
begin
  GroupBoxWater.Enabled := True;
end;

procedure TFormWaters.EnableWaterManager;
begin
  ListBoxWaters.Enabled := True;
  ButtonAddWater.Enabled := True;
  ButtonRemoveWater.Enabled := False;
  ComboBoxCurrentWater.Enabled := True;
  EditMaterialLibraryFileName.Enabled := True;
  ButtonMaterialLibrary.Enabled := True;
  ButtonOpen.Enabled := True;
  ButtonSave.Enabled := True;
end;

procedure TFormWaters.DisableGroupBoxWater;
begin
  GroupBoxWater.Enabled := False;
end;

procedure TFormWaters.DisableWaterManager;
begin
  ListBoxWaters.Enabled := False;
  ButtonAddWater.Enabled := False;
  ButtonRemoveWater.Enabled := False;
  ComboBoxCurrentWater.Enabled := False;
  EditMaterialLibraryFileName.Enabled := False;
  ButtonMaterialLibrary.Enabled := False;
  ButtonOpen.Enabled := False;
  ButtonSave.Enabled := False;
end;

function TFormWaters.CurrentWaterEdit: TXWaterItem;
begin
  if Assigned(FWaterManager) then
    Result := FWaterManager.Collection.Get(ListBoxWaters.ItemIndex)
  else
    Result := nil;
end;

procedure TFormWaters.ButtonAddWaterClick(Sender: TObject);
var
  S: string;
begin
  if Assigned(FWaterManager) then
  begin
    S := 'Water' + IntToStr(FWaterManager.Collection.Count);
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FWaterManager.Collection.Add;
      FWaterManager.Collection.Get(FWaterManager.Collection.Count - 1).Name := S;
      ResetWaterManager;
      FillWaterManager;
    end;
  end;
end;

procedure TFormWaters.ListBoxWatersClick(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    ResetGroupBoxWater;
    EnableGroupBoxWater;
    FillGroupBoxWater;
    ButtonRemoveWater.Enabled := True;
  end
  else
  begin
    ResetGroupBoxWater;
    DisableGroupBoxWater;
    ButtonRemoveWater.Enabled := False;
  end;
end;

procedure TFormWaters.ButtonRemoveWaterClick(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    FWaterManager.Collection.Remove(CurrentWaterEdit);
    ResetGroupBoxWater;
    DisableGroupBoxWater;
    ResetWaterManager;
    FillWaterManager;
  end;
end;

procedure TFormWaters.ComboBoxCurrentWaterChange(Sender: TObject);
begin
  CurrentWaterIndex := ComboBoxCurrentWater.ItemIndex;
end;

procedure TFormWaters.ButtonMaterialLibraryClick(Sender: TObject);
begin
  if Assigned(FWaterManager) then
  begin
    FormOSWMaterialLibrary.ClassMaterialLibrary := FWaterManager.Collection.Materials;
    FormOSWMaterialLibrary.ShowModal;
  end;
end;

procedure TFormWaters.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(FWaterManager) and OpenDialog.Execute then
  begin
    FWaterManager.LoadFromFile(OpenDialog.FileName);
    WaterManager := FWaterManager;
  end;
end;

procedure TFormWaters.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(FWaterManager) and SaveDialog.Execute then
    FWaterManager.SaveToFile(SaveDialog.FileName);
end;

procedure TFormWaters.EditMaterialLibraryFileNameChange(Sender: TObject);
begin
  if Assigned(FWaterManager) then
    FWaterManager.Collection.MaterialLibraryFileName := EditMaterialLibraryFileName.Text;
end;

procedure TFormWaters.EditNameChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.Name := EditName.Text;
    ListBoxWaters.Items[FWaterManager.Collection.IndexOf(CurrentWaterEdit)] := CurrentWaterEdit.Name;
  end;
end;

procedure TFormWaters.EditReflectionAmountChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.ReflectionAmount := StrToFloatDef(EditReflectionAmount.Text, 0.4);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditWaterAmountChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.WaterAmount := StrToFloatDef(EditWaterAmount.Text, 0.3);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditFresnelPowerChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.FresnelPower := StrToFloatDef(EditFresnelPower.Text, 4);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditFresnelBiasChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.FresnelBias := StrToFloatDef(EditFresnelBias.Text, 0.1);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EdithdrMultiplierChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.HDRMultiplier := StrToFloatDef(EdithdrMultiplier.Text, 0.5);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditWaveFreqChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.WaveFreq := StrToFloatDef(EditWaveFreq.Text, 1);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditWaveAmpChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.WaveAmp := StrToFloatDef(EditWaveAmp.Text, 0.05);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditdistFactorChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.DistFactor := StrToFloatDef(EditdistFactor.Text, 2);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditBumpFactorChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.BumpFactor := StrToFloatDef(EditBumpFactor.Text, 0.02);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditTexScaleSChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.TexScaleS := StrToFloatDef(EditTexScaleS.Text, 0.4);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditTexScaleTChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.TexScaleT := StrToFloatDef(EditTexScaleT.Text, 0.8);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.ButtonDeepColorClick(Sender: TObject);
var
  Color: TVector4f;
begin
  if CurrentWaterEdit <> nil then
  begin
    Color := CurrentWaterEdit.DeepColor;
    ColorEditorForm.Execute(Color);
    CurrentWaterEdit.DeepColor := Color;
    TXFrmTools.SetValue(EditDeepColor,
      Format('(%g; %g; %g; %g)',
        [CurrentWaterEdit.DeepColor[0], CurrentWaterEdit.DeepColor[1], CurrentWaterEdit.DeepColor[2],
          CurrentWaterEdit.DeepColor[3]]));
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.ButtonShallowColorClick(Sender: TObject);
var
  Color: TVector4f;
begin
  if CurrentWaterEdit <> nil then
  begin
    Color := CurrentWaterEdit.ShallowColor;
    ColorEditorForm.Execute(Color);
    CurrentWaterEdit.ShallowColor := Color;
    TXFrmTools.SetValue(EditShallowColor,
      Format('(%g; %g; %g; %g)',
        [CurrentWaterEdit.ShallowColor[0], CurrentWaterEdit.ShallowColor[1], CurrentWaterEdit.ShallowColor[2],
          CurrentWaterEdit.ShallowColor[3]]));
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditWaveDir0_XChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.WaveDir0 := Vector2FMake(StrToFloatDef(EditWaveDir0_X.Text, -1), CurrentWaterEdit.WaveDir0[1]);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditWaveDir0_YChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.WaveDir0 := Vector2FMake(CurrentWaterEdit.WaveDir0[0], StrToFloatDef(EditWaveDir0_Y.Text, 0));
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditWaveDir1_XChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.WaveDir1 := Vector2FMake(StrToFloatDef(EditWaveDir1_X.Text, -0.7), CurrentWaterEdit.WaveDir1[1]);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditWaveDir1_YChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.WaveDir1 := Vector2FMake(CurrentWaterEdit.WaveDir1[0], StrToFloatDef(EditWaveDir1_Y.Text, 0.7));
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditSpeedChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.Speed := StrToFloatDef(EditSpeed.Text, 1);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditMaxDepthChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.MaxDepth := StrToFloatDef(EditMaxDepth.Text, 1);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditMinDepthChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.MinDepth := StrToFloatDef(EditMinDepth.Text, 0);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditMaxAlphaChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.MaxAlpha := StrToFloatDef(EditMaxAlpha.Text, 1);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditMinAlphaChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.MinAlpha := StrToFloatDef(EditMinAlpha.Text, 0);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditLayerCountChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.LayerCount := StrToIntDef(EditLayerCount.Text, 1);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditNormalMapLibMaterialNameChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.NormalMapLibMaterialName := EditNormalMapLibMaterialName.Text;
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditDiffuseMapLibMaterialNameChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.DiffuseMapLibMaterialName := EditDiffuseMapLibMaterialName.Text;
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditWidthChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.Width := StrToFloatDef(EditWidth.Text, 1);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditHeightChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.Height := StrToFloatDef(EditHeight.Text, 1);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.EditOffsetChange(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CurrentWaterEdit.Offset := StrToFloatDef(EditOffset.Text, 0.5);
    if CurrentWaterEdit = CurrentWater then
      FWaterManager.CurrentWater := CurrentWater;
  end;
end;

procedure TFormWaters.ButtonClipPlaneClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if (CurrentWaterEdit <> nil) and VectorEditorForm.Execute(X, Y, Z) then
  begin
  end;
end;

procedure TFormWaters.CheckBoxClipPlaneEnableClick(Sender: TObject);
begin
  if (CurrentWaterEdit <> nil) and (CurrentWaterEdit = CurrentWater) then
    FWaterManager.CurrentWater := CurrentWater;
end;

procedure TFormWaters.ButtonVPClick(Sender: TObject);
begin
  if Assigned(FWaterManager) and OpenDialog.Execute then
    FWaterManager.Shader.LoadVertexProgram(OpenDialog.FileName);
end;

procedure TFormWaters.ButtonFPClick(Sender: TObject);
begin
  if Assigned(FWaterManager) and OpenDialog.Execute then
    FWaterManager.Shader.LoadFragmentProgram(OpenDialog.FileName);
end;

procedure TFormWaters.DoSerializeApply(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
begin
  if CurrentWaterEdit <> nil then
  begin
    Stream := TStringStream.Create('');
    Stream.WriteString(MemoEditor.Text);
    Parser := TOSWParserEx.Create;
    Stream.Seek(0, soBeginning);
    Parser.LoadFromStream(Stream);
    Section := Parser.Section[0];
    CurrentWaterEdit.FromParserStruct(Section);
    Parser.Free;
    Stream.Free;
    CurrentWater := CurrentWaterEdit;
  end;
  MemoEditor.Text := '';
  MemoEditor.OnApply := nil;
  MemoEditor.OnEnter := nil;
  MemoEditor.OnExit := nil;
  MemoEditor.Hide;
end;

procedure TFormWaters.ButtonSerializeClick(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
begin
  if CurrentWaterEdit <> nil then
  begin
    Stream := TStringStream.Create('');
    Parser := TOSWParserEx.Create;
    Section := Parser.AddSection(nil, '', '', '');
    CurrentWaterEdit.ToParserStruct(Section);
    Parser.SaveToStream(Stream);
    MemoEditor.Text := Stream.DataString;
    MemoEditor.OnApply := DoSerializeApply;
    MemoEditor.Show;
    Parser.Free;
    Stream.Free;
  end;
end;

procedure TFormWaters.ButtonCodeClick(Sender: TObject);
begin
  if CurrentWaterEdit <> nil then
  begin
    CustomShaderForm.Caption := 'WaterShader - ' + CurrentWaterEdit.Name;
    if CurrentWaterEdit.CustomEnable and
      TXLightShader(FWaterManager.Shader.LightShader).IsExistShaderByID(CurrentWaterEdit.CustomShaderID) then
    begin
      CustomShaderForm.CustomShader :=
        TXLightShader(FWaterManager.Shader.LightShader).GetShaderByID(CurrentWaterEdit.CustomShaderID);
      CustomShaderForm.LightShader := TXLightShader(FWaterManager.Shader.LightShader);
    end
    else
      CustomShaderForm.SetCodeProgram(FWaterManager.Shader.GenerateVPProgram, FWaterManager.Shader.GenerateFPProgram);
    CustomShaderForm.ShowModal;
    if not CurrentWaterEdit.CustomEnable then
    begin
      FWaterManager.Shader.vpCode := CustomShaderForm.CustomShader.VertexProgram;
      FWaterManager.Shader.fpCode := CustomShaderForm.CustomShader.FragmentProgram;
    end;
  end;
end;

procedure TFormWaters.ButtonReloadShaderClick(Sender: TObject);
begin
  if Assigned(FWaterManager) then
  begin
    FWaterManager.Shader.LoadVertexProgram(FWaterManager.Collection.VertexProgramFileName);
    FWaterManager.Shader.LoadFragmentProgram(FWaterManager.Collection.FragmentProgramFileName);
  end;
end;

procedure TFormWaters.ButtonReloadLibClick(Sender: TObject);
var
  Index: Integer;
begin
  if Assigned(FWaterManager) then
  begin
    Index := CurrentWaterIndex;
    FWaterManager.Collection.LoadFromFile(gProject.Resource.DirPath + gProject.Resource.WaterLibraryFileName);
    WaterManager := FWaterManager;
    CurrentWaterIndex := Index;
  end;
end;

procedure TFormWaters.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then
    FormStyle := fsStayOnTop
  else
    FormStyle := fsNormal;
end;

initialization

finalization
  ReleaseFormWaters;

end.
