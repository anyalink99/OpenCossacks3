unit frmDOFShader;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TDOFShaderForm.CheckBoxDOFEnableClick(Sender: TObject); {@0072AE54}
begin
end;

procedure TDOFShaderForm.EditFocalLengthChange(Sender: TObject); {@0072AE9C}
begin
end;

procedure TDOFShaderForm.EditFocalDNearChange(Sender: TObject); {@0072AF2C}
begin
end;

procedure TDOFShaderForm.EditFocalDFarChange(Sender: TObject); {@0072AFB4}
begin
end;

procedure TDOFShaderForm.EditFloatKeyPress(Sender: TObject; var Key: Char); {@0072B03C}
begin
end;

procedure TDOFShaderForm.EditSSAOCapChange(Sender: TObject); {@0072B050}
begin
end;

procedure TDOFShaderForm.EditSSAOMultiplierChange(Sender: TObject); {@0072B0E4}
begin
end;

procedure TDOFShaderForm.EditSSAORangeChange(Sender: TObject); {@0072B178}
begin
end;

procedure TDOFShaderForm.EditSSAODepthToleranceChange(Sender: TObject); {@0072B2A0}
begin
end;

procedure TDOFShaderForm.CheckBoxSSAOEnableClick(Sender: TObject); {@0072B524}
begin
end;

procedure TDOFShaderForm.EditSSAODepthMulChange(Sender: TObject); {@0072B20C}
begin
end;

procedure TDOFShaderForm.EditSSAOToneHDRIntMulChange(Sender: TObject); {@0072B32C}
begin
end;

procedure TDOFShaderForm.SpeedButtonSSAOColorClick(Sender: TObject); {@0072B3C0}
begin
end;

procedure TDOFShaderForm.CheckBoxFXAAEnableClick(Sender: TObject); {@0072B570}
begin
end;

procedure TDOFShaderForm.SetEditingPHDRItem(Value: TXPHDRItem); {@0072ABA8}
begin
end;

procedure TDOFShaderForm.UpdateData; {@0072ABB4}
begin
end;

function DOFShaderForm: TDOFShaderForm; {@0072AB84}
begin
end;

procedure ReleaseDOFShaderForm; {@0072AB68}
begin
end;

end.
