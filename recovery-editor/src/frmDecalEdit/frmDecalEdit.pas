unit frmDecalEdit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XDecal;

type
  TFormDecalEdit = class(TForm)
    EditDecalWidth: TEdit;
    EditDecalHeight: TEdit;
    EditDecalHFPositionX: TEdit;
    EditDecalHFPositionY: TEdit;
    EditDecalTexOffsetX: TEdit;
    EditDecalTexOffsetY: TEdit;
    EditDecalScaleFactorX: TEdit;
    EditTexScaleX: TEdit;
    EditTexScaleY: TEdit;
    EditDecalTexRollAngle: TEdit;
    EditDecalEpsilon: TEdit;
    LabelDecalWidth: TLabel;
    LabelDecalHeight: TLabel;
    LabelDecalHFPositionX: TLabel;
    LabelDecalHFPositionY: TLabel;
    LabelDecalTexOffsetX: TLabel;
    LabelDecalTexOffsetY: TLabel;
    LabelDecalScaleFactorX: TLabel;
    LabelDecalScaleFactorY: TLabel;
    LabelDecalTexScaleX: TLabel;
    LabelDecalTexScaleY: TLabel;
    Label1DecalTexRollAngle: TLabel;
    LabelDecalEpsilon: TLabel;
    CheckBoxDecalSelected: TCheckBox;
    CheckBoxTexRotateEnable: TCheckBox;
    CheckBoxTexScaleEnable: TCheckBox;
    CheckBoxTexOffsetEnable: TCheckBox;
    CheckBoxTexOffsetByRotate: TCheckBox;
    EditDecalMaterialLibMaterialName: TEdit;
    LabelDecalMaterialLibMaterialName: TLabel;
    EditDecalScaleFactorY: TEdit;
    LabelSelectionColorR: TLabel;
    LabelSelectionColorG: TLabel;
    EditSelectionColorR: TEdit;
    EditSelectionColorG: TEdit;
    LabelSelectionColorB: TLabel;
    EditSelectionColorB: TEdit;
    LabelSelectionColorA: TLabel;
    EditSelectionColorA: TEdit;
    procedure EditDecalWidthChange(Sender: TObject);
    procedure EditDecalHeightChange(Sender: TObject);
    procedure EditDecalHFPositionXChange(Sender: TObject);
    procedure EditDecalHFPositionYChange(Sender: TObject);
    procedure EditDecalTexOffsetXChange(Sender: TObject);
    procedure EditDecalTexOffsetYChange(Sender: TObject);
    procedure EditDecalScaleFactorXChange(Sender: TObject);
    procedure EditDecalScaleFactorYChange(Sender: TObject);
    procedure EditTexScaleXChange(Sender: TObject);
    procedure EditTexScaleYChange(Sender: TObject);
    procedure EditDecalTexRollAngleChange(Sender: TObject);
    procedure EditDecalEpsilonChange(Sender: TObject);
    procedure EditDecalMaterialLibMaterialNameChange(Sender: TObject);
    procedure CheckBoxDecalSelectedClick(Sender: TObject);
    procedure CheckBoxTexRotateEnableClick(Sender: TObject);
    procedure CheckBoxTexScaleEnableClick(Sender: TObject);
    procedure CheckBoxTexOffsetEnableClick(Sender: TObject);
    procedure CheckBoxTexOffsetByRotateClick(Sender: TObject);
    procedure EditSelectionColorRChange(Sender: TObject);
    procedure EditSelectionColorGChange(Sender: TObject);
    procedure EditSelectionColorBChange(Sender: TObject);
    procedure EditSelectionColorAChange(Sender: TObject);
  private
    FDecal: TXDecal;
    procedure SetDecal(Value: TXDecal);
  published
    property Decal: TXDecal read FDecal write SetDecal;
  end;

function FormDecalEdit: TFormDecalEdit;
procedure ReleaseFormDecalEdit;

implementation

uses
  OSWVectorTypes;

{$R *.dfm}

var
  vFormDecalEdit: TFormDecalEdit;

function FormDecalEdit: TFormDecalEdit;
begin
  if vFormDecalEdit = nil then
    vFormDecalEdit := TFormDecalEdit.Create(nil);
  Result := vFormDecalEdit;
end;

procedure ReleaseFormDecalEdit;
begin
  if vFormDecalEdit <> nil then
  begin
    vFormDecalEdit.Free;
    vFormDecalEdit := nil;
  end;
end;

procedure TFormDecalEdit.SetDecal(Value: TXDecal);
begin
  FDecal := Value;
  if FDecal <> nil then
  begin
    EditDecalWidth.Text := FloatToStr(FDecal.Width);
    EditDecalHeight.Text := FloatToStr(FDecal.Height);
    EditDecalHFPositionX.Text := FloatToStr(FDecal.Position.X);
    EditDecalHFPositionY.Text := FloatToStr(FDecal.Position.Z);
    EditDecalTexOffsetX.Text := FloatToStr(FDecal.TexOffset[0]);
    EditDecalTexOffsetY.Text := FloatToStr(FDecal.TexOffset[1]);
    EditDecalScaleFactorX.Text := FloatToStr(FDecal.Scale[0]);
    EditDecalScaleFactorY.Text := FloatToStr(FDecal.Scale[1]);
    EditTexScaleX.Text := FloatToStr(FDecal.TexScale[0]);
    EditTexScaleY.Text := FloatToStr(FDecal.TexScale[1]);
    EditDecalTexRollAngle.Text := FloatToStr(FDecal.RollAngle);
    EditDecalEpsilon.Text := FloatToStr(FDecal.Epsilon);
    EditDecalMaterialLibMaterialName.Text := FDecal.Material.LibMaterialName;
    CheckBoxDecalSelected.Checked := FDecal.Selected;
    CheckBoxTexRotateEnable.Checked := FDecal.TexRotateEnable;
    CheckBoxTexScaleEnable.Checked := FDecal.TexScaleEnable;
    CheckBoxTexOffsetEnable.Checked := FDecal.TexOffsetEnable;
    CheckBoxTexOffsetByRotate.Checked := FDecal.TexOffsetByRotate;
    EditSelectionColorR.Text := FloatToStr(FDecal.SelectionColor[0]);
    EditSelectionColorG.Text := FloatToStr(FDecal.SelectionColor[1]);
    EditSelectionColorB.Text := FloatToStr(FDecal.SelectionColor[2]);
    EditSelectionColorA.Text := FloatToStr(FDecal.SelectionColor[3]);
  end;
end;

procedure TFormDecalEdit.EditDecalWidthChange(Sender: TObject);
begin
  if FDecal <> nil then
  begin
    FDecal.Width := StrToFloatDef(EditDecalWidth.Text, 2);
    if FDecal.Width < 2 then
      FDecal.Width := 2;
  end;
end;

procedure TFormDecalEdit.EditDecalHeightChange(Sender: TObject);
begin
  if FDecal <> nil then
  begin
    FDecal.Height := StrToFloatDef(EditDecalHeight.Text, 2);
    if FDecal.Height < 2 then
      FDecal.Height := 2;
  end;
end;

procedure TFormDecalEdit.EditDecalHFPositionXChange(Sender: TObject);
var
  P: TAffineVector;
begin
  if FDecal <> nil then
  begin
    P := FDecal.Position.AsAffineVector;
    P[0] := StrToFloatDef(EditDecalHFPositionX.Text, 0);
    FDecal.Position.AsAffineVector := P;
  end;
end;

procedure TFormDecalEdit.EditDecalHFPositionYChange(Sender: TObject);
var
  P: TAffineVector;
begin
  if FDecal <> nil then
  begin
    P := FDecal.Position.AsAffineVector;
    P[1] := StrToFloatDef(EditDecalHFPositionY.Text, 0);
    FDecal.Position.AsAffineVector := P;
  end;
end;

procedure TFormDecalEdit.EditDecalTexOffsetXChange(Sender: TObject);
var
  V: TAffineVector;
begin
  if FDecal <> nil then
  begin
    V := FDecal.TexOffset;
    V[0] := StrToFloatDef(EditDecalTexOffsetX.Text, 0);
    FDecal.TexOffset := V;
  end;
end;

procedure TFormDecalEdit.EditDecalTexOffsetYChange(Sender: TObject);
var
  V: TAffineVector;
begin
  if FDecal <> nil then
  begin
    V := FDecal.TexOffset;
    V[1] := StrToFloatDef(EditDecalTexOffsetY.Text, 0);
    FDecal.TexOffset := V;
  end;
end;

procedure TFormDecalEdit.EditDecalScaleFactorXChange(Sender: TObject);
var
  V: TAffineVector;
begin
  if FDecal <> nil then
  begin
    V := FDecal.Scale;
    V[0] := StrToFloatDef(EditDecalScaleFactorX.Text, 1);
    FDecal.ScaleFactor := V;
  end;
end;

procedure TFormDecalEdit.EditDecalScaleFactorYChange(Sender: TObject);
var
  V: TAffineVector;
begin
  if FDecal <> nil then
  begin
    V := FDecal.Scale;
    V[1] := StrToFloatDef(EditDecalScaleFactorY.Text, 1);
    FDecal.ScaleFactor := V;
  end;
end;

procedure TFormDecalEdit.EditTexScaleXChange(Sender: TObject);
var
  V: TAffineVector;
begin
  if FDecal <> nil then
  begin
    V := FDecal.Scale;
    V[0] := StrToFloatDef(EditTexScaleX.Text, 1);
    FDecal.TexScale := V;
  end;
end;

procedure TFormDecalEdit.EditTexScaleYChange(Sender: TObject);
var
  V: TAffineVector;
begin
  if FDecal <> nil then
  begin
    V := FDecal.TexScale;
    V[1] := StrToFloatDef(EditTexScaleY.Text, 1);
    FDecal.TexScale := V;
  end;
end;

procedure TFormDecalEdit.EditDecalTexRollAngleChange(Sender: TObject);
begin
  if FDecal <> nil then
    FDecal.RollAngle := StrToFloatDef(EditDecalTexRollAngle.Text, 0);
end;

procedure TFormDecalEdit.EditDecalEpsilonChange(Sender: TObject);
begin
  if FDecal <> nil then
    FDecal.Epsilon := StrToFloatDef(EditDecalEpsilon.Text, 0);
end;

procedure TFormDecalEdit.EditDecalMaterialLibMaterialNameChange(Sender: TObject);
begin
  if (FDecal <> nil) and (EditDecalMaterialLibMaterialName.Text <> '') then
    FDecal.Material.LibMaterialName := EditDecalMaterialLibMaterialName.Text;
end;

procedure TFormDecalEdit.CheckBoxDecalSelectedClick(Sender: TObject);
begin
  if FDecal <> nil then
    FDecal.Selected := CheckBoxDecalSelected.Checked;
end;

procedure TFormDecalEdit.CheckBoxTexRotateEnableClick(Sender: TObject);
begin
  if FDecal <> nil then
    FDecal.TexRotateEnable := CheckBoxTexRotateEnable.Checked;
end;

procedure TFormDecalEdit.CheckBoxTexScaleEnableClick(Sender: TObject);
begin
  if FDecal <> nil then
    FDecal.TexScaleEnable := CheckBoxTexScaleEnable.Checked;
end;

procedure TFormDecalEdit.CheckBoxTexOffsetEnableClick(Sender: TObject);
begin
  if FDecal <> nil then
    FDecal.TexOffsetEnable := CheckBoxTexOffsetEnable.Checked;
end;

procedure TFormDecalEdit.CheckBoxTexOffsetByRotateClick(Sender: TObject);
begin
  if FDecal <> nil then
    FDecal.TexOffsetByRotate := CheckBoxTexOffsetByRotate.Checked;
end;

procedure TFormDecalEdit.EditSelectionColorRChange(Sender: TObject);
var
  Color: TVector;
begin
  if FDecal <> nil then
  begin
    Color := FDecal.SelectionColor;
    Color[0] := StrToFloatDef(EditSelectionColorR.Text, 1);
    FDecal.SelectionColor := Color;
  end;
end;

procedure TFormDecalEdit.EditSelectionColorGChange(Sender: TObject);
var
  Color: TVector;
begin
  if FDecal <> nil then
  begin
    Color := FDecal.SelectionColor;
    Color[1] := StrToFloatDef(EditSelectionColorG.Text, 1);
    FDecal.SelectionColor := Color;
  end;
end;

procedure TFormDecalEdit.EditSelectionColorBChange(Sender: TObject);
var
  Color: TVector;
begin
  if FDecal <> nil then
  begin
    Color := FDecal.SelectionColor;
    Color[2] := StrToFloatDef(EditSelectionColorB.Text, 1);
    FDecal.SelectionColor := Color;
  end;
end;

procedure TFormDecalEdit.EditSelectionColorAChange(Sender: TObject);
var
  Color: TVector;
begin
  if FDecal <> nil then
  begin
    Color := FDecal.SelectionColor;
    Color[3] := StrToFloatDef(EditSelectionColorA.Text, 1);
    FDecal.SelectionColor := Color;
  end;
end;

initialization

finalization
  ReleaseFormDecalEdit;

end.
