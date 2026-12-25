unit frmDOFShader;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, XPHDR;

type
  TDOFShaderForm = class(TForm)
    LabelFocalLength: TLabel;
    LabelFocalDNear: TLabel;
    LabelFocalDFar: TLabel;
    CheckBoxDOFEnable: TCheckBox;
    EditFocalLength: TEdit;
    EditFocalDNear: TEdit;
    EditFocalDFar: TEdit;
    CheckBoxSSAOEnable: TCheckBox;
    LabelSSAOCap: TLabel;
    EditSSAOCap: TEdit;
    LabelSSAOMultiplier: TLabel;
    EditSSAOMultiplier: TEdit;
    LabelSSAORange: TLabel;
    EditSSAORange: TEdit;
    LabelSSAODepthTolerance: TLabel;
    EditSSAODepthTolerance: TEdit;
    LabelSSAODepthMul: TLabel;
    EditSSAODepthMul: TEdit;
    LabelSSAOToneHDRIntMul: TLabel;
    EditSSAOToneHDRIntMul: TEdit;
    EditSSAOColor: TEdit;
    SpeedButtonSSAOColor: TSpeedButton;
    LabelSSAOColor: TLabel;
    CheckBoxFXAAEnable: TCheckBox;
    procedure CheckBoxDOFEnableClick(Sender: TObject);
    procedure EditFocalLengthChange(Sender: TObject);
    procedure EditFocalDNearChange(Sender: TObject);
    procedure EditFocalDFarChange(Sender: TObject);
    procedure EditFloatKeyPress(Sender: TObject; var Key: Char);
    procedure EditSSAOCapChange(Sender: TObject);
    procedure EditSSAOMultiplierChange(Sender: TObject);
    procedure EditSSAORangeChange(Sender: TObject);
    procedure EditSSAODepthToleranceChange(Sender: TObject);
    procedure CheckBoxSSAOEnableClick(Sender: TObject);
    procedure EditSSAODepthMulChange(Sender: TObject);
    procedure EditSSAOToneHDRIntMulChange(Sender: TObject);
    procedure SpeedButtonSSAOColorClick(Sender: TObject);
    procedure CheckBoxFXAAEnableClick(Sender: TObject);
  private
    FPHDR: TXPHDRCollection;
    FEditingPHDRItem: TXPHDRItem;
    FActivePHDRItem: TXPHDRItem;
    procedure SetEditingPHDRItem(Value: TXPHDRItem);
    procedure UpdateData;
  public
    property EditingPHDRItem: TXPHDRItem read FEditingPHDRItem write SetEditingPHDRItem;
    property PHDR: TXPHDRCollection read FPHDR write FPHDR;
    property ActivePHDRItem: TXPHDRItem read FActivePHDRItem write FActivePHDRItem;
  end;

var
  vDOFShaderForm: TDOFShaderForm;

function DOFShaderForm: TDOFShaderForm;
procedure ReleaseDOFShaderForm;

implementation

uses
  frmTools, FVectorEditor, OSWGeometry;

{$R *.dfm}

procedure ReleaseDOFShaderForm;
begin
  if Assigned(vDOFShaderForm) then
  begin
    vDOFShaderForm.Free;
    vDOFShaderForm := nil;
  end;
end;

function DOFShaderForm: TDOFShaderForm;
begin
  if not Assigned(vDOFShaderForm) then
    vDOFShaderForm := TDOFShaderForm.Create(nil);
  Result := vDOFShaderForm;
end;

procedure TDOFShaderForm.SetEditingPHDRItem(Value: TXPHDRItem);
begin
  FEditingPHDRItem := Value;
  UpdateData;
end;

procedure TDOFShaderForm.UpdateData;
begin
  if Assigned(FEditingPHDRItem) then
  begin
    EditFocalLength.Text := FloatToStr(FEditingPHDRItem.FocalLength);
    EditFocalDNear.Text := FloatToStr(FEditingPHDRItem.FocalDNear);
    EditFocalDFar.Text := FloatToStr(FEditingPHDRItem.FocalDFar);
    CheckBoxDOFEnable.Checked := FEditingPHDRItem.DOFEnable;
    EditSSAODepthMul.Text := FloatToStr(FEditingPHDRItem.SSAODepthMul);
    EditSSAODepthTolerance.Text := FloatToStr(FEditingPHDRItem.SSAODepthTolerance);
    EditSSAOCap.Text := FloatToStr(FEditingPHDRItem.SSAOCap);
    EditSSAOMultiplier.Text := FloatToStr(FEditingPHDRItem.SSAOMultiplier);
    EditSSAORange.Text := FloatToStr(FEditingPHDRItem.SSAORange);
    EditSSAOToneHDRIntMul.Text := FloatToStr(FEditingPHDRItem.SSAOToneHDRIntMul);
    TXFrmTools.SetValue(EditSSAOColor, Format('(%g; %g; %g)', [FEditingPHDRItem.SSAOColor[0], FEditingPHDRItem.SSAOColor[1], FEditingPHDRItem.SSAOColor[2]]));
    CheckBoxSSAOEnable.Checked := FEditingPHDRItem.SSAOEnable;
    CheckBoxFXAAEnable.Checked := FEditingPHDRItem.FXAAEnable;
  end;
end;

procedure TDOFShaderForm.CheckBoxDOFEnableClick(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.DOFEnable := CheckBoxDOFEnable.Checked;
    if (FActivePHDRItem = FEditingPHDRItem) and Assigned(FPHDR) then
      FPHDR.ResetShaders;
  end;
end;

procedure TDOFShaderForm.EditFocalLengthChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.FocalLength := StrToFloatDef(EditFocalLength.Text, 1);
    if (FActivePHDRItem = FEditingPHDRItem) and Assigned(FPHDR) then
      FPHDR.ResetShaders;
  end;
end;

procedure TDOFShaderForm.EditFocalDNearChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.FocalDNear := StrToFloatDef(EditFocalDNear.Text, 0);
    if (FActivePHDRItem = FEditingPHDRItem) and Assigned(FPHDR) then
      FPHDR.ResetShaders;
  end;
end;

procedure TDOFShaderForm.EditFocalDFarChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.FocalDFar := StrToFloatDef(EditFocalDFar.Text, 0);
    if (FActivePHDRItem = FEditingPHDRItem) and Assigned(FPHDR) then
      FPHDR.ResetShaders;
  end;
end;

procedure TDOFShaderForm.EditFloatKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.'] then
    Key := DecimalSeparator;
end;

procedure TDOFShaderForm.EditSSAOCapChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.SSAOCap := StrToFloatDef(EditSSAOCap.Text, 1);
    if (FActivePHDRItem = FEditingPHDRItem) and Assigned(FPHDR) then
      FPHDR.ResetShaders;
  end;
end;

procedure TDOFShaderForm.EditSSAOMultiplierChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.SSAOMultiplier := StrToFloatDef(EditSSAOMultiplier.Text, 500);
    if (FActivePHDRItem = FEditingPHDRItem) and Assigned(FPHDR) then
      FPHDR.ResetShaders;
  end;
end;

procedure TDOFShaderForm.EditSSAORangeChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.SSAORange := StrToFloatDef(EditSSAORange.Text, 20);
    if (FActivePHDRItem = FEditingPHDRItem) and Assigned(FPHDR) then
      FPHDR.ResetShaders;
  end;
end;

procedure TDOFShaderForm.EditSSAODepthMulChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.SSAODepthMul := StrToFloatDef(EditSSAODepthMul.Text, 0.25);
    if (FActivePHDRItem = FEditingPHDRItem) and Assigned(FPHDR) then
      FPHDR.ResetShaders;
  end;
end;

procedure TDOFShaderForm.EditSSAODepthToleranceChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.SSAODepthTolerance := StrToFloatDef(EditSSAODepthTolerance.Text, 0);
    if (FActivePHDRItem = FEditingPHDRItem) and Assigned(FPHDR) then
      FPHDR.ResetShaders;
  end;
end;

procedure TDOFShaderForm.EditSSAOToneHDRIntMulChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.SSAOToneHDRIntMul := StrToFloatDef(EditSSAOToneHDRIntMul.Text, 1.2);
    if (FActivePHDRItem = FEditingPHDRItem) and Assigned(FPHDR) then
      FPHDR.ResetShaders;
  end;
end;

procedure TDOFShaderForm.SpeedButtonSSAOColorClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if Assigned(FEditingPHDRItem) then
  begin
    X := FEditingPHDRItem.SSAOColor[0];
    Y := FEditingPHDRItem.SSAOColor[1];
    Z := FEditingPHDRItem.SSAOColor[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FEditingPHDRItem.SSAOColor := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditSSAOColor, Format('(%g; %g; %g)', [FEditingPHDRItem.SSAOColor[0], FEditingPHDRItem.SSAOColor[1], FEditingPHDRItem.SSAOColor[2]]));
      if (FActivePHDRItem = FEditingPHDRItem) and Assigned(FPHDR) then
        FPHDR.ResetShaders;
    end;
  end;
end;

procedure TDOFShaderForm.CheckBoxSSAOEnableClick(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.SSAOEnable := CheckBoxSSAOEnable.Checked;
    if (FActivePHDRItem = FEditingPHDRItem) and Assigned(FPHDR) then
      FPHDR.ResetShaders;
  end;
end;

procedure TDOFShaderForm.CheckBoxFXAAEnableClick(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.FXAAEnable := CheckBoxFXAAEnable.Checked;
    if (FActivePHDRItem = FEditingPHDRItem) and Assigned(FPHDR) then
      FPHDR.ResetShaders;
  end;
end;

initialization

finalization
  ReleaseDOFShaderForm;

end.
