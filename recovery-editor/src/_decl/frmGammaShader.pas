unit frmGammaShader;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XPHDR;

type
  TGammaShaderForm = class(TForm)
    CheckBoxGammaEnabled: TCheckBox;
    LabelGammaFade: TLabel;
    EditGammaFade: TEdit;
    LabelGammaTexture: TLabel;
    EditGammaTexture: TEdit;
    procedure CheckBoxGammaEnabledClick(Sender: TObject);
    procedure EditGammaFadeChange(Sender: TObject);
    procedure EditGammaTextureChange(Sender: TObject);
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
  vGammaShaderForm: TGammaShaderForm;

function GammaShaderForm: TGammaShaderForm;
procedure ReleaseGammaShaderForm;

implementation

procedure TGammaShaderForm.CheckBoxGammaEnabledClick(Sender: TObject); {@0072B948}
begin
end;

procedure TGammaShaderForm.EditGammaFadeChange(Sender: TObject); {@0072B994}
begin
end;

procedure TGammaShaderForm.EditGammaTextureChange(Sender: TObject); {@0072BA28}
begin
end;

procedure TGammaShaderForm.SetEditingPHDRItem(Value: TXPHDRItem); {@0072B8A4}
begin
end;

procedure TGammaShaderForm.UpdateData; {@0072B8B0}
begin
end;

function GammaShaderForm: TGammaShaderForm; {@0072B880}
begin
end;

procedure ReleaseGammaShaderForm; {@0072B864}
begin
end;

end.
