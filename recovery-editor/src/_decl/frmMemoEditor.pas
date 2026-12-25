unit frmMemoEditor;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, Menus;

type
  TMemoEditor = class(TForm)
    PanelControls: TPanel;
    ButtonApply: TButton;
    Memo: TMemo;
    PopupMenu: TPopupMenu;
    PopupOpenItem: TMenuItem;
    PopupSaveItem: TMenuItem;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    procedure ButtonApplyClick(Sender: TObject);
    procedure PopupOpenItemClick(Sender: TObject);
    procedure PopupSaveItemClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure SetOnEnter(const Value: TNotifyEvent);
    procedure SetOnExit(const Value: TNotifyEvent);
  private
    FOnApply: TNotifyEvent;
    FOnEnter: TNotifyEvent;
    FOnExit: TNotifyEvent;
    function GetText: string;
    procedure SetText(const Value: string);
    procedure DoEnter(Sender: TObject); reintroduce;
    procedure DoExit(Sender: TObject); reintroduce;
  public
    property Text: string read GetText write SetText;
    property OnApply: TNotifyEvent read FOnApply write FOnApply;
    property OnEnter: TNotifyEvent read FOnEnter write SetOnEnter;
    property OnExit: TNotifyEvent read FOnExit write SetOnExit;
  end;

function MemoEditor: TMemoEditor;
procedure ReleaseMemoEditor;

implementation

procedure TMemoEditor.ButtonApplyClick(Sender: TObject); {@00631C34}
begin
end;

procedure TMemoEditor.PopupOpenItemClick(Sender: TObject); {@00631C54}
begin
end;

procedure TMemoEditor.PopupSaveItemClick(Sender: TObject); {@00631CC4}
begin
end;

procedure TMemoEditor.FormActivate(Sender: TObject); {@00631D6C}
begin
end;

procedure TMemoEditor.FormDeactivate(Sender: TObject); {@00631D90}
begin
end;

procedure TMemoEditor.FormClose(Sender: TObject; var Action: TCloseAction); {@00631D98}
begin
end;

procedure TMemoEditor.FormCreate(Sender: TObject); {@00631DA0}
begin
end;

procedure TMemoEditor.SetOnEnter(const Value: TNotifyEvent); {@00631DD0}
begin
end;

procedure TMemoEditor.SetOnExit(const Value: TNotifyEvent); {@00631E10}
begin
end;

function TMemoEditor.GetText: string; {@00631C10}
begin
end;

procedure TMemoEditor.SetText(const Value: string); {@00631C28}
begin
end;

procedure TMemoEditor.DoEnter(Sender: TObject); {@00631D34}
begin
end;

procedure TMemoEditor.DoExit(Sender: TObject); {@00631D50}
begin
end;

function MemoEditor: TMemoEditor; {@00631BD0}
begin
end;

procedure ReleaseMemoEditor; {@00631BF4}
begin
end;

end.
