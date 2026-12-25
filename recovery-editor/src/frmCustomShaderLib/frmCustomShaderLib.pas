unit frmCustomShaderLib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Menus, XLightShader;

type
  TCustomShaderLibForm = class(TForm)
    ListBoxCustomShaders: TListBox;
    MainMenu1: TMainMenu;
    Save1: TMenuItem;
    ButtonAdd: TButton;
    ButtonDelete: TButton;
    ButtonEdit: TButton;
    SaveDialog1: TSaveDialog;
    procedure Save1Click(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonDeleteClick(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
  private
    FCustomShaderLibrary: TXCustomShaderLibrary;
    FLightShader: TXLightShader;
    procedure SetCustomShaderLibrary(Value: TXCustomShaderLibrary);
    procedure UpdateData;
  public
    property CustomShaderLibrary: TXCustomShaderLibrary read FCustomShaderLibrary write SetCustomShaderLibrary;
    property LightShader: TXLightShader read FLightShader write FLightShader;
  end;

var
  vCustomShaderLibForm: TCustomShaderLibForm;

function CustomShaderLibForm: TCustomShaderLibForm;
procedure ReleaseCustomShaderLibForm;

implementation

uses
  XMisc, frmCustomShader;

{$R *.dfm}

procedure ReleaseCustomShaderLibForm;
begin
  if Assigned(vCustomShaderLibForm) then
  begin
    vCustomShaderLibForm.Free;
    vCustomShaderLibForm := nil;
  end;
end;

function CustomShaderLibForm: TCustomShaderLibForm;
begin
  if not Assigned(vCustomShaderLibForm) then
    vCustomShaderLibForm := TCustomShaderLibForm.Create(nil);
  Result := vCustomShaderLibForm;
end;

procedure TCustomShaderLibForm.SetCustomShaderLibrary(Value: TXCustomShaderLibrary);
begin
  FCustomShaderLibrary := Value;
  if Assigned(Value) then
    UpdateData;
end;

procedure TCustomShaderLibForm.UpdateData;
var
  I: Integer;
begin
  if Assigned(FCustomShaderLibrary) then
  begin
    ListBoxCustomShaders.Items.Clear;
    for I := 0 to FCustomShaderLibrary.Count - 1 do
    begin
      ListBoxCustomShaders.Items.Add(IntToStr(I));
    end;
  end;
end;

procedure TCustomShaderLibForm.Save1Click(Sender: TObject);
begin
  if Assigned(FLightShader) then
    FLightShader.SaveToFile(FLightShader.FileName);
end;

procedure TCustomShaderLibForm.ButtonAddClick(Sender: TObject);
var
  VertexFile, FragmentFile: string;
  CustomShader: TXCustomShader;
begin
  if Assigned(FCustomShaderLibrary) then
  begin
    SaveDialog1.Title := 'Vertex Program File';
    if SaveDialog1.Execute then
    begin
      VertexFile := ApplicationRelFilePath(SaveDialog1.FileName);
      SaveDialog1.Title := 'Fragment Program File';
      if SaveDialog1.Execute then
      begin
        FragmentFile := ApplicationRelFilePath(SaveDialog1.FileName);
        CustomShader := FCustomShaderLibrary.Add;
        CustomShader.VertexFile := VertexFile;
        CustomShader.FragmentFile := FragmentFile;
        UpdateData;
      end;
    end;
  end;
end;

procedure TCustomShaderLibForm.ButtonDeleteClick(Sender: TObject);
begin
  if Assigned(FCustomShaderLibrary) then
  begin
    FCustomShaderLibrary.Delete(ListBoxCustomShaders.ItemIndex);
    UpdateData;
  end;
end;

procedure TCustomShaderLibForm.ButtonEditClick(Sender: TObject);
var
  CustomShader2: TXCustomShader;
begin
  if Assigned(FCustomShaderLibrary) then
  begin
    CustomShader2 := FCustomShaderLibrary.CustomShader[ListBoxCustomShaders.ItemIndex];
    CustomShaderForm.CustomShader := CustomShader2;
    CustomShaderForm.LightShader := FLightShader;
    CustomShaderForm.Caption := 'CustomShader: SID = ' + IntToStr(ListBoxCustomShaders.ItemIndex);
    CustomShaderForm.ShowModal;
  end;
end;

initialization

finalization
  ReleaseCustomShaderLibForm;

end.
