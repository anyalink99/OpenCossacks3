unit frmMemoEditor;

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

uses
  OSWCrossPlatform;

{$R *.dfm}

var
  FMemoEditor: TMemoEditor;

function MemoEditor: TMemoEditor;
begin
  if FMemoEditor = nil then
    FMemoEditor := TMemoEditor.Create(nil);
  Result := FMemoEditor;
end;

procedure ReleaseMemoEditor;
begin
  if FMemoEditor <> nil then
  begin
    FMemoEditor.Free;
    FMemoEditor := nil;
  end;
end;

function TMemoEditor.GetText: string;
begin
  Result := Memo.Text;
end;

procedure TMemoEditor.SetText(const Value: string);
begin
  Memo.Text := Value;
end;

procedure TMemoEditor.ButtonApplyClick(Sender: TObject);
begin
  if Assigned(FOnApply) then
    FOnApply(Self);
end;

procedure TMemoEditor.PopupOpenItemClick(Sender: TObject);
var
  FileName: string;
begin
  if OpenDialog(FileName, 'Open file') then
    Memo.Lines.LoadFromFile(FileName);
end;

procedure TMemoEditor.PopupSaveItemClick(Sender: TObject);
var
  FileName: string;
begin
  if SaveDialog(FileName, 'Open file') then
    Memo.Lines.SaveToFile(FileName);
end;

procedure TMemoEditor.DoEnter(Sender: TObject);
begin
  if Assigned(FOnEnter) then
    FOnEnter(Sender);
end;

procedure TMemoEditor.DoExit(Sender: TObject);
begin
  if Assigned(FOnExit) then
    FOnExit(Sender);
end;

procedure TMemoEditor.FormActivate(Sender: TObject);
begin
  if Memo.Focused then
    DoEnter(Self);
end;

procedure TMemoEditor.FormDeactivate(Sender: TObject);
begin
  DoExit(Self);
end;

procedure TMemoEditor.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DoExit(Self);
end;

procedure TMemoEditor.FormCreate(Sender: TObject);
begin
  Memo.OnEnter := DoEnter;
  Memo.OnExit := DoExit;
  DoEnter(Self);
end;

procedure TMemoEditor.SetOnEnter(const Value: TNotifyEvent);
begin
  if not Assigned(Value) then
    DoExit(Self);
  FOnEnter := Value;
  if Active then
    DoEnter(Self);
end;

procedure TMemoEditor.SetOnExit(const Value: TNotifyEvent);
begin
  if not Assigned(Value) then
    DoExit(Self);
  FOnExit := Value;
  if not Active then
    DoExit(Self);
end;

initialization

finalization
  ReleaseMemoEditor;

end.
