unit frmParticleCubeManager;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XSedimentInterface;

type
  TParticleCubeManagerForm = class(TForm)
    ListBoxParticleCubes: TListBox;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    ButtonEdit: TButton;
    ButtonSave: TButton;
    ButtonSaveAs: TButton;
    ButtonOpen: TButton;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    ButtonMatLib: TButton;
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure ButtonMatLibClick(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
    procedure ListBoxParticleCubesDblClick(Sender: TObject);
  private
    FParticleCubeManager: TXParticleCubeManager;
  public
    procedure SetParticleCubeManager(AParticleCubeManager: TXParticleCubeManager);
    procedure UpdateData;
    property ParticleCubeManager: TXParticleCubeManager read FParticleCubeManager write SetParticleCubeManager;
  end;

procedure ReleaseParticleCubeManagerForm;
function ParticleCubeManagerForm: TParticleCubeManagerForm;

implementation

uses
  frmParticleCube, frmMaterialLibrary;

{$R *.dfm}

var
  vParticleCubeManagerForm: TParticleCubeManagerForm;

procedure ReleaseParticleCubeManagerForm;
begin
  if vParticleCubeManagerForm <> nil then
  begin
    vParticleCubeManagerForm.Free;
    vParticleCubeManagerForm := nil;
  end;
end;

function ParticleCubeManagerForm: TParticleCubeManagerForm;
begin
  if vParticleCubeManagerForm = nil then
    vParticleCubeManagerForm := TParticleCubeManagerForm.Create(nil);
  Result := vParticleCubeManagerForm;
end;

procedure TParticleCubeManagerForm.SetParticleCubeManager(AParticleCubeManager: TXParticleCubeManager);
begin
  FParticleCubeManager := AParticleCubeManager;
  UpdateData;
end;

procedure TParticleCubeManagerForm.UpdateData;
var
  I: Integer;
begin
  if FParticleCubeManager <> nil then
  begin
    ListBoxParticleCubes.Clear;
    for I := 0 to FParticleCubeManager.ParticleCubeCount - 1 do
      ListBoxParticleCubes.Items.Add(FParticleCubeManager.GetParticleCubeProp(I).Name);
  end;
end;

procedure TParticleCubeManagerForm.ButtonAddClick(Sender: TObject);
begin
  if FParticleCubeManager <> nil then
  begin
    FParticleCubeManager.AddParticleCube;
    UpdateData;
  end;
end;

procedure TParticleCubeManagerForm.ButtonRemoveClick(Sender: TObject);
begin
  if (FParticleCubeManager <> nil) and (ListBoxParticleCubes.ItemIndex >= 0) then
  begin
    FParticleCubeManager.DeleteParticleCube(ListBoxParticleCubes.ItemIndex);
    UpdateData;
  end;
end;

procedure TParticleCubeManagerForm.ButtonSaveClick(Sender: TObject);
begin
  if FParticleCubeManager <> nil then
  begin
    FParticleCubeManager.SaveToFile(FParticleCubeManager.FileName);
    UpdateData;
  end;
end;

procedure TParticleCubeManagerForm.ButtonOpenClick(Sender: TObject);
begin
  if (FParticleCubeManager <> nil) and OpenDialog1.Execute then
  begin
    FParticleCubeManager.LoadFromFile(OpenDialog1.FileName);
    UpdateData;
  end;
end;

procedure TParticleCubeManagerForm.ButtonSaveAsClick(Sender: TObject);
begin
  if (FParticleCubeManager <> nil) and SaveDialog1.Execute then
    FParticleCubeManager.SaveToFile(SaveDialog1.FileName);
end;

procedure TParticleCubeManagerForm.ButtonMatLibClick(Sender: TObject);
begin
  if FParticleCubeManager <> nil then
  begin
    FormMaterialLibrary.ClassMaterialLibrary := FParticleCubeManager.MaterialLibraryInterface;
    FormMaterialLibrary.Show;
  end;
end;

procedure TParticleCubeManagerForm.ButtonEditClick(Sender: TObject);
begin
  if (FParticleCubeManager <> nil) and (ListBoxParticleCubes.ItemIndex >= 0) then
  begin
    ParticleCubeForm.SetParticleCube(FParticleCubeManager.GetParticleCubeProp(ListBoxParticleCubes.ItemIndex));
    ParticleCubeForm.Show;
  end;
end;

procedure TParticleCubeManagerForm.ListBoxParticleCubesDblClick(Sender: TObject);
begin
  ButtonEditClick(Sender);
end;

initialization

finalization
  ReleaseParticleCubeManagerForm;

end.
