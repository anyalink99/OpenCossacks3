unit frmLightShader;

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

uses
  frmCustomShader, frmCustomShaderLib;

{$R *.dfm}

procedure ReleaseLightShaderForm;
begin
  if Assigned(vLightShaderForm) then
  begin
    vLightShaderForm.Free;
    vLightShaderForm := nil;
  end;
end;

function LightShaderForm: TLightShaderForm;
begin
  if not Assigned(vLightShaderForm) then
    vLightShaderForm := TLightShaderForm.Create(nil);
  Result := vLightShaderForm;
end;

procedure TLightShaderForm.SetLightShader(Value: TXLightShader);
begin
  FLightShader := Value;
  if Assigned(Value) then
    UpdateData;
end;

procedure TLightShaderForm.UpdateData;
begin
  if Assigned(FLightShader) then
  begin
    case FLightShader.ShaderLevel of
      stNone: ComboBoxLightShaderType.ItemIndex := 0;
      stSM20: ComboBoxLightShaderType.ItemIndex := 1;
      stSM30: ComboBoxLightShaderType.ItemIndex := 2;
    end;
  end;
end;

procedure TLightShaderForm.ComboBoxLightShaderTypeChange(Sender: TObject);
begin
  if Assigned(FLightShader) then
  begin
    case ComboBoxLightShaderType.ItemIndex of
      0: FLightShader.ShaderLevel := stNone;
      1: FLightShader.ShaderLevel := stSM20;
      2: FLightShader.ShaderLevel := stSM30;
    end;
  end;
end;

procedure TLightShaderForm.ButtonHFShader20Click(Sender: TObject);
begin
  if Assigned(FLightShader) then
  begin
    CustomShaderForm.CustomShader := FLightShader.HFCustomShader20;
    CustomShaderForm.LightShader := FLightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonHFShader20.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonDefShader20Click(Sender: TObject);
begin
  if Assigned(FLightShader) then
  begin
    CustomShaderForm.CustomShader := FLightShader.DefCustomShader20;
    CustomShaderForm.LightShader := FLightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonDefShader20.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonHFShader30Click(Sender: TObject);
begin
  if Assigned(FLightShader) then
  begin
    CustomShaderForm.CustomShader := FLightShader.HFCustomShader30;
    CustomShaderForm.LightShader := FLightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonHFShader30.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonDefShader30Click(Sender: TObject);
begin
  if Assigned(FLightShader) then
  begin
    CustomShaderForm.CustomShader := FLightShader.DefCustomShader30;
    CustomShaderForm.LightShader := FLightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonDefShader30.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(FLightShader) then
    FLightShader.SaveToFile(FLightShader.FileName);
end;

procedure TLightShaderForm.ButtonCustomShaderLib20Click(Sender: TObject);
begin
  if Assigned(FLightShader) then
  begin
    CustomShaderLibForm.CustomShaderLibrary := FLightShader.CustomShaderLib20;
    CustomShaderLibForm.LightShader := FLightShader;
    CustomShaderLibForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonCustomShaderLib30Click(Sender: TObject);
begin
  if Assigned(FLightShader) then
  begin
    CustomShaderLibForm.CustomShaderLibrary := FLightShader.CustomShaderLib30;
    CustomShaderLibForm.LightShader := FLightShader;
    CustomShaderLibForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonGrassShader20Click(Sender: TObject);
begin
  if Assigned(FLightShader) then
  begin
    CustomShaderForm.CustomShader := FLightShader.GrassCustomShader20;
    CustomShaderForm.LightShader := FLightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonGrassShader20.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonGrassShader30Click(Sender: TObject);
begin
  if Assigned(FLightShader) then
  begin
    CustomShaderForm.CustomShader := FLightShader.GrassCustomShader30;
    CustomShaderForm.LightShader := FLightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonGrassShader30.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonDecalShader20Click(Sender: TObject);
begin
  if Assigned(FLightShader) then
  begin
    CustomShaderForm.CustomShader := FLightShader.DecalCustomShader20;
    CustomShaderForm.LightShader := FLightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonDecalShader20.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonDecalCubeMapShader20Click(Sender: TObject);
begin
  if Assigned(FLightShader) then
  begin
    CustomShaderForm.CustomShader := FLightShader.DecalCubeMapCustomShader20;
    CustomShaderForm.LightShader := FLightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonDecalCubeMapShader20.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonDecalShader30Click(Sender: TObject);
begin
  if Assigned(FLightShader) then
  begin
    CustomShaderForm.CustomShader := FLightShader.DecalCustomShader30;
    CustomShaderForm.LightShader := FLightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonDecalShader30.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonDecalCubeMapShader30Click(Sender: TObject);
begin
  if Assigned(FLightShader) then
  begin
    CustomShaderForm.CustomShader := FLightShader.DecalCubeMapCustomShader30;
    CustomShaderForm.LightShader := FLightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonDecalCubeMapShader30.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonNoneShader20Click(Sender: TObject);
begin
  if Assigned(FLightShader) then
  begin
    CustomShaderForm.CustomShader := FLightShader.NoneCustomShader20;
    CustomShaderForm.LightShader := FLightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonNoneShader20.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonNoneShader30Click(Sender: TObject);
begin
  if Assigned(FLightShader) then
  begin
    CustomShaderForm.CustomShader := FLightShader.NoneCustomShader30;
    CustomShaderForm.LightShader := FLightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonNoneShader30.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonCompileClick(Sender: TObject);
begin
  if Assigned(FLightShader) then
    FLightShader.ReCompileRequest;
end;

initialization

finalization
  ReleaseLightShaderForm;

end.
