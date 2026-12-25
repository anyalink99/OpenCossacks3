unit frmMaterialLibrary;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Menus, Buttons, OSWTexture,
  XMaterialLibraryInterface;

type
  TFormMaterialLibrary = class(TForm)
    MainMenuFrmMaterialLibrary: TMainMenu;
    OpenDialogFrmMaterialLibrary: TOpenDialog;
    SaveDialogFrmMaterialLibrary: TSaveDialog;
    ButtonFrmMaterialLibraryAdd: TButton;
    ButtonFrmMaterialLibraryRemove: TButton;
    ButtonFrmMaterialLibraryEdit: TButton;
    ListBoxFrmMaterialLibraryMaterials: TListBox;
    FrmMaterialLibraryFile: TMenuItem;
    FrmMaterialLibrarySearch: TMenuItem;
    FrmMaterialLibrarySearchByMaterialName: TMenuItem;
    FrmMaterialLibraryFileOpen: TMenuItem;
    FrmMaterialLibraryFileSaveAs: TMenuItem;
    LabelFrmMaterialLibraryMaterialName: TLabel;
    EditFrmMaterialLibraryMaterialName: TEdit;
    LabelFrmMaterialLibraryMaterialShader: TLabel;
    LabelFrmMaterialLibraryMaterialTextureOffset: TLabel;
    LabelFrmMaterialLibraryMaterialTextureScale: TLabel;
    LabelFrmMaterialLibrarySecondaryTexture: TLabel;
    EditFrmMaterialLibraryMaterialShader: TEdit;
    ComboBoxFrmMaterialLibraryMaterialSecondaryTexture: TComboBox;
    EditFrmMaterialLibraryMaterialTextureOffset: TEdit;
    EditFrmMaterialLibraryMaterialScale: TEdit;
    SpeedButtonFrmMaterialLibraryTextureScale: TSpeedButton;
    SpeedButtonFrmMaterialLibraryTextureOffset: TSpeedButton;
    FrmMaterialLibraryFileSave: TMenuItem;
    ButtonReload: TButton;
    ComboBoxAssign: TComboBox;
    ButtonAssign: TButton;
    ButtonTextureLibrary: TButton;
    LabelTextureCalcWidth: TLabel;
    LabelTextureCalcHeight: TLabel;
    LabelTextureCalcX: TLabel;
    LabelTextureCalcY: TLabel;
    LabelTextureCalcW: TLabel;
    LabelTextureCalcH: TLabel;
    EditTextureCalcWidth: TEdit;
    EditTextureCalcHeight: TEdit;
    EditTextureCalcX: TEdit;
    EditTextureCalcY: TEdit;
    EditTextureCalcW: TEdit;
    EditTextureCalcH: TEdit;
    LabelMaterialTextureLibName: TLabel;
    EditMaterialLibTexture: TEdit;
    ButtonTextureCalc: TButton;
    ButtonFindOnMapIncChildren: TButton;
    ButtonFindOnMap: TButton;
    procedure FrmMaterialLibraryFileOpenClick(Sender: TObject);
    procedure ListBoxFrmMaterialLibraryMaterialsClick(Sender: TObject);
    procedure FrmMaterialLibraryFileSaveAsClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure EditFrmMaterialLibraryMaterialNameChange(Sender: TObject);
    procedure EditFrmMaterialLibraryMaterialShaderChange(Sender: TObject);
    procedure SpeedButtonFrmMaterialLibraryTextureOffsetClick(Sender: TObject);
    procedure EditFrmMaterialLibraryMaterialTextureOffsetChange(Sender: TObject);
    procedure EditFrmMaterialLibraryMaterialScaleChange(Sender: TObject);
    procedure SpeedButtonFrmMaterialLibraryTextureScaleClick(Sender: TObject);
    procedure ComboBoxFrmMaterialLibraryMaterialSecondaryTextureChange(Sender: TObject);
    procedure FrmMaterialLibraryFileSaveClick(Sender: TObject);
    procedure FrmMaterialLibrarySearchByMaterialNameClick(Sender: TObject);
    procedure ButtonFrmMaterialLibraryAddClick(Sender: TObject);
    procedure ButtonFrmMaterialLibraryRemoveClick(Sender: TObject);
    procedure ButtonFrmMaterialLibraryEditClick(Sender: TObject);
    procedure ButtonReloadClick(Sender: TObject);
    procedure ButtonAssignClick(Sender: TObject);
    procedure ButtonTextureLibraryClick(Sender: TObject);
    procedure EditTextureCalcWidthChange(Sender: TObject);
    procedure EditTextureCalcXChange(Sender: TObject);
    procedure EditTextureCalcYChange(Sender: TObject);
    procedure EditTextureCalcWChange(Sender: TObject);
    procedure EditTextureCalcHChange(Sender: TObject);
    procedure EditTextureCalcWidthKeyPress(Sender: TObject; var Key: Char);
    procedure EditMaterialLibTextureChange(Sender: TObject);
    procedure ButtonTextureCalcClick(Sender: TObject);
    procedure ButtonFindOnMapIncChildrenClick(Sender: TObject);
    procedure ButtonFindOnMapClick(Sender: TObject);
  private
    FClassMaterialLibrary: TXMaterialLibraryInterface;
    FFileName: string;
    FChanged: Boolean;
    FFindIndex: Integer;
    procedure SetClassMaterialLibrary(Value: TXMaterialLibraryInterface);
  public
    procedure RefreshMaterialList;
    procedure MaterialDisable;
    procedure MaterialEnable;
    procedure SecondaryTextureItems;
    procedure SaveAs;
    procedure Save;
    procedure SelectByName(AName: string);
  published
    property ClassMaterialLibrary: TXMaterialLibraryInterface read FClassMaterialLibrary write SetClassMaterialLibrary;
    property Filename: string read FFileName write FFileName;
  end;

function FormMaterialLibrary: TFormMaterialLibrary;
procedure ReleaseFormMaterialLibrary;

implementation

uses
  OSWOpenGLTokens, OSWScene, OSWGraphics, XProject, XGameObject, FVectorEditor, FMaterialEditorForm, frmTools,
  frmImageSize, frmTexturesLibrary;

{$R *.dfm}

var
  vFormMaterialLibrary: TFormMaterialLibrary;

function FormMaterialLibrary: TFormMaterialLibrary;
begin
  if vFormMaterialLibrary = nil then
    vFormMaterialLibrary := TFormMaterialLibrary.Create(nil);
  Result := vFormMaterialLibrary;
end;

procedure ReleaseFormMaterialLibrary;
begin
  if vFormMaterialLibrary <> nil then
  begin
    vFormMaterialLibrary.Free;
    vFormMaterialLibrary := nil;
  end;
end;

procedure TFormMaterialLibrary.RefreshMaterialList;
var
  I: Integer;
begin
  if ClassMaterialLibrary <> nil then
    ListBoxFrmMaterialLibraryMaterials.Clear;
  for I := 0 to ClassMaterialLibrary.CountMaterials - 1 do
    ListBoxFrmMaterialLibraryMaterials.Items.Add(ClassMaterialLibrary.GetMaterialLib(I).Name);
end;

procedure TFormMaterialLibrary.MaterialDisable;
begin
  ButtonFrmMaterialLibraryRemove.Enabled := False;
  ButtonFrmMaterialLibraryEdit.Enabled := False;
  LabelFrmMaterialLibraryMaterialName.Enabled := False;
  LabelFrmMaterialLibraryMaterialShader.Enabled := False;
  LabelFrmMaterialLibraryMaterialTextureOffset.Enabled := False;
  LabelFrmMaterialLibraryMaterialTextureScale.Enabled := False;
  LabelFrmMaterialLibrarySecondaryTexture.Enabled := False;
  EditMaterialLibTexture.Enabled := False;
  EditFrmMaterialLibraryMaterialName.Enabled := False;
  EditFrmMaterialLibraryMaterialShader.Enabled := False;
  EditFrmMaterialLibraryMaterialTextureOffset.Enabled := False;
  EditFrmMaterialLibraryMaterialScale.Enabled := False;
  ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.Enabled := False;
  SpeedButtonFrmMaterialLibraryTextureOffset.Enabled := False;
  SpeedButtonFrmMaterialLibraryTextureScale.Enabled := False;
  ButtonFindOnMapIncChildren.Enabled := False;
  ButtonFindOnMap.Enabled := False;
  EditTextureCalcWidth.Enabled := False;
  EditTextureCalcHeight.Enabled := False;
  EditTextureCalcX.Enabled := False;
  EditTextureCalcY.Enabled := False;
  EditTextureCalcW.Enabled := False;
  EditTextureCalcH.Enabled := False;
  LabelTextureCalcWidth.Enabled := False;
  LabelTextureCalcHeight.Enabled := False;
  LabelTextureCalcX.Enabled := False;
  LabelTextureCalcY.Enabled := False;
  LabelTextureCalcW.Enabled := False;
  LabelTextureCalcH.Enabled := False;
  TXFrmTools.SetValue(EditTextureCalcWidth, '256');
  TXFrmTools.SetValue(EditTextureCalcHeight, '256');
  TXFrmTools.SetValue(EditTextureCalcX, '0');
  TXFrmTools.SetValue(EditTextureCalcY, '0');
  TXFrmTools.SetValue(EditTextureCalcW, '256');
  TXFrmTools.SetValue(EditTextureCalcH, '256');
  EditFrmMaterialLibraryMaterialName.OnChange := nil;
  EditFrmMaterialLibraryMaterialName.Text := '';
  EditFrmMaterialLibraryMaterialName.OnChange := EditFrmMaterialLibraryMaterialNameChange;
  TXFrmTools.SetValue(EditMaterialLibTexture, '');
  EditFrmMaterialLibraryMaterialTextureOffset.OnChange := nil;
  EditFrmMaterialLibraryMaterialTextureOffset.Text := '';
  EditFrmMaterialLibraryMaterialTextureOffset.OnChange := EditFrmMaterialLibraryMaterialTextureOffsetChange;
  EditFrmMaterialLibraryMaterialScale.OnChange := nil;
  EditFrmMaterialLibraryMaterialScale.Text := '';
  EditFrmMaterialLibraryMaterialScale.OnChange := EditFrmMaterialLibraryMaterialScaleChange;
end;

procedure TFormMaterialLibrary.MaterialEnable;
begin
  ButtonFrmMaterialLibraryRemove.Enabled := True;
  ButtonFrmMaterialLibraryEdit.Enabled := True;
  LabelFrmMaterialLibraryMaterialName.Enabled := True;
  LabelFrmMaterialLibraryMaterialTextureOffset.Enabled := True;
  LabelFrmMaterialLibraryMaterialTextureScale.Enabled := True;
  LabelFrmMaterialLibrarySecondaryTexture.Enabled := True;
  EditFrmMaterialLibraryMaterialName.Enabled := True;
  EditMaterialLibTexture.Enabled := True;
  EditFrmMaterialLibraryMaterialTextureOffset.Enabled := True;
  EditFrmMaterialLibraryMaterialScale.Enabled := True;
  ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.Enabled := True;
  SpeedButtonFrmMaterialLibraryTextureOffset.Enabled := True;
  SpeedButtonFrmMaterialLibraryTextureScale.Enabled := True;
  ButtonFindOnMapIncChildren.Enabled := True;
  ButtonFindOnMap.Enabled := True;
  EditTextureCalcWidth.Enabled := True;
  EditTextureCalcHeight.Enabled := True;
  EditTextureCalcX.Enabled := True;
  EditTextureCalcY.Enabled := True;
  EditTextureCalcW.Enabled := True;
  EditTextureCalcH.Enabled := True;
  LabelTextureCalcWidth.Enabled := True;
  LabelTextureCalcHeight.Enabled := True;
  LabelTextureCalcX.Enabled := True;
  LabelTextureCalcY.Enabled := True;
  LabelTextureCalcW.Enabled := True;
  LabelTextureCalcH.Enabled := True;
  TXFrmTools.SetValue(EditTextureCalcX,
    Round(StrToIntDef(EditTextureCalcWidth.Text,
      0) * ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.X));
  TXFrmTools.SetValue(EditTextureCalcY,
    Round(StrToIntDef(EditTextureCalcHeight.Text,
      0) * ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.Y));
  TXFrmTools.SetValue(EditTextureCalcW,
    Round(StrToIntDef(EditTextureCalcWidth.Text,
      0) * ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.X));
  TXFrmTools.SetValue(EditTextureCalcH,
    Round(StrToIntDef(EditTextureCalcHeight.Text,
      0) * ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Y));
  TXFrmTools.SetValue(EditMaterialLibTexture,
    ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Material.LibTextureName);
  EditFrmMaterialLibraryMaterialName.OnChange := nil;
  EditFrmMaterialLibraryMaterialName.Text :=
    ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Name;
  EditFrmMaterialLibraryMaterialName.OnChange := EditFrmMaterialLibraryMaterialNameChange;
  EditFrmMaterialLibraryMaterialTextureOffset.OnChange := nil;
  EditFrmMaterialLibraryMaterialTextureOffset.Text :=
    ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.AsString;
  EditFrmMaterialLibraryMaterialTextureOffset.OnChange := EditFrmMaterialLibraryMaterialTextureOffsetChange;
  EditFrmMaterialLibraryMaterialScale.OnChange := nil;
  EditFrmMaterialLibraryMaterialScale.Text :=
    ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.AsString;
  EditFrmMaterialLibraryMaterialScale.OnChange := EditFrmMaterialLibraryMaterialScaleChange;
end;

procedure TFormMaterialLibrary.SecondaryTextureItems;
var
  I: Integer;
begin
  ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.Clear;
  ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.Items.Add(' ');
  for I := 0 to ClassMaterialLibrary.CountMaterials - 1 do
    if LowerCase(ClassMaterialLibrary.GetMaterialLib(I).Name) <>
      LowerCase(ListBoxFrmMaterialLibraryMaterials.Items[ListBoxFrmMaterialLibraryMaterials.ItemIndex]) then
      ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.Items.Add(ClassMaterialLibrary.GetMaterialLib(I).Name);
  I := ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.Items.IndexOf(
    ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Texture2Name);
  if I >= 0 then
    ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.ItemIndex := I
  else
    ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.ItemIndex := 0;
end;

procedure TFormMaterialLibrary.SaveAs;
begin
  if SaveDialogFrmMaterialLibrary.Execute then
  begin
    FFileName := SaveDialogFrmMaterialLibrary.FileName;
    ClassMaterialLibrary.SaveToFile(FileName);
  end;
end;

procedure TFormMaterialLibrary.Save;
begin
  ClassMaterialLibrary.SaveToFile(FileName);
end;

procedure TFormMaterialLibrary.SetClassMaterialLibrary(Value: TXMaterialLibraryInterface);
var
  I: Integer;
begin
  FClassMaterialLibrary := Value;
  if FClassMaterialLibrary <> nil then
  begin
    FFileName := FClassMaterialLibrary.FileNameMaterialLibrary;
    FChanged := False;
    RefreshMaterialList;
    MaterialDisable;
    if ClassMaterialLibrary.CountMaterials = 0 then
    begin
      FrmMaterialLibraryFileSaveAs.Enabled := False;
      FrmMaterialLibraryFileSave.Enabled := False;
    end;
    ComboBoxAssign.Clear;
    for I := 0 to ClassMaterialLibrary.CountMaterials - 1 do
      ComboBoxAssign.Items.Add(ClassMaterialLibrary.GetMaterialLib(I).Name);
    ComboBoxAssign.ItemIndex := 0;
  end;
end;

procedure TFormMaterialLibrary.FrmMaterialLibraryFileOpenClick(Sender: TObject);
var
  Path: string;
begin
  if (ClassMaterialLibrary <> nil) and OpenDialogFrmMaterialLibrary.Execute then
  begin
    FFileName := OpenDialogFrmMaterialLibrary.FileName;
    Path := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Path) >= 0 then
      Delete(FFileName, 1, Length(Path));
    FFileName := '.\' + FFileName;
    ClassMaterialLibrary.LoadFromFile(FFileName);
    RefreshMaterialList;
    if ClassMaterialLibrary.CountMaterials > 0 then
    begin
      FrmMaterialLibraryFileSaveAs.Enabled := True;
      FrmMaterialLibraryFileSave.Enabled := True;
    end;
  end;
end;

procedure TFormMaterialLibrary.ListBoxFrmMaterialLibraryMaterialsClick(Sender: TObject);
begin
  if (ClassMaterialLibrary <> nil) and (ListBoxFrmMaterialLibraryMaterials.ItemIndex >= 0) and
    (ListBoxFrmMaterialLibraryMaterials.ItemIndex < ListBoxFrmMaterialLibraryMaterials.Count) then
  begin
    ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.OnChange := nil;
    MaterialEnable;
    SecondaryTextureItems;
    ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.OnChange :=
      ComboBoxFrmMaterialLibraryMaterialSecondaryTextureChange;
  end;
end;

procedure TFormMaterialLibrary.FrmMaterialLibraryFileSaveAsClick(Sender: TObject);
begin
  if ClassMaterialLibrary <> nil then
    SaveAs;
end;

procedure TFormMaterialLibrary.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (ClassMaterialLibrary <> nil) and (FChanged = True) and
    (Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES) then
    if FFileName = '' then
      SaveAs
    else
      Save;
end;

procedure TFormMaterialLibrary.EditFrmMaterialLibraryMaterialNameChange(Sender: TObject);
begin
  if ClassMaterialLibrary <> nil then
  begin
    ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Name :=
      EditFrmMaterialLibraryMaterialName.Text;
    ListBoxFrmMaterialLibraryMaterials.Items[ListBoxFrmMaterialLibraryMaterials.ItemIndex] :=
      ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Name;
    FChanged := True;
  end;
end;

procedure TFormMaterialLibrary.EditMaterialLibTextureChange(Sender: TObject);
begin
  if ClassMaterialLibrary <> nil then
  begin
    ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Material.LibTextureName :=
      EditMaterialLibTexture.Text;
    FChanged := True;
  end;
end;

procedure TFormMaterialLibrary.EditFrmMaterialLibraryMaterialShaderChange(Sender: TObject);
begin
  if ClassMaterialLibrary <> nil then
  begin
  end;
end;

procedure TFormMaterialLibrary.SpeedButtonFrmMaterialLibraryTextureOffsetClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if ClassMaterialLibrary <> nil then
  begin
    X := ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.X;
    Y := ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.Y;
    Z := ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.X := X;
      ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.Y := Y;
      ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.Z := Z;
      if VectorEditorForm.Modified = True then
        FChanged := True;
      ListBoxFrmMaterialLibraryMaterialsClick(ListBoxFrmMaterialLibraryMaterials);
    end;
  end;
end;

procedure TFormMaterialLibrary.EditFrmMaterialLibraryMaterialTextureOffsetChange(Sender: TObject);
begin
  if ClassMaterialLibrary <> nil then
  begin
  end;
end;

procedure TFormMaterialLibrary.EditFrmMaterialLibraryMaterialScaleChange(Sender: TObject);
begin
  if ClassMaterialLibrary <> nil then
  begin
  end;
end;

procedure TFormMaterialLibrary.SpeedButtonFrmMaterialLibraryTextureScaleClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if ClassMaterialLibrary <> nil then
  begin
    X := ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.X;
    Y := ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Y;
    Z := ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      if X = 0 then
        ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.X := 1
      else
        ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.X := X;
      if Y = 0 then
        ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Y := 1
      else
        ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Y := Y;
      if Z = 0 then
        ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Z := 1
      else
        ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Z := Z;
      if VectorEditorForm.Modified = True then
        FChanged := True;
      ListBoxFrmMaterialLibraryMaterialsClick(ListBoxFrmMaterialLibraryMaterials);
    end;
  end;
end;

procedure TFormMaterialLibrary.ComboBoxFrmMaterialLibraryMaterialSecondaryTextureChange(Sender: TObject);
begin
  if ClassMaterialLibrary <> nil then
  begin
    if ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.ItemIndex > 0 then
      ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Texture2Name :=
        ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.Items[
          ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.ItemIndex]
    else
      ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Texture2Name := '';
    FChanged := True;
  end;
end;

procedure TFormMaterialLibrary.FrmMaterialLibraryFileSaveClick(Sender: TObject);
begin
  if ClassMaterialLibrary <> nil then
  begin
    if FileName = '' then
      SaveAs
    else
      Save;
    FChanged := False;
  end;
end;

procedure TFormMaterialLibrary.FrmMaterialLibrarySearchByMaterialNameClick(Sender: TObject);
var
  I, J: Integer;
  S: string;
begin
  if ClassMaterialLibrary <> nil then
  begin
    S := 'Enter Rase Name';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      S := LowerCase(S);
      for I := 0 to ClassMaterialLibrary.CountMaterials - 1 do
        if Pos(S, LowerCase(ClassMaterialLibrary.GetMaterialLib(I).Name)) > 0 then
        begin
          for J := ListBoxFrmMaterialLibraryMaterials.Count - 1 downto 0 do
            ListBoxFrmMaterialLibraryMaterials.Selected[J] := False;
          ListBoxFrmMaterialLibraryMaterials.ItemIndex := I;
          ListBoxFrmMaterialLibraryMaterials.Selected[I] := True;
          ListBoxFrmMaterialLibraryMaterialsClick(ListBoxFrmMaterialLibraryMaterials);
          Exit;
        end;
    end;
    ShowMessage('No material with such sub-name');
  end;
end;

procedure TFormMaterialLibrary.ButtonFrmMaterialLibraryAddClick(Sender: TObject);
var
  S: string;
begin
  if ClassMaterialLibrary <> nil then
  begin
    S := 'Enter Material Name';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ClassMaterialLibrary.Add(S);
      RefreshMaterialList;
      ListBoxFrmMaterialLibraryMaterials.ItemIndex := ListBoxFrmMaterialLibraryMaterials.Count - 1;
      ListBoxFrmMaterialLibraryMaterialsClick(ListBoxFrmMaterialLibraryMaterials);
      FChanged := True;
      FrmMaterialLibraryFileSaveAs.Enabled := True;
      FrmMaterialLibraryFileSave.Enabled := True;
    end;
  end;
end;

procedure TFormMaterialLibrary.ButtonFrmMaterialLibraryRemoveClick(Sender: TObject);
var
  I: Integer;
begin
  if ClassMaterialLibrary <> nil then
  begin
    for I := ListBoxFrmMaterialLibraryMaterials.Count - 1 downto 0 do
    begin
      if ListBoxFrmMaterialLibraryMaterials.Selected[I] then
        ClassMaterialLibrary.Remove(I);
    end;
    RefreshMaterialList;
    MaterialDisable;
    FChanged := True;
    if ClassMaterialLibrary.CountMaterials = 0 then
    begin
      FrmMaterialLibraryFileSaveAs.Enabled := False;
      FrmMaterialLibraryFileSave.Enabled := False;
    end;
  end;
end;

procedure TFormMaterialLibrary.ButtonFrmMaterialLibraryEditClick(Sender: TObject);
begin
  if (ClassMaterialLibrary <> nil) and (ListBoxFrmMaterialLibraryMaterials.ItemIndex >= 0) and
    (ListBoxFrmMaterialLibraryMaterials.ItemIndex < ListBoxFrmMaterialLibraryMaterials.Count) then
  begin
    MaterialEditorForm.Execute(
      ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Material);
    FChanged := True;
  end;
end;

procedure TFormMaterialLibrary.SelectByName(AName: string);
var
  I: Integer;
begin
  for I := 0 to ListBoxFrmMaterialLibraryMaterials.Count - 1 do
    if SameText(ListBoxFrmMaterialLibraryMaterials.Items[I], AName) then
    begin
      ListBoxFrmMaterialLibraryMaterials.ItemIndex := I;
      ListBoxFrmMaterialLibraryMaterialsClick(ListBoxFrmMaterialLibraryMaterials);
      Break;
    end;
end;

procedure TFormMaterialLibrary.ButtonReloadClick(Sender: TObject);
begin
  if ClassMaterialLibrary <> nil then
    ClassMaterialLibrary.MaterialLibrary.ReloadTextures;
end;

procedure TFormMaterialLibrary.ButtonAssignClick(Sender: TObject);
var
  I: Integer;
begin
  if (ClassMaterialLibrary <> nil) and (ComboBoxAssign.ItemIndex >= 0) and
    (ComboBoxAssign.ItemIndex < ClassMaterialLibrary.CountMaterials) then
  begin
    for I := 0 to ListBoxFrmMaterialLibraryMaterials.Count - 1 do
    begin
      if ListBoxFrmMaterialLibraryMaterials.Selected[I] and (ClassMaterialLibrary.GetMaterialLib(I) <> nil) then
      begin
        ClassMaterialLibrary.GetMaterialLib(I).Material.FrontProperties.Assign(
          ClassMaterialLibrary.GetMaterialLib(ComboBoxAssign.ItemIndex).Material.FrontProperties);
        ClassMaterialLibrary.GetMaterialLib(I).Material.BackProperties.Assign(
          ClassMaterialLibrary.GetMaterialLib(ComboBoxAssign.ItemIndex).Material.BackProperties);
        ClassMaterialLibrary.GetMaterialLib(I).Material.FaceCulling :=
          ClassMaterialLibrary.GetMaterialLib(ComboBoxAssign.ItemIndex).Material.FaceCulling;
        ClassMaterialLibrary.GetMaterialLib(I).Material.BlendingMode :=
          ClassMaterialLibrary.GetMaterialLib(ComboBoxAssign.ItemIndex).Material.BlendingMode;
      end;
    end;
  end;
end;

procedure TFormMaterialLibrary.ButtonTextureLibraryClick(Sender: TObject);
begin
  if (ClassMaterialLibrary <> nil) and (ClassMaterialLibrary.MaterialLibrary.TextureLibrary <> nil) then
    TFormTexturesLibrary.Execute(ClassMaterialLibrary.MaterialLibrary.TextureLibrary);
end;

procedure TFormMaterialLibrary.EditTextureCalcWidthChange(Sender: TObject);
begin
  if ClassMaterialLibrary <> nil then
  begin
    TXFrmTools.SetValue(EditTextureCalcX,
      Round(StrToIntDef(EditTextureCalcWidth.Text,
        0) * ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.X));
    TXFrmTools.SetValue(EditTextureCalcY,
      Round(StrToIntDef(EditTextureCalcHeight.Text,
        0) * ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.Y));
    TXFrmTools.SetValue(EditTextureCalcW,
      Round(StrToIntDef(EditTextureCalcWidth.Text,
        0) * ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.X));
    TXFrmTools.SetValue(EditTextureCalcH,
      Round(StrToIntDef(EditTextureCalcHeight.Text,
        0) * ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Y));
  end;
end;

procedure TFormMaterialLibrary.EditTextureCalcXChange(Sender: TObject);
begin
  if ClassMaterialLibrary <> nil then
  begin
    FChanged := True;
    ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.X :=
      StrToIntDef(EditTextureCalcX.Text, 0) / StrToIntDef(EditTextureCalcWidth.Text, 256);
    TXFrmTools.SetValue(EditFrmMaterialLibraryMaterialTextureOffset,
      ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.AsString);
  end;
end;

procedure TFormMaterialLibrary.EditTextureCalcYChange(Sender: TObject);
begin
  if ClassMaterialLibrary <> nil then
  begin
    FChanged := True;
    ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.Y :=
      StrToIntDef(EditTextureCalcY.Text, 0) / StrToIntDef(EditTextureCalcHeight.Text, 256);
    TXFrmTools.SetValue(EditFrmMaterialLibraryMaterialTextureOffset,
      ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.AsString);
  end;
end;

procedure TFormMaterialLibrary.EditTextureCalcWChange(Sender: TObject);
begin
  if ClassMaterialLibrary <> nil then
  begin
    FChanged := True;
    ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.X :=
      StrToIntDef(EditTextureCalcW.Text, 0) / StrToIntDef(EditTextureCalcWidth.Text, 256);
    TXFrmTools.SetValue(EditFrmMaterialLibraryMaterialScale,
      ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.AsString);
  end;
end;

procedure TFormMaterialLibrary.EditTextureCalcHChange(Sender: TObject);
begin
  if ClassMaterialLibrary <> nil then
  begin
    FChanged := True;
    ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Y :=
      StrToIntDef(EditTextureCalcH.Text, 0) / StrToIntDef(EditTextureCalcHeight.Text, 256);
    TXFrmTools.SetValue(EditFrmMaterialLibraryMaterialScale,
      ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.AsString);
  end;
end;

procedure TFormMaterialLibrary.EditTextureCalcWidthKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key in [#8, '0'..'9']) = False then
    Key := #0;
end;

procedure TFormMaterialLibrary.ButtonTextureCalcClick(Sender: TObject);
var
  Bitmap32: TOSWBitmap32;
  Bitmap: TBitmap;
  R: TRect;
  Temp: Integer;
begin
  if (ClassMaterialLibrary <> nil) and (ListBoxFrmMaterialLibraryMaterials.ItemIndex >= 0) then
  begin
    Bitmap32 :=
      ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Material.Texture.Image.
        GetBitmap32(
      GL_TEXTURE_2D);
    if Bitmap32 <> nil then
    begin
      Bitmap := nil;
      try
        Bitmap := Bitmap32.Create32BitsBitmap(nil);
        R.Left :=
          Round(ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex)
            .TextureOffset.X * Bitmap.Width);
        R.Top := Bitmap.Height -
          Round(ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex)
            .TextureOffset.Y * Bitmap.Height);
        R.Right := R.Left +
          Round(ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex)
            .TextureScale.X * Bitmap.Width);
        R.Bottom := R.Top +
          Round(ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex)
            .TextureScale.Y * Bitmap.Height);
        if TFormImageSize.Execute(Bitmap, R) then
        begin
          FChanged := True;
          if R.Left > R.Right then
          begin
            Temp := R.Right;
            R.Right := R.Left;
            R.Left := Temp;
          end;
          if R.Top > R.Bottom then
          begin
            Temp := R.Top;
            R.Top := R.Bottom;
            R.Bottom := Temp;
          end;
          ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.X :=
            R.Left / Bitmap.Width;
          ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.Y :=
            (Bitmap.Height - R.Top) / Bitmap.Height;
          ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.X :=
            (R.Right - R.Left) / Bitmap.Width;
          ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Y :=
            (R.Bottom - R.Top) / Bitmap.Height;
          ListBoxFrmMaterialLibraryMaterialsClick(ListBoxFrmMaterialLibraryMaterials);
        end;
      finally
        Bitmap.Free;
      end;
    end;
    ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex)
      .Material.Texture.Image.ReleaseBitmap32;
  end;
end;

procedure TFormMaterialLibrary.ButtonFindOnMapIncChildrenClick(Sender: TObject);

  function ChildHasMaterial(AObject: TXGameObject; AMaterial: TOSWLibMaterial): Boolean;
  var
    I: Integer;
  begin
    Result := False;
    for I := 0 to AObject.CountChildGameObject - 1 do
    begin
      if AObject.ChildGameObject[I].LibMaterial = AMaterial then
        Result := True
      else
        Result := ChildHasMaterial(AObject.ChildGameObject[I], AMaterial);
      if Result then
        Break;
    end;
  end;

var
  I: Integer;
  LibMaterial: TOSWLibMaterial;
  GameObject: TXGameObject;
begin
  if (ClassMaterialLibrary <> nil) and (gProject <> nil) and
    (ListBoxFrmMaterialLibraryMaterials.ItemIndex >= 0) and
    (ListBoxFrmMaterialLibraryMaterials.ItemIndex < ListBoxFrmMaterialLibraryMaterials.Count) then
  begin
    LibMaterial := ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex);
    if (FFindIndex < 0) or (FFindIndex >= gProject.SpacePartition.Count - 1) then
      FFindIndex := 0;
    for I := FFindIndex to gProject.SpacePartition.Count - 1 do
    begin
      if gProject.SpacePartition[I] is TXGameObject then
      begin
        GameObject := TXGameObject(gProject.SpacePartition[I]);
        if (GameObject.LibMaterial = LibMaterial) or ChildHasMaterial(GameObject, LibMaterial) then
        begin
          FFindIndex := I + 1;
          gProject.EditManager.PickedObjects.ClearPickedObjects;
          gProject.EditManager.PickedObjects.PickObject(GameObject);
          gProject.EditManager.UpdatePicked;
          gProject.RenderTree.CameraList.MainCamera.TargetX := GameObject.Position.X;
          gProject.RenderTree.CameraList.MainCamera.TargetY := GameObject.Position.Z;
          gProject.Viewer.Invalidate;
          Break;
        end;
      end;
      FFindIndex := I;
    end;
  end;
end;

procedure TFormMaterialLibrary.ButtonFindOnMapClick(Sender: TObject);
var
  I: Integer;
  LibMaterial: TOSWLibMaterial;
  GameObject: TXGameObject;
begin
  if (ClassMaterialLibrary <> nil) and (gProject <> nil) and
    (ListBoxFrmMaterialLibraryMaterials.ItemIndex >= 0) and
    (ListBoxFrmMaterialLibraryMaterials.ItemIndex < ListBoxFrmMaterialLibraryMaterials.Count) then
  begin
    LibMaterial := ClassMaterialLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex);
    if (FFindIndex < 0) or (FFindIndex >= gProject.SpacePartition.Count - 1) then
      FFindIndex := 0;
    for I := FFindIndex to gProject.SpacePartition.Count - 1 do
    begin
      if gProject.SpacePartition[I] is TXGameObject then
      begin
        GameObject := TXGameObject(gProject.SpacePartition[I]);
        if GameObject.LibMaterial = LibMaterial then
        begin
          FFindIndex := I + 1;
          gProject.EditManager.PickedObjects.ClearPickedObjects;
          gProject.EditManager.PickedObjects.PickObject(GameObject);
          gProject.EditManager.UpdatePicked;
          gProject.RenderTree.CameraList.MainCamera.TargetX := GameObject.Position.X;
          gProject.RenderTree.CameraList.MainCamera.TargetY := GameObject.Position.Z;
          gProject.Viewer.Invalidate;
          Break;
        end;
      end;
      FFindIndex := I;
    end;
  end;
end;

initialization

finalization
  ReleaseFormMaterialLibrary;

end.
