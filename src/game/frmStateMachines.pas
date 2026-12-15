unit frmStateMachines;

interface

uses Buttons, Classes, ExtCtrls, Forms, StdCtrls, XProject, XStateMachine, XStateMachineLibrary;

type
  TFormStateMachines = class(TForm) // @size $334
  published
    ListBoxStateMachines: TListBox; // @offset $2F8
    StaticTextStateMachines: TStaticText; // @offset $2FC
    PanelEdit: TPanel; // @offset $300
    ButtonEdit: TButton; // @offset $304
    ButtonReloadGlobal: TButton; // @offset $308
    ButtonWatchVars: TButton; // @offset $30C
    ButtonWatchConsts: TButton; // @offset $310
    CheckBoxArray: TCheckBox; // @offset $314
    CheckBoxExcludePrivate: TCheckBox; // @offset $318
    SpeedButtonStayOnTop: TSpeedButton; // @offset $31C
    CheckBoxModal: TCheckBox; // @offset $320
    CheckBoxSeparateWindow: TCheckBox; // @offset $324
    ButtonLibsrc: TButton; // @offset $328
    procedure ListBoxStateMachinesDblClick(Sender: TObject); // @addr $8C17B0
    procedure ButtonEditClick(Sender: TObject); // @addr $8C1900
    procedure ButtonReloadGlobalClick(Sender: TObject); // @addr $8C1A34
    procedure DoApplyVariables(Sender: TObject); // @addr $8C1A60
    procedure DoApplyConstants(Sender: TObject); // @addr $8C1B78
    procedure ButtonWatchVarsClick(Sender: TObject); // @addr $8C1BC0
    procedure ButtonWatchConstsClick(Sender: TObject); // @addr $8C1CF4
    procedure SpeedButtonStayOnTopClick(Sender: TObject); // @addr $8C1E08
    procedure ButtonLibsrcClick(Sender: TObject); // @addr $8C1E28
    procedure ListBoxStateMachinesKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); // @addr $8C1E7C
  public
    FProject: TXProject; // @offset $32C
    FLibrary: TXStateMachineLibrary; // @offset $330
    procedure OpenAIXEditor(Machine: TXStateMachine); // @addr $8C17C4
    procedure SetStateMachineLibrary(Source: TXStateMachineLibrary); // @addr $8C1940
    destructor Destroy; override; // @addr $8C1A00
  end;

function GetFrmSMDefModal: Boolean; // @unbound
procedure SetFrmSMDefDefModal(Value: Boolean); // @unbound
function GetFrmSMDefSepar: Boolean; // @unbound
procedure SetFrmSMDefDefSepar(Value: Boolean); // @unbound
function FormStateMachines: TFormStateMachines; // @addr $8C1740
procedure ReleaseFormStateMachines; // @addr $8C1794

implementation

uses {$IFDEF FPC}Controls, {$ENDIF}Dialogs, Math, frmAIXEditor, frmMemoEditor, OSWSerializer, XDMScript;

{$R *.dfm}

var
  OpenEditorModally: Boolean = False; // @addr $8FB7F8
  OpenInSeparateWindow: Boolean = True; // @addr $8FB7FC
  StateMachinesForm: TFormStateMachines; // @addr $9059AC

{ @routine $8C1740 FormStateMachines }
function FormStateMachines: TFormStateMachines;
begin
  if not Assigned(StateMachinesForm) then
  begin
    StateMachinesForm := TFormStateMachines.Create(nil);
    StateMachinesForm.CheckBoxModal.Checked := OpenEditorModally;
    StateMachinesForm.CheckBoxSeparateWindow.Checked := OpenInSeparateWindow;
  end;
  Result := StateMachinesForm;
end;
{ @end $8C1740 }

{ @routine $8C1794 ReleaseFormStateMachines }
procedure ReleaseFormStateMachines;
begin
  if Assigned(StateMachinesForm) then
  begin
    StateMachinesForm.Free;
    StateMachinesForm := nil;
  end;
end;
{ @end $8C1794 }

function GetFrmSMDefModal: Boolean;
begin
  Result := OpenEditorModally;
end;

procedure SetFrmSMDefDefModal(Value: Boolean);
begin
  OpenEditorModally := Value;
end;

function GetFrmSMDefSepar: Boolean;
begin
  Result := OpenInSeparateWindow;
end;

procedure SetFrmSMDefDefSepar(Value: Boolean);
begin
  OpenInSeparateWindow := Value;
end;

{ @routine $8C17B0 TFormStateMachines_ListBoxStateMachinesDblClick }
procedure TFormStateMachines.ListBoxStateMachinesDblClick(Sender: TObject);
begin
  ButtonEdit.Click;
end;
{ @end $8C17B0 }

{ @routine $8C17C4 TFormStateMachines_OpenAIXEditor }
procedure TFormStateMachines.OpenAIXEditor(Machine: TXStateMachine);
var
  Editor: TAIXEditor;
begin
  if Machine <> nil then
  begin
    if CheckBoxSeparateWindow.Checked then
    begin
      Editor := GetOrAddAIXEditorList(Machine, FLibrary);
      if CheckBoxModal.Checked then
        CloseAIXEditorList(Editor)
      else
        CloseModalAIXEditorList(Editor);
    end
    else
      Editor := GetAIXEditorList(Machine, FLibrary);
    SetAIXEditor(Editor);
    AIXEditor.SetOnEnter(nil);
    AIXEditor.SetOnExit(nil);
    if CheckBoxModal.Checked then
    begin
      Close;
      if (fsModal in AIXEditor.FormState) or
         (AIXEditor = Application.MainForm) then
      begin
        AIXEditor.BringToFront;
        AIXEditor.SetFocus;
        AIXEditor.Show;
      end
      else
      begin
        if AIXEditor.Visible then
          AIXEditor.Visible := False;
        if not AIXEditor.Enabled then
          AIXEditor.Enabled := True;
        AIXEditor.ShowModal;
      end;
      Show;
    end
    else
      AIXEditor.Show;
  end;
end;
{ @end $8C17C4 }

{ @routine $8C1900 TFormStateMachines_ButtonEditClick }
procedure TFormStateMachines.ButtonEditClick(Sender: TObject);
begin
  if ListBoxStateMachines.ItemIndex >= 0 then
    OpenAIXEditor(TXStateMachine(ListBoxStateMachines.Items.Objects[ListBoxStateMachines.ItemIndex]));
end;
{ @end $8C1900 }

{ @routine $8C1940 TFormStateMachines_SetStateMachineLibrary }
procedure TFormStateMachines.SetStateMachineLibrary(Source: TXStateMachineLibrary);
var
  OldIndex, OldTop, I: Integer;
begin
  FLibrary := Source;
  OldIndex := ListBoxStateMachines.ItemIndex;
  OldTop := ListBoxStateMachines.TopIndex;
  ListBoxStateMachines.Clear;
  for I := 0 to FLibrary.Count - 1 do
    ListBoxStateMachines.AddItem(FLibrary.Get(I).FFileScript, FLibrary.Get(I));
  ListBoxStateMachines.ItemIndex := Min(ListBoxStateMachines.Count - 1, OldIndex);
  ListBoxStateMachines.TopIndex := OldTop;
end;
{ @end $8C1940 }

{ @routine $8C1A00 TFormStateMachines_Destroy }
destructor TFormStateMachines.Destroy;
begin
  if StateMachinesForm = Self then StateMachinesForm := nil;
  inherited Destroy;
end;
{ @end $8C1A00 }

{ @routine $8C1A34 TFormStateMachines_ButtonReloadGlobalClick }
procedure TFormStateMachines.ButtonReloadGlobalClick(Sender: TObject);
begin
  if Assigned(FProject) then DMScript.LoadGlobal(FProject.Resources.FDMScriptGlobalFileName, False);
end;
{ @end $8C1A34 }

{ @routine $8C1A60 TFormStateMachines_DoApplyVariables }
procedure TFormStateMachines.DoApplyVariables(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
begin
  Stream := TStringStream.Create('');
  Stream.WriteString(MemoEditor.GetText);
  Parser := TOSWParserEx.Create;
  Stream.Seek(Int64(0), soBeginning);
  Parser.LoadFromStream(Stream);
  if Parser.GetCount > 0 then
    DMScript.GlobalVariablesLoadFromParser(Parser.GetSection(0), '',
      CheckBoxExcludePrivate.Checked, True);
  Parser.Free;
  Stream.Free;
  MemoEditor.SetText('');
  MemoEditor.FOnApply := nil;
  MemoEditor.SetOnEnter(nil);
  MemoEditor.SetOnExit(nil);
  MemoEditor.Hide;
end;
{ @end $8C1A60 }

{ @routine $8C1B78 TFormStateMachines_DoApplyConstants }
procedure TFormStateMachines.DoApplyConstants(Sender: TObject);
begin
  MemoEditor.SetText('');
  MemoEditor.FOnApply := nil;
  MemoEditor.SetOnEnter(nil);
  MemoEditor.SetOnExit(nil);
  MemoEditor.Hide;
end;
{ @end $8C1B78 }

{ @routine $8C1BC0 TFormStateMachines_ButtonWatchVarsClick }
procedure TFormStateMachines.ButtonWatchVarsClick(Sender: TObject);
var
  Name: AnsiString;
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  Name := InputBox('Watch variables', 'Enter name of variable', '');
  Stream := TStringStream.Create('');
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '');
  DMScript.GlobalVariablesSaveToParser(Node, Name, CheckBoxArray.Checked,
    CheckBoxExcludePrivate.Checked, True);
  Parser.SaveToStream(Stream);
  MemoEditor.SetText(Stream.DataString);
  MemoEditor.FOnApply := DoApplyVariables;
  MemoEditor.Show;
  Parser.Free;
  Stream.Free;
end;
{ @end $8C1BC0 }

{ @routine $8C1CF4 TFormStateMachines_ButtonWatchConstsClick }
procedure TFormStateMachines.ButtonWatchConstsClick(Sender: TObject);
var
  Name: AnsiString;
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  Name := InputBox('Watch constants', 'Enter name of constant', '');
  Stream := TStringStream.Create('');
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '');
  DMScript.GlobalConstantsSaveToParser(Node, Name);
  Parser.SaveToStream(Stream);
  MemoEditor.SetText(Stream.DataString);
  MemoEditor.FOnApply := DoApplyConstants;
  MemoEditor.Show;
  Parser.Free;
  Stream.Free;
end;
{ @end $8C1CF4 }

{ @routine $8C1E08 TFormStateMachines_SpeedButtonStayOnTopClick }
procedure TFormStateMachines.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then FormStyle := fsStayOnTop
  else FormStyle := fsNormal;
end;
{ @end $8C1E08 }

{ @routine $8C1E28 TFormStateMachines_ButtonLibsrcClick }
procedure TFormStateMachines.ButtonLibsrcClick(Sender: TObject);
var
  Changed: Boolean;
begin
  Changed := DMScript.GetOrCreateGlobalState.FChanged;
  TXDWSState(DMScript.GetOrCreateGlobalState).FCode.Text := DMScript.FGlobalSource;
  DMScript.GetOrCreateGlobalState.FChanged := Changed;
  OpenAIXEditor(DMScript.GetOrCreateGlobalMachine);
end;
{ @end $8C1E28 }

{ @routine $8C1E7C TFormStateMachines_ListBoxStateMachinesKeyDown }
procedure TFormStateMachines.ListBoxStateMachinesKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = 13 then ListBoxStateMachinesDblClick(Sender);
end;
{ @end $8C1E7C }

// @unit-initialization $8C1EC8
// @unit-finalization $8C1E90
initialization
finalization
  ReleaseFormStateMachines;
end.
