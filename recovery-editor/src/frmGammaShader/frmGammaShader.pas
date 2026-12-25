unit frmGammaShader;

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

{$R *.dfm}

procedure ReleaseGammaShaderForm;
begin
  if Assigned(vGammaShaderForm) then
  begin
    vGammaShaderForm.Free;
    vGammaShaderForm := nil;
  end;
end;

function GammaShaderForm: TGammaShaderForm;
begin
  if not Assigned(vGammaShaderForm) then
    vGammaShaderForm := TGammaShaderForm.Create(nil);
  Result := vGammaShaderForm;
end;

procedure TGammaShaderForm.SetEditingPHDRItem(Value: TXPHDRItem);
begin
  FEditingPHDRItem := Value;
  UpdateData;
end;

procedure TGammaShaderForm.UpdateData;
begin
  if Assigned(FEditingPHDRItem) then
  begin
    EditGammaFade.Text := FloatToStr(FEditingPHDRItem.GammaFade);
    EditGammaTexture.Text := FEditingPHDRItem.GammaTexName;
    CheckBoxGammaEnabled.Checked := FEditingPHDRItem.GammaEnabled;
  end;
end;

procedure TGammaShaderForm.CheckBoxGammaEnabledClick(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.GammaEnabled := CheckBoxGammaEnabled.Checked;
    if (FActivePHDRItem = FEditingPHDRItem) and Assigned(FPHDR) then
      FPHDR.ResetShaders;
  end;
end;

procedure TGammaShaderForm.EditGammaFadeChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.GammaFade := StrToFloatDef(EditGammaFade.Text, 1);
    if (FActivePHDRItem = FEditingPHDRItem) and Assigned(FPHDR) then
      FPHDR.ResetShaders;
  end;
end;

procedure TGammaShaderForm.EditGammaTextureChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.GammaTexName := EditGammaTexture.Text;
    if (FActivePHDRItem = FEditingPHDRItem) and Assigned(FPHDR) then
      FPHDR.ResetShaders;
  end;
end;

initialization

finalization
  ReleaseGammaShaderForm;

end.
