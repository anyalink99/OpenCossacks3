unit frmAIXEditor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, ToolWin,
  Menus, Buttons, ActnList, ImgList, OSWPersistentClasses, SynEdit, SynEditTypes, SynEditSearch, SynHighlighterPas,
  XStateMachine, XStateMachineLibrary;

type
  // aemState: an ordinary state machine; aemLib: the script framework library; aemFile: a fixed list of states
  TAIXEditorMode = (aemState, aemLib, aemFile);

  // One text editor per state; the objects of the state list box
  TAIXEditorState = class(TObject)
  private
    FState: TXDWSState;
    FEditor: TSynEdit;
  public
    constructor Create(AState: TXDWSState); virtual;
    destructor Destroy; override;
    property Editor: TSynEdit read FEditor write FEditor;
    property State: TXDWSState read FState write FState;
  end;

  TAIXEditor = class(TForm)
    MainMenu: TMainMenu;
    ActionList: TActionList;
    ImageList: TImageList;
    FileMenuItem: TMenuItem;
    ACNew: TAction;
    ACOpen: TAction;
    ACSave: TAction;
    NewMenuItem: TMenuItem;
    N1MenuItem: TMenuItem;
    OpenMenuItem: TMenuItem;
    SaveMenuItem: TMenuItem;
    ACExit: TAction;
    N2MenuItem: TMenuItem;
    ExitMenuItem: TMenuItem;
    Splitter: TSplitter;
    LabelSpace: TLabel;
    HelpMenuItem: TMenuItem;
    AboutMenuItem: TMenuItem;
    SaveAsMenuItem: TMenuItem;
    ACSaveAs: TAction;
    SaveDialog: TSaveDialog;
    OpenDialog: TOpenDialog;
    ACAddState: TAction;
    ACDelState: TAction;
    PARight: TPanel;
    PAState: TPanel;
    StatesMenuItem: TMenuItem;
    AddStateMenuItem: TMenuItem;
    DelStateMenuItem: TMenuItem;
    ACCompileScript: TAction;
    N3MenuItem: TMenuItem;
    CompileScriptMenuItem: TMenuItem;
    ACUp: TAction;
    ACDown: TAction;
    PopupMenu: TPopupMenu;
    MoveUpPopupMenu: TMenuItem;
    MoveDownPopupMenu: TMenuItem;
    DelStatePopupMenu: TMenuItem;
    AddStatePopupMenu: TMenuItem;
    N4PopupMenu: TMenuItem;
    CompileScriptPopupMenu: TMenuItem;
    Panel1: TPanel;
    Panel2: TPanel;
    LabelDescription: TLabel;
    MEDescription: TMemo;
    LabelCode: TLabel;
    PanelEditor: TPanel;
    lbErrors: TListBox;
    Splitter1: TSplitter;
    LabelHint: TLabel;
    EditMainMenuItem: TMenuItem;
    SearchMenuItem: TMenuItem;
    FindDialog: TFindDialog;
    ListBoxStates: TListBox;
    N6MenuItem: TMenuItem;
    PrevStateMenuItem: TMenuItem;
    NextStateMenuItem: TMenuItem;
    CompileScriptAllMenuItem: TMenuItem;
    SearchAllStatesMenuItem: TMenuItem;
    N7MenuItem: TMenuItem;
    AutoFormatMenuItem: TMenuItem;
    LabelName: TLabel;
    EDName: TEdit;
    CheckBoxScenarioRecord: TCheckBox;
    CheckBoxDebugger: TCheckBox;
    N4MenuItem: TMenuItem;
    RemoveBPSelectedStateMenuItem: TMenuItem;
    RemoveBPAllStatesMenuItem: TMenuItem;
    DisableDebuggingAllStatesMenuItem: TMenuItem;
    ReplaceDialog: TReplaceDialog;
    ReplaceMenuItem: TMenuItem;
    ReplaceAllStatesMenuItem: TMenuItem;
    N10MenuItem: TMenuItem;
    FindNextMenuItem: TMenuItem;
    CheckBoxLanServerRecord: TCheckBox;
    CheckBoxLanClientRecord: TCheckBox;
    CheckBoxLanClientExecute: TCheckBox;
    N11MenuItem: TMenuItem;
    NextMessageMenuItem: TMenuItem;
    N13MenuItem: TMenuItem;
    CompileAndRunMenuItem: TMenuItem;
    PrevMessageMenuItem: TMenuItem;
    SpeedButtonStayOnTop: TSpeedButton;
    ToolBar: TToolBar;
    ToolButtonNew: TToolButton;
    ToolButtonSplit1: TToolButton;
    ToolButtonOpen: TToolButton;
    ToolButtonSave: TToolButton;
    ToolButtonSplit2: TToolButton;
    ToolButtonAddState: TToolButton;
    ToolButtonDelState: TToolButton;
    ToolButtonCompile: TToolButton;
    ToolButtonSplit3: TToolButton;
    ToolButtonUp: TToolButton;
    ToolButtonDown: TToolButton;
    ToolButtonSplit4: TToolButton;
    ToolButtonVariables: TToolButton;
    ToolButtonArguments: TToolButton;
    ToolButtonSplit5: TToolButton;
    ToolButtonSplit6: TToolButton;
    EditFindState: TEdit;
    ButtonFindNext: TButton;
    ButtonFindPrev: TButton;
    EditUsedFileName: TEdit;
    LabelUsedFileName: TLabel;
    CheckBoxUsedFile: TCheckBox;
    LabelCodeChanged: TLabel;
    LabelChanged: TLabel;
    RunMenuItem: TMenuItem;
    N4MenuIterm: TMenuItem;
    LibMenuItem: TMenuItem;
    N9MenuItem: TMenuItem;
    UndoMenuItem: TMenuItem;
    RedoMenuItem: TMenuItem;
    N8MenuItem: TMenuItem;
    CutMenuItem: TMenuItem;
    CopyMenuItem: TMenuItem;
    PasteMenuItem: TMenuItem;
    DeleteMenuItem: TMenuItem;
    SelectAllMenuItem: TMenuItem;
    SpeedButtonRun: TSpeedButton;
    N14MenuItem: TMenuItem;
    VariablesMenuItem: TMenuItem;
    ArgumentsMenuItem: TMenuItem;
    CheckBoxRangeChecking: TCheckBox;
    procedure AboutMenuItemClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ACNewExecute(Sender: TObject);
    procedure ACOpenExecute(Sender: TObject);
    procedure ACSaveExecute(Sender: TObject);
    procedure ACExitExecute(Sender: TObject);
    procedure ACSaveAsExecute(Sender: TObject);
    procedure ACAddStateExecute(Sender: TObject);
    procedure ACDelStateExecute(Sender: TObject);
    procedure EDNameChange(Sender: TObject);
    procedure MEDescriptionChange(Sender: TObject);
    procedure ACCompileScriptExecute(Sender: TObject);
    procedure ACUpExecute(Sender: TObject);
    procedure ACDownExecute(Sender: TObject);
    procedure ToolButtonVariablesClick(Sender: TObject);
    procedure SynEditKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SynEditKeyPress(Sender: TObject; var Key: Char);
    procedure lbErrorsDblClick(Sender: TObject);
    procedure OnSetText(Text, Hint: string);
    procedure FormActivate(Sender: TObject);
    procedure SynEditKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG:
      TColor);
    procedure SynEditStatusChange(Sender: TObject; Changes: TSynStatusChanges);
    procedure SearchMenuItemClick(Sender: TObject);
    procedure FindDialogFind(Sender: TObject);
    procedure ToolButtonAutoFormatClick(Sender: TObject);
    procedure ListBoxStatesClick(Sender: TObject);
    procedure PrevStateMenuItemClick(Sender: TObject);
    procedure NextStateMenuItemClick(Sender: TObject);
    procedure CompileScriptAllMenuItemClick(Sender: TObject);
    procedure lbErrorsDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
    procedure SearchAllStatesMenuItemClick(Sender: TObject);
    procedure FindDialogFindInAllScripts(Sender: TObject);
    procedure CheckBoxScenarioRecordClick(Sender: TObject);
    procedure CheckBoxDebuggerClick(Sender: TObject);
    procedure RemoveBPSelectedStateMenuItemClick(Sender: TObject);
    procedure DisableDebuggingAllStatesMenuItemClick(Sender: TObject);
    procedure RemoveBPAllStatesMenuItemClick(Sender: TObject);
    procedure ReplaceDialogReplaceAllStates(Sender: TObject);
    procedure ReplaceMenuItemClick(Sender: TObject);
    procedure ReplaceAllStatesMenuItemClick(Sender: TObject);
    procedure ReplaceDialogReplace(Sender: TObject);
    procedure FindNextMenuItemClick(Sender: TObject);
    procedure SynEditOnChange(Sender: TObject);
    procedure SynEditorReplaceText(Sender: TObject; const ASearch, AReplace: string; Line, Column: Integer; var
      Action: TSynReplaceAction);
    procedure SynEditGutterClick(Sender: TObject; Button: TMouseButton; X, Y, Line: Integer; Mark:
      TSynEditMark);
    procedure CheckBoxLanServerRecordClick(Sender: TObject);
    procedure CheckBoxLanClientRecordClick(Sender: TObject);
    procedure CheckBoxLanClientExecuteClick(Sender: TObject);
    procedure NextMessageMenuItemClick(Sender: TObject);
    procedure CompileAndRunMenuItemClick(Sender: TObject);
    procedure PrevMessageMenuItemClick(Sender: TObject);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
    procedure EditFindStateChange(Sender: TObject);
    procedure ButtonFindNextClick(Sender: TObject);
    procedure ButtonFindPrevClick(Sender: TObject);
    procedure EditFindStateKeyPress(Sender: TObject; var Key: Char);
    procedure EditUsedFileNameChange(Sender: TObject);
    procedure CheckBoxUsedFileClick(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure RunMenuItemClick(Sender: TObject);
    procedure LibMenuItemClick(Sender: TObject);
    procedure EditMainMenuItemClick(Sender: TObject);
    procedure UndoMenuItemClick(Sender: TObject);
    procedure RedoMenuItemClick(Sender: TObject);
    procedure CutMenuItemClick(Sender: TObject);
    procedure CopyMenuItemClick(Sender: TObject);
    procedure PasteMenuItemClick(Sender: TObject);
    procedure DeleteMenuItemClick(Sender: TObject);
    procedure SelectAllMenuItemClick(Sender: TObject);
    procedure SpeedButtonRunClick(Sender: TObject);
    procedure ToolButtonArgumentsClick(Sender: TObject);
    procedure VariablesMenuItemClick(Sender: TObject);
    procedure ArgumentsMenuItemClick(Sender: TObject);
    procedure CheckBoxRangeCheckingClick(Sender: TObject);
  private
    FMode: TAIXEditorMode;
    FOnExit: TNotifyEvent;
    FOnEnter: TNotifyEvent;
    FCodeChanged: Boolean;
    FReplaceInCurrentState: Boolean;
    FStateMachine: TXStateMachine;
    FFindIndex: Integer;
    FLastStateIndex: Integer;
    FStateMachineLibrary: TXStateMachineLibrary;
    FFileName: string;
    FLastFileName: string;
    FLastStateName: string;
    FSelectedText: string;
    FHighlighter: TSynPasSyn;
    FField528: Integer;
    FSearchEngine: TSynEditSearch;
    FStates: TPersistentObjectList;
    procedure AddStateToList(State: TXDWSState);
    procedure DoOnCreateNewStatesList;
    function GetAIXEditorState: TAIXEditorState;
    function GetSelectedText(Select: Boolean): string;
    procedure SetMode(Value: TAIXEditorMode);
    procedure SetOnEnter(const Value: TNotifyEvent);
    procedure SetOnExit(const Value: TNotifyEvent);
    procedure SetStateMachine(Value: TXStateMachine);
    procedure UpdateCaptionBar;
    procedure UpdateLabels;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure DoEnter(Sender: TObject); reintroduce;
    procedure DoExit(Sender: TObject); reintroduce;
    procedure DoNew;
    procedure DoOpen;
    procedure DoOpenFile(const FileName: string);
    procedure DoSave;
    procedure DoSaveAs;
    procedure SetStateIndex(Index: Integer);
    property AIXEditorState: TAIXEditorState read GetAIXEditorState;
    property Mode: TAIXEditorMode read FMode write SetMode;
    property StateMachine: TXStateMachine read FStateMachine write SetStateMachine;
    property StateMachineLibrary: TXStateMachineLibrary read FStateMachineLibrary write FStateMachineLibrary;
    property OnEnter: TNotifyEvent read FOnEnter write SetOnEnter;
    property OnExit: TNotifyEvent read FOnExit write SetOnExit;
  end;

procedure AIXEditorShowModal;
function AIXEditor: TAIXEditor;
procedure ReleaseAIXEditor;
procedure SetAIXEditor(Editor: TAIXEditor);
procedure CloseAIXEditor(Editor: TAIXEditor);
function AIXEditorList: TPersistentObjectList;
function GetAIXEditorList(StateMachine: TXStateMachine; StateMachineLibrary: TXStateMachineLibrary): TAIXEditor;
function GetOrAddAIXEditorList(StateMachine: TXStateMachine;
  StateMachineLibrary: TXStateMachineLibrary): TAIXEditor;
procedure CloseAIXEditorList(Editor: TAIXEditor);
procedure CloseModalAIXEditorList(Editor: TAIXEditor);
procedure ReleaseAIXEditorList;

implementation

uses
  Math, frmTools, frmScriptFieldsList, frmAIXVarsEditor, frmAIXArgsEditor, frmStateMachines, OSWApplicationFileIO,
  XMisc, dsProgram, XDMScript;

{$R *.dfm}

var
  FAIXEditor: TAIXEditor;
  FAIXEditorList: TPersistentObjectList;

procedure AIXEditorShowModal;
begin
  if AIXEditor.Visible then
    AIXEditor.Visible := False;
  if not AIXEditor.Enabled then
    AIXEditor.Enabled := True;
  AIXEditor.ShowModal;
end;

function AIXEditor: TAIXEditor;
begin
  if FAIXEditor = nil then
    FAIXEditor := TAIXEditor.Create(nil);
  Result := FAIXEditor;
end;

procedure ReleaseAIXEditor;
begin
  if FAIXEditor <> nil then
  begin
    FAIXEditor.Free;
    FAIXEditor := nil;
  end;
end;

procedure SetAIXEditor(Editor: TAIXEditor);
begin
  if FAIXEditor <> Editor then
  begin
    if (FAIXEditor <> nil) and (AIXEditorList.IndexOf(FAIXEditor) = -1) then
      AIXEditorList.Add(FAIXEditor);
    FAIXEditor := Editor;
  end;
end;

procedure CloseAIXEditor(Editor: TAIXEditor);
var
  I: Integer;
begin
  if (Editor = FAIXEditor) and (FAIXEditorList <> nil) then
    for I := 0 to FAIXEditorList.Count - 1 do
      if (Editor <> TAIXEditor(FAIXEditorList.List^[I])) and TAIXEditor(FAIXEditorList.List^[I]).Visible then
      begin
        SetAIXEditor(TAIXEditor(FAIXEditorList.List^[I]));
        Break;
      end;
end;

function AIXEditorList: TPersistentObjectList;
begin
  if FAIXEditorList = nil then
    FAIXEditorList := TPersistentObjectList.Create;
  Result := FAIXEditorList;
end;

function GetAIXEditorList(StateMachine: TXStateMachine; StateMachineLibrary: TXStateMachineLibrary): TAIXEditor;
var
  I: Integer;
begin
  Result := nil;
  if FAIXEditorList <> nil then
    for I := 0 to FAIXEditorList.Count - 1 do
      if StateMachine = TAIXEditor(FAIXEditorList.List^[I]).FStateMachine then
      begin
        Result := TAIXEditor(FAIXEditorList.List^[I]);
        Break;
      end;
  if Result = nil then
  begin
    Result := AIXEditor;
    Result.StateMachineLibrary := StateMachineLibrary;
    Result.StateMachine := StateMachine;
  end;
end;

function GetOrAddAIXEditorList(StateMachine: TXStateMachine;
  StateMachineLibrary: TXStateMachineLibrary): TAIXEditor;
var
  I: Integer;
begin
  Result := nil;
  if (FAIXEditor <> nil) and (StateMachine = FAIXEditor.FStateMachine) then
    Result := FAIXEditor
  else if FAIXEditorList <> nil then
    for I := 0 to FAIXEditorList.Count - 1 do
      if StateMachine = TAIXEditor(FAIXEditorList.List^[I]).FStateMachine then
      begin
        Result := TAIXEditor(FAIXEditorList.List^[I]);
        Break;
      end;
  if Result = nil then
  begin
    if (FAIXEditor <> nil) and (FAIXEditor.FStateMachine = nil) then
      Result := FAIXEditor
    else if FAIXEditorList <> nil then
      for I := 0 to FAIXEditorList.Count - 1 do
        if TAIXEditor(FAIXEditorList.List^[I]).FStateMachine = nil then
        begin
          Result := TAIXEditor(FAIXEditorList.List^[I]);
          Break;
        end;
    if Result = nil then
    begin
      Result := TAIXEditor.Create(nil);
      AIXEditorList.Add(Result);
    end;
    Result.StateMachineLibrary := StateMachineLibrary;
    Result.StateMachine := StateMachine;
  end;
end;

procedure CloseAIXEditorList(Editor: TAIXEditor);
var
  I: Integer;
begin
  if (FAIXEditor <> nil) and (Application.MainForm <> FAIXEditor) and (Editor <> FAIXEditor) then
  begin
    FAIXEditor.ModalResult := mrCancel;
    FAIXEditor.Hide;
    FAIXEditor.Close;
  end;
  if FAIXEditorList <> nil then
    for I := 0 to FAIXEditorList.Count - 1 do
      if (TAIXEditor(AIXEditorList.List^[I]) <> Application.MainForm) and
        (Editor <> TAIXEditor(AIXEditorList.List^[I])) then
      begin
        TAIXEditor(AIXEditorList.List^[I]).ModalResult := mrCancel;
        TAIXEditor(AIXEditorList.List^[I]).Hide;
        TAIXEditor(AIXEditorList.List^[I]).Close;
      end;
end;

procedure CloseModalAIXEditorList(Editor: TAIXEditor);
var
  I: Integer;
begin
  if (FAIXEditor <> nil) and (Application.MainForm <> FAIXEditor) and (fsModal in FAIXEditor.FormState) and
    (Editor <> FAIXEditor) then
  begin
    FAIXEditor.ModalResult := mrCancel;
    FAIXEditor.Hide;
    FAIXEditor.Close;
  end;
  if FAIXEditorList <> nil then
    for I := 0 to FAIXEditorList.Count - 1 do
      if (TAIXEditor(AIXEditorList.List^[I]) <> Application.MainForm) and
        (fsModal in TAIXEditor(AIXEditorList.List^[I]).FormState) and
        (Editor <> TAIXEditor(AIXEditorList.List^[I])) then
      begin
        TAIXEditor(AIXEditorList.List^[I]).ModalResult := mrCancel;
        TAIXEditor(AIXEditorList.List^[I]).Hide;
        TAIXEditor(AIXEditorList.List^[I]).Close;
      end;
end;

procedure ReleaseAIXEditorList;
begin
  if FAIXEditorList <> nil then
  begin
    if FAIXEditor <> nil then
      FAIXEditorList.Remove(FAIXEditor);
    FAIXEditorList.CleanFree;
    FAIXEditorList := nil;
  end;
end;

{ TAIXEditorState }

constructor TAIXEditorState.Create(AState: TXDWSState);
begin
  inherited Create;
  FEditor := nil;
  FState := AState;
end;

destructor TAIXEditorState.Destroy;
begin
  FEditor.Free;
  inherited Destroy;
end;

{ TAIXEditor }

procedure TAIXEditor.SetStateIndex(Index: Integer);
var
  I: Integer;
begin
  if (Index <> ListBoxStates.ItemIndex) and (Index >= 0) and (Index < ListBoxStates.Count) then
  begin
    for I := ListBoxStates.Count - 1 downto 0 do
      ListBoxStates.Selected[I] := False;
    ListBoxStates.ItemIndex := Index;
    ListBoxStates.Selected[Index] := True;
    ListBoxStatesClick(nil);
  end;
end;

procedure TAIXEditor.UpdateLabels;
begin
  if FStateMachine <> nil then
  begin
    if AIXEditorState = nil then
      LabelCodeChanged.Visible := False
    else
      LabelCodeChanged.Visible := AIXEditorState.State.Changed;
    LabelChanged.Visible := FCodeChanged or FStateMachine.CodeChanged;
  end
  else
  begin
    LabelCodeChanged.Visible := False;
    LabelChanged.Visible := False;
  end;
end;

procedure TAIXEditor.SetStateMachine(Value: TXStateMachine);
var
  PriorFileName: string;
  PriorStateIndex: Integer;
  PriorStateName: string;
begin
  FCodeChanged := False;
  UpdateLabels;
  if Value <> nil then
  begin
    FStates.Clean;
    ListBoxStates.Clear;
    FStateMachine := Value;
    FFileName := FStateMachine.FileScript;
    UpdateCaptionBar;
    // Filling the list selects a state, which overwrites the remembered one
    PriorFileName := FLastFileName;
    PriorStateIndex := FLastStateIndex;
    PriorStateName := FLastStateName;
    DoOnCreateNewStatesList;
    if (FFileName <> '') and (PriorFileName <> '') and SameText(PriorFileName, FFileName) and
      (PriorStateIndex >= 0) and (PriorStateIndex < ListBoxStates.Count) then
      SetStateIndex(PriorStateIndex);
  end
  else
    FStateMachine := nil;
  if (DMScript <> nil) and (DMScript.GetOrCreateGlobalMachine = FStateMachine) then
    Mode := aemLib
  else
    Mode := aemState;
end;

procedure TAIXEditor.FormCreate(Sender: TObject);
begin
  OpenDialog.InitialDir := ExtractFilePath(Application.ExeName);
  SaveDialog.InitialDir := OpenDialog.InitialDir;
  DoNew;
  DoEnter(Self);
end;

procedure TAIXEditor.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if FStateMachine <> nil then
  begin
    if FCodeChanged or FStateMachine.CodeChanged then
    begin
      case MessageDlg('Save changes?'#13#10 + FStateMachine.FileScript, mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
        mrYes:
          begin
            DoSave;
            FStateMachine := nil;
            CanClose := True;
            FindDialog.CloseDialog;
            ReplaceDialog.CloseDialog;
            CloseAIXEditor(Self);
          end;
        mrNo:
          begin
            if (FMode = aemLib) and (FStateMachine.States[0] = DMScript.GetOrCreateGlobalState) then
              DMScript.SetFrameworkCode(TXDWSState(DMScript.GetOrCreateGlobalState).Code.Text);
            FStateMachine := nil;
            CanClose := True;
            FindDialog.CloseDialog;
            ReplaceDialog.CloseDialog;
            CloseAIXEditor(Self);
          end;
        mrCancel:
          CanClose := False;
      end;
    end
    else
    begin
      FStateMachine := nil;
      CanClose := True;
      FindDialog.CloseDialog;
      ReplaceDialog.CloseDialog;
      CloseAIXEditor(Self);
    end;
  end
  else
  begin
    FStateMachine := nil;
    CanClose := True;
    FindDialog.CloseDialog;
    ReplaceDialog.CloseDialog;
    CloseAIXEditor(Self);
  end;
end;

procedure TAIXEditor.DoNew;
begin
  if FStateMachine = nil then
    Exit;
  if (FStateMachine.StateCount > 0) and
    (MessageDlg('Remove all states?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
    Exit;
  ListBoxStates.Clear;
  FStates.Clean;
  FFileName := 'noname.aix';
  if FStateMachineLibrary = nil then
    FStateMachine.Clear
  else
    FStateMachine := FStateMachineLibrary.AddNew;
  UpdateCaptionBar;
  DoOnCreateNewStatesList;
end;

procedure TAIXEditor.DoOpen;
begin
  if OpenDialog.Execute then
    DoOpenFile(OptimizeFilePath(Application.ExeName, OpenDialog.FileName));
end;

procedure TAIXEditor.DoOnCreateNewStatesList;
var
  TopIndex: Integer;
  Index: Integer;
  I: Integer;
begin
  FStates.Clean;
  if FStateMachine <> nil then
  begin
    TopIndex := ListBoxStates.TopIndex;
    Index := Max(ListBoxStates.ItemIndex, 0);
    ListBoxStates.Items.BeginUpdate;
    ListBoxStates.Clear;
    for I := 0 to FStateMachine.StateCount - 1 do
      AddStateToList(TXDWSState(FStateMachine.States[I]));
    ListBoxStates.Items.EndUpdate;
    with ListBoxStates do
      ItemIndex := Min(Index, Count - 1);
    ListBoxStates.TopIndex := TopIndex;
  end
  else
    ListBoxStates.Clear;
  ListBoxStatesClick(nil);
end;

procedure TAIXEditor.DoOpenFile(const FileName: string);
begin
  if FStateMachine <> nil then
  begin
    if FCodeChanged or FStateMachine.CodeChanged then
      if Application.MessageBox(PChar('Save changes?'#13#10 + FStateMachine.FileScript), 'File changed',
        MB_YESNO) = IDYES then
        DoSave;
    if not FileStreamExists(FileName) then
      ShowMessage('Could not open file... deleted?')
    else
    begin
      if FStateMachineLibrary = nil then
        FStateMachine.LoadFromTextFile(FileName)
      else
        FStateMachine := FStateMachineLibrary.GetOrAdd(FileName);
      FFileName := FileName;
      UpdateCaptionBar;
      DoOnCreateNewStatesList;
      if FStateMachineLibrary <> nil then
        FormStateMachines.StateMachineLibrary := FStateMachineLibrary;
    end;
    FCodeChanged := False;
    UpdateLabels;
  end;
  ListBoxStatesClick(nil);
end;

procedure TAIXEditor.DoSave;
begin
  if FStateMachine = nil then
    Exit;
  if (FMode = aemLib) and (FStateMachine.States[0] = DMScript.GetOrCreateGlobalState) then
  begin
    if DMScript.GetOrCreateGlobalState.Changed and
      (TXDWSState(DMScript.GetOrCreateGlobalState).Prog <> DMScript.FrameworkProgram) then
      if MessageDlg('Compile framework library?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        ACCompileScriptExecute(Self);
    DMScript.SetFrameworkCode(TXDWSState(DMScript.GetOrCreateGlobalState).Code.Text);
    DMScript.SaveFrameworkCode('');
    DMScript.GetOrCreateGlobalState.Changed := False;
    FCodeChanged := False;
    UpdateLabels;
  end
  else if FFileName = '' then
    DoSaveAs
  else
  begin
    FStateMachine.SaveToTextFile(FFileName);
    FCodeChanged := False;
    UpdateLabels;
    if FStateMachineLibrary <> nil then
      FormStateMachines.StateMachineLibrary := FStateMachineLibrary;
  end;
end;

procedure TAIXEditor.DoSaveAs;
begin
  if (FStateMachine <> nil) and SaveDialog.Execute and (SaveDialog.FileName <> '') then
  begin
    FFileName := OptimizeFilePath(Application.ExeName, SaveDialog.FileName);
    DoSave;
    UpdateCaptionBar;
  end;
end;

procedure TAIXEditor.UpdateCaptionBar;
var
  Title: string;
begin
  Title := ExtractFileName(Application.ExeName);
  Title := Copy(Title, 1, Pos('.', Title) - 1);
  if FFileName <> '' then
    Caption := Title + ' - ' + FFileName
  else
    Caption := Title;
end;

procedure TAIXEditor.AboutMenuItemClick(Sender: TObject);
begin
  ShowMessage(#13#10'     AIX Editor     '#13#10);
end;

procedure TAIXEditor.ACNewExecute(Sender: TObject);
begin
  DoNew;
end;

procedure TAIXEditor.ACOpenExecute(Sender: TObject);
begin
  DoOpen;
end;

procedure TAIXEditor.ACSaveExecute(Sender: TObject);
begin
  DoSave;
end;

procedure TAIXEditor.ACExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TAIXEditor.ACSaveAsExecute(Sender: TObject);
begin
  DoSaveAs;
end;

procedure TAIXEditor.ACAddStateExecute(Sender: TObject);
var
  State: TXDWSState;
begin
  LabelHint.Caption := Hint;
  if FStateMachine <> nil then
  begin
    State := TXDWSState.Create;
    AddStateToList(State);
    FStateMachine.AddState(State);
    with ListBoxStates do
      ItemIndex := Count - 1;
    ListBoxStatesClick(nil);
    FCodeChanged := True;
    UpdateLabels;
  end;
end;

procedure TAIXEditor.ACDelStateExecute(Sender: TObject);
var
  TopIndex: Integer;
  Index: Integer;
begin
  if FStateMachine <> nil then
    if MessageDlg('Delete state?', mtConfirmation, [mbYes, mbNo], 0) <> mrNo then
    begin
      TopIndex := ListBoxStates.TopIndex;
      Index := ListBoxStates.ItemIndex;
      if AIXEditorState <> nil then
      begin
        FStateMachine.RemoveAndFreeState(AIXEditorState.State);
        FStates.Remove(AIXEditorState);
        AIXEditorState.Free;
        ListBoxStates.Items.Delete(ListBoxStates.ItemIndex);
        FCodeChanged := True;
        UpdateLabels;
      end;
      ListBoxStates.ItemIndex := Min(Index, ListBoxStates.Count - 1);
      ListBoxStates.TopIndex := TopIndex;
      ListBoxStatesClick(nil);
    end;
end;

procedure TAIXEditor.ACUpExecute(Sender: TObject);
var
  Index: Integer;
begin
  if ListBoxStates.Count < 2 then
    Exit;
  if (FStateMachine <> nil) and (ListBoxStates.ItemIndex >= 0) then
  begin
    Index := ListBoxStates.ItemIndex;
    if Index > 0 then
    begin
      FStateMachine.Exchange(Index, Index - 1);
      ListBoxStates.Items.Exchange(Index, Index - 1);
      ListBoxStates.ItemIndex := Index - 1;
      FCodeChanged := True;
      UpdateLabels;
    end;
  end;
  ListBoxStatesClick(nil);
end;

procedure TAIXEditor.ACDownExecute(Sender: TObject);
var
  Index: Integer;
begin
  if ListBoxStates.Count < 2 then
    Exit;
  if (FStateMachine <> nil) and (ListBoxStates.ItemIndex >= 0) then
  begin
    Index := ListBoxStates.ItemIndex;
    if Index < FStateMachine.StateCount - 1 then
    begin
      FStateMachine.Exchange(Index, Index + 1);
      ListBoxStates.Items.Exchange(Index, Index + 1);
      ListBoxStates.ItemIndex := Index + 1;
      FCodeChanged := True;
      UpdateLabels;
    end;
  end;
  ListBoxStatesClick(nil);
end;

procedure TAIXEditor.EDNameChange(Sender: TObject);
begin
  if (FStateMachine <> nil) and (AIXEditorState <> nil) then
  begin
    AIXEditorState.State.Name := EDName.Text;
    ListBoxStates.Items[ListBoxStates.ItemIndex] := EDName.Text;
    FCodeChanged := True;
    UpdateLabels;
  end;
end;

procedure TAIXEditor.CheckBoxScenarioRecordClick(Sender: TObject);
var
  I: Integer;
begin
  if FStateMachine <> nil then
    if ListBoxStates.SelCount = 0 then
    begin
      if CheckBoxScenarioRecord.Checked then
        AIXEditorState.State.Config := AIXEditorState.State.Config + [scScenarioRecord]
      else
        AIXEditorState.State.Config := AIXEditorState.State.Config - [scScenarioRecord];
      FCodeChanged := True;
      UpdateLabels;
    end
    else
      for I := 0 to ListBoxStates.Count - 1 do
        if ListBoxStates.Selected[I] then
        begin
          if CheckBoxScenarioRecord.Checked then
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config :=
              TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config + [scScenarioRecord]
          else
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config :=
              TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config - [scScenarioRecord];
          FCodeChanged := True;
          UpdateLabels;
        end;
end;

procedure TAIXEditor.MEDescriptionChange(Sender: TObject);
begin
  if (FStateMachine <> nil) and (AIXEditorState <> nil) then
  begin
    AIXEditorState.State.Description := MEDescription.Text;
    FCodeChanged := True;
    UpdateLabels;
  end;
end;

procedure TAIXEditor.ACCompileScriptExecute(Sender: TObject);
var
  AllowRedeclare: Boolean;
  State: TXDWSState;
  I: Integer;
begin
  lbErrors.Clear;
  LabelHint.Caption := Hint;
  if AIXEditorState <> nil then
    State := AIXEditorState.State
  else
    State := nil;
  if State <> nil then
  begin
    if FMode = aemLib then
    begin
      AllowRedeclare := DMScript.AllowRedeclare;
      DMScript.AllowRedeclare := True;
    end;
    try
      State.Compile;
    except
      lbErrors.Items.Add('Errors founds!');
    end;
    if FMode = aemLib then
      DMScript.AllowRedeclare := AllowRedeclare;
    if (State.Prog <> nil) and DMScript.HasErrors then
      for I := 0 to DMScript.Errors.Count - 1 do
        lbErrors.AddItem('state : [' + State.Name + '] ' + DMScript.Errors[I], TObject(1));
  end;
  if lbErrors.Count = 0 then
  begin
    if (FMode = aemLib) and (State <> nil) then
    begin
      DMScript.SetFrameworkCode(State.Code.Text);
      DMScript.CompileFramework(False, False, State.Debugger, State.RangeChecking);
      State.Prog := DMScript.FrameworkProgram;
    end;
    if Sender <> nil then
      ShowMessage('Compiled.');
  end
  else
  begin
    lbErrors.ItemIndex := 0;
    lbErrorsDblClick(lbErrors);
  end;
end;

procedure TAIXEditor.CompileScriptAllMenuItemClick(Sender: TObject);
var
  AllowRedeclare: Boolean;
  I, J: Integer;
  EditorState: TAIXEditorState;
begin
  lbErrors.Clear;
  LabelHint.Caption := Hint;
  for I := 0 to ListBoxStates.Count - 1 do
  begin
    EditorState := TAIXEditorState(ListBoxStates.Items.Objects[I]);
    if FMode = aemLib then
    begin
      AllowRedeclare := DMScript.AllowRedeclare;
      DMScript.AllowRedeclare := True;
    end;
    try
      EditorState.State.Compile;
    except
    end;
    if FMode = aemLib then
      DMScript.AllowRedeclare := AllowRedeclare;
    if (EditorState.State.Prog <> nil) and DMScript.HasErrors then
      for J := 0 to DMScript.Errors.Count - 1 do
        lbErrors.AddItem('state : [' + EditorState.State.Name + '] ' + DMScript.Errors[J], TObject(1));
  end;
  if lbErrors.Count = 0 then
  begin
    if (FMode = aemLib) and (DMScript.GetOrCreateGlobalState <> nil) then
    begin
      DMScript.SetFrameworkCode(TXDWSState(DMScript.GetOrCreateGlobalState).Code.Text);
      DMScript.CompileFramework(False, False, TXDWSState(DMScript.GetOrCreateGlobalState).Debugger,
        TXDWSState(DMScript.GetOrCreateGlobalState).RangeChecking);
      TXDWSState(DMScript.GetOrCreateGlobalState).Prog := DMScript.FrameworkProgram;
    end;
    ShowMessage('Compiled.');
  end
  else
  begin
    lbErrors.ItemIndex := 0;
    lbErrorsDblClick(lbErrors);
  end;
end;

procedure TAIXEditor.lbErrorsDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
var
  ListBox: TListBox;
begin
  ListBox := Control as TListBox;
  if not (odSelected in State) then
  begin
    if Integer(ListBox.Items.Objects[Index]) = 1 then
      ListBox.Canvas.Brush.Color := clRed
    else if Integer(ListBox.Items.Objects[Index]) = 1 then
      ListBox.Canvas.Brush.Color := clWhite;
  end;
  ListBox.Canvas.FillRect(Rect);
  ListBox.Canvas.TextOut(Rect.Left + 2, Rect.Top, ListBox.Items[Index]);
end;

procedure TAIXEditor.ToolButtonVariablesClick(Sender: TObject);
begin
  ReleaseAIXVarsEditor;
  AIXVarsEditor.Variables := FStateMachine.Stack;
  AIXVarsEditor.Show;
end;

constructor TAIXEditor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FrmScriptFields;
  FMode := aemState;
  FStates := TPersistentObjectList.Create;
  FField528 := 0;
  FHighlighter := TSynPasSyn.Create(Self);
  FHighlighter.CommentAttri.Foreground := clGreen;
  FHighlighter.NumberAttri.Foreground := clMaroon;
  FHighlighter.NumberAttri.Style := [fsBold];
  FHighlighter.FloatAttri.Foreground := clMaroon;
  FHighlighter.FloatAttri.Style := [fsBold];
  FHighlighter.StringAttri.Foreground := clNavy;
  FHighlighter.StringAttri.Style := [fsBold];
  FSearchEngine := TSynEditSearch.Create(Self);
end;

destructor TAIXEditor.Destroy;
begin
  FStates.Clean;
  FHighlighter.Free;
  FSearchEngine.Free;
  ReleaseFrmScriptFields;
  inherited Destroy;
end;

procedure TAIXEditor.SynEditKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  Position: TPoint;
begin
  if (Key = VK_SPACE) and (Shift = [ssCtrl]) then
  begin
    FSelectedText := GetSelectedText(True);
    Position := AIXEditorState.Editor.ClientToScreen(
      AIXEditorState.Editor.RowColumnToPixels(AIXEditorState.Editor.DisplayXY));
    FrmScriptFields.Left := Position.X;
    FrmScriptFields.Top := Abs(AIXEditorState.Editor.Font.Height) + Position.Y + 2;
    if FrmScriptFields.Top + FrmScriptFields.Height > Screen.Height then
      FrmScriptFields.Top := Position.Y - 2 - FrmScriptFields.Height;
    FrmScriptFields.OnSetText := OnSetText;
    FrmScriptFields.ShowList(FSelectedText);
  end;
end;

procedure TAIXEditor.SynEditKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = ' ') and (GetAsyncKeyState(VK_CONTROL) < 0) then
    Key := #0;
end;

procedure TAIXEditor.lbErrorsDblClick(Sender: TObject);
var
  Line, Column: Integer;
  S, Text: string;
  Index: Integer;
  I, J: Integer;
begin
  if lbErrors.ItemIndex < 0 then
    Exit;
  S := LowerCase(lbErrors.Items[lbErrors.ItemIndex]);
  Line := Pos('line: ', S);
  if Line <> 0 then
  begin
    Text := '';
    for I := Line + 6 to Length(S) do
    begin
      if not (S[I] in ['0'..'9']) then
        Break;
      Text := Text + S[I];
    end;
    Line := StrToIntDef(Text, 0);
  end;
  Column := Pos('column: ', S);
  if Column <> 0 then
  begin
    Text := '';
    for I := Column + 8 to Length(S) do
    begin
      if not (S[I] in ['0'..'9']) then
        Break;
      Text := Text + S[I];
    end;
    Column := StrToIntDef(Text, 0);
  end;
  Index := Pos('state : [', S);
  if Index <> 0 then
  begin
    Text := Copy(S, Index + 9, Length(S));
    Index := Pos('] ', Text);
    Delete(Text, Index, Length(Text));
    for I := 0 to ListBoxStates.Count - 1 do
      if SameText(ListBoxStates.Items[I], Text) then
      begin
        if I <> ListBoxStates.ItemIndex then
        begin
          for J := ListBoxStates.Count - 1 downto 0 do
            ListBoxStates.Selected[J] := False;
          ListBoxStates.Selected[I] := True;
          ListBoxStates.ItemIndex := I;
          ListBoxStatesClick(nil);
        end;
        Break;
      end;
  end;
  if Line >= 0 then
  begin
    AIXEditorState.Editor.LeftChar := 0;
    AIXEditorState.Editor.CaretX := Column;
    AIXEditorState.Editor.CaretY := Line + 1;
    AIXEditorState.Editor.SetFocus;
  end;
end;

procedure TAIXEditor.OnSetText(Text, Hint: string);
begin
  AIXEditorState.Editor.SelText := Text;
  AIXEditorState.Editor.SetFocus;
  LabelHint.Caption := Hint;
end;

procedure TAIXEditor.FormActivate(Sender: TObject);
begin
  FrmScriptFields.HideList;
  DoEnter(Self);
end;

procedure TAIXEditor.SynEditKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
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

function TAIXEditor.GetSelectedText(Select: Boolean): string;
var
  First, Last, I: Integer;
  Found: Boolean;
  Symbol: Char;
begin
  Result := '';
  if Length(AIXEditorState.Editor.Text) > AIXEditorState.Editor.SelStart then
  begin
    First := -1;
    Last := -1;
    Found := False;
    for I := AIXEditorState.Editor.SelStart downto 1 do
    begin
      case AIXEditorState.Editor.Text[I] of
        ' '..'"', '%'..'/', ':'..'?', '['..'^', '{', '}': Found := True;
      end;
      Symbol := AIXEditorState.Editor.Text[I];
      if Symbol < ' ' then
        Found := True;
      if Found then
      begin
        First := I + 1;
        Break;
      end;
    end;
    Found := False;
    if AIXEditorState.Editor.SelStart > 0 then
      for I := AIXEditorState.Editor.SelStart to Length(AIXEditorState.Editor.Text) do
      begin
        case AIXEditorState.Editor.Text[I] of
          ' '..'"', '%'..'/', ':'..'?', '['..'^', '{', '}': Found := True;
        end;
        Symbol := AIXEditorState.Editor.Text[I];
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
      Result := Copy(AIXEditorState.Editor.Text, First, Last - First + 1);
      if (Length(Result) > 0) and Select then
      begin
        AIXEditorState.Editor.SelStart := First - 1;
        AIXEditorState.Editor.SelLength := Last - First + 1;
      end;
    end;
  end;
end;

procedure TAIXEditor.SearchMenuItemClick(Sender: TObject);
begin
  ReplaceDialog.CloseDialog;
  FindDialog.CloseDialog;
  FindDialog.Tag := 0;
  FindDialog.OnFind := FindDialogFind;
  FindDialog.Execute;
end;

procedure TAIXEditor.SearchAllStatesMenuItemClick(Sender: TObject);
begin
  ReplaceDialog.CloseDialog;
  FindDialog.CloseDialog;
  FindDialog.Tag := 0;
  FindDialog.OnFind := FindDialogFindInAllScripts;
  FindDialog.Execute;
end;

procedure TAIXEditor.FindDialogFindInAllScripts(Sender: TObject);
var
  I: Integer;
  Options: TSynSearchOptions;
  EditorState: TAIXEditorState;
begin
  Options := [];
  if frWholeWord in FindDialog.Options then
    Options := Options + [ssoWholeWord];
  if frMatchCase in FindDialog.Options then
    Options := Options + [ssoMatchCase];
  lbErrors.Clear;
  for I := 0 to ListBoxStates.Count - 1 do
  begin
    EditorState := TAIXEditorState(ListBoxStates.Items.Objects[I]);
    EditorState.Editor.CaretX := 0;
    EditorState.Editor.CaretY := 0;
    while EditorState.Editor.SearchReplace(FindDialog.FindText, '', Options) > 0 do
    begin
      if GetAsyncKeyState(VK_ESCAPE) < 0 then
        Break;
      lbErrors.AddItem('state : [' + EditorState.State.Name + '] Text = ''' + FindDialog.FindText +
        '''   [line: ' + IntToStr(EditorState.Editor.CaretY - 1) + ' column: ' +
        IntToStr(EditorState.Editor.CaretX) + ']', nil);
    end;
  end;
  FindDialog.CloseDialog;
end;

procedure TAIXEditor.FindDialogFind(Sender: TObject);
var
  Options: TSynSearchOptions;
begin
  Options := [];
  if frWholeWord in FindDialog.Options then
    Options := Options + [ssoWholeWord];
  if frMatchCase in FindDialog.Options then
    Options := Options + [ssoMatchCase];
  if AIXEditorState.Editor.SearchReplace(FindDialog.FindText, '', Options) <= 0 then
    ShowMessage('Text was not founded');
  with TFindDialog(Sender) do
    if Tag = 0 then
      Execute;
end;

// Position of the whole word Word in S, 0 if there is none
function PosWord(Word, S: string): Integer;
const
  Delimiters = [#0..'!', '#'..'&', '('..'/', ':'..'@', '['..'^', '{'..'~'];
var
  I, First: Integer;
  Equal: Boolean;
begin
  Word := LowerCase(Word);
  S := LowerCase(S);
  I := 1;
  while I <= Length(S) do
  begin
    if not (S[I] in Delimiters) then
    begin
      First := I;
      Equal := True;
      for I := First to Length(S) do
      begin
        if Length(Word) < I - First + 1 then
          Break;
        if Word[I - First + 1] <> S[I] then
        begin
          Equal := False;
          Break;
        end;
      end;
      if Equal and ((I > Length(S)) or (S[I] in Delimiters)) then
      begin
        Result := I - Length(Word);
        Exit;
      end;
      for I := I to Length(S) do
        if S[I] in Delimiters then
          Break;
    end
    else
      Inc(I);
  end;
  Result := 0;
end;

procedure TAIXEditor.ToolButtonAutoFormatClick(Sender: TObject);
const
  IndentSize = 3;
var
  Level: Integer;
  Lines: TStringList;
  I: Integer;
  Line: string;
  Caret: TBufferCoord;
  Opening, Closing: Integer;
begin
  if AIXEditorState <> nil then
  begin
    Lines := TStringList.Create;
    Lines.Text := AIXEditorState.Editor.Text;
    Level := 0;
    for I := 0 to Lines.Count - 1 do
    begin
      Line := Trim(Lines[I]);
      if Line = '' then
        Continue;
      Opening := PosWord('begin', Line);
      if Opening <= 0 then
        Opening := PosWord('case', Line);
      if Opening <= 0 then
        Opening := PosWord('repeat', Line);
      if Opening <= 0 then
        Opening := PosWord('class', Line);
      if Opening <= 0 then
        Opening := PosWord('record', Line);
      Closing := PosWord('end', Line);
      if Closing <= 0 then
        Closing := PosWord('until', Line);
      if (Opening <= 0) and (Closing <= 0) then
      begin
        if (PosWord('private', Line) > 0) or (PosWord('protected', Line) > 0) or (PosWord('public', Line) > 0) then
          Lines[I] := StringOfChar(' ', Max(Level - 1, 0) * IndentSize) + Line
        else
          Lines[I] := StringOfChar(' ', Level * IndentSize) + Line;
        Continue;
      end;
      if (Opening <> 0) and (Closing <> 0) then
      begin
        if (PosWord('private', Line) > 0) or (PosWord('protected', Line) > 0) or (PosWord('public', Line) > 0) then
          Lines[I] := StringOfChar(' ', Max(Level - 1, 0) * IndentSize) + Line
        else
          Lines[I] := StringOfChar(' ', Level * IndentSize) + Line;
        Continue;
      end;
      if Opening <> 0 then
      begin
        Lines[I] := StringOfChar(' ', Level * IndentSize) + Line;
        Inc(Level);
        Continue;
      end;
      Dec(Level);
      if Level < 0 then
        Level := 0;
      Lines[I] := StringOfChar(' ', Level * IndentSize) + Line;
    end;
    Caret := AIXEditorState.Editor.CaretXY;
    AIXEditorState.Editor.Lines := Lines;
    AIXEditorState.Editor.CaretXY := Caret;
    AIXEditorState.State.Code.Text := AIXEditorState.Editor.Lines.Text;
    FCodeChanged := True;
    UpdateLabels;
    Lines.Free;
  end;
end;

procedure TAIXEditor.ListBoxStatesClick(Sender: TObject);
var
  I: Integer;
begin
  MEDescription.OnChange := nil;
  if (ListBoxStates.ItemIndex < 0) and (ListBoxStates.Count > 0) then
    ListBoxStates.ItemIndex := 0;
  for I := ListBoxStates.Count - 1 downto 0 do
  begin
    TAIXEditorState(ListBoxStates.Items.Objects[I]).Editor.Visible := False;
    AIXEditorState.Editor.Align := alNone;
    TAIXEditorState(ListBoxStates.Items.Objects[I]).Editor.OnChange := nil;
    TAIXEditorState(ListBoxStates.Items.Objects[I]).Editor.OnKeyDown := nil;
    TAIXEditorState(ListBoxStates.Items.Objects[I]).Editor.OnKeyPress := nil;
    TAIXEditorState(ListBoxStates.Items.Objects[I]).Editor.OnKeyUp := nil;
    TAIXEditorState(ListBoxStates.Items.Objects[I]).Editor.OnMouseDown := nil;
    TAIXEditorState(ListBoxStates.Items.Objects[I]).Editor.OnSpecialLineColors := nil;
    TAIXEditorState(ListBoxStates.Items.Objects[I]).Editor.OnStatusChange := nil;
    TAIXEditorState(ListBoxStates.Items.Objects[I]).Editor.OnGutterClick := nil;
  end;
  if (FStateMachine <> nil) and (AIXEditorState <> nil) then
  begin
    LabelHint.Caption := '';
    PAState.Visible := True;
    TXFrmTools.SetValue(EDName, AIXEditorState.State.Name);
    TXFrmTools.SetValue(MEDescription, AIXEditorState.State.Description);
    TXFrmTools.SetBoolValue(CheckBoxScenarioRecord, scScenarioRecord in AIXEditorState.State.Config);
    TXFrmTools.SetBoolValue(CheckBoxLanServerRecord, scLanServerRecord in AIXEditorState.State.Config);
    TXFrmTools.SetBoolValue(CheckBoxLanClientRecord, scLanClientRecord in AIXEditorState.State.Config);
    TXFrmTools.SetBoolValue(CheckBoxLanClientExecute, scLanClientExecute in AIXEditorState.State.Config);
    TXFrmTools.SetBoolValue(CheckBoxDebugger, AIXEditorState.State.Debugger);
    TXFrmTools.SetBoolValue(CheckBoxRangeChecking, AIXEditorState.State.RangeChecking);
    TXFrmTools.SetValue(EditUsedFileName, AIXEditorState.State.UsedFileName);
    TXFrmTools.SetBoolValue(CheckBoxUsedFile, scUsedFile in AIXEditorState.State.Config);
    AIXEditorState.Editor.Align := alClient;
    AIXEditorState.Editor.Visible := True;
    AIXEditorState.Editor.OnChange := SynEditOnChange;
    AIXEditorState.Editor.OnKeyDown := SynEditKeyDown;
    AIXEditorState.Editor.OnKeyPress := SynEditKeyPress;
    AIXEditorState.Editor.OnKeyUp := SynEditKeyUp;
    AIXEditorState.Editor.OnSpecialLineColors := SynEditSpecialLineColors;
    AIXEditorState.Editor.OnStatusChange := SynEditStatusChange;
    AIXEditorState.Editor.OnGutterClick := SynEditGutterClick;
    MEDescription.Lines.BeginUpdate;
    MEDescription.Lines.Text := AIXEditorState.State.Description;
    MEDescription.Lines.EndUpdate;
  end
  else
    PAState.Visible := False;
  with ListBoxStates do
  begin
    ACAddState.Enabled := True;
    ACDelState.Enabled := ItemIndex >= 0;
    ACCompileScript.Enabled := ItemIndex >= 0;
    ACUp.Enabled := (ItemIndex >= 0) and (Count > 1);
    ACDown.Enabled := (ItemIndex < Items.Count - 1) and (Count > 1);
  end;
  MEDescription.OnChange := MEDescriptionChange;
  if Visible then
  begin
    Application.ProcessMessages;
    if AIXEditorState <> nil then
    begin
      AIXEditorState.Editor.SetFocus;
      FLastFileName := FFileName;
      FLastStateIndex := ListBoxStates.ItemIndex;
      FLastStateName := AIXEditorState.State.Name;
      FFindIndex := ListBoxStates.ItemIndex;
    end;
  end;
  UpdateLabels;
end;

procedure TAIXEditor.PrevStateMenuItemClick(Sender: TObject);
var
  I: Integer;
begin
  for I := ListBoxStates.Count - 1 downto 0 do
    ListBoxStates.Selected[I] := False;
  I := ListBoxStates.ItemIndex - 1;
  if I < 0 then
    I := ListBoxStates.Count - 1;
  ListBoxStates.ItemIndex := I;
  if (I >= 0) and (I < ListBoxStates.Count) then
    ListBoxStates.Selected[I] := True;
  ListBoxStatesClick(nil);
end;

procedure TAIXEditor.NextStateMenuItemClick(Sender: TObject);
var
  I: Integer;
begin
  for I := ListBoxStates.Count - 1 downto 0 do
    ListBoxStates.Selected[I] := False;
  I := ListBoxStates.ItemIndex + 1;
  if I = ListBoxStates.Count then
    I := Min(0, ListBoxStates.Count - 1);
  ListBoxStates.ItemIndex := I;
  if (I >= 0) and (I < ListBoxStates.Count) then
    ListBoxStates.Selected[I] := True;
  ListBoxStatesClick(nil);
end;

procedure TAIXEditor.AddStateToList(State: TXDWSState);
var
  EditorState: TAIXEditorState;
begin
  EditorState := TAIXEditorState.Create(State);
  EditorState.Editor := TSynEdit.Create(PanelEditor);
  EditorState.Editor.Parent := PanelEditor;
  EditorState.Editor.ParentWindow := PanelEditor.Handle;
  EditorState.Editor.Highlighter := FHighlighter;
  EditorState.Editor.Gutter.ShowLineNumbers := True;
  EditorState.Editor.Gutter.LineNumberStart := 0;
  EditorState.Editor.SearchEngine := FSearchEngine;
  EditorState.Editor.Lines := EditorState.State.Code;
  EditorState.Editor.Hide;
  EditorState.Editor.WantTabs := True;
  EditorState.Editor.WantReturns := True;
  EditorState.Editor.Font.Charset := DEFAULT_CHARSET;
  EditorState.Editor.Options := EditorState.Editor.Options + [eoTrimTrailingSpaces] - [eoSmartTabs];
  EditorState.Editor.TabWidth := 3;
  EditorState.Editor.UndoList.MaxUndoActions := 65000;
  ListBoxStates.AddItem(EditorState.State.Name, EditorState);
  FStates.Add(EditorState);
end;

function TAIXEditor.GetAIXEditorState: TAIXEditorState;
begin
  Result := nil;
  if ListBoxStates.ItemIndex >= 0 then
    Result := TAIXEditorState(ListBoxStates.Items.Objects[ListBoxStates.ItemIndex]);
end;

procedure TAIXEditor.CheckBoxDebuggerClick(Sender: TObject);
var
  EditorState: TAIXEditorState;
  I: Integer;
begin
  if FStateMachine <> nil then
    if ListBoxStates.SelCount = 0 then
    begin
      EditorState := AIXEditorState;
      if EditorState <> nil then
        EditorState.State.Debugger := CheckBoxDebugger.Checked;
    end
    else
      for I := 0 to ListBoxStates.Count - 1 do
        if ListBoxStates.Selected[I] then
        begin
          EditorState := TAIXEditorState(ListBoxStates.Items.Objects[I]);
          EditorState.State.Debugger := CheckBoxDebugger.Checked;
        end;
end;

procedure TAIXEditor.CheckBoxRangeCheckingClick(Sender: TObject);
var
  EditorState: TAIXEditorState;
  I: Integer;
begin
  if FStateMachine <> nil then
    if ListBoxStates.SelCount = 0 then
    begin
      EditorState := AIXEditorState;
      if EditorState <> nil then
        EditorState.State.RangeChecking := CheckBoxRangeChecking.Checked;
    end
    else
      for I := 0 to ListBoxStates.Count - 1 do
        if ListBoxStates.Selected[I] then
        begin
          EditorState := TAIXEditorState(ListBoxStates.Items.Objects[I]);
          EditorState.State.RangeChecking := CheckBoxRangeChecking.Checked;
        end;
end;

procedure TAIXEditor.RemoveBPSelectedStateMenuItemClick(Sender: TObject);
begin
  if AIXEditorState <> nil then
  begin
    AIXEditorState.State.Breakpoints := nil;
    ListBoxStatesClick(nil);
  end;
end;

procedure TAIXEditor.DisableDebuggingAllStatesMenuItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FStateMachine <> nil then
  begin
    for I := FStateMachine.StateCount - 1 downto 0 do
      TXDWSState(FStateMachine.States[I]).Debugger := False;
    ListBoxStatesClick(nil);
  end;
end;

procedure TAIXEditor.RemoveBPAllStatesMenuItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FStateMachine <> nil then
  begin
    for I := FStateMachine.StateCount - 1 downto 0 do
      TXDWSState(FStateMachine.States[I]).Breakpoints := nil;
    ListBoxStatesClick(nil);
  end;
end;

procedure TAIXEditor.ReplaceDialogReplaceAllStates(Sender: TObject);
var
  I: Integer;
  Options: TSynSearchOptions;
begin
  FReplaceInCurrentState := False;
  Options := [ssoReplaceAll];
  if frWholeWord in ReplaceDialog.Options then
    Options := Options + [ssoWholeWord];
  if frMatchCase in ReplaceDialog.Options then
    Options := Options + [ssoMatchCase];
  if frMatchCase in ReplaceDialog.Options then
  begin
    if ReplaceDialog.FindText = ReplaceDialog.ReplaceText then
      Exit;
  end
  else if SameText(ReplaceDialog.FindText, ReplaceDialog.ReplaceText) then
    Exit;
  for I := 0 to ListBoxStates.Count - 1 do
    with TAIXEditorState(ListBoxStates.Items.Objects[I]) do
    begin
      Editor.CaretX := 0;
      Editor.CaretY := 0;
      Editor.OnReplaceText := nil;
      Editor.SearchReplace(ReplaceDialog.FindText, ReplaceDialog.ReplaceText, Options);
      State.Code.Text := Editor.Lines.Text;
    end;
  ReplaceDialog.CloseDialog;
end;

procedure TAIXEditor.ReplaceDialogReplace(Sender: TObject);
var
  Options: TSynSearchOptions;
begin
  FReplaceInCurrentState := True;
  Options := [ssoReplaceAll, ssoPrompt];
  if frWholeWord in ReplaceDialog.Options then
    Options := Options + [ssoWholeWord];
  if frMatchCase in ReplaceDialog.Options then
    Options := Options + [ssoMatchCase];
  if frMatchCase in ReplaceDialog.Options then
  begin
    if ReplaceDialog.FindText = ReplaceDialog.ReplaceText then
      Exit;
  end
  else if SameText(ReplaceDialog.FindText, ReplaceDialog.ReplaceText) then
    Exit;
  ReplaceDialog.CloseDialog;
  AIXEditorState.Editor.OnReplaceText := SynEditorReplaceText;
  AIXEditorState.Editor.CaretX := 0;
  AIXEditorState.Editor.CaretY := 0;
  AIXEditorState.Editor.SearchReplace(ReplaceDialog.FindText, ReplaceDialog.ReplaceText, Options);
end;

procedure TAIXEditor.ReplaceMenuItemClick(Sender: TObject);
begin
  FindDialog.CloseDialog;
  ReplaceDialog.CloseDialog;
  with ReplaceDialog do
  begin
    OnFind := FindDialogFind;
    Options := [frFindNext] + Options;
    OnReplace := ReplaceDialogReplace;
    Execute;
  end;
end;

procedure TAIXEditor.ReplaceAllStatesMenuItemClick(Sender: TObject);
begin
  FindDialog.CloseDialog;
  ReplaceDialog.CloseDialog;
  ReplaceDialog.OnFind := nil;
  ReplaceDialog.Options := ReplaceDialog.Options - [frFindNext];
  ReplaceDialog.OnReplace := ReplaceDialogReplaceAllStates;
  ReplaceDialog.Execute;
end;

procedure TAIXEditor.FindNextMenuItemClick(Sender: TObject);
begin
  if FindDialog.FindText <> '' then
  begin
    FindDialog.CloseDialog;
    ReplaceDialog.CloseDialog;
    // A tag other than 0 keeps the dialog closed after the search
    FindDialog.Tag := 10;
    FindDialogFind(FindDialog);
  end
  else
    SearchMenuItem.Click;
end;

procedure TAIXEditor.SynEditOnChange(Sender: TObject);
begin
  AIXEditorState.State.Code.Text := AIXEditorState.Editor.Lines.Text;
  FCodeChanged := True;
  UpdateLabels;
end;

procedure TAIXEditor.SynEditorReplaceText(Sender: TObject; const ASearch, AReplace: string; Line, Column: Integer;
  var Action: TSynReplaceAction);
begin
  Action := raReplace;
  if FReplaceInCurrentState then
    case MessageDlg('Replace it?', mtConfirmation, [mbYes, mbNo, mbCancel, mbAll], 0) of
      mrNo:
        Action := raSkip;
      mrCancel:
        Action := raCancel;
      mrAll:
        begin
          Action := raReplaceAll;
          FReplaceInCurrentState := False;
        end;
    end;
end;

procedure TAIXEditor.SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean;
  var FG, BG: TColor);
var
  EditorState: TAIXEditorState;
  I: Integer;
begin
  Dec(Line);
  EditorState := AIXEditorState;
  for I := High(EditorState.State.Breakpoints) downto 0 do
    if EditorState.State.Breakpoints[I] = Line then
    begin
      Special := True;
      BG := clRed;
      FG := clWhite;
    end;
end;

procedure TAIXEditor.SynEditStatusChange(Sender: TObject; Changes: TSynStatusChanges);
var
  Hint: string;
begin
  Hint := FrmScriptFields.HintByName[GetSelectedText(False)];
  if Hint <> '' then
    LabelHint.Caption := Hint;
end;

procedure TAIXEditor.SynEditGutterClick(Sender: TObject; Button: TMouseButton; X, Y, Line: Integer;
  Mark: TSynEditMark);
var
  Breakpoints: TXBreakpoints;
  EditorState: TAIXEditorState;
  I: Integer;
begin
  EditorState := AIXEditorState;
  Dec(Line);
  if EditorState <> nil then
  begin
    for I := High(EditorState.State.Breakpoints) downto 0 do
      if EditorState.State.Breakpoints[I] = Line then
      begin
        Breakpoints := EditorState.State.Breakpoints;
        Breakpoints[I] := Breakpoints[High(Breakpoints)];
        SetLength(Breakpoints, High(Breakpoints));
        EditorState.State.Breakpoints := Breakpoints;
        EditorState.Editor.InvalidateLine(Line + 1);
        Exit;
      end;
    Breakpoints := EditorState.State.Breakpoints;
    SetLength(Breakpoints, High(Breakpoints) + 2);
    Breakpoints[High(Breakpoints)] := Line;
    EditorState.State.Breakpoints := Breakpoints;
    EditorState.Editor.InvalidateLine(Line + 1);
  end;
end;

procedure TAIXEditor.CheckBoxLanServerRecordClick(Sender: TObject);
var
  I: Integer;
begin
  if FStateMachine <> nil then
    if ListBoxStates.SelCount = 0 then
    begin
      if CheckBoxLanServerRecord.Checked then
        AIXEditorState.State.Config := AIXEditorState.State.Config + [scLanServerRecord]
      else
        AIXEditorState.State.Config := AIXEditorState.State.Config - [scLanServerRecord];
      FCodeChanged := True;
      UpdateLabels;
    end
    else
      for I := 0 to ListBoxStates.Count - 1 do
        if ListBoxStates.Selected[I] then
        begin
          if CheckBoxLanServerRecord.Checked then
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config :=
              TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config + [scLanServerRecord]
          else
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config :=
              TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config - [scLanServerRecord];
          FCodeChanged := True;
          UpdateLabels;
        end;
end;

procedure TAIXEditor.CheckBoxLanClientRecordClick(Sender: TObject);
var
  I: Integer;
begin
  if FStateMachine <> nil then
    if ListBoxStates.SelCount = 0 then
    begin
      if CheckBoxLanClientRecord.Checked then
        AIXEditorState.State.Config := AIXEditorState.State.Config + [scLanClientRecord]
      else
        AIXEditorState.State.Config := AIXEditorState.State.Config - [scLanClientRecord];
      FCodeChanged := True;
      UpdateLabels;
    end
    else
      for I := 0 to ListBoxStates.Count - 1 do
        if ListBoxStates.Selected[I] then
        begin
          if CheckBoxLanClientRecord.Checked then
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config :=
              TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config + [scLanClientRecord]
          else
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config :=
              TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config - [scLanClientRecord];
          FCodeChanged := True;
          UpdateLabels;
        end;
end;

procedure TAIXEditor.CheckBoxLanClientExecuteClick(Sender: TObject);
var
  I: Integer;
begin
  if FStateMachine <> nil then
    if ListBoxStates.SelCount = 0 then
    begin
      if CheckBoxLanClientExecute.Checked then
        AIXEditorState.State.Config := AIXEditorState.State.Config + [scLanClientExecute]
      else
        AIXEditorState.State.Config := AIXEditorState.State.Config - [scLanClientExecute];
      FCodeChanged := True;
      UpdateLabels;
    end
    else
      for I := 0 to ListBoxStates.Count - 1 do
        if ListBoxStates.Selected[I] then
        begin
          if CheckBoxLanClientExecute.Checked then
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config :=
              TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config + [scLanClientExecute]
          else
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config :=
              TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config - [scLanClientExecute];
          FCodeChanged := True;
          UpdateLabels;
        end;
end;

procedure TAIXEditor.NextMessageMenuItemClick(Sender: TObject);
begin
  if lbErrors.Count > 0 then
  begin
    if lbErrors.ItemIndex = lbErrors.Count - 1 then
      lbErrors.ItemIndex := 0
    else
      with lbErrors do
        ItemIndex := ItemIndex + 1;
    lbErrorsDblClick(lbErrors);
  end;
end;

procedure TAIXEditor.PrevMessageMenuItemClick(Sender: TObject);
begin
  if lbErrors.Count > 0 then
  begin
    if lbErrors.ItemIndex > 0 then
      with lbErrors do
        ItemIndex := ItemIndex - 1
    else
      with lbErrors do
        ItemIndex := Count - 1;
    lbErrorsDblClick(lbErrors);
  end;
end;

procedure TAIXEditor.CompileAndRunMenuItemClick(Sender: TObject);
var
  State: TXBaseState;
begin
  try
    if AIXEditorState <> nil then
      if FMode = aemLib then
        ACCompileScriptExecute(Sender)
      else
      begin
        ACCompileScriptExecute(nil);
        if AIXEditorState.State.Compiled and not AIXEditorState.State.HasErrors then
        begin
          State := FStateMachine.CurrentState;
          FStateMachine.CurrentState := AIXEditorState.State;
          FStateMachine.DirectEvaluate;
          FStateMachine.CurrentState := State;
        end;
      end;
  finally
  end;
end;

procedure TAIXEditor.RunMenuItemClick(Sender: TObject);
var
  State: TXBaseState;
begin
  try
    if AIXEditorState <> nil then
      if FMode = aemLib then
        ACCompileScriptExecute(Sender)
      else
      begin
        if not AIXEditorState.State.Compiled or AIXEditorState.State.HasErrors then
          ACCompileScriptExecute(nil);
        if AIXEditorState.State.Compiled and not AIXEditorState.State.HasErrors then
        begin
          State := FStateMachine.CurrentState;
          FStateMachine.CurrentState := AIXEditorState.State;
          FStateMachine.DirectEvaluate;
          FStateMachine.CurrentState := State;
        end;
      end;
  finally
  end;
end;

procedure TAIXEditor.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down and not (fsModal in FormState) then
    FormStyle := fsStayOnTop
  else
    FormStyle := fsNormal;
end;

procedure TAIXEditor.EditFindStateChange(Sender: TObject);
begin
end;

procedure TAIXEditor.ButtonFindNextClick(Sender: TObject);
var
  Text: string;
  I: Integer;
  EditorState: TAIXEditorState;
begin
  Text := EditFindState.Text;
  Inc(FFindIndex);
  if (FFindIndex <= 0) or (FFindIndex >= ListBoxStates.Count - 1) then
    FFindIndex := 0;
  for I := FFindIndex to ListBoxStates.Count - 1 do
  begin
    EditorState := TAIXEditorState(ListBoxStates.Items.Objects[I]);
    if Pos(LowerCase(Text), LowerCase(EditorState.State.Name)) > 0 then
    begin
      FFindIndex := I;
      SetStateIndex(I);
      Exit;
    end;
  end;
  FFindIndex := ListBoxStates.Count - 1;
  if Sender <> nil then
    ButtonFindNextClick(nil);
end;

procedure TAIXEditor.ButtonFindPrevClick(Sender: TObject);
var
  Text: string;
  I: Integer;
  EditorState: TAIXEditorState;
begin
  Text := EditFindState.Text;
  Dec(FFindIndex);
  if (FFindIndex <= 0) or (FFindIndex >= ListBoxStates.Count - 1) then
    FFindIndex := ListBoxStates.Count - 1;
  for I := FFindIndex downto 0 do
  begin
    EditorState := TAIXEditorState(ListBoxStates.Items.Objects[I]);
    if Pos(LowerCase(Text), LowerCase(EditorState.State.Name)) > 0 then
    begin
      FFindIndex := I;
      SetStateIndex(I);
      Exit;
    end;
  end;
  FFindIndex := 0;
  if Sender <> nil then
    ButtonFindPrevClick(nil);
end;

procedure TAIXEditor.EditFindStateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    ButtonFindNextClick(Sender);
    EditFindState.SetFocus;
  end;
end;

procedure TAIXEditor.EditUsedFileNameChange(Sender: TObject);
begin
  if (FStateMachine <> nil) and (AIXEditorState <> nil) then
  begin
    AIXEditorState.State.UsedFileName := EditUsedFileName.Text;
    AIXEditorState.State.Changed := True;
    if AIXEditorState.State.IsUsedFile then
      if FileStreamExists(AIXEditorState.State.UsedFileName) then
        if Application.MessageBox(PChar('Try to load from ' + AIXEditorState.State.UsedFileName + ' to state ' +
          AIXEditorState.State.Name + ' ?'), 'Used source file', MB_YESNO) = IDYES then
          if AIXEditorState.State.ReadUsedFile then
          begin
            AIXEditorState.Editor.Lines.Text := AIXEditorState.State.Code.Text;
            AIXEditorState.State.Changed := False;
          end;
    FCodeChanged := True;
    UpdateLabels;
  end;
end;

procedure TAIXEditor.CheckBoxUsedFileClick(Sender: TObject);
var
  WasUsed: Boolean;
  I: Integer;
begin
  if FStateMachine <> nil then
    if ListBoxStates.SelCount = 0 then
    begin
      WasUsed := AIXEditorState.State.IsUsedFile;
      if CheckBoxUsedFile.Checked then
        AIXEditorState.State.Config := AIXEditorState.State.Config + [scUsedFile]
      else
        AIXEditorState.State.Config := AIXEditorState.State.Config - [scUsedFile];
      AIXEditorState.State.Changed := True;
      if AIXEditorState.State.IsUsedFile and (AIXEditorState.State.IsUsedFile <> WasUsed) and
        FileStreamExists(AIXEditorState.State.UsedFileName) and
        (Application.MessageBox(PChar('Try to load from ' + AIXEditorState.State.UsedFileName + ' to state ' +
        AIXEditorState.State.Name + ' ?'), 'Used source file', MB_YESNO) = IDYES) and
        AIXEditorState.State.ReadUsedFile then
      begin
        AIXEditorState.Editor.Lines.Text := AIXEditorState.State.Code.Text;
        AIXEditorState.State.Changed := False;
      end;
      FCodeChanged := True;
      UpdateLabels;
    end
    else
      for I := 0 to ListBoxStates.Count - 1 do
        if ListBoxStates.Selected[I] then
        begin
          WasUsed := TAIXEditorState(ListBoxStates.Items.Objects[I]).State.IsUsedFile;
          if CheckBoxUsedFile.Checked then
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config :=
              TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config + [scUsedFile]
          else
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config :=
              TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Config - [scUsedFile];
          TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Changed := True;
          if TAIXEditorState(ListBoxStates.Items.Objects[I]).State.IsUsedFile and
            (TAIXEditorState(ListBoxStates.Items.Objects[I]).State.IsUsedFile <> WasUsed) and
            FileStreamExists(TAIXEditorState(ListBoxStates.Items.Objects[I]).State.UsedFileName) and
            (Application.MessageBox(PChar('Try to load from ' +
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.UsedFileName + ' to state ' +
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Name + ' ?'), 'Used source file',
            MB_YESNO) = IDYES) and
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.ReadUsedFile then
          begin
            if (AIXEditorState <> nil) and
              (TAIXEditorState(ListBoxStates.Items.Objects[I]).State = AIXEditorState.State) then
              AIXEditorState.Editor.Lines.Text := AIXEditorState.State.Code.Text;
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.Changed := False;
          end;
          FCodeChanged := True;
          UpdateLabels;
        end;
end;

procedure TAIXEditor.FormDeactivate(Sender: TObject);
begin
  DoExit(Self);
end;

procedure TAIXEditor.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DoExit(Self);
end;

procedure TAIXEditor.DoEnter(Sender: TObject);
begin
  if Assigned(FOnEnter) then
    FOnEnter(Sender);
end;

procedure TAIXEditor.DoExit(Sender: TObject);
begin
  if Assigned(FOnExit) then
    FOnExit(Sender);
end;

procedure TAIXEditor.SetOnEnter(const Value: TNotifyEvent);
begin
  if not Assigned(Value) then
    DoExit(Self);
  FOnEnter := Value;
  if Active then
    DoEnter(Self);
end;

procedure TAIXEditor.SetOnExit(const Value: TNotifyEvent);
begin
  if not Assigned(Value) then
    DoExit(Self);
  FOnExit := Value;
  if not Active then
    DoExit(Self);
end;

procedure TAIXEditor.LibMenuItemClick(Sender: TObject);
begin
  if FStateMachineLibrary <> nil then
  begin
    FormStateMachines.StateMachineLibrary := FStateMachineLibrary;
    if (fsModal in FormState) and (Application.MainForm <> Self) then
    begin
      FormStateMachines.Close;
      FormStateMachines.Show;
    end
    else
      FormStateMachines.Show;
  end;
end;

procedure TAIXEditor.EditMainMenuItemClick(Sender: TObject);
begin
  if AIXEditorState <> nil then
  begin
    UndoMenuItem.Enabled := AIXEditorState.Editor.CanUndo;
    RedoMenuItem.Enabled := AIXEditorState.Editor.CanRedo;
    CutMenuItem.Enabled := AIXEditorState.Editor.SelAvail;
    CopyMenuItem.Enabled := AIXEditorState.Editor.SelAvail;
    PasteMenuItem.Enabled := AIXEditorState.Editor.CanPaste;
    DeleteMenuItem.Enabled := AIXEditorState.Editor.SelAvail;
    SelectAllMenuItem.Enabled := True;
  end
  else
  begin
    UndoMenuItem.Enabled := False;
    RedoMenuItem.Enabled := False;
    CutMenuItem.Enabled := False;
    CopyMenuItem.Enabled := False;
    PasteMenuItem.Enabled := False;
    DeleteMenuItem.Enabled := False;
    SelectAllMenuItem.Enabled := False;
  end;
end;

procedure TAIXEditor.UndoMenuItemClick(Sender: TObject);
begin
  if AIXEditorState <> nil then
    AIXEditorState.Editor.Undo;
end;

procedure TAIXEditor.RedoMenuItemClick(Sender: TObject);
begin
  if AIXEditorState <> nil then
    AIXEditorState.Editor.Redo;
end;

procedure TAIXEditor.CutMenuItemClick(Sender: TObject);
begin
  if AIXEditorState <> nil then
    AIXEditorState.Editor.CutToClipboard;
end;

procedure TAIXEditor.CopyMenuItemClick(Sender: TObject);
begin
  if AIXEditorState <> nil then
    AIXEditorState.Editor.CopyToClipboard;
end;

procedure TAIXEditor.PasteMenuItemClick(Sender: TObject);
begin
  if AIXEditorState <> nil then
    AIXEditorState.Editor.PasteFromClipboard;
end;

procedure TAIXEditor.DeleteMenuItemClick(Sender: TObject);
begin
  if AIXEditorState <> nil then
    AIXEditorState.Editor.ClearSelection;
end;

procedure TAIXEditor.SelectAllMenuItemClick(Sender: TObject);
begin
  if AIXEditorState <> nil then
    AIXEditorState.Editor.SelectAll;
end;

procedure TAIXEditor.SpeedButtonRunClick(Sender: TObject);
begin
  RunMenuItemClick(Sender);
end;

procedure TAIXEditor.SetMode(Value: TAIXEditorMode);
begin
  if Value = FMode then
    Exit;
  if Value = aemLib then
  begin
    NewMenuItem.Enabled := False;
    OpenMenuItem.Enabled := False;
    SaveMenuItem.Enabled := True;
    SaveAsMenuItem.Enabled := False;
    AddStateMenuItem.Enabled := False;
    DelStateMenuItem.Enabled := False;
    AddStatePopupMenu.Enabled := AddStateMenuItem.Enabled;
    DelStatePopupMenu.Enabled := DelStateMenuItem.Enabled;
    CompileAndRunMenuItem.Enabled := False;
    RunMenuItem.Enabled := CompileAndRunMenuItem.Enabled;
    LibMenuItem.Enabled := False;
    EDName.Enabled := False;
    MEDescription.Enabled := False;
    EditUsedFileName.Enabled := False;
    CheckBoxUsedFile.Enabled := EditUsedFileName.Enabled;
    CheckBoxScenarioRecord.Enabled := False;
    CheckBoxLanServerRecord.Enabled := False;
    CheckBoxLanClientRecord.Enabled := False;
    CheckBoxLanClientExecute.Enabled := False;
    ToolButtonNew.Enabled := NewMenuItem.Enabled;
    ToolButtonOpen.Enabled := OpenMenuItem.Enabled;
    ToolButtonSave.Enabled := SaveMenuItem.Enabled;
    ToolButtonAddState.Enabled := AddStateMenuItem.Enabled;
    ToolButtonDelState.Enabled := DelStateMenuItem.Enabled;
    ToolButtonVariables.Enabled := False;
    SpeedButtonRun.Enabled := RunMenuItem.Enabled;
  end
  else if Value = aemFile then
  begin
    NewMenuItem.Enabled := True;
    OpenMenuItem.Enabled := True;
    SaveMenuItem.Enabled := True;
    SaveAsMenuItem.Enabled := True;
    AddStateMenuItem.Enabled := False;
    DelStateMenuItem.Enabled := False;
    AddStatePopupMenu.Enabled := AddStateMenuItem.Enabled;
    DelStatePopupMenu.Enabled := DelStateMenuItem.Enabled;
    CompileAndRunMenuItem.Enabled := True;
    RunMenuItem.Enabled := CompileAndRunMenuItem.Enabled;
    LibMenuItem.Enabled := False;
    EDName.Enabled := False;
    MEDescription.Enabled := False;
    EditUsedFileName.Enabled := False;
    CheckBoxUsedFile.Enabled := EditUsedFileName.Enabled;
    CheckBoxScenarioRecord.Enabled := False;
    CheckBoxLanServerRecord.Enabled := False;
    CheckBoxLanClientRecord.Enabled := False;
    CheckBoxLanClientExecute.Enabled := False;
    ToolButtonNew.Enabled := NewMenuItem.Enabled;
    ToolButtonOpen.Enabled := OpenMenuItem.Enabled;
    ToolButtonSave.Enabled := SaveMenuItem.Enabled;
    ToolButtonAddState.Enabled := AddStateMenuItem.Enabled;
    ToolButtonDelState.Enabled := DelStateMenuItem.Enabled;
    ToolButtonVariables.Enabled := False;
    SpeedButtonRun.Enabled := RunMenuItem.Enabled;
  end
  else
  begin
    NewMenuItem.Enabled := True;
    OpenMenuItem.Enabled := True;
    SaveMenuItem.Enabled := True;
    SaveAsMenuItem.Enabled := True;
    AddStateMenuItem.Enabled := True;
    DelStateMenuItem.Enabled := True;
    AddStatePopupMenu.Enabled := AddStateMenuItem.Enabled;
    DelStatePopupMenu.Enabled := DelStateMenuItem.Enabled;
    CompileAndRunMenuItem.Enabled := True;
    RunMenuItem.Enabled := CompileAndRunMenuItem.Enabled;
    LibMenuItem.Enabled := True;
    EDName.Enabled := True;
    MEDescription.Enabled := True;
    EditUsedFileName.Enabled := True;
    CheckBoxUsedFile.Enabled := EditUsedFileName.Enabled;
    CheckBoxScenarioRecord.Enabled := True;
    CheckBoxLanServerRecord.Enabled := True;
    CheckBoxLanClientRecord.Enabled := True;
    CheckBoxLanClientExecute.Enabled := True;
    ToolButtonNew.Enabled := NewMenuItem.Enabled;
    ToolButtonOpen.Enabled := OpenMenuItem.Enabled;
    ToolButtonSave.Enabled := SaveMenuItem.Enabled;
    ToolButtonAddState.Enabled := AddStateMenuItem.Enabled;
    ToolButtonDelState.Enabled := DelStateMenuItem.Enabled;
    ToolButtonVariables.Enabled := True;
    SpeedButtonRun.Enabled := RunMenuItem.Enabled;
  end;
  FMode := Value;
end;

procedure TAIXEditor.ToolButtonArgumentsClick(Sender: TObject);
begin
  ReleaseAIXArgsEditor;
  AIXArgsEditor.Arguments := FStateMachine.Args;
  AIXArgsEditor.Show;
end;

procedure TAIXEditor.VariablesMenuItemClick(Sender: TObject);
begin
  ToolButtonVariablesClick(Sender);
end;

procedure TAIXEditor.ArgumentsMenuItemClick(Sender: TObject);
begin
  ToolButtonArgumentsClick(Sender);
end;

initialization

finalization
  ReleaseAIXEditorList;
  ReleaseAIXEditor;

end.
