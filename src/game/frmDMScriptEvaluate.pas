unit frmDMScriptEvaluate;

interface

uses ActnList, Buttons, Classes, Controls, Dialogs, ExtCtrls, Forms, Menus,
  Graphics, StdCtrls{$IFNDEF LINUX}, SynEdit, SynHighlighterPas{$ENDIF};

type
  TFormScriptEvaluate = class(TForm) // @size $360
  published
    ButtonExecute: TButton; // @offset $2F8
    CheckBoxAutoClose: TCheckBox; // @offset $2FC
    LabelHint: TLabel; // @offset $300
    OpenDialog: TOpenDialog; // @offset $304
    ButtonLoadFile: TButton; // @offset $308
    ActionList: TActionList; // @offset $30C
    ActionLoadFile: TAction; // @offset $310
    ActionExecute: TAction; // @offset $314
    ButtonSave: TButton; // @offset $318
    SaveDialog: TSaveDialog; // @offset $31C
    ActionSaveFile: TAction; // @offset $320
    PanelEdit: TPanel; // @offset $324
    SpeedButtonStayOnTop: TSpeedButton; // @offset $328
    PopupMenu: TPopupMenu; // @offset $32C
    PopupStayOnTop: TMenuItem; // @offset $330
    PopupSave: TMenuItem; // @offset $334
    PopupLoad: TMenuItem; // @offset $338
    PopupExecute: TMenuItem; // @offset $33C
    PopupExecuteThread: TMenuItem; // @offset $340
    ActionThread: TAction; // @offset $344
    procedure MemoCodeKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); // @addr $8C97D8
    procedure MemoCodeKeyPress(Sender: TObject; var Key: Char); // @addr $8C985C
    procedure MemoCodeKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); // @addr $8C9878
    procedure MemoCodeMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $8C98F8
    procedure DoEnter(Sender: TObject); reintroduce; // @addr $8C996C
    procedure DoExit(Sender: TObject); reintroduce; // @addr $8C9988
    procedure ActionExecuteExecute(Sender: TObject); // @addr $8C9C5C
    procedure ActionLoadFileExecute(Sender: TObject); // @addr $8C9CFC
    procedure ActionSaveFileExecute(Sender: TObject); // @addr $8C9DA8
    procedure FormCreate(Sender: TObject); // @addr $8C9E10
    procedure FormClose(Sender: TObject; var Action: TCloseAction); // @addr $8CA048
    procedure SpeedButtonStayOnTopClick(Sender: TObject); // @addr $8CA060
    procedure SetOnEnter(Value: TNotifyEvent); // @addr $8CA088
    procedure SetOnExit(Value: TNotifyEvent); // @addr $8CA0C8
    procedure FormActivate(Sender: TObject); // @addr $8CA108
    procedure FormDeactivate(Sender: TObject); // @addr $8CA110
    procedure ActionThreadExecute(Sender: TObject); // @addr $8CA118
  public
    MemoCode: {$IFDEF LINUX}TMemo{$ELSE}TSynEdit{$ENDIF}; // @offset $348
{$IFNDEF LINUX}
    FHighlighter: TSynPasSyn; // @offset $34C
{$ENDIF}
    FEnterCallback: TNotifyEvent; // @offset $350
    FExitCallback: TNotifyEvent; // @offset $358
    function GetSelectedText(SelectWord: Boolean): AnsiString; // @addr $8C99A4
    procedure OnSetText(Name, Signature: AnsiString); // @addr $8C9BDC
    property OnEnter: TNotifyEvent write SetOnEnter;
    property OnExit: TNotifyEvent write SetOnExit;
  end;

function FormScriptEvaluate: TFormScriptEvaluate; // @addr $8C9798
procedure ReleaseFormScriptEvaluate; // @addr $8C97BC

var
  FFormScriptEvaluate: TFormScriptEvaluate; // @addr $9059C4

implementation

uses {$IFDEF LINUX}LCLType, LCLIntf{$ELSE}Windows{$ENDIF}, SysUtils, frmScriptFieldsList, XDMScript, XStateMachine, OSWApplicationFileIO;

{$R *.dfm}

{ @routine $8C9798 FormScriptEvaluate }
function FormScriptEvaluate: TFormScriptEvaluate;
begin
  if FFormScriptEvaluate = nil then
    FFormScriptEvaluate := TFormScriptEvaluate.Create(nil);
  Result := FFormScriptEvaluate;
end;
{ @end $8C9798 }

{ @routine $8C97BC ReleaseFormScriptEvaluate }
procedure ReleaseFormScriptEvaluate;
begin
  if Assigned(FFormScriptEvaluate) then
  begin
    FFormScriptEvaluate.Free;
    FFormScriptEvaluate := nil;
  end;
end;
{ @end $8C97BC }

{ @routine $8C97D8 TFormScriptEvaluate_MemoCodeKeyDown }
procedure TFormScriptEvaluate.MemoCodeKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_SPACE) and (Shift = [ssCtrl]) then
  begin
    FrmScriptFields.FOnFieldSelected := OnSetText;
    FrmScriptFields.ShowList(GetSelectedText(True));
  end;
end;
{ @end $8C97D8 }

{ @routine $8C985C TFormScriptEvaluate_MemoCodeKeyPress }
procedure TFormScriptEvaluate.MemoCodeKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = ' ') and ({$IFDEF LINUX}(GetKeyState(VK_CONTROL) and $8000) <> 0{$ELSE}GetAsyncKeyState(VK_CONTROL) < 0{$ENDIF}) then
    Key := #0;
end;
{ @end $8C985C }

{ @routine $8C9878 TFormScriptEvaluate_MemoCodeKeyUp }
procedure TFormScriptEvaluate.MemoCodeKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  Signature: AnsiString;
begin
  if Key in [VK_LEFT..VK_DOWN] then
  begin
    Signature := FrmScriptFields.GetHintByName(GetSelectedText(False));
    if Signature <> '' then LabelHint.Caption := Signature;
  end;
end;
{ @end $8C9878 }

{ @routine $8C98F8 TFormScriptEvaluate_MemoCodeMouseDown }
procedure TFormScriptEvaluate.MemoCodeMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  Signature: AnsiString;
begin
  Signature := FrmScriptFields.GetHintByName(GetSelectedText(False));
  if Signature <> '' then LabelHint.Caption := Signature;
end;
{ @end $8C98F8 }

{ @routine $8C996C TFormScriptEvaluate_DoEnter }
procedure TFormScriptEvaluate.DoEnter(Sender: TObject);
begin
  if Assigned(FEnterCallback) then FEnterCallback(Sender);
end;
{ @end $8C996C }

{ @routine $8C9988 TFormScriptEvaluate_DoExit }
procedure TFormScriptEvaluate.DoExit(Sender: TObject);
begin
  if Assigned(FExitCallback) then FExitCallback(Sender);
end;
{ @end $8C9988 }

{ @routine $8C99A4 TFormScriptEvaluate_GetSelectedText }
function TFormScriptEvaluate.GetSelectedText(SelectWord: Boolean): AnsiString;
var
  First, Last, Index: Integer;
  Delimiter: Boolean;
begin
  Result := '';
  if MemoCode.SelStart < Length(MemoCode.Text) then
  begin
    First := -1;
    Last := -1;
    Delimiter := False;
    for Index := MemoCode.SelStart downto 1 do
    begin
      case MemoCode.Text[Index] of
        ' ', '!', '?', '%', '&', '.', ',', ':', ';', '(', ')', '{', '}',
        '''', '"', '+', '-', '*', '/', '^', '[', ']', '\', '>', '=', '<': Delimiter := True;
      end;
      if Ord(MemoCode.Text[Index]) < 32 then Delimiter := True;
      if Delimiter then
      begin
        First := Index + 1;
        Break;
      end;
    end;
    Delimiter := False;
    if MemoCode.SelStart > 0 then
      for Index := MemoCode.SelStart to Length(MemoCode.Text) do
      begin
        case MemoCode.Text[Index] of
          ' ', '!', '?', '%', '&', '.', ',', ':', ';', '(', ')', '{', '}',
          '''', '"', '+', '-', '*', '/', '^', '[', ']', '\', '>', '=', '<': Delimiter := True;
        end;
        if Ord(MemoCode.Text[Index]) < 32 then Delimiter := True;
        if Delimiter then
        begin
          Last := Index - 1;
          Break;
        end;
      end;
    if (First >= 0) and (Last >= 0) then
    begin
      Result := Copy(MemoCode.Text, First, Last - First + 1);
      if (Length(Result) > 0) and SelectWord then
      begin
        MemoCode.SelStart := First - 1;
        MemoCode.SelLength := Last - First + 1;
      end;
    end;
  end;
end;
{ @end $8C99A4 }

{ @routine $8C9BDC TFormScriptEvaluate_OnSetText }
procedure TFormScriptEvaluate.OnSetText(Name, Signature: AnsiString);
begin
  MemoCode.SelText := Name;
  MemoCode.SetFocus;
  LabelHint.Caption := Signature;
end;
{ @end $8C9BDC }

{ @routine $8C9C5C TFormScriptEvaluate_ActionExecuteExecute }
procedure TFormScriptEvaluate.ActionExecuteExecute(Sender: TObject);
var
  State: TXDWSState;
begin
  State := TXDWSState.Create;
  State.FCode.Text := MemoCode.Lines.Text;
  State.SetDebugger(False);
  State.Compile;
  State.Evaluate;
  State.Free;
  if CheckBoxAutoClose.Checked then Close;
end;
{ @end $8C9C5C }

{ @routine $8C9CFC TFormScriptEvaluate_ActionLoadFileExecute }
procedure TFormScriptEvaluate.ActionLoadFileExecute(Sender: TObject);
var
  Stream: TStream;
begin
  if OpenDialog.Execute then
  begin
    Stream := CreateFileStream(OpenDialog.FileName, fmOpenRead or fmShareDenyNone, False);
    try
      MemoCode.Lines.LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $8C9CFC }

{ @routine $8C9DA8 TFormScriptEvaluate_ActionSaveFileExecute }
procedure TFormScriptEvaluate.ActionSaveFileExecute(Sender: TObject);
begin
  if SaveDialog.Execute then
    MemoCode.Lines.SaveToFile(SaveDialog.FileName);
end;
{ @end $8C9DA8 }

{ @routine $8C9E10 TFormScriptEvaluate_FormCreate }
procedure TFormScriptEvaluate.FormCreate(Sender: TObject);
begin
  {$IFDEF LINUX}
  MemoCode := TMemo.Create(PanelEdit);
  {$ELSE}
  FHighlighter := TSynPasSyn.Create(Self);
  FHighlighter.CommentAttri.Foreground := clGreen;
  FHighlighter.NumberAttri.Foreground := clMaroon;
  FHighlighter.NumberAttri.Style := [fsBold];
  FHighlighter.FloatAttri.Foreground := clMaroon;
  FHighlighter.FloatAttri.Style := [fsBold];
  FHighlighter.StringAttri.Foreground := clNavy;
  FHighlighter.StringAttri.Style := [fsBold];
  MemoCode := TSynEdit.Create(PanelEdit);
  {$ENDIF}
  MemoCode.Parent := PanelEdit;
  MemoCode.ParentWindow := PanelEdit.Handle;
  MemoCode.Align := alClient;
{$IFNDEF LINUX}
  MemoCode.Highlighter := FHighlighter;
  MemoCode.Gutter.ShowLineNumbers := True;
  MemoCode.Gutter.Width := 20;
{$ENDIF}
  MemoCode.WantTabs := True;
  {$IFNDEF LINUX}MemoCode.WantReturns := True;{$ENDIF}
  MemoCode.Font.Charset := DEFAULT_CHARSET;
{$IFNDEF LINUX}
  MemoCode.Options := (MemoCode.Options + [eoTrimTrailingSpaces]) - [eoSmartTabs];
  MemoCode.TabWidth := 3;
  MemoCode.UndoList.MaxUndoActions := 65000;
{$ENDIF}
  MemoCode.OnKeyDown := MemoCodeKeyDown;
  MemoCode.OnKeyPress := MemoCodeKeyPress;
  MemoCode.OnKeyUp := MemoCodeKeyUp;
  MemoCode.OnMouseDown := MemoCodeMouseDown;
  MemoCode.OnEnter := Self.DoEnter;
  MemoCode.OnExit := Self.DoExit;
  MemoCode.PopupMenu := Self.PopupMenu;
  DoEnter(Self);
end;
{ @end $8C9E10 }

{ @routine $8CA048 TFormScriptEvaluate_FormClose }
procedure TFormScriptEvaluate.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DoExit(Self);
  Action := caFree;
  FFormScriptEvaluate := nil;
end;
{ @end $8CA048 }

{ @routine $8CA060 TFormScriptEvaluate_SpeedButtonStayOnTopClick }
procedure TFormScriptEvaluate.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down and not (fsModal in FormState) then
    FormStyle := fsStayOnTop
  else
    FormStyle := fsNormal;
end;
{ @end $8CA060 }

{ @routine $8CA088 TFormScriptEvaluate_SetOnEnter }
procedure TFormScriptEvaluate.SetOnEnter(Value: TNotifyEvent);
begin
  if not Assigned(Value) then DoExit(Self);
  FEnterCallback := Value;
  if Active then DoEnter(Self);
end;
{ @end $8CA088 }

{ @routine $8CA0C8 TFormScriptEvaluate_SetOnExit }
procedure TFormScriptEvaluate.SetOnExit(Value: TNotifyEvent);
begin
  if not Assigned(Value) then DoExit(Self);
  FExitCallback := Value;
  if not Active then DoExit(Self);
end;
{ @end $8CA0C8 }

{ @routine $8CA108 TFormScriptEvaluate_FormActivate }
procedure TFormScriptEvaluate.FormActivate(Sender: TObject);
begin
  DoEnter(Self);
end;
{ @end $8CA108 }

{ @routine $8CA110 TFormScriptEvaluate_FormDeactivate }
procedure TFormScriptEvaluate.FormDeactivate(Sender: TObject);
begin
  DoExit(Self);
end;
{ @end $8CA110 }

{ @routine $8CA118 TFormScriptEvaluate_ActionThreadExecute }
procedure TFormScriptEvaluate.ActionThreadExecute(Sender: TObject);
begin
  DMScript.EvaluateCodeThread(MemoCode.Lines.Text);
  Sleep(500);
end;
{ @end $8CA118 }

// @unit-initialization $8CA1B4
// @unit-finalization $8CA17C
initialization
finalization
  ReleaseFormScriptEvaluate;

end.
