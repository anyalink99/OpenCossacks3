unit frmFontCollection;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Menus, StdCtrls, ExtCtrls, ExtDlgs, Spin,
  CheckLst, Buttons, XFont;

type
  TFormFontCollection = class(TForm)
    OpenDialogFontCollection: TOpenDialog;
    SaveDialogFontCollection: TSaveDialog;
    MainMenuFontCollection: TMainMenu;
    MainMenuFile: TMenuItem;
    MainMenuFileOpen: TMenuItem;
    MainMenuSaveAs: TMenuItem;
    ListBoxFontList: TListBox;
    EditFontName: TEdit;
    LabelFontName: TLabel;
    BtnAddNewFont: TButton;
    BtnDeleteFont: TButton;
    LabelFontBitmapFile: TLabel;
    TextFontBitmapFile: TStaticText;
    Panel1: TPanel;
    ImageBitmapFont: TImage;
    MainMenuFont: TMenuItem;
    MainMenuGenerateFontAndSave: TMenuItem;
    MainMenuSelectFont: TMenuItem;
    OpenPictureDialog: TOpenPictureDialog;
    SpinEditHSpace: TSpinEdit;
    LabelHSpace: TLabel;
    SpinEditVSpace: TSpinEdit;
    LabelVSpace: TLabel;
    ButtonSetupMaterial: TButton;
    SavePictureDialog: TSavePictureDialog;
    CheckListBoxChars: TCheckListBox;
    SpeedButtonSetWidth: TSpeedButton;
    SpinEditCharsWidth: TSpinEdit;
    procedure MainMenuFileOpenClick(Sender: TObject);
    procedure MainMenuSaveAsClick(Sender: TObject);
    procedure ListBoxFontListClick(Sender: TObject);
    procedure OnKeyPress_DoApply(Sender: TObject; var Key: Char);
    procedure OnExit_DoApply(Sender: TObject);
    procedure BtnAddNewFontClick(Sender: TObject);
    procedure BtnDeleteFontClick(Sender: TObject);
    procedure MainMenuSelectFontClick(Sender: TObject);
    procedure MainMenuGenerateFontAndSaveClick(Sender: TObject);
    procedure SpinEditHSpaceChange(Sender: TObject);
    procedure SpinEditVSpaceChange(Sender: TObject);
    procedure ButtonSetupMaterialClick(Sender: TObject);
    procedure SpeedButtonSetWidthClick(Sender: TObject);
  private
    FFileName: string;
    FChanged: Boolean;
    FFontCollection: TXFontCollection;
    procedure SetFontCollection(Value: TXFontCollection);
    procedure RefreshCollection(AFontItem: TXFontItem);
    function SelectedFont: TXFontItem;
    procedure DoApply;
  published
    property FontCollection: TXFontCollection read FFontCollection write SetFontCollection;
    property FileName: string read FFileName write FFileName;
  end;

function FormFontCollection: TFormFontCollection;

implementation

uses
  Math, OSWOpenGLTokens, OSWGraphics, OSWBitmapFont, OSWWindowsFont, OSWTexture, XMisc, frmFontGenerator,
  FMaterialEditorForm;

{$R *.dfm}

var
  gTheFormfontcollection: TFormFontCollection;

function FormFontCollection: TFormFontCollection;
begin
  if gTheFormfontcollection = nil then
    gTheFormfontcollection := TFormFontCollection.Create(nil);
  Result := gTheFormfontcollection;
end;

procedure TFormFontCollection.SetFontCollection(Value: TXFontCollection);
begin
  FFontCollection := Value;
  RefreshCollection(nil);
end;

procedure TFormFontCollection.MainMenuFileOpenClick(Sender: TObject);
begin
  if (FFontCollection <> nil) and OpenDialogFontCollection.Execute then
  begin
    FFileName := OptimizeFilePath(Application.ExeName, OpenDialogFontCollection.FileName);
    FFontCollection.LoadFromFile(FFileName);
    RefreshCollection(nil);
    FChanged := False;
  end;
end;

procedure TFormFontCollection.MainMenuSaveAsClick(Sender: TObject);
begin
  if (FFontCollection <> nil) and SaveDialogFontCollection.Execute then
  begin
    FFileName := OptimizeFilePath(Application.ExeName, SaveDialogFontCollection.FileName);
    FChanged := False;
    FFontCollection.SaveToFile(FFileName);
  end;
end;

procedure TFormFontCollection.RefreshCollection(AFontItem: TXFontItem);
var
  I, Top, Index: Integer;
  Item: TXFontItem;
begin
  Index := ListBoxFontList.ItemIndex;
  Top := ListBoxFontList.TopIndex;
  ListBoxFontList.Items.BeginUpdate;
  ListBoxFontList.Clear;
  if FFontCollection <> nil then
    for I := 0 to FFontCollection.Count - 1 do
    begin
      Item := FFontCollection.GetFontItem(I);
      ListBoxFontList.AddItem(Item.Name, Pointer(Item));
    end;
  if AFontItem <> nil then
    Index := ListBoxFontList.Items.IndexOfObject(AFontItem);
  Index := Max(0, Index);
  ListBoxFontList.TopIndex := Top;
  ListBoxFontList.ItemIndex := Min(ListBoxFontList.Count - 1, Index);
  ListBoxFontListClick(nil);
  ListBoxFontList.Items.EndUpdate;
end;

procedure TFormFontCollection.ListBoxFontListClick(Sender: TObject);
var
  Item: TXFontItem;
  Bitmap: TBitmap;
  Bitmap32: TOSWBitmap32;
  I: Integer;
begin
  if FFontCollection <> nil then
  begin
    Item := SelectedFont;
    EditFontName.Enabled := Item <> nil;
    EditFontName.Text := '';
    TextFontBitmapFile.Caption := '';
    TextFontBitmapFile.Enabled := Item <> nil;
    if Item <> nil then
    begin
      EditFontName.Text := Item.Name;
      TextFontBitmapFile.Caption := Item.FontFile;
      Bitmap32 := Item.Font.Material.Texture.Image.GetBitmap32(GL_TEXTURE_2D);
      if Bitmap32 <> nil then
      begin
        Bitmap := nil;
        try
          Bitmap := Bitmap32.Create32BitsBitmap(nil);
          ImageBitmapFont.Picture.Assign(Bitmap);
          ImageBitmapFont.Visible := True;
        finally
          Bitmap.Free;
        end;
      end
      else
        ImageBitmapFont.Visible := False;
      SpinEditHSpace.OnChange := nil;
      SpinEditHSpace.Value := Item.Font.HSpace;
      SpinEditHSpace.OnChange := SpinEditHSpaceChange;
      SpinEditVSpace.OnChange := nil;
      SpinEditVSpace.Value := Item.Font.VSpace;
      SpinEditVSpace.OnChange := SpinEditVSpaceChange;
      CheckListBoxChars.Items.BeginUpdate;
      CheckListBoxChars.Clear;
      for I := 0 to Item.Font.MaxChar - 1 do
        if Item.Font.CharWidth[I] > 0 then
          CheckListBoxChars.AddItem(IntToStr(I) + ' - ' + Chr(I), Pointer(I));
      CheckListBoxChars.Items.EndUpdate;
    end;
  end;
end;

function TFormFontCollection.SelectedFont: TXFontItem;
begin
  Result := nil;
  if ListBoxFontList.ItemIndex >= 0 then
    Result := TXFontItem(ListBoxFontList.Items.Objects[ListBoxFontList.ItemIndex]);
end;

procedure TFormFontCollection.OnKeyPress_DoApply(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    DoApply;
  end;
end;

procedure TFormFontCollection.OnExit_DoApply(Sender: TObject);
begin
  DoApply;
end;

procedure TFormFontCollection.DoApply;
var
  Item: TXFontItem;
begin
  if FFontCollection <> nil then
  begin
    Item := SelectedFont;
    if Item <> nil then
    begin
      Item.Name := Trim(EditFontName.Text);
      RefreshCollection(Item);
    end;
  end;
end;

procedure TFormFontCollection.BtnAddNewFontClick(Sender: TObject);
var
  Item: TXFontItem;
begin
  if FFontCollection <> nil then
  begin
    Item := FFontCollection.AddFontItem;
    RefreshCollection(Item);
  end;
end;

procedure TFormFontCollection.BtnDeleteFontClick(Sender: TObject);
var
  Item: TXFontItem;
begin
  Item := SelectedFont;
  if Item <> nil then
  begin
    Item.Free;
    RefreshCollection(nil);
  end;
end;

procedure TFormFontCollection.MainMenuSelectFontClick(Sender: TObject);
var
  Item: TXFontItem;
begin
  if OpenPictureDialog.Execute then
  begin
    Item := SelectedFont;
    if Item <> nil then
    begin
      Item.FontFile := OptimizeFilePath(Application.ExeName, OpenPictureDialog.FileName);
      Item.ReloadFont;
      ListBoxFontListClick(nil);
    end;
  end;
end;

procedure TFormFontCollection.MainMenuGenerateFontAndSaveClick(Sender: TObject);
var
  Font: TOSWWindowsBitmapFont;
  Item: TXFontItem;
  Bitmap: TBitmap;
begin
  Font := TFormFontGenerator.Execute;
  if (Font <> nil) and SavePictureDialog.Execute then
  begin
    Item := SelectedFont;
    Bitmap := Font.Material.Texture.Image.GetBitmap32(GL_TEXTURE_2D).Create32BitsBitmap(nil);
    if Bitmap <> nil then
    begin
      Bitmap.SaveToFile(SavePictureDialog.FileName);
      Bitmap.Free;
    end;
    if Item <> nil then
    begin
      Item.FontFile := OptimizeFilePath(Application.ExeName, SavePictureDialog.FileName);
      Item.Font.Assign(Font);
      Item.ReloadFont;
    end;
    ListBoxFontListClick(nil);
  end;
  Font.Free;
end;

procedure TFormFontCollection.SpinEditHSpaceChange(Sender: TObject);
begin
  if SelectedFont <> nil then
    SelectedFont.Font.HSpace := StrToIntDef(SpinEditHSpace.Text, 1);
end;

procedure TFormFontCollection.SpinEditVSpaceChange(Sender: TObject);
begin
  if SelectedFont <> nil then
    SelectedFont.Font.VSpace := StrToIntDef(SpinEditVSpace.Text, 1);
end;

procedure TFormFontCollection.ButtonSetupMaterialClick(Sender: TObject);
begin
  if SelectedFont <> nil then
    MaterialEditorForm.Execute(SelectedFont.Font.Material);
end;

procedure TFormFontCollection.SpeedButtonSetWidthClick(Sender: TObject);
var
  Width, I: Integer;
begin
  if SelectedFont <> nil then
  begin
    Width := StrToIntDef(SpinEditCharsWidth.Text, -1);
    if Width >= 1 then
      for I := 0 to CheckListBoxChars.Count - 1 do
        if CheckListBoxChars.Checked[I] then
          SelectedFont.Font.CharWidth[Integer(CheckListBoxChars.Items.Objects[I])] := Width;
  end;
end;

end.
