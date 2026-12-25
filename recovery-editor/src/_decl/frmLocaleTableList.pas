unit frmLocaleTableList;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Menus, XLocaleTable;

type
  TFormLocaleTableList = class(TForm)
    ListBoxTable: TListBox;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    MainMenu: TMainMenu;
    MenuItemFile: TMenuItem;
    MenuItemSave: TMenuItem;
    MenuItemLoad: TMenuItem;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    LabelFileName: TLabel;
    EditFileName: TEdit;
    LabelID: TLabel;
    EditID: TEdit;
    ButtonEdit: TButton;
    ButtonReloadSelected: TButton;
    ButtonMain: TButton;
    ButtonFullReload: TButton;
    ButtonOptimizeTables: TButton;
    ButtonSaveAllAsTxt: TButton;
    procedure ButtonAddClick(Sender: TObject);
    procedure ListBoxTableClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure MenuItemSaveClick(Sender: TObject);
    procedure MenuItemLoadClick(Sender: TObject);
    procedure EditFileNameChange(Sender: TObject);
    procedure EditIDChange(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
    procedure ButtonReloadSelectedClick(Sender: TObject);
    procedure ButtonFullReloadClick(Sender: TObject);
    procedure ButtonMainClick(Sender: TObject);
    procedure ButtonOptimizeTablesClick(Sender: TObject);
    procedure ButtonSaveAllAsTxtClick(Sender: TObject);
  private
    FLocaleTableList: TXLocaleTableList;
    FLocaleTable: TXLocaleTable;
    FChanged: Boolean;
    procedure SetLocaleTableList(Value: TXLocaleTableList);
    procedure SetLocaleTable(Value: TXLocaleTable);
    procedure Refresh;
    function GetSelectedLocaleTable: TXLocaleTable;
  public
    property LocaleTableList: TXLocaleTableList read FLocaleTableList write SetLocaleTableList;
    property LocaleTable: TXLocaleTable read FLocaleTable write SetLocaleTable;
    property SelectedLocaleTable: TXLocaleTable read GetSelectedLocaleTable;
  end;

function FormLocaleTableList(ALocaleTable: TXLocaleTable; ALocaleTableList: TXLocaleTableList): TFormLocaleTableList;
procedure ReleaseLocaleTableList;

implementation

procedure TFormLocaleTableList.ButtonAddClick(Sender: TObject); {@00749CC4}
begin
end;

procedure TFormLocaleTableList.ListBoxTableClick(Sender: TObject); {@00749B98}
begin
end;

procedure TFormLocaleTableList.ButtonRemoveClick(Sender: TObject); {@00749DB4}
begin
end;

procedure TFormLocaleTableList.MenuItemSaveClick(Sender: TObject); {@00749E88}
begin
end;

procedure TFormLocaleTableList.MenuItemLoadClick(Sender: TObject); {@00749F24}
begin
end;

procedure TFormLocaleTableList.EditFileNameChange(Sender: TObject); {@0074A008}
begin
end;

procedure TFormLocaleTableList.EditIDChange(Sender: TObject); {@0074A074}
begin
end;

procedure TFormLocaleTableList.ButtonEditClick(Sender: TObject); {@0074A0E0}
begin
end;

procedure TFormLocaleTableList.ButtonReloadSelectedClick(Sender: TObject); {@0074A104}
begin
end;

procedure TFormLocaleTableList.ButtonFullReloadClick(Sender: TObject); {@0074A140}
begin
end;

procedure TFormLocaleTableList.ButtonMainClick(Sender: TObject); {@0074A1CC}
begin
end;

procedure TFormLocaleTableList.ButtonOptimizeTablesClick(Sender: TObject); {@0074A1EC}
begin
end;

procedure TFormLocaleTableList.ButtonSaveAllAsTxtClick(Sender: TObject); {@0074A26C}
begin
end;

procedure TFormLocaleTableList.SetLocaleTableList(Value: TXLocaleTableList); {@00749874}
begin
end;

procedure TFormLocaleTableList.SetLocaleTable(Value: TXLocaleTable); {@00749890}
begin
end;

procedure TFormLocaleTableList.Refresh; {@007498AC}
begin
end;

function TFormLocaleTableList.GetSelectedLocaleTable: TXLocaleTable; {@00749B34}
begin
end;

function FormLocaleTableList(ALocaleTable: TXLocaleTable; ALocaleTableList: TXLocaleTableList): TFormLocaleTableList; {@00749810}
begin
end;

procedure ReleaseLocaleTableList; {@00749858}
begin
end;

end.
