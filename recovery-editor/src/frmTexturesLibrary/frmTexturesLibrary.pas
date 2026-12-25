unit frmTexturesLibrary;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, FRTextureEdit, OSWTexture;

type
  TFormTexturesLibrary = class(TForm)
    ListBoxTextures: TListBox;
    RTextureEdit: TRTextureEdit;
    LabelTextureName: TLabel;
    EditTextureName: TEdit;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    ButtonSave: TButton;
    SaveDialog: TSaveDialog;
    ButtonReload: TButton;
    ButtonApply: TButton;
    procedure ListBoxTexturesClick(Sender: TObject);
    procedure EditTextureNameChange(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonReloadClick(Sender: TObject);
    procedure ButtonApplyClick(Sender: TObject);
  private
    FTextureLibrary: TOSWTextureLibrary;
    FModified: Boolean;
    procedure Refresh;
    function Selected: TOSWLibTexture;
  public
    class procedure Execute(ATextureLibrary: TOSWTextureLibrary);
  end;

implementation

uses
  Math, frmTools;

{$R *.dfm}

class procedure TFormTexturesLibrary.Execute(ATextureLibrary: TOSWTextureLibrary);
begin
  with TFormTexturesLibrary.Create(nil) do
  begin
    FTextureLibrary := ATextureLibrary;
    FModified := False;
    Refresh;
    ShowModal;
  end;
end;

procedure TFormTexturesLibrary.Refresh;
var
  I, TopIndex, ItemIndex: Integer;
begin
  TopIndex := ListBoxTextures.TopIndex;
  ItemIndex := ListBoxTextures.ItemIndex;
  ListBoxTextures.Items.BeginUpdate;
  ListBoxTextures.Clear;
  for I := 0 to FTextureLibrary.Count - 1 do
    ListBoxTextures.AddItem(FTextureLibrary.LibTextureByIndex[I].Name, FTextureLibrary.LibTextureByIndex[I]);
  ListBoxTextures.Items.EndUpdate;
  ListBoxTextures.ItemIndex := Min(ItemIndex, ListBoxTextures.Count - 1);
  ListBoxTextures.TopIndex := TopIndex;
  ListBoxTexturesClick(ListBoxTextures);
end;

procedure TFormTexturesLibrary.ListBoxTexturesClick(Sender: TObject);
begin
  if Selected = nil then
  begin
    RTextureEdit.Texture := nil;
    TXFrmTools.SetValue(EditTextureName, '');
  end
  else
  begin
    RTextureEdit.Texture := Selected.Texture;
    TXFrmTools.SetValue(EditTextureName, Selected.Name);
  end;
end;

function TFormTexturesLibrary.Selected: TOSWLibTexture;
begin
  Result := nil;
  if ListBoxTextures.ItemIndex >= 0 then
    Result := TOSWLibTexture(ListBoxTextures.Items.Objects[ListBoxTextures.ItemIndex]);
end;

procedure TFormTexturesLibrary.EditTextureNameChange(Sender: TObject);
begin
  if Selected <> nil then
  begin
    Selected.Name := Trim(EditTextureName.Text);
    ListBoxTextures.Items[ListBoxTextures.ItemIndex] := Selected.Name;
    FModified := True;
  end;
end;

procedure TFormTexturesLibrary.ButtonSaveClick(Sender: TObject);
begin
  if SaveDialog.Execute then
    FTextureLibrary.SaveToFile(SaveDialog.FileName);
end;

procedure TFormTexturesLibrary.ButtonRemoveClick(Sender: TObject);
begin
  if Selected <> nil then
  begin
    if Selected.UserCount > 0 then
      ShowMessage('Can''t remove texture ''' + Selected.Name + ''' it in usage now')
    else
    begin
      Selected.Free;
      Refresh;
    end;
  end;
end;

procedure TFormTexturesLibrary.ButtonAddClick(Sender: TObject);
var
  LibTexture: TOSWLibTexture;
begin
  LibTexture := FTextureLibrary.Add;
  LibTexture.Name := 'libtexture' + IntToStr(FTextureLibrary.Count);
  Refresh;
  ListBoxTextures.ItemIndex := ListBoxTextures.Items.IndexOfObject(LibTexture);
  ListBoxTexturesClick(ListBoxTextures);
end;

procedure TFormTexturesLibrary.ButtonReloadClick(Sender: TObject);
begin
  FTextureLibrary.ReloadTextures;
end;

procedure TFormTexturesLibrary.ButtonApplyClick(Sender: TObject);
begin
  if Selected <> nil then
  begin
    Selected.Texture.Assign(RTextureEdit.Texture);
    FModified := True;
  end;
end;

end.
