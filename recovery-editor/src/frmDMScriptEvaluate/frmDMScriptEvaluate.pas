unit frmDMScriptEvaluate;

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

uses
  frmScriptFieldsList, OSWApplicationFileIO, XStateMachine, XDMScript;

{$R *.dfm}

var
  FFormScriptEvaluate: TFormScriptEvaluate;

function FormScriptEvaluate: TFormScriptEvaluate;
begin
  if FFormScriptEvaluate = nil then
    FFormScriptEvaluate := TFormScriptEvaluate.Create(nil);
  Result := FFormScriptEvaluate;
end;

procedure ReleaseFormScriptEvaluate;
begin
  if FFormScriptEvaluate <> nil then
  begin
    FFormScriptEvaluate.Free;
    FFormScriptEvaluate := nil;
  end;
end;

procedure TFormScriptEvaluate.MemoCodeKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_SPACE) and (Shift = [ssCtrl]) then
  begin
    FrmScriptFields.OnSetText := OnSetText;
    FrmScriptFields.ShowList(GetSelectedText(True));
  end;
end;

procedure TFormScriptEvaluate.MemoCodeKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = ' ') and (GetAsyncKeyState(VK_CONTROL) < 0) then
    Key := #0;
end;

procedure TFormScriptEvaluate.MemoCodeKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  Hint: string;
begin
  if Key in [VK_LEFT..VK_DOWN] then
  begin
    Hint := FrmScriptFields.HintByName[GetSelectedText(False)];
    if Hint <> '' then
      LabelHint.Caption := Hint;
  end;
end;

procedure TFormScriptEvaluate.MemoCodeMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
var
  Hint: string;
begin
  Hint := FrmScriptFields.HintByName[GetSelectedText(False)];
  if Hint <> '' then
    LabelHint.Caption := Hint;
end;

procedure TFormScriptEvaluate.DoEnter(Sender: TObject);
begin
  if Assigned(FOnEnter) then
    FOnEnter(Sender);
end;

procedure TFormScriptEvaluate.DoExit(Sender: TObject);
begin
  if Assigned(FOnExit) then
    FOnExit(Sender);
end;

function TFormScriptEvaluate.GetSelectedText(Select: Boolean): string;
var
  First, Last, I: Integer;
  Found: Boolean;
  Symbol: Char;
begin
  Result := '';
  if Length(FMemoCode.Text) > FMemoCode.SelStart then
  begin
    First := -1;
    Last := -1;
    Found := False;
    for I := FMemoCode.SelStart downto 1 do
    begin
      case FMemoCode.Text[I] of
        ' '..'"', '%'..'/', ':'..'?', '['..'^', '{', '}': Found := True;
      end;
      Symbol := FMemoCode.Text[I];
      if Symbol < ' ' then
        Found := True;
      if Found then
      begin
        First := I + 1;
        Break;
      end;
    end;
    Found := False;
    if FMemoCode.SelStart > 0 then
      for I := FMemoCode.SelStart to Length(FMemoCode.Text) do
      begin
        case FMemoCode.Text[I] of
          ' '..'"', '%'..'/', ':'..'?', '['..'^', '{', '}': Found := True;
        end;
        Symbol := FMemoCode.Text[I];
        if Symbol < ' ' then
          Found := True;
        if Found then
        begin
          Last := I - 1;
          Break;
        end;
      end;
    if (First >= 0) and (Last >= 0) then
    begin
      Result := Copy(FMemoCode.Text, First, Last - First + 1);
      if (Length(Result) > 0) and Select then
      begin
        FMemoCode.SelStart := First - 1;
        FMemoCode.SelLength := Last - First + 1;
      end;
    end;
  end;
end;

procedure TFormScriptEvaluate.OnSetText(Text, Hint: string);
begin
  FMemoCode.SelText := Text;
  FMemoCode.SetFocus;
  LabelHint.Caption := Hint;
end;

procedure TFormScriptEvaluate.ActionExecuteExecute(Sender: TObject);
var
  State: TXDWSState;
begin
  State := TXDWSState.Create;
  State.Code.Text := FMemoCode.Lines.Text;
  State.Debugger := False;
  State.Compile;
  State.Evaluate;
  State.Free;
  if CheckBoxAutoClose.Checked then
    Close;
end;

procedure TFormScriptEvaluate.ActionLoadFileExecute(Sender: TObject);
var
  Stream: TStream;
begin
  if OpenDialog.Execute then
  begin
    Stream := CreateFileStream(OpenDialog.FileName, fmShareDenyNone);
    try
      FMemoCode.Lines.LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TFormScriptEvaluate.ActionSaveFileExecute(Sender: TObject);
begin
  if SaveDialog.Execute then
    FMemoCode.Lines.SaveToFile(SaveDialog.FileName);
end;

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

procedure TFormScriptEvaluate.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DoExit(Self);
  Action := caFree;
  FFormScriptEvaluate := nil;
end;

procedure TFormScriptEvaluate.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down and not (fsModal in FormState) then
    FormStyle := fsStayOnTop
  else
    FormStyle := fsNormal;
end;

procedure TFormScriptEvaluate.SetOnEnter(const Value: TNotifyEvent);
begin
  if not Assigned(Value) then
    DoExit(Self);
  FOnEnter := Value;
  if Active then
    DoEnter(Self);
end;

procedure TFormScriptEvaluate.SetOnExit(const Value: TNotifyEvent);
begin
  if not Assigned(Value) then
    DoExit(Self);
  FOnExit := Value;
  if not Active then
    DoExit(Self);
end;

procedure TFormScriptEvaluate.FormActivate(Sender: TObject);
begin
  DoEnter(Self);
end;

procedure TFormScriptEvaluate.FormDeactivate(Sender: TObject);
begin
  DoExit(Self);
end;

procedure TFormScriptEvaluate.ActionThreadExecute(Sender: TObject);
begin
  DMScript.EvaluateCodeThread(FMemoCode.Lines.Text);
  Sleep(500);
end;

initialization

finalization
  ReleaseFormScriptEvaluate;

end.
