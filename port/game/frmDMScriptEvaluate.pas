unit frmDMScriptEvaluate;

{$I oc3.inc}

{ The script evaluation form of the native unit frmDMScriptEvaluate (RTTI unit name), ported to the LCL.
  Published component fields as in port/decl/frmDMScriptEvaluate.pas (native FieldTable order).
  The code editor and its highlighter are the SynEdit component of the Lazarus distribution (the game linked its
  own SynEdit). Differences of the Lazarus API are bridged locally:
  - SelStart is 1-based in Lazarus (0-based in the game's editor); there is no SelLength (SelEnd is used);
  - TSynPasSyn has no separate FloatAttri (floats are coloured with NumberAttri), TSynEdit has no WantReturns,
    no UndoList.MaxUndoActions (MaxUndo) and no Gutter.ShowLineNumbers (line numbers are a gutter part).
  The form is not streamed from a DFM here; the published fields keep their names for a future .lfm. }

interface

uses Classes, SysUtils, Windows, Controls, StdCtrls, ExtCtrls, Buttons, Menus, Dialogs, ActnList, Forms, Graphics,
  SynEdit, SynEditTypes, SynHighlighterPas,
  OSWApplicationFileIO, XStateMachine, XDMScript, frmScriptFieldsList;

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
    procedure FormActivate(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure ActionThreadExecute(Sender: TObject);
  private
    FMemoCode: TSynEdit;
    FHighlighter: TSynPasSyn;
    FOnEnter: TNotifyEvent;
    FOnExit: TNotifyEvent;
    procedure SetOnEnter(const Value: TNotifyEvent);
    procedure SetOnExit(const Value: TNotifyEvent);
    { the identifier around the caret (0x8C99A4); Select marks it in the editor }
    function Sub_008C99A4(Select: Boolean): AnsiString;
    { field list callback (0x8C9BDC): inserts the chosen field and shows its hint }
    procedure Sub_008C9BDC(S1, S2: AnsiString);
  public
    property OnEnter: TNotifyEvent read FOnEnter write SetOnEnter;
    property OnExit: TNotifyEvent read FOnExit write SetOnExit;
  end;

{ the form instance, created on first use (0x8C9798) }
function Sub_008C9798: TFormScriptEvaluate;
{ frees the form instance (0x8C97BC) }
procedure Sub_008C97BC;

implementation

var
  G009059C4: TFormScriptEvaluate;

function Sub_008C9798: TFormScriptEvaluate;
begin
  if G009059C4 = nil then
    G009059C4 := TFormScriptEvaluate.Create(nil);
  Result := G009059C4;
end;

procedure Sub_008C97BC;
begin
  if G009059C4 <> nil then
  begin
    G009059C4.Free;
    G009059C4 := nil;
  end;
end;

{ TFormScriptEvaluate }

procedure TFormScriptEvaluate.MemoCodeKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = 32) and (Shift = [ssCtrl]) then
  begin
    frmScriptFieldsList.Sub_0089FA2C.FField308 := Sub_008C9BDC;
    frmScriptFieldsList.Sub_0089FA2C.Sub_008A02BC(Sub_008C99A4(True));
  end;
end;

procedure TFormScriptEvaluate.MemoCodeKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = ' ') and (GetAsyncKeyState(VK_CONTROL) < 0) then
    Key := #0;
end;

procedure TFormScriptEvaluate.MemoCodeKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  S: AnsiString;
begin
  if (Key >= 37) and (Key <= 40) then
  begin
    S := frmScriptFieldsList.Sub_0089FA2C.Sub_008A041C(Sub_008C99A4(False));
    if S <> '' then
      LabelHint.Caption := S;
  end;
end;

procedure TFormScriptEvaluate.MemoCodeMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
var
  S: AnsiString;
begin
  S := frmScriptFieldsList.Sub_0089FA2C.Sub_008A041C(Sub_008C99A4(False));
  if S = '' then Exit;
  LabelHint.Caption := S;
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

function IsDelimiter(C: Char): Boolean;
begin
  case C of
    ' '..'"', '%'..'/', ':'..'?', '['..'^', '{', '}': Result := True;
  else
    Result := C < ' ';
  end;
end;

function TFormScriptEvaluate.Sub_008C99A4(Select: Boolean): AnsiString;
var
  A, B, I, Caret: Integer;
  Found: Boolean;
begin
  Result := '';
  { the game's editor has a 0-based SelStart }
  Caret := FMemoCode.SelStart - 1;
  if Length(FMemoCode.Text) > Caret then
  begin
    A := -1;
    B := -1;
    Found := False;
    for I := Caret downto 1 do
    begin
      if IsDelimiter(FMemoCode.Text[I]) then Found := True;
      if Found then
      begin
        A := I + 1;
        Break;
      end;
    end;
    Found := False;
    if Caret > 0 then
      for I := Caret to Length(FMemoCode.Text) do
      begin
        if IsDelimiter(FMemoCode.Text[I]) then Found := True;
        if Found then
        begin
          B := I - 1;
          Break;
        end;
      end;
    if (A >= 0) and (B >= 0) then
    begin
      Result := Copy(FMemoCode.Text, A, B - A + 1);
      if (Length(Result) > 0) and Select then
      begin
        { game: SelStart := A - 1 (0-based); SelLength := B - A + 1 }
        FMemoCode.SelStart := A;
        FMemoCode.SelEnd := A + (B - A + 1);
      end;
    end;
  end;
end;

procedure TFormScriptEvaluate.Sub_008C9BDC(S1, S2: AnsiString);
begin
  FMemoCode.SelText := S1;
  FMemoCode.SetFocus;
  LabelHint.Caption := S2;
end;

procedure TFormScriptEvaluate.ActionExecuteExecute(Sender: TObject);
var
  State: TXDWSState;
begin
  State := TXDWSState.Create;
  State.FCode.Text := FMemoCode.Lines.Text;
  State.Sub_00864A88(0);
  State.Sub_00864C6C;
  State.Sub_00864AEC;
  State.Free;
  if not CheckBoxAutoClose.Checked then Exit;
  Close;
end;

procedure TFormScriptEvaluate.ActionLoadFileExecute(Sender: TObject);
var
  F: TStream;
begin
  if OpenDialog.Execute then
  begin
    F := Sub_004C32FC(OpenDialog.FileName, $40, False);
    try
      FMemoCode.Lines.LoadFromStream(F);
    finally
      F.Free;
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
  FHighlighter := TSynPasSyn.Create(Self);
  FHighlighter.CommentAttri.Foreground := clGreen;
  FHighlighter.NumberAttri.Foreground := clMaroon;
  FHighlighter.NumberAttri.Style := [fsBold];
  { game: FloatAttri.Foreground := clMaroon; FloatAttri.Style := [fsBold] (NumberAttri covers floats here) }
  FHighlighter.StringAttri.Foreground := clNavy;
  FHighlighter.StringAttri.Style := [fsBold];

  FMemoCode := TSynEdit.Create(PanelEdit);
  FMemoCode.Parent := PanelEdit;
  { game: ParentWindow := PanelEdit.Handle (implied by Parent in the LCL) }
  FMemoCode.Align := alClient;
  FMemoCode.Highlighter := FHighlighter;
  { game: Gutter.ShowLineNumbers := True (the Lazarus gutter shows line numbers by default) }
  FMemoCode.Gutter.Width := 20;
  FMemoCode.WantTabs := True;
  { game: WantReturns := True (always the case in the Lazarus editor) }
  FMemoCode.Font.CharSet := DEFAULT_CHARSET;
  FMemoCode.Options := FMemoCode.Options + [eoTrimTrailingSpaces] - [eoSmartTabs];
  FMemoCode.TabWidth := 3;
  FMemoCode.MaxUndo := 65000;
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
  G009059C4 := nil;
end;

procedure TFormScriptEvaluate.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down and not (fsModal in FormState) then
  begin
    FormStyle := fsStayOnTop;
    Exit;
  end;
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
  XDMScript.Sub_0070AD00(XDMScript.Sub_00705944, FMemoCode.Lines.Text);
  Sleep(500);
end;

initialization

finalization
  { 0x8CA17C }
  Sub_008C97BC;

end.
