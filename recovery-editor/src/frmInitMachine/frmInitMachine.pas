unit frmInitMachine;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XProject;

type
  TFormInitMachine = class(TForm)
    ButtonAIXEditor: TButton;
    EditInitState: TEdit;
    LabelInitState: TLabel;
    LabelSaveState: TLabel;
    EditSaveState: TEdit;
    LabelLoadState: TLabel;
    EditLoadState: TEdit;
    CheckBoxStateMachineStore: TCheckBox;
    CheckBoxStackStore: TCheckBox;
    CheckBoxStateMachineReset: TCheckBox;
    CheckBoxInfoStructStore: TCheckBox;
    CheckBoxInfoStructReset: TCheckBox;
    ButtonInfoStruct: TButton;
    ButtonRecordStruct: TButton;
    ButtonGlobalStruct: TButton;
    LabelLoadFullState: TLabel;
    EditLoadFullState: TEdit;
    LabelStateMachineFileName: TLabel;
    procedure ButtonAIXEditorClick(Sender: TObject);
    procedure EditInitStateChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure EditSaveStateChange(Sender: TObject);
    procedure EditLoadStateChange(Sender: TObject);
    procedure CheckBoxStateMachineStoreClick(Sender: TObject);
    procedure CheckBoxStackStoreClick(Sender: TObject);
    procedure CheckBoxStateMachineResetClick(Sender: TObject);
    procedure CheckBoxInfoStructStoreClick(Sender: TObject);
    procedure CheckBoxInfoStructResetClick(Sender: TObject);
    procedure ButtonInfoStructClick(Sender: TObject);
    procedure ButtonRecordStructClick(Sender: TObject);
    procedure ButtonGlobalStructClick(Sender: TObject);
    procedure EditLoadFullStateChange(Sender: TObject);
  private
    FProject: TXProject;
    procedure DoInfoStructApply(Sender: TObject);
    procedure DoRecordStructApply(Sender: TObject);
    procedure DoGlobalStructApply(Sender: TObject);
  public
    procedure SetProject(Value: TXProject);
    property Project: TXProject read FProject write SetProject;
  end;

procedure ReleaseInitMachine;
function FormInitMachine: TFormInitMachine;

implementation

uses
  OSWSerializer, XMap, XRecordManager, XStateMachine, XDMScript, frmMemoEditor, frmAIXEditor;

{$R *.dfm}

var
  vFormInitMachine: TFormInitMachine;

procedure ReleaseInitMachine;
begin
  if vFormInitMachine <> nil then
  begin
    vFormInitMachine.Free;
    vFormInitMachine := nil;
  end;
end;

function FormInitMachine: TFormInitMachine;
begin
  if vFormInitMachine = nil then
    vFormInitMachine := TFormInitMachine.Create(nil);
  Result := vFormInitMachine;
end;

procedure TFormInitMachine.SetProject(Value: TXProject);
begin
  FProject := nil;
  ButtonAIXEditor.Enabled := False;
  EditInitState.Enabled := False;
  EditInitState.Text := '';
  EditSaveState.Enabled := False;
  EditSaveState.Text := '';
  EditLoadState.Enabled := False;
  EditLoadState.Text := '';
  EditLoadFullState.Enabled := False;
  EditLoadFullState.Text := '';
  LabelStateMachineFileName.Caption := '';
  CheckBoxStateMachineStore.Enabled := False;
  CheckBoxStateMachineStore.Checked := False;
  CheckBoxStackStore.Enabled := False;
  CheckBoxStackStore.Checked := False;
  CheckBoxStateMachineReset.Enabled := False;
  CheckBoxStateMachineReset.Checked := False;
  CheckBoxInfoStructStore.Enabled := False;
  CheckBoxInfoStructStore.Checked := False;
  CheckBoxInfoStructReset.Enabled := False;
  CheckBoxInfoStructReset.Checked := False;
  ButtonInfoStruct.Enabled := False;
  ButtonRecordStruct.Enabled := False;
  ButtonGlobalStruct.Enabled := False;
  FProject := Value;
  if FProject <> nil then
  begin
    ButtonAIXEditor.Enabled := True;
    EditInitState.Enabled := True;
    EditInitState.Text := FProject.Map.InitState;
    EditSaveState.Enabled := True;
    EditSaveState.Text := FProject.Map.SaveState;
    EditLoadState.Enabled := True;
    EditLoadState.Text := FProject.Map.LoadState;
    EditLoadFullState.Enabled := True;
    EditLoadFullState.Text := FProject.Map.LoadFullState;
    LabelStateMachineFileName.Caption := FProject.Map.StateMachine.FileScript;
    CheckBoxStateMachineStore.Enabled := True;
    CheckBoxStateMachineStore.Checked := FProject.Map.StateMachineStore;
    CheckBoxStackStore.Enabled := True;
    CheckBoxStackStore.Checked := FProject.Map.StackStore;
    CheckBoxStateMachineReset.Enabled := True;
    CheckBoxStateMachineReset.Checked := FProject.Map.StateMachineReset;
    CheckBoxInfoStructStore.Enabled := True;
    CheckBoxInfoStructStore.Checked := FProject.Map.InfoStructStore;
    CheckBoxInfoStructReset.Enabled := True;
    CheckBoxInfoStructReset.Checked := FProject.Map.InfoStructReset;
    ButtonInfoStruct.Enabled := True;
    ButtonRecordStruct.Enabled := True;
    ButtonGlobalStruct.Enabled := True;
  end;
end;

procedure TFormInitMachine.DoInfoStructApply(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
begin
  if FProject <> nil then
  begin
    Stream := TStringStream.Create('');
    Stream.WriteString(MemoEditor.Text);
    Parser := TOSWParserEx.Create;
    Stream.Seek(0, soBeginning);
    Parser.LoadFromStream(Stream);
    Section := Parser.GetSection(0);
    FProject.Map.ParserSelectMap.Clear;
    FProject.Map.ParserSelectMap.Assign(Section, False);
    Parser.Free;
    Stream.Free;
  end;
  MemoEditor.Text := '';
  MemoEditor.OnApply := nil;
  MemoEditor.OnEnter := nil;
  MemoEditor.OnExit := nil;
  MemoEditor.Hide;
end;

procedure TFormInitMachine.DoRecordStructApply(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
begin
  if FProject <> nil then
  begin
    Stream := TStringStream.Create('');
    Stream.WriteString(MemoEditor.Text);
    Parser := TOSWParserEx.Create;
    Stream.Seek(0, soBeginning);
    Parser.LoadFromStream(Stream);
    Section := Parser.GetSection(0);
    FProject.RecordManager.ParserSelectRecordManager.Clear;
    FProject.RecordManager.ParserSelectRecordManager.Assign(Section, False);
    Parser.Free;
    Stream.Free;
  end;
  MemoEditor.Text := '';
  MemoEditor.OnApply := nil;
  MemoEditor.OnEnter := nil;
  MemoEditor.OnExit := nil;
  MemoEditor.Hide;
end;

procedure TFormInitMachine.DoGlobalStructApply(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
begin
  if FProject <> nil then
  begin
    Stream := TStringStream.Create('');
    Stream.WriteString(MemoEditor.Text);
    Parser := TOSWParserEx.Create;
    Stream.Seek(0, soBeginning);
    Parser.LoadFromStream(Stream);
    Section := Parser.GetSection(0);
    DMScript.ParserSelectGlobal.Clear;
    DMScript.ParserSelectGlobal.Assign(Section, False);
    Parser.Free;
    Stream.Free;
  end;
  MemoEditor.Text := '';
  MemoEditor.OnApply := nil;
  MemoEditor.OnEnter := nil;
  MemoEditor.OnExit := nil;
  MemoEditor.Hide;
end;

procedure TFormInitMachine.ButtonAIXEditorClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    AIXEditor.StateMachine := FProject.Map.StateMachine;
    AIXEditor.OnEnter := nil;
    AIXEditor.OnExit := nil;
    AIXEditorShowModal;
    AIXEditor.StateMachine := nil;
    LabelStateMachineFileName.Caption := FProject.Map.StateMachine.FileScript;
  end;
end;

procedure TFormInitMachine.FormCreate(Sender: TObject);
begin
  FProject := nil;
  ButtonAIXEditor.Enabled := False;
  EditInitState.Text := '';
  EditInitState.Enabled := False;
end;

procedure TFormInitMachine.EditInitStateChange(Sender: TObject);
begin
  if FProject <> nil then
    FProject.Map.InitState := EditInitState.Text;
end;

procedure TFormInitMachine.EditSaveStateChange(Sender: TObject);
begin
  if FProject <> nil then
    FProject.Map.SaveState := EditSaveState.Text;
end;

procedure TFormInitMachine.EditLoadStateChange(Sender: TObject);
begin
  if FProject <> nil then
    FProject.Map.LoadState := EditLoadState.Text;
end;

procedure TFormInitMachine.EditLoadFullStateChange(Sender: TObject);
begin
  if FProject <> nil then
    FProject.Map.LoadFullState := EditLoadFullState.Text;
end;

procedure TFormInitMachine.CheckBoxStateMachineStoreClick(Sender: TObject);
begin
  if FProject <> nil then
    FProject.Map.StateMachineStore := CheckBoxStateMachineStore.Checked;
end;

procedure TFormInitMachine.CheckBoxStackStoreClick(Sender: TObject);
begin
  if FProject <> nil then
    FProject.Map.StackStore := CheckBoxStackStore.Checked;
end;

procedure TFormInitMachine.CheckBoxStateMachineResetClick(Sender: TObject);
begin
  if FProject <> nil then
    FProject.Map.StateMachineReset := CheckBoxStateMachineReset.Checked;
end;

procedure TFormInitMachine.CheckBoxInfoStructStoreClick(Sender: TObject);
begin
  if FProject <> nil then
    FProject.Map.InfoStructStore := CheckBoxInfoStructStore.Checked;
end;

procedure TFormInitMachine.CheckBoxInfoStructResetClick(Sender: TObject);
begin
  if FProject <> nil then
    FProject.Map.InfoStructReset := CheckBoxInfoStructReset.Checked;
end;

procedure TFormInitMachine.ButtonInfoStructClick(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
begin
  if FProject <> nil then
  begin
    Stream := TStringStream.Create('');
    Parser := TOSWParserEx.Create;
    Section := Parser.AddSection(nil, '', '', '');
    Section.Assign(FProject.Map.ParserSelectMap, False);
    Parser.SaveToStream(Stream);
    MemoEditor.Text := Stream.DataString;
    MemoEditor.OnApply := DoInfoStructApply;
    MemoEditor.Show;
    Parser.Free;
    Stream.Free;
  end;
end;

procedure TFormInitMachine.ButtonRecordStructClick(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
begin
  if FProject <> nil then
  begin
    Stream := TStringStream.Create('');
    Parser := TOSWParserEx.Create;
    Section := Parser.AddSection(nil, '', '', '');
    Section.Assign(FProject.RecordManager.ParserSelectRecordManager, False);
    Parser.SaveToStream(Stream);
    MemoEditor.Text := Stream.DataString;
    MemoEditor.OnApply := DoRecordStructApply;
    MemoEditor.Show;
    Parser.Free;
    Stream.Free;
  end;
end;

procedure TFormInitMachine.ButtonGlobalStructClick(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
begin
  if FProject <> nil then
  begin
    Stream := TStringStream.Create('');
    Parser := TOSWParserEx.Create;
    Section := Parser.AddSection(nil, '', '', '');
    Section.Assign(DMScript.ParserSelectGlobal, False);
    Parser.SaveToStream(Stream);
    MemoEditor.Text := Stream.DataString;
    MemoEditor.OnApply := DoGlobalStructApply;
    MemoEditor.Show;
    Parser.Free;
    Stream.Free;
  end;
end;

initialization

finalization
  ReleaseInitMachine;

end.
