unit frmDecalCollection;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Menus, XDecal;

type
  TFormDecalCollection = class(TForm)
    ButtonDecalEdit: TButton;
    ButtonDecalAdd: TButton;
    ButtonDecalRemove: TButton;
    ListBoxDecalCollection: TListBox;
    MainMenuDecalCollection: TMainMenu;
    DecalCollectionFile: TMenuItem;
    DecalCollectionOpen: TMenuItem;
    DecalCollectionSaveAs: TMenuItem;
    LabelDecalCollectionItems: TLabel;
    OpenDialogDecalCollection: TOpenDialog;
    SaveDialogDecalCollection: TSaveDialog;
    ButtonDecalNameEdit: TButton;
    ButtonDecalMaterialLibraryInterfaceEdit: TButton;
    LabelDecalCollcetionMaterialLibraryInterface: TLabel;
    EditDecalCollectionMaterialLibraryInterface: TEdit;
    DecalCollectionLoadMaterial: TMenuItem;
    OpenDialogDecalCollectionLoadMaterial: TOpenDialog;
    procedure DecalCollectionOpenClick(Sender: TObject);
    procedure DecalCollectionSaveAsClick(Sender: TObject);
    procedure ButtonDecalNameEditClick(Sender: TObject);
    procedure ButtonDecalAddClick(Sender: TObject);
    procedure ButtonDecalRemoveClick(Sender: TObject);
    procedure EditDecalCollectionMaterialLibraryInterfaceChange(Sender: TObject);
    procedure ListBoxDecalCollectionClick(Sender: TObject);
    procedure DecalCollectionLoadMaterialClick(Sender: TObject);
    procedure ButtonDecalEditClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ButtonDecalMaterialLibraryInterfaceEditClick(Sender: TObject);
  private
    FFilename: string;
    FChanged: Boolean;
    FDecalCollection: TXDecalCollection;
    procedure SetDecalCollection(Value: TXDecalCollection);
    procedure Save;
    procedure SaveAs;
    procedure RefreshDecalCollectionList;
    procedure DecalDisable;
    procedure DecalEnable;
  published
    property DecalCollection: TXDecalCollection read FDecalCollection write SetDecalCollection;
    property Filename: string read FFilename write FFilename;
  end;

function FormDecalCollection: TFormDecalCollection;
procedure ReleaseFormDecalCollection;

implementation

uses
  frmDecalEdit, frmMaterialLibrary;

{$R *.dfm}

var
  vFormDecalCollection: TFormDecalCollection;

function FormDecalCollection: TFormDecalCollection;
begin
  if vFormDecalCollection = nil then
    vFormDecalCollection := TFormDecalCollection.Create(nil);
  Result := vFormDecalCollection;
end;

procedure ReleaseFormDecalCollection;
begin
  if vFormDecalCollection <> nil then
  begin
    vFormDecalCollection.Free;
    vFormDecalCollection := nil;
  end;
end;

procedure TFormDecalCollection.SetDecalCollection(Value: TXDecalCollection);
begin
  FDecalCollection := Value;
  if FDecalCollection <> nil then
  begin
    FFilename := FDecalCollection.FileName;
    FChanged := False;
    RefreshDecalCollectionList;
    DecalDisable;
    DecalCollectionLoadMaterial.Enabled := False;
    if ListBoxDecalCollection.Count >= 1 then
    begin
      DecalCollectionLoadMaterial.Enabled := True;
      DecalCollectionSaveAs.Enabled := True;
    end
    else
    begin
      EditDecalCollectionMaterialLibraryInterface.Text := '';
      DecalCollectionSaveAs.Enabled := False;
    end;
  end;
end;

procedure TFormDecalCollection.Save;
begin
  FDecalCollection.SaveToFile(FFilename);
end;

procedure TFormDecalCollection.SaveAs;
var
  Dir: string;
begin
  if (FDecalCollection <> nil) and SaveDialogDecalCollection.Execute then
  begin
    FFilename := SaveDialogDecalCollection.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFilename, Dir) >= 0 then
      Delete(FFilename, 1, Length(Dir));
    FFilename := '.\' + FFilename;
    FDecalCollection.SaveToFile(FFilename);
    DecalCollection := FDecalCollection;
  end;
end;

procedure TFormDecalCollection.RefreshDecalCollectionList;
var
  I: Integer;
begin
  ListBoxDecalCollection.Clear;
  for I := 0 to FDecalCollection.Count - 1 do
    ListBoxDecalCollection.Items.Add(TXDecalItem(FDecalCollection.Items[I]).Name);
end;

procedure TFormDecalCollection.DecalDisable;
begin
  ButtonDecalNameEdit.Enabled := False;
  ButtonDecalRemove.Enabled := False;
  ButtonDecalEdit.Enabled := False;
  LabelDecalCollcetionMaterialLibraryInterface.Enabled := False;
  EditDecalCollectionMaterialLibraryInterface.Enabled := False;
  ButtonDecalMaterialLibraryInterfaceEdit.Enabled := False;
end;

procedure TFormDecalCollection.DecalEnable;
begin
  ButtonDecalNameEdit.Enabled := True;
  ButtonDecalRemove.Enabled := True;
  ButtonDecalEdit.Enabled := True;
  LabelDecalCollcetionMaterialLibraryInterface.Enabled := True;
  EditDecalCollectionMaterialLibraryInterface.Enabled := True;
  ButtonDecalMaterialLibraryInterfaceEdit.Enabled := True;
end;

procedure TFormDecalCollection.DecalCollectionOpenClick(Sender: TObject);
var
  Dir: string;
begin
  if (FDecalCollection <> nil) and OpenDialogDecalCollection.Execute then
  begin
    FFilename := OpenDialogDecalCollection.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFilename, Dir) >= 0 then
      Delete(FFilename, 1, Length(Dir));
    FFilename := '.\' + FFilename;
    FDecalCollection.LoadFromFile(FFilename);
    DecalCollectionLoadMaterial.Enabled := True;
    DecalCollectionSaveAs.Enabled := True;
    RefreshDecalCollectionList;
  end;
end;

procedure TFormDecalCollection.DecalCollectionSaveAsClick(Sender: TObject);
begin
  SaveAs;
end;

procedure TFormDecalCollection.ButtonDecalNameEditClick(Sender: TObject);
var
  Name: string;
begin
  if FDecalCollection <> nil then
  begin
    Name := 'Default String';
    if InputQuery('Input Box', 'Prompt', Name) then
    begin
      TXDecalItem(FDecalCollection.Items[ListBoxDecalCollection.ItemIndex]).Name := Name;
      ListBoxDecalCollection.Items[ListBoxDecalCollection.ItemIndex] := Name;
      FChanged := True;
    end;
  end;
end;

procedure TFormDecalCollection.ButtonDecalAddClick(Sender: TObject);
var
  Name: string;
begin
  if FDecalCollection <> nil then
  begin
    Name := 'Default String';
    if InputQuery('Input Box', 'Prompt', Name) then
    begin
      FDecalCollection.AddDecalItem;
      TXDecalItem(FDecalCollection.Items[FDecalCollection.Count - 1]).Name := Name;
      RefreshDecalCollectionList;
      DecalCollectionLoadMaterial.Enabled := True;
      DecalCollectionSaveAs.Enabled := True;
      FChanged := True;
    end;
  end;
end;

procedure TFormDecalCollection.ButtonDecalRemoveClick(Sender: TObject);
begin
  if FDecalCollection <> nil then
  begin
    FChanged := True;
    FDecalCollection.DeleteDecalItem(ListBoxDecalCollection.ItemIndex);
    RefreshDecalCollectionList;
    DecalDisable;
    if ListBoxDecalCollection.Count = 0 then
    begin
      DecalCollectionLoadMaterial.Enabled := False;
      EditDecalCollectionMaterialLibraryInterface.Text := '';
      DecalCollectionSaveAs.Enabled := False;
    end;
  end;
end;

procedure TFormDecalCollection.EditDecalCollectionMaterialLibraryInterfaceChange(Sender: TObject);
begin
  if FDecalCollection <> nil then
  begin
  end;
end;

procedure TFormDecalCollection.ListBoxDecalCollectionClick(Sender: TObject);
begin
  if (FDecalCollection <> nil) and (ListBoxDecalCollection.ItemIndex >= 0) and
    (ListBoxDecalCollection.ItemIndex < ListBoxDecalCollection.Count) then
  begin
    DecalEnable;
    DecalCollectionLoadMaterial.Enabled := True;
    DecalCollectionSaveAs.Enabled := True;
  end;
end;

procedure TFormDecalCollection.DecalCollectionLoadMaterialClick(Sender: TObject);
begin
  if (FDecalCollection <> nil) and OpenDialogDecalCollectionLoadMaterial.Execute then
  begin
    FDecalCollection.MaterialLibraryInterface.LoadFromFile(OpenDialogDecalCollectionLoadMaterial.FileName);
    EditDecalCollectionMaterialLibraryInterface.Text := OpenDialogDecalCollectionLoadMaterial.FileName;
  end;
end;

procedure TFormDecalCollection.ButtonDecalEditClick(Sender: TObject);
begin
  if FDecalCollection <> nil then
  begin
    FormDecalEdit.Decal := FDecalCollection.GetDecal(ListBoxDecalCollection.ItemIndex);
    if FormDecalEdit.Decal <> nil then
      FormDecalEdit.Show;
    FChanged := True;
  end;
end;

procedure TFormDecalCollection.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (FDecalCollection <> nil) and (FChanged = True) then
    if Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES then
      if FFilename = '' then
        SaveAs
      else
        Save;
end;

procedure TFormDecalCollection.ButtonDecalMaterialLibraryInterfaceEditClick(Sender: TObject);
begin
  FormMaterialLibrary.ClassMaterialLibrary := FDecalCollection.MaterialLibraryInterface;
  FormMaterialLibrary.Show;
end;

initialization

finalization
  ReleaseFormDecalCollection;

end.
