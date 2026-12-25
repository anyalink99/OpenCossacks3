unit frmStateMachines;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, Buttons,
  XStateMachine, XStateMachineLibrary, XProject;

type
  TFormStateMachines = class(TForm)
    ListBoxStateMachines: TListBox;
    StaticTextStateMachines: TStaticText;
    PanelEdit: TPanel;
    ButtonEdit: TButton;
    ButtonReloadGlobal: TButton;
    ButtonWatchVars: TButton;
    ButtonWatchConsts: TButton;
    CheckBoxArray: TCheckBox;
    CheckBoxExcludePrivate: TCheckBox;
    SpeedButtonStayOnTop: TSpeedButton;
    CheckBoxModal: TCheckBox;
    CheckBoxSeparateWindow: TCheckBox;
    ButtonLibsrc: TButton;
    procedure ListBoxStateMachinesDblClick(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
    procedure ButtonReloadGlobalClick(Sender: TObject);
    procedure DoApplyVariables(Sender: TObject);
    procedure DoApplyConstants(Sender: TObject);
    procedure ButtonWatchVarsClick(Sender: TObject);
    procedure ButtonWatchConstsClick(Sender: TObject);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
    procedure ButtonLibsrcClick(Sender: TObject);
    procedure ListBoxStateMachinesKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    FProject: TXProject;
    FStateMachineLibrary: TXStateMachineLibrary;
  public
    destructor Destroy; override;
    procedure OpenAIXEditor(Machine: TXStateMachine);
    procedure SetStateMachineLibrary(Value: TXStateMachineLibrary);
    property Project: TXProject read FProject write FProject;
    property StateMachineLibrary: TXStateMachineLibrary read FStateMachineLibrary write SetStateMachineLibrary;
  end;

function FormStateMachines: TFormStateMachines;
procedure ReleaseFormStateMachines;
function GetFrmSMDefModal: Boolean;
procedure SetFrmSMDefModal(Value: Boolean);
function GetFrmSMDefSepar: Boolean;
procedure SetFrmSMDefSepar(Value: Boolean);

implementation

uses
  Math, OSWSerializer, XDMScript, frmAIXEditor, frmMemoEditor;

{$R *.dfm}

var
  vFormStateMachines: TFormStateMachines;
  vFrmSMDefModal: Boolean = False;
  vFrmSMDefSepar: Boolean = True;

function FormStateMachines: TFormStateMachines;
begin
  if vFormStateMachines = nil then
  begin
    vFormStateMachines := TFormStateMachines.Create(nil);
    vFormStateMachines.CheckBoxModal.Checked := vFrmSMDefModal;
    vFormStateMachines.CheckBoxSeparateWindow.Checked := vFrmSMDefSepar;
  end;
  Result := vFormStateMachines;
end;

procedure ReleaseFormStateMachines;
begin
  if vFormStateMachines <> nil then
  begin
    vFormStateMachines.Free;
    vFormStateMachines := nil;
  end;
end;

function GetFrmSMDefModal: Boolean;
begin
  Result := vFrmSMDefModal;
end;

procedure SetFrmSMDefModal(Value: Boolean);
begin
  vFrmSMDefModal := Value;
end;

function GetFrmSMDefSepar: Boolean;
begin
  Result := vFrmSMDefSepar;
end;

procedure SetFrmSMDefSepar(Value: Boolean);
begin
  vFrmSMDefSepar := Value;
end;

{ TFormStateMachines }

procedure TFormStateMachines.ListBoxStateMachinesDblClick(Sender: TObject);
begin
  ButtonEdit.Click;
end;

procedure TFormStateMachines.OpenAIXEditor(Machine: TXStateMachine);
var
  Editor: TAIXEditor;
begin
  if Machine <> nil then
  begin
    if CheckBoxSeparateWindow.Checked then
    begin
      Editor := GetOrAddAIXEditorList(Machine, FStateMachineLibrary);
      if CheckBoxModal.Checked then
        CloseAIXEditorList(Editor)
      else
        CloseModalAIXEditorList(Editor);
    end
    else
      Editor := GetAIXEditorList(Machine, FStateMachineLibrary);
    SetAIXEditor(Editor);
    AIXEditor.OnEnter := nil;
    AIXEditor.OnExit := nil;
    if CheckBoxModal.Checked then
    begin
      Close;
      if (fsModal in AIXEditor.FormState) or (AIXEditor = Application.MainForm) then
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

procedure TFormStateMachines.ButtonEditClick(Sender: TObject);
begin
  if ListBoxStateMachines.ItemIndex >= 0 then
    OpenAIXEditor(TXStateMachine(ListBoxStateMachines.Items.Objects[ListBoxStateMachines.ItemIndex]));
end;

procedure TFormStateMachines.SetStateMachineLibrary(Value: TXStateMachineLibrary);
var
  I, ItemIndex, TopIndex: Integer;
begin
  FStateMachineLibrary := Value;
  ItemIndex := ListBoxStateMachines.ItemIndex;
  TopIndex := ListBoxStateMachines.TopIndex;
  ListBoxStateMachines.Clear;
  for I := 0 to FStateMachineLibrary.Count - 1 do
    ListBoxStateMachines.AddItem(FStateMachineLibrary.Get(I).FileScript, FStateMachineLibrary.Get(I));
  ListBoxStateMachines.ItemIndex := Min(ListBoxStateMachines.Count - 1, ItemIndex);
  ListBoxStateMachines.TopIndex := TopIndex;
end;

destructor TFormStateMachines.Destroy;
begin
  if Self = vFormStateMachines then
    vFormStateMachines := nil;
  inherited Destroy;
end;

procedure TFormStateMachines.ButtonReloadGlobalClick(Sender: TObject);
begin
  if FProject <> nil then
    DMScript.LoadGlobal(FProject.Resource.DMScriptGlobalFileName, False);
end;

procedure TFormStateMachines.DoApplyVariables(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
begin
  Stream := TStringStream.Create('');
  Stream.WriteString(MemoEditor.Text);
  Parser := TOSWParserEx.Create;
  Stream.Seek(0, soBeginning);
  Parser.LoadFromStream(Stream);
  if Parser.GetCount > 0 then
    DMScript.GlobalVariablesLoadFromParser(Parser.GetSection(0), '', CheckBoxExcludePrivate.Checked, True);
  Parser.Free;
  Stream.Free;
  MemoEditor.Text := '';
  MemoEditor.OnApply := nil;
  MemoEditor.OnEnter := nil;
  MemoEditor.OnExit := nil;
  MemoEditor.Hide;
end;

procedure TFormStateMachines.DoApplyConstants(Sender: TObject);
begin
  MemoEditor.Text := '';
  MemoEditor.OnApply := nil;
  MemoEditor.OnEnter := nil;
  MemoEditor.OnExit := nil;
  MemoEditor.Hide;
end;

procedure TFormStateMachines.ButtonWatchVarsClick(Sender: TObject);
var
  Name: string;
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  Name := InputBox('Watch variables', 'Enter name of variable', '');
  Stream := TStringStream.Create('');
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '');
  DMScript.GlobalVariablesSaveToParser(Node, Name, CheckBoxArray.Checked, CheckBoxExcludePrivate.Checked, True);
  Parser.SaveToStream(Stream);
  MemoEditor.Text := Stream.DataString;
  MemoEditor.OnApply := DoApplyVariables;
  MemoEditor.Show;
  Parser.Free;
  Stream.Free;
end;

procedure TFormStateMachines.ButtonWatchConstsClick(Sender: TObject);
var
  Name: string;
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
  MemoEditor.Text := Stream.DataString;
  MemoEditor.OnApply := DoApplyConstants;
  MemoEditor.Show;
  Parser.Free;
  Stream.Free;
end;

procedure TFormStateMachines.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then
    FormStyle := fsStayOnTop
  else
    FormStyle := fsNormal;
end;

procedure TFormStateMachines.ButtonLibsrcClick(Sender: TObject);
var
  Changed: Boolean;
begin
  Changed := DMScript.GetOrCreateGlobalState.Changed;
  TXDWSState(DMScript.GetOrCreateGlobalState).Code.Text := DMScript.FrameworkCode;
  DMScript.GetOrCreateGlobalState.Changed := Changed;
  OpenAIXEditor(DMScript.GetOrCreateGlobalMachine);
end;

procedure TFormStateMachines.ListBoxStateMachinesKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
    ListBoxStateMachinesDblClick(Sender);
end;

initialization

finalization
  ReleaseFormStateMachines;

end.
