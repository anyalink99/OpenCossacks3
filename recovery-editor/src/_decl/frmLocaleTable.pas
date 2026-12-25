unit frmLocaleTable;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Menus, XLocaleTable;

type
  TFormLocaleTable = class(TForm)
    MemoValue: TMemo;
    ListBoxTable: TListBox;
    EditKey: TEdit;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    ButtonSearchKey: TButton;
    ButtonSearchByValue: TButton;
    MainMenu1: TMainMenu;
    MenuItemFile: TMenuItem;
    Save: TMenuItem;
    Load: TMenuItem;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ButtonDown: TButton;
    ButtonUp: TButton;
    LoadCSV: TMenuItem;
    SaveCSV: TMenuItem;
    SaveAsTXT: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    LoadAsTXT: TMenuItem;
    AddFromTXT: TMenuItem;
    AddFromCSV: TMenuItem;
    N3: TMenuItem;
    FindCyrillic: TMenuItem;
    SaveQuoted: TMenuItem;
    MergeFrom: TMenuItem;
    procedure ButtonAddClick(Sender: TObject);
    procedure ListBoxTableClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ButtonSearchKeyClick(Sender: TObject);
    procedure MemoValueChange(Sender: TObject);
    procedure ButtonSearchByValueClick(Sender: TObject);
    procedure SaveClick(Sender: TObject);
    procedure LoadClick(Sender: TObject);
    procedure EditKeyKeyPress(Sender: TObject; var Key: Char);
    procedure SpeedButtonUpClick(Sender: TObject);
    procedure SpeedButtonDownClick(Sender: TObject);
    procedure LoadCSVClick(Sender: TObject);
    procedure SaveCSVClick(Sender: TObject);
    procedure SaveAsTXTClick(Sender: TObject);
    procedure LoadAsTXTClick(Sender: TObject);
    procedure AddFromTXTClick(Sender: TObject);
    procedure AddFromCSVClick(Sender: TObject);
    procedure FindCyrillicClick(Sender: TObject);
    procedure MergeFromClick(Sender: TObject);
    procedure SaveQuotedClick(Sender: TObject);
  private
    FLocaleTable: TXLocaleTable;
    FChanged: Boolean;
    FFindPosition: Integer;
    FSearchText: string;
    procedure SetLocaleTable(Value: TXLocaleTable);
    procedure Refresh;
  public
    destructor Destroy; override;
    property LocaleTable: TXLocaleTable read FLocaleTable write SetLocaleTable;
  end;

function FormLocaleTable(ALocaleTable: TXLocaleTable): TFormLocaleTable;
procedure ReleaseLocaleTable;

implementation

procedure TFormLocaleTable.ButtonAddClick(Sender: TObject); {@00731A84}
begin
end;

procedure TFormLocaleTable.ListBoxTableClick(Sender: TObject); {@00731978}
begin
end;

procedure TFormLocaleTable.ButtonRemoveClick(Sender: TObject); {@00731B8C}
begin
end;

procedure TFormLocaleTable.ButtonSearchKeyClick(Sender: TObject); {@00731C74}
begin
end;

procedure TFormLocaleTable.MemoValueChange(Sender: TObject); {@00731D9C}
begin
end;

procedure TFormLocaleTable.ButtonSearchByValueClick(Sender: TObject); {@00731E28}
begin
end;

procedure TFormLocaleTable.SaveClick(Sender: TObject); {@00731F50}
begin
end;

procedure TFormLocaleTable.LoadClick(Sender: TObject); {@00731FE4}
begin
end;

procedure TFormLocaleTable.EditKeyKeyPress(Sender: TObject; var Key: Char); {@007320C8}
begin
end;

procedure TFormLocaleTable.SpeedButtonUpClick(Sender: TObject); {@007321A0}
begin
end;

procedure TFormLocaleTable.SpeedButtonDownClick(Sender: TObject); {@00732214}
begin
end;

procedure TFormLocaleTable.LoadCSVClick(Sender: TObject); {@00732294}
begin
end;

procedure TFormLocaleTable.SaveCSVClick(Sender: TObject); {@00732378}
begin
end;

procedure TFormLocaleTable.SaveAsTXTClick(Sender: TObject); {@00732414}
begin
end;

procedure TFormLocaleTable.LoadAsTXTClick(Sender: TObject); {@007324A8}
begin
end;

procedure TFormLocaleTable.AddFromTXTClick(Sender: TObject); {@0073258C}
begin
end;

procedure TFormLocaleTable.AddFromCSVClick(Sender: TObject); {@0073262C}
begin
end;

procedure TFormLocaleTable.FindCyrillicClick(Sender: TObject); {@007326CC}
begin
end;

procedure TFormLocaleTable.MergeFromClick(Sender: TObject); {@00732830}
begin
end;

procedure TFormLocaleTable.SaveQuotedClick(Sender: TObject); {@007329C0}
begin
end;

procedure TFormLocaleTable.SetLocaleTable(Value: TXLocaleTable); {@00731700}
begin
end;

procedure TFormLocaleTable.Refresh; {@0073171C}
begin
end;

destructor TFormLocaleTable.Destroy; {@007316CC}
begin
end;

function FormLocaleTable(ALocaleTable: TXLocaleTable): TFormLocaleTable; {@00731678}
begin
end;

procedure ReleaseLocaleTable; {@007316B0}
begin
end;

end.
