unit frmOSWMaterialLibrary;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, Menus,
  OSWTexture;

type
  TFormOSWMaterialLibrary = class(TForm)
    MainMenuFrmOSWMaterialLibrary: TMainMenu;
    OpenDialogFrmOSWMaterialLibrary: TOpenDialog;
    SaveDialogFrmOSWMaterialLibrary: TSaveDialog;
    ButtonFrmOSWMaterialLibraryAdd: TButton;
    ButtonFrmOSWMaterialLibraryRemove: TButton;
    ButtonFrmOSWMaterialLibraryEdit: TButton;
    ListBoxFrmOSWMaterialLibraryMaterials: TListBox;
    FrmOSWMaterialLibraryFile: TMenuItem;
    FrmOSWMaterialLibrarySearch: TMenuItem;
    FrmOSWMaterialLibrarySearchByMaterialName: TMenuItem;
    FrmOSWMaterialLibraryFileOpen: TMenuItem;
    FrmOSWMaterialLibraryFileSaveAs: TMenuItem;
    LabelFrmOSWMaterialLibraryMaterialName: TLabel;
    EditFrmOSWMaterialLibraryMaterialName: TEdit;
    LabelFrmOSWMaterialLibraryMaterialShader: TLabel;
    LabelFrmOSWMaterialLibraryMaterialTextureOffset: TLabel;
    LabelFrmOSWMaterialLibraryMaterialTextureScale: TLabel;
    LabelFrmOSWMaterialLibrarySecondaryTexture: TLabel;
    EditFrmOSWMaterialLibraryMaterialShader: TEdit;
    ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture: TComboBox;
    EditFrmOSWMaterialLibraryMaterialTextureOffset: TEdit;
    EditFrmOSWMaterialLibraryMaterialScale: TEdit;
    LabelFrmOSWMaterialLibraryMaterials: TLabel;
    SpeedButtonFrmOSWMaterialLibraryTextureScale: TSpeedButton;
    SpeedButtonFrmOSWMaterialLibraryTextureOffset: TSpeedButton;
    FrmOSWMaterialLibraryFileSave: TMenuItem;
    ButtonReload: TButton;
    ButtonAssign: TButton;
    ComboBoxAssign: TComboBox;
    ButtonReloadLib: TButton;
    procedure FrmOSWMaterialLibraryFileOpenClick(Sender: TObject);
    procedure ListBoxFrmOSWMaterialLibraryMaterialsClick(Sender: TObject);
    procedure FrmOSWMaterialLibraryFileSaveAsClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure EditFrmOSWMaterialLibraryMaterialNameChange(Sender: TObject);
    procedure EditFrmOSWMaterialLibraryMaterialShaderChange(Sender: TObject);
    procedure SpeedButtonFrmOSWMaterialLibraryTextureOffsetClick(Sender: TObject);
    procedure EditFrmOSWMaterialLibraryMaterialTextureOffsetChange(Sender: TObject);
    procedure EditFrmOSWMaterialLibraryMaterialScaleChange(Sender: TObject);
    procedure SpeedButtonFrmOSWMaterialLibraryTextureScaleClick(Sender: TObject);
    procedure ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTextureChange(Sender: TObject);
    procedure FrmOSWMaterialLibraryFileSaveClick(Sender: TObject);
    procedure FrmOSWMaterialLibrarySearchByMaterialNameClick(Sender: TObject);
    procedure ButtonFrmOSWMaterialLibraryAddClick(Sender: TObject);
    procedure ButtonFrmOSWMaterialLibraryRemoveClick(Sender: TObject);
    procedure ButtonFrmOSWMaterialLibraryEditClick(Sender: TObject);
    procedure ButtonReloadClick(Sender: TObject);
    procedure ButtonReloadLibClick(Sender: TObject);
    procedure ButtonAssignClick(Sender: TObject);
  private
    FClassMaterialLibrary: TOSWMaterialLibrary;
    FFilename: string;
    FModified: Boolean;
    procedure SetClassMaterialLibrary(Value: TOSWMaterialLibrary);
    procedure RefreshMaterialList;
    procedure MaterialDisable;
    procedure MaterialEnable;
    procedure SecondaryTextureItems;
    procedure SaveAs;
    procedure Save;
  published
    property ClassMaterialLibrary: TOSWMaterialLibrary read FClassMaterialLibrary write SetClassMaterialLibrary;
    property Filename: string read FFilename write FFilename;
  end;

var
  vFormOSWMaterialLibrary: TFormOSWMaterialLibrary;

function FormOSWMaterialLibrary: TFormOSWMaterialLibrary;
procedure ReleaseFormOSWMaterialLibrary;

implementation

uses
  FVectorEditor, FMaterialEditorForm;

{$R *.dfm}

function FormOSWMaterialLibrary: TFormOSWMaterialLibrary;
begin
  if not Assigned(vFormOSWMaterialLibrary) then
    vFormOSWMaterialLibrary := TFormOSWMaterialLibrary.Create(nil);
  Result := vFormOSWMaterialLibrary;
end;

procedure ReleaseFormOSWMaterialLibrary;
begin
  if Assigned(vFormOSWMaterialLibrary) then
  begin
    vFormOSWMaterialLibrary.Free;
    vFormOSWMaterialLibrary := nil;
  end;
end;

procedure TFormOSWMaterialLibrary.RefreshMaterialList;
var
  I: Integer;
begin
  if Assigned(FClassMaterialLibrary) then
    ListBoxFrmOSWMaterialLibraryMaterials.Clear;
  for I := 0 to FClassMaterialLibrary.Materials.Count - 1 do
    ListBoxFrmOSWMaterialLibraryMaterials.Items.Add(FClassMaterialLibrary.Materials[I].Name);
end;

procedure TFormOSWMaterialLibrary.MaterialDisable;
begin
  ButtonFrmOSWMaterialLibraryRemove.Enabled := False;
  ButtonFrmOSWMaterialLibraryEdit.Enabled := False;
  LabelFrmOSWMaterialLibraryMaterialName.Enabled := False;
  LabelFrmOSWMaterialLibraryMaterialShader.Enabled := False;
  LabelFrmOSWMaterialLibraryMaterialTextureOffset.Enabled := False;
  LabelFrmOSWMaterialLibraryMaterialTextureScale.Enabled := False;
  LabelFrmOSWMaterialLibrarySecondaryTexture.Enabled := False;
  EditFrmOSWMaterialLibraryMaterialName.Enabled := False;
  EditFrmOSWMaterialLibraryMaterialShader.Enabled := False;
  EditFrmOSWMaterialLibraryMaterialTextureOffset.Enabled := False;
  EditFrmOSWMaterialLibraryMaterialScale.Enabled := False;
  ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.Enabled := False;
  SpeedButtonFrmOSWMaterialLibraryTextureOffset.Enabled := False;
  SpeedButtonFrmOSWMaterialLibraryTextureScale.Enabled := False;
  EditFrmOSWMaterialLibraryMaterialName.OnChange := nil;
  EditFrmOSWMaterialLibraryMaterialName.Text := '';
  EditFrmOSWMaterialLibraryMaterialName.OnChange := EditFrmOSWMaterialLibraryMaterialNameChange;
  EditFrmOSWMaterialLibraryMaterialTextureOffset.OnChange := nil;
  EditFrmOSWMaterialLibraryMaterialTextureOffset.Text := '';
  EditFrmOSWMaterialLibraryMaterialTextureOffset.OnChange := EditFrmOSWMaterialLibraryMaterialTextureOffsetChange;
  EditFrmOSWMaterialLibraryMaterialScale.OnChange := nil;
  EditFrmOSWMaterialLibraryMaterialScale.Text := '';
  EditFrmOSWMaterialLibraryMaterialScale.OnChange := EditFrmOSWMaterialLibraryMaterialScaleChange;
end;

procedure TFormOSWMaterialLibrary.MaterialEnable;
begin
  ButtonFrmOSWMaterialLibraryRemove.Enabled := True;
  ButtonFrmOSWMaterialLibraryEdit.Enabled := True;
  LabelFrmOSWMaterialLibraryMaterialName.Enabled := True;
  LabelFrmOSWMaterialLibraryMaterialTextureOffset.Enabled := True;
  LabelFrmOSWMaterialLibraryMaterialTextureScale.Enabled := True;
  LabelFrmOSWMaterialLibrarySecondaryTexture.Enabled := True;
  EditFrmOSWMaterialLibraryMaterialName.Enabled := True;
  EditFrmOSWMaterialLibraryMaterialTextureOffset.Enabled := True;
  EditFrmOSWMaterialLibraryMaterialScale.Enabled := True;
  ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.Enabled := True;
  SpeedButtonFrmOSWMaterialLibraryTextureOffset.Enabled := True;
  SpeedButtonFrmOSWMaterialLibraryTextureScale.Enabled := True;
  EditFrmOSWMaterialLibraryMaterialName.OnChange := nil;
  EditFrmOSWMaterialLibraryMaterialName.Text :=
    FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].Name;
  EditFrmOSWMaterialLibraryMaterialName.OnChange := EditFrmOSWMaterialLibraryMaterialNameChange;
  EditFrmOSWMaterialLibraryMaterialTextureOffset.OnChange := nil;
  EditFrmOSWMaterialLibraryMaterialTextureOffset.Text :=
    FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].TextureOffset.AsString;
  EditFrmOSWMaterialLibraryMaterialTextureOffset.OnChange := EditFrmOSWMaterialLibraryMaterialTextureOffsetChange;
  EditFrmOSWMaterialLibraryMaterialScale.OnChange := nil;
  EditFrmOSWMaterialLibraryMaterialScale.Text :=
    FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].TextureScale.AsString;
  EditFrmOSWMaterialLibraryMaterialScale.OnChange := EditFrmOSWMaterialLibraryMaterialScaleChange;
end;

procedure TFormOSWMaterialLibrary.SecondaryTextureItems;
var
  I: Integer;
begin
  ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.Clear;
  ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.Items.Add(' ');
  for I := 0 to FClassMaterialLibrary.Materials.Count - 1 do
    if LowerCase(FClassMaterialLibrary.Materials[I].Name) <>
      LowerCase(ListBoxFrmOSWMaterialLibraryMaterials.Items[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex]) then
      ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.Items.Add(FClassMaterialLibrary.Materials[I].Name);
  I := ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.Items.IndexOf(
    FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].Texture2Name);
  if I >= 0 then
    ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.ItemIndex := I
  else
    ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.ItemIndex := 0;
end;

procedure TFormOSWMaterialLibrary.SaveAs;
var
  Dir: string;
begin
  if SaveDialogFrmOSWMaterialLibrary.Execute then
  begin
    FFilename := SaveDialogFrmOSWMaterialLibrary.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFilename, Dir) >= 0 then
      Delete(FFilename, 1, Length(Dir));
    FFilename := '.\' + FFilename;
    FClassMaterialLibrary.SaveToTextFile(FFilename);
  end;
end;

procedure TFormOSWMaterialLibrary.Save;
begin
  FClassMaterialLibrary.SaveToTextFile(FFilename);
end;

procedure TFormOSWMaterialLibrary.SetClassMaterialLibrary(Value: TOSWMaterialLibrary);
var
  I: Integer;
begin
  FClassMaterialLibrary := Value;
  if Assigned(FClassMaterialLibrary) then
  begin
    FModified := False;
    RefreshMaterialList;
    MaterialDisable;
    if FClassMaterialLibrary.Materials.Count = 0 then
    begin
      FrmOSWMaterialLibraryFileSaveAs.Enabled := False;
      FrmOSWMaterialLibraryFileSave.Enabled := False;
    end;
    ComboBoxAssign.Clear;
    for I := 0 to FClassMaterialLibrary.Materials.Count - 1 do
      ComboBoxAssign.Items.Add(FClassMaterialLibrary.Materials[I].Name);
    ComboBoxAssign.ItemIndex := 0;
  end;
end;

procedure TFormOSWMaterialLibrary.FrmOSWMaterialLibraryFileOpenClick(Sender: TObject);
var
  Dir: string;
begin
  if Assigned(FClassMaterialLibrary) and OpenDialogFrmOSWMaterialLibrary.Execute then
  begin
    FFilename := OpenDialogFrmOSWMaterialLibrary.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFilename, Dir) >= 0 then
      Delete(FFilename, 1, Length(Dir));
    FFilename := '.\' + FFilename;
    FClassMaterialLibrary.LoadFromTextFile(FFilename);
    RefreshMaterialList;
    if FClassMaterialLibrary.Materials.Count > 0 then
    begin
      FrmOSWMaterialLibraryFileSaveAs.Enabled := True;
      FrmOSWMaterialLibraryFileSave.Enabled := True;
    end;
  end;
end;

procedure TFormOSWMaterialLibrary.ListBoxFrmOSWMaterialLibraryMaterialsClick(Sender: TObject);
begin
  if Assigned(FClassMaterialLibrary) and (ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex >= 0) and
    (ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex < ListBoxFrmOSWMaterialLibraryMaterials.Count) then
  begin
    ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.OnChange := nil;
    MaterialEnable;
    SecondaryTextureItems;
    ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.OnChange :=
      ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTextureChange;
  end;
end;

procedure TFormOSWMaterialLibrary.FrmOSWMaterialLibraryFileSaveAsClick(Sender: TObject);
begin
  if Assigned(FClassMaterialLibrary) then
    SaveAs;
end;

procedure TFormOSWMaterialLibrary.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (Assigned(FClassMaterialLibrary) and (FModified = True)) and
    (Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES) then
  begin
    if FFilename = '' then
      SaveAs
    else
      Save;
  end;
end;

procedure TFormOSWMaterialLibrary.EditFrmOSWMaterialLibraryMaterialNameChange(Sender: TObject);
begin
  if Assigned(FClassMaterialLibrary) then
  begin
    FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].Name :=
      EditFrmOSWMaterialLibraryMaterialName.Text;
    ListBoxFrmOSWMaterialLibraryMaterials.Items[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex] :=
      FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].Name;
    FModified := True;
  end;
end;

procedure TFormOSWMaterialLibrary.EditFrmOSWMaterialLibraryMaterialShaderChange(Sender: TObject);
begin
  if Assigned(FClassMaterialLibrary) then
  begin
  end;
end;

procedure TFormOSWMaterialLibrary.SpeedButtonFrmOSWMaterialLibraryTextureOffsetClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if Assigned(FClassMaterialLibrary) then
  begin
    X := FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].TextureOffset.X;
    Y := FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].TextureOffset.Y;
    Z := FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].TextureOffset.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].TextureOffset.X := X;
      FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].TextureOffset.Y := Y;
      FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].TextureOffset.Z := Z;
      EditFrmOSWMaterialLibraryMaterialTextureOffset.Text :=
        FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].TextureOffset.AsString;
      if VectorEditorForm.Modified = True then
        FModified := True;
    end;
  end;
end;

procedure TFormOSWMaterialLibrary.EditFrmOSWMaterialLibraryMaterialTextureOffsetChange(Sender: TObject);
begin
  if Assigned(FClassMaterialLibrary) then
  begin
  end;
end;

procedure TFormOSWMaterialLibrary.EditFrmOSWMaterialLibraryMaterialScaleChange(Sender: TObject);
begin
  if Assigned(FClassMaterialLibrary) then
  begin
  end;
end;

procedure TFormOSWMaterialLibrary.SpeedButtonFrmOSWMaterialLibraryTextureScaleClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if Assigned(FClassMaterialLibrary) then
  begin
    X := FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].TextureScale.X;
    Y := FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].TextureScale.Y;
    Z := FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].TextureScale.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      if X = 0 then
        FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].TextureScale.X := 1
      else
        FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].TextureScale.X := X;
      if Y = 0 then
        FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].TextureScale.Y := 1
      else
        FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].TextureScale.Y := Y;
      if Z = 0 then
        FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].TextureScale.Z := 1
      else
        FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].TextureScale.Z := Z;
      EditFrmOSWMaterialLibraryMaterialScale.Text :=
        FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].TextureScale.AsString;
      if VectorEditorForm.Modified = True then
        FModified := True;
    end;
  end;
end;

procedure TFormOSWMaterialLibrary.ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTextureChange(Sender: TObject);
begin
  if Assigned(FClassMaterialLibrary) then
  begin
    if ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.ItemIndex > 0 then
      FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].Texture2Name :=
        ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.Items[
          ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.ItemIndex]
    else
      FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].Texture2Name := '';
    FModified := True;
  end;
end;

procedure TFormOSWMaterialLibrary.FrmOSWMaterialLibraryFileSaveClick(Sender: TObject);
begin
  if Assigned(FClassMaterialLibrary) then
  begin
    Save;
    FModified := False;
  end;
end;

procedure TFormOSWMaterialLibrary.FrmOSWMaterialLibrarySearchByMaterialNameClick(Sender: TObject);
var
  S: string;
  I: Integer;
begin
  if Assigned(FClassMaterialLibrary) then
  begin
    S := 'Enter Rase Name';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      for I := 0 to FClassMaterialLibrary.Materials.Count - 1 do
        if FClassMaterialLibrary.Materials[I].Name = S then
          ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex := I;
    end;
  end;
end;

procedure TFormOSWMaterialLibrary.ButtonFrmOSWMaterialLibraryAddClick(Sender: TObject);
var
  S: string;
begin
  if Assigned(FClassMaterialLibrary) then
  begin
    S := 'Enter Material Name';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FClassMaterialLibrary.Materials.Add.Name := S;
      RefreshMaterialList;
      FModified := True;
      FrmOSWMaterialLibraryFileSaveAs.Enabled := True;
      FrmOSWMaterialLibraryFileSave.Enabled := True;
    end;
  end;
end;

procedure TFormOSWMaterialLibrary.ButtonFrmOSWMaterialLibraryRemoveClick(Sender: TObject);
begin
  if Assigned(FClassMaterialLibrary) then
  begin
    FClassMaterialLibrary.Materials.Delete(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex);
    RefreshMaterialList;
    MaterialDisable;
    FModified := True;
    if FClassMaterialLibrary.Materials.Count = 0 then
    begin
      FrmOSWMaterialLibraryFileSaveAs.Enabled := False;
      FrmOSWMaterialLibraryFileSave.Enabled := False;
    end;
  end;
end;

procedure TFormOSWMaterialLibrary.ButtonFrmOSWMaterialLibraryEditClick(Sender: TObject);
begin
  if Assigned(FClassMaterialLibrary) then
  begin
    MaterialEditorForm.Execute(
      FClassMaterialLibrary.Materials[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex].Material);
    FModified := True;
  end;
end;

procedure TFormOSWMaterialLibrary.ButtonReloadClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(FClassMaterialLibrary) then
    for I := 0 to ListBoxFrmOSWMaterialLibraryMaterials.Count - 1 do
      if ListBoxFrmOSWMaterialLibraryMaterials.Selected[I] and (FClassMaterialLibrary.Materials[I] <> nil) then
        if (FClassMaterialLibrary.Materials[I].Material.Texture <> nil) and
          FClassMaterialLibrary.Materials[I].Material.Texture.IsHandleAllocated then
          FClassMaterialLibrary.Materials[I].Material.Texture.DestroyHandles;
end;

procedure TFormOSWMaterialLibrary.ButtonReloadLibClick(Sender: TObject);
begin
  if Assigned(FClassMaterialLibrary) then
    FClassMaterialLibrary.ReloadTextures;
end;

procedure TFormOSWMaterialLibrary.ButtonAssignClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(FClassMaterialLibrary) and (ComboBoxAssign.ItemIndex >= 0) and
    (ComboBoxAssign.ItemIndex < FClassMaterialLibrary.Materials.Count) then
    for I := 0 to ListBoxFrmOSWMaterialLibraryMaterials.Count - 1 do
      if ListBoxFrmOSWMaterialLibraryMaterials.Selected[I] and (FClassMaterialLibrary.Materials[I] <> nil) then
      begin
        FClassMaterialLibrary.Materials[I].Material.FrontProperties.Assign(
          FClassMaterialLibrary.Materials[ComboBoxAssign.ItemIndex].Material.FrontProperties);
        FClassMaterialLibrary.Materials[I].Material.BackProperties.Assign(
          FClassMaterialLibrary.Materials[ComboBoxAssign.ItemIndex].Material.BackProperties);
      end;
end;

initialization

finalization
  ReleaseFormOSWMaterialLibrary;

end.
