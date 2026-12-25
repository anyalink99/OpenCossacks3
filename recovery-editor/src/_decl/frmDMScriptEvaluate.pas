unit frmDMScriptEvaluate;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, Buttons, Menus,
  ActnList, SynEdit, SynHighlighterPas;

type
  TFormScriptEvaluate = class(TForm)
    ButtonExecute: TButton;
    CheckBoxAutoClose: TCheckBox;
    LabelHint: TLabel;
    OpenDialog: TOpenDialog;
    ButtonLoadFile: TButton;
    ActionList: TActionList;
    ActionLoadFile: TAction;
    ActionExecute: TAction;
    ButtonSave: TButton;
    SaveDialog: TSaveDialog;
    ActionSaveFile: TAction;
    PanelEdit: TPanel;
    SpeedButtonStayOnTop: TSpeedButton;
    PopupMenu: TPopupMenu;
    PopupStayOnTop: TMenuItem;
    PopupSave: TMenuItem;
    PopupLoad: TMenuItem;
    PopupExecute: TMenuItem;
    PopupExecuteThread: TMenuItem;
    ActionThread: TAction;
    procedure MemoCodeKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure MemoCodeKeyPress(Sender: TObject; var Key: Char);
    procedure MemoCodeKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure MemoCodeMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure DoEnter(Sender: TObject); reintroduce;
    procedure DoExit(Sender: TObject); reintroduce;
    procedure ActionExecuteExecute(Sender: TObject);
    procedure ActionLoadFileExecute(Sender: TObject);
    procedure ActionSaveFileExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
    procedure SetOnEnter(const Value: TNotifyEvent);
    procedure SetOnExit(const Value: TNotifyEvent);
    procedure FormActivate(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure ActionThreadExecute(Sender: TObject);
  private
    FMemoCode: TSynEdit;
    FSynPasSyn: TSynPasSyn;
    FOnEnter: TNotifyEvent;
    FOnExit: TNotifyEvent;
    // The identifier around the caret; Select also marks it in the editor
    function GetSelectedText(Select: Boolean): string;
    procedure OnSetText(Text, Hint: string);
  public
    property OnEnter: TNotifyEvent read FOnEnter write SetOnEnter;
    property OnExit: TNotifyEvent read FOnExit write SetOnExit;
  end;

function FormScriptEvaluate: TFormScriptEvaluate;
procedure ReleaseFormScriptEvaluate;

implementation

procedure TFormScriptEvaluate.MemoCodeKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); {@00727354}
begin
end;

procedure TFormScriptEvaluate.MemoCodeKeyPress(Sender: TObject; var Key: Char); {@007273D8}
begin
end;

procedure TFormScriptEvaluate.MemoCodeKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); {@007273F4}
begin
end;

procedure TFormScriptEvaluate.MemoCodeMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); {@00727474}
begin
end;

procedure TFormScriptEvaluate.DoEnter(Sender: TObject); {@007274E8}
begin
end;

procedure TFormScriptEvaluate.DoExit(Sender: TObject); {@00727504}
begin
end;

procedure TFormScriptEvaluate.ActionExecuteExecute(Sender: TObject); {@007277D8}
begin
end;

procedure TFormScriptEvaluate.ActionLoadFileExecute(Sender: TObject); {@00727878}
begin
end;

procedure TFormScriptEvaluate.ActionSaveFileExecute(Sender: TObject); {@00727924}
begin
end;

procedure TFormScriptEvaluate.FormCreate(Sender: TObject); {@0072798C}
begin
end;

procedure TFormScriptEvaluate.FormClose(Sender: TObject; var Action: TCloseAction); {@00727BC4}
begin
end;

procedure TFormScriptEvaluate.SpeedButtonStayOnTopClick(Sender: TObject); {@00727BDC}
begin
end;

procedure TFormScriptEvaluate.SetOnEnter(const Value: TNotifyEvent); {@00727C04}
begin
end;

procedure TFormScriptEvaluate.SetOnExit(const Value: TNotifyEvent); {@00727C44}
begin
end;

procedure TFormScriptEvaluate.FormActivate(Sender: TObject); {@00727C84}
begin
end;

procedure TFormScriptEvaluate.FormDeactivate(Sender: TObject); {@00727C8C}
begin
end;

procedure TFormScriptEvaluate.ActionThreadExecute(Sender: TObject); {@00727C94}
begin
end;

function TFormScriptEvaluate.GetSelectedText(Select: Boolean): string; {@00727520}
begin
end;

procedure TFormScriptEvaluate.OnSetText(Text, Hint: string); {@00727758}
begin
end;

function FormScriptEvaluate: TFormScriptEvaluate; {@00727314}
begin
end;

procedure ReleaseFormScriptEvaluate; {@00727338}
begin
end;

end.
