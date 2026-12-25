unit frmCursorCollection;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Menus, StdCtrls, ExtCtrls, Spin, ExtDlgs,
  XCursor;

type
  TFormCursorCollection = class(TForm)
    OpenDialogCursorCollection: TOpenDialog;
    SaveDialogCursorCollection: TSaveDialog;
    MainMenuCursorCollection: TMainMenu;
    MainMenuFile: TMenuItem;
    MainMenuFileOpen: TMenuItem;
    MainMenuSaveAs: TMenuItem;
    ListBoxCursorList: TListBox;
    LabelCursorName: TLabel;
    BtnAddNewCursor: TButton;
    BtnDeleteCursor: TButton;
    LabelCursorBitmapFile: TLabel;
    TextCursorIconFile: TStaticText;
    PanelCursorIcon: TPanel;
    ImageCursorIcon: TImage;
    MainMenuCursor: TMenuItem;
    MainMenuSelectCursor: TMenuItem;
    SpinEditCursorId: TSpinEdit;
    OpenDialogCurFile: TOpenDialog;
    EditCursorName: TEdit;
    LabelCursorId: TLabel;
    Label1: TLabel;
    TextCursorTextureFile: TStaticText;
    PanelCursorTexture: TPanel;
    ImageCursorTexture: TImage;
    OpenPictureDialog: TOpenPictureDialog;
    CheckBoxUseIconCursors: TCheckBox;
    ButtonTextureMatSetup: TButton;
    SpinEditTextureCurWidth: TSpinEdit;
    SpinEditTextureCurHeight: TSpinEdit;
    LabelCurTextureWidth: TLabel;
    LabelCurTextureHeight: TLabel;
    Label2: TLabel;
    SpinEditSpotX: TSpinEdit;
    Label3: TLabel;
    SpinEditSpotY: TSpinEdit;
    procedure MainMenuFileOpenClick(Sender: TObject);
    procedure MainMenuSaveAsClick(Sender: TObject);
    procedure ListBoxCursorListClick(Sender: TObject);
    procedure OnKeyPress_DoApply(Sender: TObject; var Key: Char);
    procedure OnExit_DoApply(Sender: TObject);
    procedure BtnAddNewCursorClick(Sender: TObject);
    procedure BtnDeleteCursorClick(Sender: TObject);
    procedure MainMenuSelectCursorClick(Sender: TObject);
    procedure TextCursorTextureFileDblClick(Sender: TObject);
    procedure CheckBoxUseIconCursorsClick(Sender: TObject);
    procedure ButtonTextureMatSetupClick(Sender: TObject);
  private
    FFileName: string;
    FChanged: Boolean;
    FCursorCollection: TXCursorsCollection;
    procedure SetCursorCollection(Value: TXCursorsCollection);
    procedure RefreshCollection(ACursorItem: TXCursorItem);
    function SelectedCursor: TXCursorItem;
    procedure DoApply;
    procedure RefreshCursor;
  published
    property CursorCollection: TXCursorsCollection read FCursorCollection write SetCursorCollection;
    property FileName: string read FFileName write FFileName;
  end;

function FormCursorCollection: TFormCursorCollection;

implementation

uses
  Math, OSWGraphicsFormats, OSWApplicationFileIO, OSWTexture, XMisc, FMaterialEditorForm;

{$R *.dfm}

var
  gTheFormcursorcollection: TFormCursorCollection;

function FormCursorCollection: TFormCursorCollection;
begin
  if gTheFormcursorcollection = nil then
    gTheFormcursorcollection := TFormCursorCollection.Create(nil);
  Result := gTheFormcursorcollection;
end;

procedure TFormCursorCollection.SetCursorCollection(Value: TXCursorsCollection);
begin
  FCursorCollection := Value;
  RefreshCollection(nil);
end;

procedure TFormCursorCollection.MainMenuFileOpenClick(Sender: TObject);
begin
  if (FCursorCollection <> nil) and OpenDialogCursorCollection.Execute then
  begin
    FFileName := OptimizeFilePath(Application.ExeName, OpenDialogCursorCollection.FileName);
    FCursorCollection.LoadFromFile(FFileName);
    RefreshCollection(nil);
    FChanged := False;
  end;
end;

procedure TFormCursorCollection.MainMenuSaveAsClick(Sender: TObject);
begin
  if (FCursorCollection <> nil) and SaveDialogCursorCollection.Execute then
  begin
    FFileName := OptimizeFilePath(Application.ExeName, SaveDialogCursorCollection.FileName);
    FChanged := False;
    FCursorCollection.SaveToFile(FFileName);
  end;
end;

procedure TFormCursorCollection.RefreshCollection(ACursorItem: TXCursorItem);
var
  I, Top, Index: Integer;
  Item: TXCursorItem;
begin
  Index := ListBoxCursorList.ItemIndex;
  Top := ListBoxCursorList.TopIndex;
  ListBoxCursorList.Items.BeginUpdate;
  ListBoxCursorList.Clear;
  if FCursorCollection <> nil then
  begin
    for I := 0 to FCursorCollection.Count - 1 do
    begin
      Item := FCursorCollection.GetCursorItem(I);
      ListBoxCursorList.AddItem(Item.Name + ' : ' + IntToStr(Item.Cursor), Pointer(Item));
    end;
    CheckBoxUseIconCursors.Checked := FCursorCollection.UseIconCursors;
  end;
  if ACursorItem <> nil then
    Index := ListBoxCursorList.Items.IndexOfObject(ACursorItem);
  Index := Max(0, Index);
  ListBoxCursorList.TopIndex := Top;
  ListBoxCursorList.ItemIndex := Min(ListBoxCursorList.Count - 1, Index);
  ListBoxCursorListClick(nil);
  ListBoxCursorList.Items.EndUpdate;
end;

procedure TFormCursorCollection.ListBoxCursorListClick(Sender: TObject);
begin
  RefreshCursor;
end;

function TFormCursorCollection.SelectedCursor: TXCursorItem;
begin
  Result := nil;
  if ListBoxCursorList.ItemIndex >= 0 then
    Result := TXCursorItem(ListBoxCursorList.Items.Objects[ListBoxCursorList.ItemIndex]);
end;

procedure TFormCursorCollection.OnKeyPress_DoApply(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    DoApply;
  end;
end;

procedure TFormCursorCollection.OnExit_DoApply(Sender: TObject);
begin
  DoApply;
end;

procedure TFormCursorCollection.DoApply;
var
  Item: TXCursorItem;
begin
  if FCursorCollection <> nil then
  begin
    Item := SelectedCursor;
    if Item <> nil then
    begin
      Item.Cursor := StrToIntDef(SpinEditCursorId.Text, 0);
      Item.Name := EditCursorName.Text;
      Item.CursorWidth := StrToIntDef(SpinEditTextureCurWidth.Text, 16);
      Item.CursorHeight := StrToIntDef(SpinEditTextureCurHeight.Text, 16);
      Item.SpotX := StrToIntDef(SpinEditSpotX.Text, 0);
      Item.SpotY := StrToIntDef(SpinEditSpotY.Text, 0);
      ListBoxCursorList.Items[ListBoxCursorList.ItemIndex] := Item.Name + ' : ' + IntToStr(Item.Cursor);
      RefreshCursor;
    end;
  end;
end;

procedure TFormCursorCollection.BtnAddNewCursorClick(Sender: TObject);
var
  Item: TXCursorItem;
begin
  if FCursorCollection <> nil then
  begin
    Item := FCursorCollection.AddCursorItem;
    RefreshCollection(Item);
  end;
end;

procedure TFormCursorCollection.BtnDeleteCursorClick(Sender: TObject);
var
  Item: TXCursorItem;
begin
  Item := SelectedCursor;
  if Item <> nil then
  begin
    Item.Free;
    RefreshCollection(nil);
  end;
end;

procedure TFormCursorCollection.MainMenuSelectCursorClick(Sender: TObject);
var
  Item: TXCursorItem;
begin
  Item := SelectedCursor;
  if (Item <> nil) and OpenDialogCurFile.Execute then
  begin
    Item.FileIcon := OptimizeFilePath(Application.ExeName, OpenDialogCurFile.FileName);
    Item.ReloadCursor;
    RefreshCursor;
  end;
end;

procedure TFormCursorCollection.RefreshCursor;
var
  Item: TXCursorItem;
  Icon: TIcon;
begin
  Item := SelectedCursor;
  if Item = nil then
  begin
    ImageCursorIcon.Visible := False;
    ImageCursorTexture.Visible := False;
    EditCursorName.Text := '';
    EditCursorName.Enabled := False;
    SpinEditCursorId.Value := 0;
    SpinEditCursorId.Enabled := False;
    TextCursorIconFile.Caption := '';
    TextCursorIconFile.Enabled := False;
    TextCursorTextureFile.Caption := '';
    TextCursorTextureFile.Enabled := False;
    BtnDeleteCursor.Enabled := False;
    ButtonTextureMatSetup.Enabled := False;
    SpinEditTextureCurWidth.Value := 0;
    SpinEditTextureCurWidth.Enabled := False;
    SpinEditTextureCurHeight.Value := 0;
    SpinEditTextureCurHeight.Enabled := False;
    SpinEditSpotX.Enabled := False;
    SpinEditSpotX.Value := 0;
    SpinEditSpotY.Enabled := False;
    SpinEditSpotY.Value := 0;
  end
  else
  begin
    ImageCursorIcon.Visible := True;
    ImageCursorTexture.Visible := True;
    EditCursorName.Enabled := True;
    SpinEditCursorId.Enabled := True;
    TextCursorIconFile.Enabled := True;
    TextCursorTextureFile.Enabled := True;
    BtnDeleteCursor.Enabled := True;
    ButtonTextureMatSetup.Enabled := True;
    SpinEditTextureCurWidth.Enabled := True;
    SpinEditTextureCurHeight.Enabled := True;
    SpinEditSpotX.Enabled := True;
    SpinEditSpotY.Enabled := True;
    SpinEditCursorId.Value := Item.Cursor;
    TextCursorIconFile.Caption := Item.FileIcon;
    TextCursorTextureFile.Caption := Item.FileTexture;
    EditCursorName.Text := Item.Name;
    SpinEditTextureCurWidth.Value := Item.CursorWidth;
    SpinEditTextureCurHeight.Value := Item.CursorHeight;
    SpinEditSpotX.Text := IntToStr(Item.SpotX);
    SpinEditSpotY.Text := IntToStr(Item.SpotY);
    Icon := TIcon.Create;
    Icon.Handle := CopyIcon(Screen.Cursors[Item.Cursor]);
    ImageCursorIcon.Picture.Assign(Icon);
    Icon.Free;
    if FileStreamExists(Item.FileTexture) then
      TOSWGraphicFormats.LoadPictureFromFileStream(Item.FileTexture, ImageCursorTexture.Picture)
    else
      ImageCursorTexture.Visible := False;
  end;
end;

procedure TFormCursorCollection.TextCursorTextureFileDblClick(Sender: TObject);
var
  Item: TXCursorItem;
begin
  Item := SelectedCursor;
  if (Item <> nil) and OpenPictureDialog.Execute then
  begin
    Item.FileTexture := OptimizeFilePath(Application.ExeName, OpenPictureDialog.FileName);
    Item.ReloadCursor;
    RefreshCursor;
  end;
end;

procedure TFormCursorCollection.CheckBoxUseIconCursorsClick(Sender: TObject);
begin
  if FCursorCollection <> nil then
    FCursorCollection.UseIconCursors := CheckBoxUseIconCursors.Checked;
end;

procedure TFormCursorCollection.ButtonTextureMatSetupClick(Sender: TObject);
var
  Item: TXCursorItem;
begin
  Item := SelectedCursor;
  if Item <> nil then
    MaterialEditorForm.Execute(Item.Material.Material);
end;

end.
