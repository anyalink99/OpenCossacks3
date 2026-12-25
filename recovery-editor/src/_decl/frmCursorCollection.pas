unit frmCursorCollection;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TFormCursorCollection.MainMenuFileOpenClick(Sender: TObject); {@00621DC8}
begin
end;

procedure TFormCursorCollection.MainMenuSaveAsClick(Sender: TObject); {@00621E88}
begin
end;

procedure TFormCursorCollection.ListBoxCursorListClick(Sender: TObject); {@006220D4}
begin
end;

procedure TFormCursorCollection.OnKeyPress_DoApply(Sender: TObject; var Key: Char); {@00622118}
begin
end;

procedure TFormCursorCollection.OnExit_DoApply(Sender: TObject); {@00622128}
begin
end;

procedure TFormCursorCollection.BtnAddNewCursorClick(Sender: TObject); {@006222A4}
begin
end;

procedure TFormCursorCollection.BtnDeleteCursorClick(Sender: TObject); {@006222C4}
begin
end;

procedure TFormCursorCollection.MainMenuSelectCursorClick(Sender: TObject); {@006222E4}
begin
end;

procedure TFormCursorCollection.TextCursorTextureFileDblClick(Sender: TObject); {@00622690}
begin
end;

procedure TFormCursorCollection.CheckBoxUseIconCursorsClick(Sender: TObject); {@00622740}
begin
end;

procedure TFormCursorCollection.ButtonTextureMatSetupClick(Sender: TObject); {@00622768}
begin
end;

procedure TFormCursorCollection.SetCursorCollection(Value: TXCursorsCollection); {@00621DB8}
begin
end;

procedure TFormCursorCollection.RefreshCollection(ACursorItem: TXCursorItem); {@00621F40}
begin
end;

function TFormCursorCollection.SelectedCursor: TXCursorItem; {@006220DC}
begin
end;

procedure TFormCursorCollection.DoApply; {@00622130}
begin
end;

procedure TFormCursorCollection.RefreshCursor; {@00622394}
begin
end;

function FormCursorCollection: TFormCursorCollection; {@00621D94}
begin
end;

end.
