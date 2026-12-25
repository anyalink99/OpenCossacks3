unit frmParticleCube;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XSedimentInterface;

type
  TParticleCubeForm = class(TForm)
    CheckBoxVisible: TCheckBox;
    LabelName: TLabel;
    EditName: TEdit;
    CheckBoxActive: TCheckBox;
    EditWidth: TEdit;
    EditHeight: TEdit;
    EditDepth: TEdit;
    LabelWidth: TLabel;
    LabelHeight: TLabel;
    LabelDepth: TLabel;
    CheckBoxAutoOffsetFromCamera: TCheckBox;
    ButtonPosition: TButton;
    LabelPosition: TLabel;
    EditPosition: TEdit;
    GroupBoxParticleCollection: TGroupBox;
    ListBoxParticles: TListBox;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    ButtonEdit: TButton;
    ButtonSave: TButton;
    ButtonSaveAs: TButton;
    ButtonOpen: TButton;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    procedure EditNameChange(Sender: TObject);
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure CheckBoxActiveClick(Sender: TObject);
    procedure EditWidthChange(Sender: TObject);
    procedure EditHeightChange(Sender: TObject);
    procedure EditDepthChange(Sender: TObject);
    procedure CheckBoxAutoOffsetFromCameraClick(Sender: TObject);
    procedure ButtonPositionClick(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
    procedure ListBoxParticlesDblClick(Sender: TObject);
  private
    FParticleCube: TXParticleCube;
  public
    procedure SetParticleCube(AParticleCube: TXParticleCube);
    procedure UpdateData;
  end;

procedure ReleaseParticleCubeForm;
function ParticleCubeForm: TParticleCubeForm;

implementation

uses
  OSWVectorTypes, OSWGeometry, XMisc, FVectorEditor, frmParticleItem, frmParticleCubeManager;

{$R *.dfm}

var
  vParticleCubeForm: TParticleCubeForm;

procedure ReleaseParticleCubeForm;
begin
  if vParticleCubeForm <> nil then
  begin
    vParticleCubeForm.Free;
    vParticleCubeForm := nil;
  end;
end;

function ParticleCubeForm: TParticleCubeForm;
begin
  if vParticleCubeForm = nil then
    vParticleCubeForm := TParticleCubeForm.Create(nil);
  Result := vParticleCubeForm;
end;

procedure TParticleCubeForm.SetParticleCube(AParticleCube: TXParticleCube);
begin
  FParticleCube := AParticleCube;
  UpdateData;
end;

procedure TParticleCubeForm.UpdateData;
var
  I: Integer;
begin
  if FParticleCube <> nil then
  begin
    EditName.Text := FParticleCube.Name;
    CheckBoxVisible.Checked := FParticleCube.Visible;
    CheckBoxActive.Checked := FParticleCube.Active;
    EditWidth.Text := FloatToStr(FParticleCube.Width);
    EditHeight.Text := FloatToStr(FParticleCube.Height);
    EditDepth.Text := FloatToStr(FParticleCube.Depth);
    CheckBoxAutoOffsetFromCamera.Checked := FParticleCube.AutoOffsetFromCamera;
    EditPosition.Text := VectorAsString(FParticleCube.Position.AsAffineVector);
    ListBoxParticles.Clear;
    for I := 0 to FParticleCube.ParticleCollection.Count - 1 do
      ListBoxParticles.Items.Add(FParticleCube.ParticleCollection.GetParticleItem(I).Name);
  end;
end;

procedure TParticleCubeForm.EditNameChange(Sender: TObject);
begin
  if FParticleCube <> nil then
  begin
    FParticleCube.Name := EditName.Text;
    ParticleCubeManagerForm.UpdateData;
  end;
end;

procedure TParticleCubeForm.CheckBoxVisibleClick(Sender: TObject);
begin
  if FParticleCube <> nil then
    FParticleCube.Visible := CheckBoxVisible.Checked;
end;

procedure TParticleCubeForm.CheckBoxActiveClick(Sender: TObject);
begin
  if FParticleCube <> nil then
    FParticleCube.Active := CheckBoxActive.Checked;
end;

procedure TParticleCubeForm.EditWidthChange(Sender: TObject);
begin
  if FParticleCube <> nil then
    FParticleCube.Width := StrToFloatDef(EditWidth.Text, FParticleCube.Width);
end;

procedure TParticleCubeForm.EditHeightChange(Sender: TObject);
begin
  if FParticleCube <> nil then
    FParticleCube.Height := StrToFloatDef(EditHeight.Text, FParticleCube.Height);
end;

procedure TParticleCubeForm.EditDepthChange(Sender: TObject);
begin
  if FParticleCube <> nil then
    FParticleCube.Depth := StrToFloatDef(EditDepth.Text, FParticleCube.Depth);
end;

procedure TParticleCubeForm.CheckBoxAutoOffsetFromCameraClick(Sender: TObject);
begin
  if FParticleCube <> nil then
    FParticleCube.AutoOffsetFromCamera := CheckBoxAutoOffsetFromCamera.Checked;
end;

procedure TParticleCubeForm.ButtonPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
begin
  if FParticleCube <> nil then
  begin
    X := FParticleCube.Position.AsAffineVector[0];
    Y := FParticleCube.Position.AsAffineVector[1];
    Z := FParticleCube.Position.AsAffineVector[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      SetVector(V, X, Y, Z);
      FParticleCube.Position.AsAffineVector := V;
      UpdateData;
    end;
  end;
end;

procedure TParticleCubeForm.ButtonAddClick(Sender: TObject);
begin
  if FParticleCube <> nil then
  begin
    FParticleCube.ParticleCollection.AddParticleItem;
    UpdateData;
  end;
end;

procedure TParticleCubeForm.ButtonRemoveClick(Sender: TObject);
begin
  if (FParticleCube <> nil) and (ListBoxParticles.ItemIndex >= 0) then
  begin
    FParticleCube.ParticleCollection.DeleteParticleItem(ListBoxParticles.ItemIndex);
    UpdateData;
  end;
end;

procedure TParticleCubeForm.ButtonSaveClick(Sender: TObject);
begin
  if FParticleCube <> nil then
  begin
    FParticleCube.ParticleCollection.SaveToFile(FParticleCube.ParticleCollection.FileName);
    UpdateData;
  end;
end;

procedure TParticleCubeForm.ButtonSaveAsClick(Sender: TObject);
begin
  if (FParticleCube <> nil) and SaveDialog1.Execute then
    FParticleCube.ParticleCollection.SaveToFile(SaveDialog1.FileName);
end;

procedure TParticleCubeForm.ButtonOpenClick(Sender: TObject);
begin
  if (FParticleCube <> nil) and OpenDialog1.Execute then
  begin
    FParticleCube.ParticleCollection.LoadFromFile(OpenDialog1.FileName);
    UpdateData;
  end;
end;

procedure TParticleCubeForm.ButtonEditClick(Sender: TObject);
begin
  if (FParticleCube <> nil) and (ListBoxParticles.ItemIndex >= 0) then
  begin
    ParticleItemForm.SetParticleItem(FParticleCube.ParticleCollection.GetParticleItem(ListBoxParticles.ItemIndex));
    ParticleItemForm.SetMaterialLibraryInterface(FParticleCube.ParticleCubeManager.MaterialLibraryInterface);
    ParticleItemForm.Show;
  end;
end;

procedure TParticleCubeForm.ListBoxParticlesDblClick(Sender: TObject);
begin
  ButtonEditClick(Sender);
end;

initialization

finalization
  ReleaseParticleCubeForm;

end.
