unit frmLightShader;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XLightShader;

type
  TLightShaderForm = class(TForm)
    ButtonHFShader20: TButton;
    ButtonDefShader20: TButton;
    ButtonCustomShaderLib20: TButton;
    ButtonHFShader30: TButton;
    ButtonDefShader30: TButton;
    ButtonCustomShaderLib30: TButton;
    ButtonSave: TButton;
    ComboBoxLightShaderType: TComboBox;
    ButtonGrassShader20: TButton;
    ButtonGrassShader30: TButton;
    ButtonDecalShader20: TButton;
    ButtonDecalCubeMapShader20: TButton;
    ButtonDecalShader30: TButton;
    ButtonDecalCubeMapShader30: TButton;
    ButtonCompile: TButton;
    ButtonNoneShader20: TButton;
    ButtonNoneShader30: TButton;
    procedure ComboBoxLightShaderTypeChange(Sender: TObject);
    procedure ButtonHFShader20Click(Sender: TObject);
    procedure ButtonDefShader20Click(Sender: TObject);
    procedure ButtonHFShader30Click(Sender: TObject);
    procedure ButtonDefShader30Click(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonCustomShaderLib20Click(Sender: TObject);
    procedure ButtonCustomShaderLib30Click(Sender: TObject);
    procedure ButtonGrassShader20Click(Sender: TObject);
    procedure ButtonGrassShader30Click(Sender: TObject);
    procedure ButtonDecalShader20Click(Sender: TObject);
    procedure ButtonDecalCubeMapShader20Click(Sender: TObject);
    procedure ButtonDecalShader30Click(Sender: TObject);
    procedure ButtonDecalCubeMapShader30Click(Sender: TObject);
    procedure ButtonCompileClick(Sender: TObject);
    procedure ButtonNoneShader20Click(Sender: TObject);
    procedure ButtonNoneShader30Click(Sender: TObject);
  private
    FLightShader: TXLightShader;
    procedure SetLightShader(Value: TXLightShader);
    procedure UpdateData;
  public
    property LightShader: TXLightShader read FLightShader write SetLightShader;
  end;

var
  vLightShaderForm: TLightShaderForm;

function LightShaderForm: TLightShaderForm;
procedure ReleaseLightShaderForm;

implementation

procedure TLightShaderForm.ComboBoxLightShaderTypeChange(Sender: TObject); {@007373F8}
begin
end;

procedure TLightShaderForm.ButtonHFShader20Click(Sender: TObject); {@0073744C}
begin
end;

procedure TLightShaderForm.ButtonDefShader20Click(Sender: TObject); {@00737510}
begin
end;

procedure TLightShaderForm.ButtonHFShader30Click(Sender: TObject); {@007375D4}
begin
end;

procedure TLightShaderForm.ButtonDefShader30Click(Sender: TObject); {@00737698}
begin
end;

procedure TLightShaderForm.ButtonSaveClick(Sender: TObject); {@0073775C}
begin
end;

procedure TLightShaderForm.ButtonCustomShaderLib20Click(Sender: TObject); {@00737778}
begin
end;

procedure TLightShaderForm.ButtonCustomShaderLib30Click(Sender: TObject); {@007377B8}
begin
end;

procedure TLightShaderForm.ButtonGrassShader20Click(Sender: TObject); {@007377F8}
begin
end;

procedure TLightShaderForm.ButtonGrassShader30Click(Sender: TObject); {@007378BC}
begin
end;

procedure TLightShaderForm.ButtonDecalShader20Click(Sender: TObject); {@00737980}
begin
end;

procedure TLightShaderForm.ButtonDecalCubeMapShader20Click(Sender: TObject); {@00737A44}
begin
end;

procedure TLightShaderForm.ButtonDecalShader30Click(Sender: TObject); {@00737B08}
begin
end;

procedure TLightShaderForm.ButtonDecalCubeMapShader30Click(Sender: TObject); {@00737BCC}
begin
end;

procedure TLightShaderForm.ButtonCompileClick(Sender: TObject); {@00737E18}
begin
end;

procedure TLightShaderForm.ButtonNoneShader20Click(Sender: TObject); {@00737C90}
begin
end;

procedure TLightShaderForm.ButtonNoneShader30Click(Sender: TObject); {@00737D54}
begin
end;

procedure TLightShaderForm.SetLightShader(Value: TXLightShader); {@00737390}
begin
end;

procedure TLightShaderForm.UpdateData; {@007373A0}
begin
end;

function LightShaderForm: TLightShaderForm; {@0073736C}
begin
end;

procedure ReleaseLightShaderForm; {@00737350}
begin
end;

end.
