unit GB008C9E10_OUT5;
{ frmDMScriptEvaluate.TFormScriptEvaluate (VMT 0x8C97A8, size 0x360): the script console form.
  FormCreate builds its Pascal highlighter and the SynEdit code editor at run time and wires the
  editor's keyboard, mouse and focus events to the form's handlers. }
interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls,
  Buttons, Menus, ActnList, SynEdit, SynEditTypes, SynHighlighterPas;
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
    procedure DoEnter(Sender: TObject);
    procedure DoExit(Sender: TObject);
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
  public
    property OnEnter: TNotifyEvent read FOnEnter write SetOnEnter;
    property OnExit: TNotifyEvent read FOnExit write SetOnExit;
  end;

implementation

procedure TFormScriptEvaluate.MemoCodeKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); begin end;
procedure TFormScriptEvaluate.MemoCodeKeyPress(Sender: TObject; var Key: Char); begin end;
procedure TFormScriptEvaluate.MemoCodeKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); begin end;
procedure TFormScriptEvaluate.MemoCodeMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); begin end;
procedure TFormScriptEvaluate.DoEnter(Sender: TObject); begin end;
procedure TFormScriptEvaluate.DoExit(Sender: TObject); begin end;
procedure TFormScriptEvaluate.ActionExecuteExecute(Sender: TObject); begin end;
procedure TFormScriptEvaluate.ActionLoadFileExecute(Sender: TObject); begin end;
procedure TFormScriptEvaluate.ActionSaveFileExecute(Sender: TObject); begin end;
procedure TFormScriptEvaluate.FormClose(Sender: TObject; var Action: TCloseAction); begin end;
procedure TFormScriptEvaluate.SpeedButtonStayOnTopClick(Sender: TObject); begin end;
procedure TFormScriptEvaluate.SetOnEnter(const Value: TNotifyEvent); begin end;
procedure TFormScriptEvaluate.SetOnExit(const Value: TNotifyEvent); begin end;
procedure TFormScriptEvaluate.FormActivate(Sender: TObject); begin end;
procedure TFormScriptEvaluate.FormDeactivate(Sender: TObject); begin end;
procedure TFormScriptEvaluate.ActionThreadExecute(Sender: TObject); begin end;

procedure TFormScriptEvaluate.FormCreate(Sender: TObject);
begin
  FSynPasSyn := TSynPasSyn.Create(Self);
  FSynPasSyn.CommentAttri.Foreground := clGreen;
  FSynPasSyn.NumberAttri.Foreground := clMaroon;
  FSynPasSyn.NumberAttri.Style := [fsBold];
  FSynPasSyn.FloatAttri.Foreground := clMaroon;
  FSynPasSyn.FloatAttri.Style := [fsBold];
  FSynPasSyn.StringAttri.Foreground := clNavy;
  FSynPasSyn.StringAttri.Style := [fsBold];

  FMemoCode := TSynEdit.Create(PanelEdit);
  FMemoCode.Parent := PanelEdit;
  FMemoCode.ParentWindow := PanelEdit.Handle;
  FMemoCode.Align := alClient;
  FMemoCode.Highlighter := FSynPasSyn;
  FMemoCode.Gutter.ShowLineNumbers := True;
  FMemoCode.Gutter.Width := 20;
  FMemoCode.WantTabs := True;
  FMemoCode.WantReturns := True;
  FMemoCode.Font.Charset := DEFAULT_CHARSET;
  with FMemoCode do
    Options := Options + [eoTrimTrailingSpaces] - [eoSmartTabs];
  FMemoCode.TabWidth := 3;
  FMemoCode.UndoList.MaxUndoActions := 65000;
  FMemoCode.OnKeyDown := MemoCodeKeyDown;
  FMemoCode.OnKeyPress := MemoCodeKeyPress;
  FMemoCode.OnKeyUp := MemoCodeKeyUp;
  FMemoCode.OnMouseDown := MemoCodeMouseDown;
  FMemoCode.OnEnter := DoEnter;
  FMemoCode.OnExit := DoExit;
  FMemoCode.PopupMenu := PopupMenu;
  DoEnter(Self);
end;

end.
