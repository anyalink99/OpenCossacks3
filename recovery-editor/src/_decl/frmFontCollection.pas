unit frmFontCollection;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TFormFontCollection.MainMenuFileOpenClick(Sender: TObject); {@006F99B0}
begin
end;

procedure TFormFontCollection.MainMenuSaveAsClick(Sender: TObject); {@006F9A70}
begin
end;

procedure TFormFontCollection.ListBoxFontListClick(Sender: TObject); {@006F9C44}
begin
end;

procedure TFormFontCollection.OnKeyPress_DoApply(Sender: TObject; var Key: Char); {@006F9F24}
begin
end;

procedure TFormFontCollection.OnExit_DoApply(Sender: TObject); {@006F9F34}
begin
end;

procedure TFormFontCollection.BtnAddNewFontClick(Sender: TObject); {@006F9FC4}
begin
end;

procedure TFormFontCollection.BtnDeleteFontClick(Sender: TObject); {@006F9FE4}
begin
end;

procedure TFormFontCollection.MainMenuSelectFontClick(Sender: TObject); {@006FA004}
begin
end;

procedure TFormFontCollection.MainMenuGenerateFontAndSaveClick(Sender: TObject); {@006FA0B8}
begin
end;

procedure TFormFontCollection.SpinEditHSpaceChange(Sender: TObject); {@006FA1E4}
begin
end;

procedure TFormFontCollection.SpinEditVSpaceChange(Sender: TObject); {@006FA254}
begin
end;

procedure TFormFontCollection.ButtonSetupMaterialClick(Sender: TObject); {@006FA2C4}
begin
end;

procedure TFormFontCollection.SpeedButtonSetWidthClick(Sender: TObject); {@006FA2F0}
begin
end;

procedure TFormFontCollection.SetFontCollection(Value: TXFontCollection); {@006F99A0}
begin
end;

procedure TFormFontCollection.RefreshCollection(AFontItem: TXFontItem); {@006F9B28}
begin
end;

function TFormFontCollection.SelectedFont: TXFontItem; {@006F9EE8}
begin
end;

procedure TFormFontCollection.DoApply; {@006F9F3C}
begin
end;

function FormFontCollection: TFormFontCollection; {@006F997C}
begin
end;

end.
