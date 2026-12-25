unit frmDecalEdit;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TFormDecalEdit.EditDecalWidthChange(Sender: TObject); {@0062C120}
begin
end;

procedure TFormDecalEdit.EditDecalHeightChange(Sender: TObject); {@0062C1BC}
begin
end;

procedure TFormDecalEdit.EditDecalHFPositionXChange(Sender: TObject); {@0062C258}
begin
end;

procedure TFormDecalEdit.EditDecalHFPositionYChange(Sender: TObject); {@0062C2E0}
begin
end;

procedure TFormDecalEdit.EditDecalTexOffsetXChange(Sender: TObject); {@0062C368}
begin
end;

procedure TFormDecalEdit.EditDecalTexOffsetYChange(Sender: TObject); {@0062C40C}
begin
end;

procedure TFormDecalEdit.EditDecalScaleFactorXChange(Sender: TObject); {@0062C4B0}
begin
end;

procedure TFormDecalEdit.EditDecalScaleFactorYChange(Sender: TObject); {@0062C548}
begin
end;

procedure TFormDecalEdit.EditTexScaleXChange(Sender: TObject); {@0062C5E0}
begin
end;

procedure TFormDecalEdit.EditTexScaleYChange(Sender: TObject); {@0062C68C}
begin
end;

procedure TFormDecalEdit.EditDecalTexRollAngleChange(Sender: TObject); {@0062C738}
begin
end;

procedure TFormDecalEdit.EditDecalEpsilonChange(Sender: TObject); {@0062C7A8}
begin
end;

procedure TFormDecalEdit.EditDecalMaterialLibMaterialNameChange(Sender: TObject); {@0062C818}
begin
end;

procedure TFormDecalEdit.CheckBoxDecalSelectedClick(Sender: TObject); {@0062C898}
begin
end;

procedure TFormDecalEdit.CheckBoxTexRotateEnableClick(Sender: TObject); {@0062C8C0}
begin
end;

procedure TFormDecalEdit.CheckBoxTexScaleEnableClick(Sender: TObject); {@0062C8E8}
begin
end;

procedure TFormDecalEdit.CheckBoxTexOffsetEnableClick(Sender: TObject); {@0062C910}
begin
end;

procedure TFormDecalEdit.CheckBoxTexOffsetByRotateClick(Sender: TObject); {@0062C938}
begin
end;

procedure TFormDecalEdit.EditSelectionColorRChange(Sender: TObject); {@0062C960}
begin
end;

procedure TFormDecalEdit.EditSelectionColorGChange(Sender: TObject); {@0062C9F4}
begin
end;

procedure TFormDecalEdit.EditSelectionColorBChange(Sender: TObject); {@0062CA88}
begin
end;

procedure TFormDecalEdit.EditSelectionColorAChange(Sender: TObject); {@0062CB1C}
begin
end;

procedure TFormDecalEdit.SetDecal(Value: TXDecal); {@0062BDA0}
begin
end;

function FormDecalEdit: TFormDecalEdit; {@0062BD60}
begin
end;

procedure ReleaseFormDecalEdit; {@0062BD84}
begin
end;

end.
