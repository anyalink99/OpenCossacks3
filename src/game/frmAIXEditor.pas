unit frmAIXEditor;

interface

uses Types, Graphics, ActnList, Buttons, Classes, ComCtrls, Controls, Dialogs, ExtCtrls,
  Forms, Menus, OSWPersistentClasses, StdCtrls, {$IFNDEF LINUX}SynEdit, SynEditTypes,
  SynEditSearch, SynHighlighterPas, {$ENDIF}XStateMachine, XStateMachineLibrary;

type
  TAIXEditorMode = (aemState, aemLib, aemFile); // @size $01
  TAIXEditorState = class(TObject) // @size $0C
  public
    State: TXDWSState; // @offset $04
    Editor: {$IFDEF LINUX}TMemo{$ELSE}TSynEdit{$ENDIF}; // @offset $08
    constructor Create(AState: TXDWSState); virtual; // @addr $8C3DF4 @slot $00
    destructor Destroy; override; // @addr $8C3E38
  end;

  TAIXEditor = class(TForm) // @size $534
  published
    MainMenu: TMainMenu; // @offset $2F8
    ActionList: TActionList; // @offset $2FC
    ImageList: TImageList; // @offset $300
    FileMenuItem: TMenuItem; // @offset $304
    ACNew: TAction; // @offset $308
    ACOpen: TAction; // @offset $30C
    ACSave: TAction; // @offset $310
    NewMenuItem: TMenuItem; // @offset $314
    N1MenuItem: TMenuItem; // @offset $318
    OpenMenuItem: TMenuItem; // @offset $31C
    SaveMenuItem: TMenuItem; // @offset $320
    ACExit: TAction; // @offset $324
    N2MenuItem: TMenuItem; // @offset $328
    ExitMenuItem: TMenuItem; // @offset $32C
    Splitter: TSplitter; // @offset $330
    LabelSpace: TLabel; // @offset $334
    HelpMenuItem: TMenuItem; // @offset $338
    AboutMenuItem: TMenuItem; // @offset $33C
    SaveAsMenuItem: TMenuItem; // @offset $340
    ACSaveAs: TAction; // @offset $344
    SaveDialog: TSaveDialog; // @offset $348
    OpenDialog: TOpenDialog; // @offset $34C
    ACAddState: TAction; // @offset $350
    ACDelState: TAction; // @offset $354
    PARight: TPanel; // @offset $358
    PAState: TPanel; // @offset $35C
    StatesMenuItem: TMenuItem; // @offset $360
    AddStateMenuItem: TMenuItem; // @offset $364
    DelStateMenuItem: TMenuItem; // @offset $368
    ACCompileScript: TAction; // @offset $36C
    N3MenuItem: TMenuItem; // @offset $370
    CompileScriptMenuItem: TMenuItem; // @offset $374
    ACUp: TAction; // @offset $378
    ACDown: TAction; // @offset $37C
    PopupMenu: TPopupMenu; // @offset $380
    MoveUpPopupMenu: TMenuItem; // @offset $384
    MoveDownPopupMenu: TMenuItem; // @offset $388
    DelStatePopupMenu: TMenuItem; // @offset $38C
    AddStatePopupMenu: TMenuItem; // @offset $390
    N4PopupMenu: TMenuItem; // @offset $394
    CompileScriptPopupMenu: TMenuItem; // @offset $398
    Panel1: TPanel; // @offset $39C
    Panel2: TPanel; // @offset $3A0
    LabelDescription: TLabel; // @offset $3A4
    MEDescription: TMemo; // @offset $3A8
    LabelCode: TLabel; // @offset $3AC
    PanelEditor: TPanel; // @offset $3B0
    lbErrors: TListBox; // @offset $3B4
    Splitter1: TSplitter; // @offset $3B8
    LabelHint: TLabel; // @offset $3BC
    EditMainMenuItem: TMenuItem; // @offset $3C0
    SearchMenuItem: TMenuItem; // @offset $3C4
    FindDialog: TFindDialog; // @offset $3C8
    ListBoxStates: TListBox; // @offset $3CC
    N6MenuItem: TMenuItem; // @offset $3D0
    PrevStateMenuItem: TMenuItem; // @offset $3D4
    NextStateMenuItem: TMenuItem; // @offset $3D8
    CompileScriptAllMenuItem: TMenuItem; // @offset $3DC
    SearchAllStatesMenuItem: TMenuItem; // @offset $3E0
    N7MenuItem: TMenuItem; // @offset $3E4
    AutoFormatMenuItem: TMenuItem; // @offset $3E8
    LabelName: TLabel; // @offset $3EC
    EDName: TEdit; // @offset $3F0
    CheckBoxScenarioRecord: TCheckBox; // @offset $3F4
    CheckBoxDebugger: TCheckBox; // @offset $3F8
    N4MenuItem: TMenuItem; // @offset $3FC
    RemoveBPSelectedStateMenuItem: TMenuItem; // @offset $400
    RemoveBPAllStatesMenuItem: TMenuItem; // @offset $404
    DisableDebuggingAllStatesMenuItem: TMenuItem; // @offset $408
    ReplaceDialog: TReplaceDialog; // @offset $40C
    ReplaceMenuItem: TMenuItem; // @offset $410
    ReplaceAllStatesMenuItem: TMenuItem; // @offset $414
    N10MenuItem: TMenuItem; // @offset $418
    FindNextMenuItem: TMenuItem; // @offset $41C
    CheckBoxLanServerRecord: TCheckBox; // @offset $420
    CheckBoxLanClientRecord: TCheckBox; // @offset $424
    CheckBoxLanClientExecute: TCheckBox; // @offset $428
    N11MenuItem: TMenuItem; // @offset $42C
    NextMessageMenuItem: TMenuItem; // @offset $430
    N13MenuItem: TMenuItem; // @offset $434
    CompileAndRunMenuItem: TMenuItem; // @offset $438
    PrevMessageMenuItem: TMenuItem; // @offset $43C
    SpeedButtonStayOnTop: TSpeedButton; // @offset $440
    ToolBar: TToolBar; // @offset $444
    ToolButtonNew: TToolButton; // @offset $448
    ToolButtonSplit1: TToolButton; // @offset $44C
    ToolButtonOpen: TToolButton; // @offset $450
    ToolButtonSave: TToolButton; // @offset $454
    ToolButtonSplit2: TToolButton; // @offset $458
    ToolButtonAddState: TToolButton; // @offset $45C
    ToolButtonDelState: TToolButton; // @offset $460
    ToolButtonCompile: TToolButton; // @offset $464
    ToolButtonSplit3: TToolButton; // @offset $468
    ToolButtonUp: TToolButton; // @offset $46C
    ToolButtonDown: TToolButton; // @offset $470
    ToolButtonSplit4: TToolButton; // @offset $474
    ToolButtonVariables: TToolButton; // @offset $478
    ToolButtonArguments: TToolButton; // @offset $47C
    ToolButtonSplit5: TToolButton; // @offset $480
    ToolButtonSplit6: TToolButton; // @offset $484
    EditFindState: TEdit; // @offset $488
    ButtonFindNext: TButton; // @offset $48C
    ButtonFindPrev: TButton; // @offset $490
    EditUsedFileName: TEdit; // @offset $494
    LabelUsedFileName: TLabel; // @offset $498
    CheckBoxUsedFile: TCheckBox; // @offset $49C
    LabelCodeChanged: TLabel; // @offset $4A0
    LabelChanged: TLabel; // @offset $4A4
    RunMenuItem: TMenuItem; // @offset $4A8
    N4MenuIterm: TMenuItem; // @offset $4AC
    LibMenuItem: TMenuItem; // @offset $4B0
    N9MenuItem: TMenuItem; // @offset $4B4
    UndoMenuItem: TMenuItem; // @offset $4B8
    RedoMenuItem: TMenuItem; // @offset $4BC
    N8MenuItem: TMenuItem; // @offset $4C0
    CutMenuItem: TMenuItem; // @offset $4C4
    CopyMenuItem: TMenuItem; // @offset $4C8
    PasteMenuItem: TMenuItem; // @offset $4CC
    DeleteMenuItem: TMenuItem; // @offset $4D0
    SelectAllMenuItem: TMenuItem; // @offset $4D4
    SpeedButtonRun: TSpeedButton; // @offset $4D8
    N14MenuItem: TMenuItem; // @offset $4DC
    VariablesMenuItem: TMenuItem; // @offset $4E0
    ArgumentsMenuItem: TMenuItem; // @offset $4E4
    CheckBoxRangeChecking: TCheckBox; // @offset $4E8
    procedure AboutMenuItemClick(Sender: TObject); // @addr $8C49F4
    procedure FormCreate(Sender: TObject); // @addr $8C40AC
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean); // @addr $8C4138
    procedure ACNewExecute(Sender: TObject); // @addr $8C4A24
    procedure ACOpenExecute(Sender: TObject); // @addr $8C4A2C
    procedure ACSaveExecute(Sender: TObject); // @addr $8C4A34
    procedure ACExitExecute(Sender: TObject); // @addr $8C4A3C
    procedure ACSaveAsExecute(Sender: TObject); // @addr $8C4A44
    procedure ACAddStateExecute(Sender: TObject); // @addr $8C4A4C
    procedure ACDelStateExecute(Sender: TObject); // @addr $8C4AC8
    procedure EDNameChange(Sender: TObject); // @addr $8C4D28
    procedure MEDescriptionChange(Sender: TObject); // @addr $8C4F4C
    procedure ACCompileScriptExecute(Sender: TObject); // @addr $8C4FCC
    procedure ACUpExecute(Sender: TObject); // @addr $8C4BE0
    procedure ACDownExecute(Sender: TObject); // @addr $8C4C7C
    procedure ToolButtonVariablesClick(Sender: TObject); // @addr $8C55F0
    procedure SynEditKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); // @addr $8C5790
    procedure SynEditKeyPress(Sender: TObject; var Key: Char); // @addr $8C58E4
    procedure lbErrorsDblClick(Sender: TObject); // @addr $8C5900
    procedure OnSetText(Name, Signature: AnsiString); // @addr $8C5C1C
    procedure FormActivate(Sender: TObject); // @addr $8C5CA4
    procedure SynEditKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); // @addr $8C5CBC
    procedure SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG: TColor); // @addr $8C7874
{$IFNDEF LINUX}
    procedure SynEditStatusChange(Sender: TObject; Changes: TSynStatusChanges); // @addr $8C78C4
{$ENDIF}
    procedure SearchMenuItemClick(Sender: TObject); // @addr $8C5FAC
    procedure FindDialogFind(Sender: TObject); // @addr $8C622C
    procedure ToolButtonAutoFormatClick(Sender: TObject); // @addr $8C6498
    procedure ListBoxStatesClick(Sender: TObject); // @addr $8C68B4
    procedure PrevStateMenuItemClick(Sender: TObject); // @addr $8C6E5C
    procedure NextStateMenuItemClick(Sender: TObject); // @addr $8C6EF4
    procedure CompileScriptAllMenuItemClick(Sender: TObject); // @addr $8C5260
    procedure lbErrorsDrawItem(Control: TWinControl; Index: Integer; Rect: TRect;
      State: TOwnerDrawState); // @addr $8C550C
    procedure SearchAllStatesMenuItemClick(Sender: TObject); // @addr $8C5FE4
    procedure FindDialogFindInAllScripts(Sender: TObject); // @addr $8C601C
    procedure CheckBoxScenarioRecordClick(Sender: TObject); // @addr $8C4DE0
    procedure CheckBoxDebuggerClick(Sender: TObject); // @addr $8C7114
    procedure RemoveBPSelectedStateMenuItemClick(Sender: TObject); // @addr $8C726C
    procedure DisableDebuggingAllStatesMenuItemClick(Sender: TObject); // @addr $8C72A0
    procedure RemoveBPAllStatesMenuItemClick(Sender: TObject); // @addr $8C72E4
    procedure ReplaceDialogReplaceAllStates(Sender: TObject); // @addr $8C7330
    procedure ReplaceMenuItemClick(Sender: TObject); // @addr $8C766C
    procedure ReplaceAllStatesMenuItemClick(Sender: TObject); // @addr $8C76C0
    procedure ReplaceDialogReplace(Sender: TObject); // @addr $8C74F8
    procedure FindNextMenuItemClick(Sender: TObject); // @addr $8C7710
    procedure SynEditOnChange(Sender: TObject); // @addr $8C7794
{$IFNDEF LINUX}
    procedure SynEditorReplaceText(Sender: TObject; const Search, Replacement: AnsiString;
      Line, Column: Integer; var Action: TSynReplaceAction); // @addr $8C7808
{$ENDIF}
{$IFNDEF LINUX}
    procedure SynEditGutterClick(Sender: TObject; Button: TMouseButton;
      X, Y, Line: Integer; Mark: TSynEditMark); // @addr $8C7938
{$ENDIF}
    procedure CheckBoxLanServerRecordClick(Sender: TObject); // @addr $8C7A7C
    procedure CheckBoxLanClientRecordClick(Sender: TObject); // @addr $8C7BE8
    procedure CheckBoxLanClientExecuteClick(Sender: TObject); // @addr $8C7D54
    procedure NextMessageMenuItemClick(Sender: TObject); // @addr $8C7EC0
    procedure CompileAndRunMenuItemClick(Sender: TObject); // @addr $8C7FAC
    procedure PrevMessageMenuItemClick(Sender: TObject); // @addr $8C7F38
    procedure SpeedButtonStayOnTopClick(Sender: TObject); // @addr $8C8128
    procedure EditFindStateChange(Sender: TObject); // @addr $8C8150
    procedure ButtonFindNextClick(Sender: TObject); // @addr $8C8154
    procedure ButtonFindPrevClick(Sender: TObject); // @addr $8C8278
    procedure EditFindStateKeyPress(Sender: TObject; var Key: Char); // @addr $8C8380
    procedure EditUsedFileNameChange(Sender: TObject); // @addr $8C83A0
    procedure CheckBoxUsedFileClick(Sender: TObject); // @addr $8C8570
    procedure FormDeactivate(Sender: TObject); // @addr $8C8A30
    procedure FormClose(Sender: TObject; var Action: TCloseAction); // @addr $8C8A38
    procedure RunMenuItemClick(Sender: TObject); // @addr $8C8058
    procedure LibMenuItemClick(Sender: TObject); // @addr $8C8AF8
    procedure EditMainMenuItemClick(Sender: TObject); // @addr $8C8B4C
    procedure UndoMenuItemClick(Sender: TObject); // @addr $8C8C74
    procedure RedoMenuItemClick(Sender: TObject); // @addr $8C8C94
    procedure CutMenuItemClick(Sender: TObject); // @addr $8C8CB4
    procedure CopyMenuItemClick(Sender: TObject); // @addr $8C8CD4
    procedure PasteMenuItemClick(Sender: TObject); // @addr $8C8CF4
    procedure DeleteMenuItemClick(Sender: TObject); // @addr $8C8D14
    procedure SelectAllMenuItemClick(Sender: TObject); // @addr $8C8D34
    procedure SpeedButtonRunClick(Sender: TObject); // @addr $8C8D54
    procedure ToolButtonArgumentsClick(Sender: TObject); // @addr $8C9268
    procedure VariablesMenuItemClick(Sender: TObject); // @addr $8C9290
    procedure ArgumentsMenuItemClick(Sender: TObject); // @addr $8C9298
    procedure CheckBoxRangeCheckingClick(Sender: TObject); // @addr $8C71C0
  public
    FDocumentKind: TAIXEditorMode; // @offset $4EC
    FOnEditorExit: TNotifyEvent; // @offset $4F0
    FOnEditorEnter: TNotifyEvent; // @offset $4F8
    FModified: Boolean; // @offset $500
    FPromptReplace: Boolean; // @offset $501
    FStateMachine: TXStateMachine; // @offset $504
    FFindIndex: Integer; // @offset $508
    FLastStateIndex: Integer; // @offset $50C
    FLibrary: TXStateMachineLibrary; // @offset $510
    FFileName: AnsiString; // @offset $514
    FLastStateFileName: AnsiString; // @offset $518
    FFindStateName: AnsiString; // @offset $51C
    FCompletionFilter: AnsiString; // @offset $520
{$IFNDEF LINUX}
    FHighlighter: TSynPasSyn; // @offset $524
    FReserved: Integer; // @offset $528
    FSearchEngine: TSynEditSearch; // @offset $52C
{$ENDIF}
    FEditorStates: TPersistentObjectList; // @offset $530
    constructor Create(AOwner: TComponent); override; // @addr $8C5618 @slot $2C
    destructor Destroy; override; // @addr $8C5744
    procedure DoEnter(Sender: TObject); // @addr $8C8A40
    procedure DoExit(Sender: TObject); // @addr $8C8A5C
    function GetAIXEditorState: TAIXEditorState; // @addr $8C70D8
    procedure DeleteStateFromList(State: TXDWSState); // @unbound
    procedure DoNew; // @addr $8C4300
    procedure DoOpen; // @addr $8C43CC
    procedure DoSave; // @addr $8C46D4
    procedure DoSaveAs; // @addr $8C4858
    procedure UpdateLabels; // @addr $8C3EF0
    procedure SetOnEnter(Value: TNotifyEvent); // @addr $8C8A78
    procedure SetOnExit(Value: TNotifyEvent); // @addr $8C8AB8
    procedure DoOpenFile(const FileName: AnsiString); // @addr $8C4558
    procedure DoOnCreateNewStatesList; // @addr $8C4460
    procedure UpdateCaptionBar; // @addr $8C4924
    procedure AddStateToList(State: TXDWSState); // @addr $8C6FA4
    function GetSelectedText(SelectWord: Boolean): AnsiString; // @addr $8C5D3C
    procedure SetStateIndex(Index: Integer); // @addr $8C3E68
    procedure SetMode(Value: TAIXEditorMode); // @addr $8C8D5C
    procedure SetStateMachine(Value: TXStateMachine); // @addr $8C3F78
  end;

procedure AIXEditorShowModal; // @addr $8C3990
function AIXEditorActive: Boolean; // @unbound
procedure RemoveAIXEditor(Editor: TAIXEditor); // @unbound
function AIXEditor: TAIXEditor; // @addr $8C39D0
procedure ReleaseAIXEditor; // @addr $8C39F4
function AIXEditorList: TPersistentObjectList; // @addr $8C3A98
procedure SetAIXEditor(Value: TAIXEditor); // @addr $8C3A10
procedure CloseAIXEditor(Current: TAIXEditor); // @addr $8C3A50
procedure ReleaseAIXEditorList; // @addr $8C3DC0
function GetAIXEditorList(Machine: TXStateMachine; ALibrary: TXStateMachineLibrary): TAIXEditor; // @addr $8C3AB8
function GetOrAddAIXEditorList(Machine: TXStateMachine; ALibrary: TXStateMachineLibrary): TAIXEditor; // @addr $8C3B18
procedure CloseAIXEditorList(ExceptEditor: TAIXEditor); // @addr $8C3C0C
procedure CloseModalAIXEditorList(ExceptEditor: TAIXEditor); // @addr $8C3CD4

implementation

uses {$IFDEF LINUX}LCLIntf, LCLType{$ELSE}Windows{$IFDEF FPC}, LCLType{$ENDIF}{$ENDIF}, Math, SysUtils, frmAIXVarsEditor, frmAIXArgsEditor, frmStateMachines, XMisc, XDMScript, frmTools, frmScriptFieldsList, dsProgram, OSWApplicationFileIO;

{$IFDEF LINUX}
{$R *.lfm}
{$ELSE}
{$R *.dfm}
{$ENDIF}

var
  FActiveEditor: TAIXEditor; // @addr $9059BC
  FEditorList: TPersistentObjectList; // @addr $9059C0

function AIXEditorActive: Boolean;
begin
  Result := Assigned(FActiveEditor) and FActiveEditor.Active;
end;

{ @routine $8C3990 AIXEditorShowModal }
procedure AIXEditorShowModal;
begin
  if AIXEditor.Visible then
    AIXEditor.Visible := False;
  if not AIXEditor.Enabled then
    AIXEditor.Enabled := True;
  AIXEditor.ShowModal;
end;
{ @end $8C3990 }

{ @routine $8C39D0 AIXEditor }
function AIXEditor: TAIXEditor;
begin
  if not Assigned(FActiveEditor) then
    FActiveEditor := TAIXEditor.Create(nil);
  Result := FActiveEditor;
end;
{ @end $8C39D0 }

{ @routine $8C39F4 ReleaseAIXEditor }
procedure ReleaseAIXEditor;
begin
  if Assigned(FActiveEditor) then
  begin
    FActiveEditor.Free;
    FActiveEditor := nil;
  end;
end;
{ @end $8C39F4 }

{ @routine $8C3A10 SetAIXEditor }
procedure SetAIXEditor(Value: TAIXEditor);
begin
  if FActiveEditor <> Value then
  begin
    if Assigned(FActiveEditor) and (AIXEditorList.IndexOf(FActiveEditor) = -1) then AIXEditorList.Add(FActiveEditor);
    FActiveEditor := Value;
  end;
end;
{ @end $8C3A10 }

{ @routine $8C3A50 CloseAIXEditor }
procedure CloseAIXEditor(Current: TAIXEditor);
var
  I: Integer;
begin
  if (FActiveEditor = Current) and Assigned(FEditorList) then
    for I := 0 to FEditorList.Count - 1 do
    begin
      if (TAIXEditor(FEditorList.List^[I]) <> Current) and TAIXEditor(FEditorList.List^[I]).Visible then
      begin
        SetAIXEditor(TAIXEditor(FEditorList.List^[I]));
        Break;
      end;
    end;
end;
{ @end $8C3A50 }

procedure RemoveAIXEditor(Editor: TAIXEditor);
begin
  if Assigned(FEditorList) then FEditorList.Remove(Editor);
  if FActiveEditor = Editor then FActiveEditor := nil;
end;

{ @routine $8C3A98 AIXEditorList }
function AIXEditorList: TPersistentObjectList;
begin
  if not Assigned(FEditorList) then FEditorList := TPersistentObjectList.Create;
  Result := FEditorList;
end;
{ @end $8C3A98 }

{ @routine $8C3AB8 GetAIXEditorList }
function GetAIXEditorList(Machine: TXStateMachine; ALibrary: TXStateMachineLibrary): TAIXEditor;
var
  Index: Integer;
begin
  Result := nil;
  if FEditorList <> nil then
    for Index := 0 to FEditorList.Count - 1 do
      if Machine = TAIXEditor(FEditorList.List^[Index]).FStateMachine then
      begin
        Result := TAIXEditor(FEditorList.List^[Index]);
        Break;
      end;
  if Result = nil then
  begin
    Result := AIXEditor;
    Result.FLibrary := ALibrary;
    Result.SetStateMachine(Machine);
  end;
end;
{ @end $8C3AB8 }

{ @routine $8C3B18 GetOrAddAIXEditorList }
function GetOrAddAIXEditorList(Machine: TXStateMachine; ALibrary: TXStateMachineLibrary): TAIXEditor;
var
  Index: Integer;
begin
  Result := nil;
  if (FActiveEditor <> nil) and (Machine = FActiveEditor.FStateMachine) then
    Result := FActiveEditor
  else if FEditorList <> nil then
    for Index := 0 to FEditorList.Count - 1 do
      if Machine = TAIXEditor(FEditorList.List^[Index]).FStateMachine then
      begin
        Result := TAIXEditor(FEditorList.List^[Index]);
        Break;
      end;
  if Result = nil then
  begin
    if (FActiveEditor <> nil) and (FActiveEditor.FStateMachine = nil) then
      Result := FActiveEditor
    else if FEditorList <> nil then
      for Index := 0 to FEditorList.Count - 1 do
        if TAIXEditor(FEditorList.List^[Index]).FStateMachine = nil then
        begin
          Result := TAIXEditor(FEditorList.List^[Index]);
          Break;
        end;
    if Result = nil then
    begin
      Result := TAIXEditor.Create(nil);
      AIXEditorList.Add(Result);
    end;
    Result.FLibrary := ALibrary;
    Result.SetStateMachine(Machine);
  end;
end;
{ @end $8C3B18 }

{ @routine $8C3C0C CloseAIXEditorList }
procedure CloseAIXEditorList(ExceptEditor: TAIXEditor);
var
  Index: Integer;
begin
  if (FActiveEditor <> nil) and (Application.MainForm <> FActiveEditor) and (FActiveEditor <> ExceptEditor) then
  begin
    FActiveEditor.ModalResult := mrCancel;
    FActiveEditor.Hide;
    FActiveEditor.Close;
  end;
  if FEditorList <> nil then
    for Index := 0 to FEditorList.Count - 1 do
      if (TAIXEditor(AIXEditorList.List^[Index]) <> Application.MainForm) and
         (TAIXEditor(AIXEditorList.List^[Index]) <> ExceptEditor) then
      begin
        TAIXEditor(AIXEditorList.List^[Index]).ModalResult := mrCancel;
        TAIXEditor(AIXEditorList.List^[Index]).Hide;
        TAIXEditor(AIXEditorList.List^[Index]).Close;
      end;
end;
{ @end $8C3C0C }

{ @routine $8C3CD4 CloseModalAIXEditorList }
procedure CloseModalAIXEditorList(ExceptEditor: TAIXEditor);
var
  Index: Integer;
begin
  if (FActiveEditor <> nil) and (Application.MainForm <> FActiveEditor) and
     (fsModal in FActiveEditor.FormState) and (FActiveEditor <> ExceptEditor) then
  begin
    FActiveEditor.ModalResult := mrCancel;
    FActiveEditor.Hide;
    FActiveEditor.Close;
  end;
  if FEditorList <> nil then
    for Index := 0 to FEditorList.Count - 1 do
      if (TAIXEditor(AIXEditorList.List^[Index]) <> Application.MainForm) and
         (fsModal in TAIXEditor(AIXEditorList.List^[Index]).FormState) and
         (TAIXEditor(AIXEditorList.List^[Index]) <> ExceptEditor) then
      begin
        TAIXEditor(AIXEditorList.List^[Index]).ModalResult := mrCancel;
        TAIXEditor(AIXEditorList.List^[Index]).Hide;
        TAIXEditor(AIXEditorList.List^[Index]).Close;
      end;
end;
{ @end $8C3CD4 }

{ @routine $8C3DC0 ReleaseAIXEditorList }
procedure ReleaseAIXEditorList;
begin
  if Assigned(FEditorList) then
  begin
    if Assigned(FActiveEditor) then FEditorList.Remove(FActiveEditor);
    FEditorList.CleanFree;
    FEditorList := nil;
  end;
end;
{ @end $8C3DC0 }

{ @routine $8C3DF4 TAIXEditorState_Create }
constructor TAIXEditorState.Create(AState: TXDWSState);
begin
  inherited Create;
  Editor := nil;
  State := AState;
end;
{ @end $8C3DF4 }

{ @routine $8C3E38 TAIXEditorState_Destroy }
destructor TAIXEditorState.Destroy;
begin
  Editor.Free;
  inherited Destroy;
end;
{ @end $8C3E38 }

{ @routine $8C3E68 TAIXEditor_SetStateIndex }
procedure TAIXEditor.SetStateIndex(Index: Integer);
var
  I: Integer;
begin
  if (Index <> ListBoxStates.ItemIndex) and (Index >= 0) and
     (Index < ListBoxStates.Count) then
  begin
    for I := ListBoxStates.Count - 1 downto 0 do
      ListBoxStates.Selected[I] := False;
    ListBoxStates.ItemIndex := Index;
    ListBoxStates.Selected[Index] := True;
    ListBoxStatesClick(nil);
  end;
end;
{ @end $8C3E68 }

{ @routine $8C3EF0 TAIXEditor_UpdateLabels }
procedure TAIXEditor.UpdateLabels;
begin
  if Assigned(FStateMachine) then
  begin
    if GetAIXEditorState = nil then LabelCodeChanged.Visible := False
    else LabelCodeChanged.Visible := GetAIXEditorState.State.FChanged;
    LabelChanged.Visible := FModified or FStateMachine.CodeChanged;
  end
  else
  begin
    LabelCodeChanged.Visible := False;
    LabelChanged.Visible := False;
  end;
end;
{ @end $8C3EF0 }

{ @routine $8C3F78 TAIXEditor_SetStateMachine }
procedure TAIXEditor.SetStateMachine(Value: TXStateMachine);
var
  LastFileName: AnsiString;
  LastStateIndex: Integer;
  LastStateName: AnsiString;
begin
  FModified := False;
  UpdateLabels;
  if Value <> nil then
  begin
    FEditorStates.Clean;
    ListBoxStates.Clear;
    FStateMachine := Value;
    FFileName := FStateMachine.FFileScript;
    UpdateCaptionBar;
    LastFileName := FLastStateFileName;
    LastStateIndex := FLastStateIndex;
    LastStateName := FFindStateName;
    DoOnCreateNewStatesList;
    if (FFileName <> '') and (LastFileName <> '') and SameText(LastFileName, FFileName) and
       (LastStateIndex >= 0) and (LastStateIndex < ListBoxStates.Count) then
      SetStateIndex(LastStateIndex);
  end
  else
    FStateMachine := nil;
  if (DMScript <> nil) and (DMScript.GetOrCreateGlobalMachine = FStateMachine) then
    SetMode(aemLib)
  else
    SetMode(aemState);
end;
{ @end $8C3F78 }

{ @routine $8C40AC TAIXEditor_FormCreate }
procedure TAIXEditor.FormCreate(Sender: TObject);
begin
  OpenDialog.InitialDir := ExtractFilePath(Application.ExeName);
  SaveDialog.InitialDir := OpenDialog.InitialDir;
  DoNew;
  DoEnter(Self);
end;
{ @end $8C40AC }

{ @routine $8C4138 TAIXEditor_FormCloseQuery }
procedure TAIXEditor.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if FStateMachine <> nil then
  begin
    if FModified or FStateMachine.CodeChanged then
    begin
      case MessageDlg('Save changes?'#13#10 + FStateMachine.FFileScript,
        mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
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
            if (FDocumentKind = aemLib) and (FStateMachine.GetStates(0) = DMScript.GetOrCreateGlobalState) then
              DMScript.SetFrameworkCode(TXDWSState(DMScript.GetOrCreateGlobalState).FCode.Text);
            FStateMachine := nil;
            CanClose := True;
            FindDialog.CloseDialog;
            ReplaceDialog.CloseDialog;
            CloseAIXEditor(Self);
          end;
        mrCancel:
          begin
            CanClose := False;
            Exit;
          end;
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
{ @end $8C4138 }

{ @routine $8C4300 TAIXEditor_DoNew }
procedure TAIXEditor.DoNew;
begin
  if Assigned(FStateMachine) then
  begin
    if (FStateMachine.StateCount > 0) and
       (MessageDlg('Remove all states?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then Exit;
    ListBoxStates.Clear;
    FEditorStates.Clean;
    FFileName := 'noname.aix';
    if FLibrary = nil then
      FStateMachine.Clear
    else
      FStateMachine := FLibrary.AddNew;
    UpdateCaptionBar;
    DoOnCreateNewStatesList;
  end;
end;
{ @end $8C4300 }

{ @routine $8C43CC TAIXEditor_DoOpen }
procedure TAIXEditor.DoOpen;
begin
  if OpenDialog.Execute then
    DoOpenFile(OptimizeFilePath(Application.ExeName, OpenDialog.FileName));
end;
{ @end $8C43CC }

{ @routine $8C4460 TAIXEditor_DoOnCreateNewStatesList }
procedure TAIXEditor.DoOnCreateNewStatesList;
var
  Top, Selected, I: Integer;
begin
  FEditorStates.Clean;
  if Assigned(FStateMachine) then
  begin
    Top := ListBoxStates.TopIndex;
    Selected := Max(ListBoxStates.ItemIndex, 0);
    ListBoxStates.Items.BeginUpdate;
    ListBoxStates.Clear;
    for I := 0 to FStateMachine.StateCount - 1 do
      AddStateToList(TXDWSState(FStateMachine.GetStates(I)));
    ListBoxStates.Items.EndUpdate;
    ListBoxStates.ItemIndex := Min(Selected, ListBoxStates.Count - 1);
    ListBoxStates.TopIndex := Top;
  end
  else
    ListBoxStates.Clear;
  ListBoxStatesClick(nil);
end;
{ @end $8C4460 }

{ @routine $8C4558 TAIXEditor_DoOpenFile }
procedure TAIXEditor.DoOpenFile(const FileName: AnsiString);
begin
  if Assigned(FStateMachine) then
  begin
    if FModified or FStateMachine.CodeChanged then
      if Application.MessageBox(PChar('Save changes?'#13#10 + FStateMachine.FFileScript),
        'File changed', MB_YESNO) = IDYES then
        DoSave;
    if not FileStreamExists(FileName) then
      ShowMessage('Could not open file... deleted?')
    else
    begin
      if FLibrary = nil then
        FStateMachine.LoadFromTextFile(FileName)
      else
        FStateMachine := FLibrary.GetOrAdd(FileName);
      FFileName := FileName;
      UpdateCaptionBar;
      DoOnCreateNewStatesList;
      if Assigned(FLibrary) then
        FormStateMachines.SetStateMachineLibrary(FLibrary);
    end;
    FModified := False;
    UpdateLabels;
  end;
  ListBoxStatesClick(nil);
end;
{ @end $8C4558 }

{ @routine $8C46D4 TAIXEditor_DoSave }
procedure TAIXEditor.DoSave;
begin
  if Assigned(FStateMachine) then
  begin
    if (FDocumentKind = aemLib) and (FStateMachine.GetStates(0) = DMScript.GetOrCreateGlobalState) then
    begin
      if DMScript.GetOrCreateGlobalState.FChanged and
         (DMScript.FFramework <> TXDWSState(DMScript.GetOrCreateGlobalState).FProgram) then
        if MessageDlg('Compile framework library?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
          ACCompileScriptExecute(Self);
      DMScript.SetFrameworkCode(TXDWSState(DMScript.GetOrCreateGlobalState).FCode.Text);
      DMScript.SaveFrameworkCode('');
      DMScript.GetOrCreateGlobalState.FChanged := False;
      FModified := False;
      UpdateLabels;
    end
    else if FFileName = '' then
      DoSaveAs
    else
    begin
      FStateMachine.SaveToTextFile(FFileName);
      FModified := False;
      UpdateLabels;
      if Assigned(FLibrary) then
        FormStateMachines.SetStateMachineLibrary(FLibrary);
    end;
  end;
end;
{ @end $8C46D4 }

{ @routine $8C4858 TAIXEditor_DoSaveAs }
procedure TAIXEditor.DoSaveAs;
begin
  if Assigned(FStateMachine) and SaveDialog.Execute and (SaveDialog.FileName <> '') then
  begin
    FFileName := OptimizeFilePath(Application.ExeName, SaveDialog.FileName);
    DoSave;
    UpdateCaptionBar;
  end;
end;
{ @end $8C4858 }

{ @routine $8C4924 TAIXEditor_UpdateCaptionBar }
procedure TAIXEditor.UpdateCaptionBar;
var
  Name: AnsiString;
begin
  Name := XMisc.ExtractFileName(Application.ExeName);
  Name := Copy(Name, 1, Pos('.', Name) - 1);
  if FFileName <> '' then
    Caption := Name + ' - ' + FFileName
  else
    Caption := Name;
end;
{ @end $8C4924 }

{ @routine $8C49F4 TAIXEditor_AboutMenuItemClick }
procedure TAIXEditor.AboutMenuItemClick(Sender: TObject);
begin
  ShowMessage(#13#10'     AIX Editor     '#13#10);
end;
{ @end $8C49F4 }

{ @routine $8C4A24 TAIXEditor_ACNewExecute }
procedure TAIXEditor.ACNewExecute(Sender: TObject);
begin
  DoNew;
end;
{ @end $8C4A24 }

{ @routine $8C4A2C TAIXEditor_ACOpenExecute }
procedure TAIXEditor.ACOpenExecute(Sender: TObject);
begin
  DoOpen;
end;
{ @end $8C4A2C }

{ @routine $8C4A34 TAIXEditor_ACSaveExecute }
procedure TAIXEditor.ACSaveExecute(Sender: TObject);
begin
  DoSave;
end;
{ @end $8C4A34 }

{ @routine $8C4A3C TAIXEditor_ACExitExecute }
procedure TAIXEditor.ACExitExecute(Sender: TObject);
begin
  Close;
end;
{ @end $8C4A3C }

{ @routine $8C4A44 TAIXEditor_ACSaveAsExecute }
procedure TAIXEditor.ACSaveAsExecute(Sender: TObject);
begin
  DoSaveAs;
end;
{ @end $8C4A44 }

{ @routine $8C4A4C TAIXEditor_ACAddStateExecute }
procedure TAIXEditor.ACAddStateExecute(Sender: TObject);
var
  State: TXDWSState;
begin
  LabelHint.Caption := Hint;
  if Assigned(FStateMachine) then
  begin
    State := TXDWSState.Create;
    AddStateToList(State);
    FStateMachine.AddState(State);
    ListBoxStates.ItemIndex := ListBoxStates.Count - 1;
    ListBoxStatesClick(nil);
    FModified := True;
    UpdateLabels;
  end;
end;
{ @end $8C4A4C }

{ @routine $8C4AC8 TAIXEditor_ACDelStateExecute }
procedure TAIXEditor.ACDelStateExecute(Sender: TObject);
var
  Top, Selected: Integer;
begin
  if Assigned(FStateMachine) and
     (MessageDlg('Delete state?', mtConfirmation, [mbYes, mbNo], 0) <> mrNo) then
  begin
    Top := ListBoxStates.TopIndex;
    Selected := ListBoxStates.ItemIndex;
    if (GetAIXEditorState <> nil) then
    begin
      FStateMachine.RemoveAndFreeState(GetAIXEditorState.State);
      FEditorStates.Remove(GetAIXEditorState);
      GetAIXEditorState.Free;
      ListBoxStates.Items.Delete(ListBoxStates.ItemIndex);
      FModified := True;
      UpdateLabels;
    end;
    ListBoxStates.ItemIndex := Min(Selected, ListBoxStates.Count - 1);
    ListBoxStates.TopIndex := Top;
    ListBoxStatesClick(nil);
  end;
end;
{ @end $8C4AC8 }

{ @routine $8C4BE0 TAIXEditor_ACUpExecute }
procedure TAIXEditor.ACUpExecute(Sender: TObject);
var
  Index: Integer;
begin
  if ListBoxStates.Count >= 2 then
  begin
    if Assigned(FStateMachine) and (ListBoxStates.ItemIndex >= 0) then
    begin
      Index := ListBoxStates.ItemIndex;
      if Index > 0 then
      begin
        FStateMachine.Exchange(Index, Index - 1);
        ListBoxStates.Items.Exchange(Index, Index - 1);
        ListBoxStates.ItemIndex := Index - 1;
        FModified := True;
        UpdateLabels;
      end;
    end;
    ListBoxStatesClick(nil);
  end;
end;
{ @end $8C4BE0 }

{ @routine $8C4C7C TAIXEditor_ACDownExecute }
procedure TAIXEditor.ACDownExecute(Sender: TObject);
var
  Index: Integer;
begin
  if ListBoxStates.Count >= 2 then
  begin
    if Assigned(FStateMachine) and (ListBoxStates.ItemIndex >= 0) then
    begin
      Index := ListBoxStates.ItemIndex;
      if Index < FStateMachine.StateCount - 1 then
      begin
        FStateMachine.Exchange(Index, Index + 1);
        ListBoxStates.Items.Exchange(Index, Index + 1);
        ListBoxStates.ItemIndex := Index + 1;
        FModified := True;
        UpdateLabels;
      end;
    end;
    ListBoxStatesClick(nil);
  end;
end;
{ @end $8C4C7C }

{ @routine $8C4D28 TAIXEditor_EDNameChange }
procedure TAIXEditor.EDNameChange(Sender: TObject);
begin
  if Assigned(FStateMachine) and (GetAIXEditorState <> nil) then
  begin
    GetAIXEditorState.State.FName := EDName.Text;
    ListBoxStates.Items[ListBoxStates.ItemIndex] := EDName.Text;
    FModified := True;
    UpdateLabels;
  end;
end;
{ @end $8C4D28 }

{ @routine $8C4DE0 TAIXEditor_CheckBoxScenarioRecordClick }
procedure TAIXEditor.CheckBoxScenarioRecordClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(FStateMachine) then
  begin
    if ListBoxStates.SelCount = 0 then
    begin
      if CheckBoxScenarioRecord.Checked then
        GetAIXEditorState.State.FFlags := GetAIXEditorState.State.FFlags + [scScenarioRecord]
      else
        GetAIXEditorState.State.FFlags := GetAIXEditorState.State.FFlags - [scScenarioRecord];
      FModified := True;
      UpdateLabels;
    end
    else
      for I := 0 to ListBoxStates.Count - 1 do
        if ListBoxStates.Selected[I] then
        begin
          if CheckBoxScenarioRecord.Checked then
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.FFlags := TAIXEditorState(ListBoxStates.Items.Objects[I]).State.FFlags + [scScenarioRecord]
          else
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.FFlags := TAIXEditorState(ListBoxStates.Items.Objects[I]).State.FFlags - [scScenarioRecord];
          FModified := True;
          UpdateLabels;
        end;
  end;
end;
{ @end $8C4DE0 }

{ @routine $8C4F4C TAIXEditor_MEDescriptionChange }
procedure TAIXEditor.MEDescriptionChange(Sender: TObject);
begin
  if Assigned(FStateMachine) and (GetAIXEditorState <> nil) then
  begin
    GetAIXEditorState.State.FDescription := MEDescription.Text;
    FModified := True;
    UpdateLabels;
  end;
end;
{ @end $8C4F4C }

{ @routine $8C4FCC TAIXEditor_ACCompileScriptExecute }
procedure TAIXEditor.ACCompileScriptExecute(Sender: TObject);
var
  Index: Integer;
  AllowRedefinition: Boolean;
  State: TXDWSState;
begin
  lbErrors.Clear;
  LabelHint.Caption := Hint;
  if GetAIXEditorState <> nil then
    State := GetAIXEditorState.State
  else
    State := nil;
  if State <> nil then
  begin
    if FDocumentKind = aemLib then
    begin
      AllowRedefinition := DMScript.AllowTypeRedefinition;
      DMScript.AllowTypeRedefinition := True;
    end;
    try
      State.Compile;
    except
      lbErrors.Items.Add('Errors founds!');
    end;
    if FDocumentKind = aemLib then
      DMScript.AllowTypeRedefinition := AllowRedefinition;
    if (State.FProgram <> nil) and DMScript.HasErrors then
      for Index := 0 to DMScript.Messages.Count - 1 do
        lbErrors.AddItem('state : [' + State.FName + '] ' + DMScript.Messages[Index], TObject(PtrInt(1)));
  end;
  if lbErrors.Count = 0 then
  begin
    if (FDocumentKind = aemLib) and (State <> nil) then
    begin
      DMScript.SetFrameworkCode(State.FCode.Text);
      DMScript.CompileFramework(False, False, State.GetDebugger, State.GetRangeChecking);
      State.SetProg(TDSProgram(DMScript.FFramework));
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
{ @end $8C4FCC }

{ @routine $8C5260 TAIXEditor_CompileScriptAllMenuItemClick }
procedure TAIXEditor.CompileScriptAllMenuItemClick(Sender: TObject);
var
  AllowRedefinition: Boolean;
  MessageIndex, StateIndex: Integer;
  Item: TAIXEditorState;
begin
  lbErrors.Clear;
  LabelHint.Caption := Hint;
  for StateIndex := 0 to ListBoxStates.Count - 1 do
  begin
    Item := TAIXEditorState(ListBoxStates.Items.Objects[StateIndex]);
    if FDocumentKind = aemLib then
    begin
      AllowRedefinition := DMScript.AllowTypeRedefinition;
      DMScript.AllowTypeRedefinition := True;
    end;
    try
      Item.State.Compile;
    except
    end;
    if FDocumentKind = aemLib then
      DMScript.AllowTypeRedefinition := AllowRedefinition;
    if (Item.State.FProgram <> nil) and DMScript.HasErrors then
      for MessageIndex := 0 to DMScript.Messages.Count - 1 do
        lbErrors.AddItem('state : [' + Item.State.FName + '] ' + DMScript.Messages[MessageIndex], TObject(PtrInt(1)));
  end;
  if lbErrors.Count = 0 then
  begin
    if (FDocumentKind = aemLib) and (DMScript.GetOrCreateGlobalState <> nil) then
    begin
      DMScript.SetFrameworkCode(TXDWSState(DMScript.GetOrCreateGlobalState).FCode.Text);
      DMScript.CompileFramework(False, False, TXDWSState(DMScript.GetOrCreateGlobalState).GetDebugger,
        TXDWSState(DMScript.GetOrCreateGlobalState).GetRangeChecking);
      TXDWSState(DMScript.GetOrCreateGlobalState).SetProg(TDSProgram(DMScript.FFramework));
    end;
    ShowMessage('Compiled.');
  end
  else
  begin
    lbErrors.ItemIndex := 0;
    lbErrorsDblClick(lbErrors);
  end;
end;
{ @end $8C5260 }

{ @routine $8C550C TAIXEditor_lbErrorsDrawItem }
procedure TAIXEditor.lbErrorsDrawItem(Control: TWinControl; Index: Integer;
  Rect: TRect; State: StdCtrls.TOwnerDrawState);
begin
  with Control as TListBox do
  begin
    if not ({$IFDEF FPC}LCLType.odSelected{$ELSE}odSelected{$ENDIF} in State) then
      if PtrInt(Items.Objects[Index]) = 1 then
        Canvas.Brush.Color := clRed
      else if PtrInt(Items.Objects[Index]) = 1 then
        Canvas.Brush.Color := clWhite;
    Canvas.FillRect(Rect);
    Canvas.TextOut(Rect.Left + 2, Rect.Top, Items[Index]);
  end;
end;
{ @end $8C550C }

{ @routine $8C55F0 TAIXEditor_ToolButtonVariablesClick }
procedure TAIXEditor.ToolButtonVariablesClick(Sender: TObject);
begin
  ReleaseAIXVarsEditor;
  AIXVarsEditor.SetVariables(FStateMachine.FStack);
  AIXVarsEditor.Show;
end;
{ @end $8C55F0 }

{ @routine $8C5618 TAIXEditor_Create }
constructor TAIXEditor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FrmScriptFields;
  FDocumentKind := aemState;
  FEditorStates := TPersistentObjectList.Create;
{$IFNDEF LINUX}
  FReserved := 0;
  FHighlighter := TSynPasSyn.Create(Self);
  FHighlighter.CommentAttri.Foreground := clGreen;
  FHighlighter.NumberAttri.Foreground := clMaroon;
  FHighlighter.NumberAttri.Style := [fsBold];
  FHighlighter.FloatAttri.Foreground := clMaroon;
  FHighlighter.FloatAttri.Style := [fsBold];
  FHighlighter.StringAttri.Foreground := clNavy;
  FHighlighter.StringAttri.Style := [fsBold];
  FSearchEngine := TSynEditSearch.Create(Self);
{$ENDIF}
end;
{ @end $8C5618 }

{ @routine $8C5744 TAIXEditor_Destroy }
destructor TAIXEditor.Destroy;
begin
  FEditorStates.Clean;
{$IFNDEF LINUX}
  FHighlighter.Free;
  FSearchEngine.Free;
{$ENDIF}
  ReleaseFrmScriptFields;
  inherited Destroy;
end;
{ @end $8C5744 }

{ @routine $8C5790 TAIXEditor_SynEditKeyDown }
procedure TAIXEditor.SynEditKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  Position: TPoint;
begin
  if (Key = VK_SPACE) and (Shift = [ssCtrl]) then
  begin
    FCompletionFilter := GetSelectedText(True);
    Position := GetAIXEditorState.Editor.ClientToScreen(
      {$IFDEF LINUX}GetAIXEditorState.Editor.CaretPos{$ELSE}GetAIXEditorState.Editor.RowColumnToPixels(GetAIXEditorState.Editor.DisplayXY){$ENDIF});
    FrmScriptFields.Left := Position.X;
    FrmScriptFields.Top := Position.Y + Abs(GetAIXEditorState.Editor.Font.Height) + 2;
    if FrmScriptFields.Top + FrmScriptFields.Height > Screen.Height then
      FrmScriptFields.Top := Position.Y - 2 - FrmScriptFields.Height;
    FrmScriptFields.FOnFieldSelected := OnSetText;
    FrmScriptFields.ShowList(FCompletionFilter);
  end;
end;
{ @end $8C5790 }

{ @routine $8C58E4 TAIXEditor_SynEditKeyPress }
procedure TAIXEditor.SynEditKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = ' ') and ({$IFDEF LINUX}(GetKeyState(VK_CONTROL) and $8000) <> 0{$ELSE}GetAsyncKeyState(VK_CONTROL) < 0{$ENDIF}) then Key := #0;
end;
{ @end $8C58E4 }

{ @routine $8C5900 TAIXEditor_lbErrorsDblClick }
procedure TAIXEditor.lbErrorsDblClick(Sender: TObject);
var
  Index, Selection: Integer;
  Line, Column: Integer;
  ErrorText, Part: AnsiString;
begin
  if lbErrors.ItemIndex < 0 then Exit;
  ErrorText := LowerCase(lbErrors.Items[lbErrors.ItemIndex]);
  Line := Pos('line: ', ErrorText);
  if Line <> 0 then
  begin
    Part := '';
    for Index := Line + 6 to Length(ErrorText) do
    begin
      if not (ErrorText[Index] in ['0'..'9']) then
        Break;
      Part := Part + ErrorText[Index];
    end;
    Line := StrToIntDef(Part, 0);
  end;
  Column := Pos('column: ', ErrorText);
  if Column <> 0 then
  begin
    Part := '';
    for Index := Column + 8 to Length(ErrorText) do
    begin
      if not (ErrorText[Index] in ['0'..'9']) then
        Break;
      Part := Part + ErrorText[Index];
    end;
    Column := StrToIntDef(Part, 0);
  end;
  Index := Pos('state : [', ErrorText);
  if Index <> 0 then
  begin
    Part := Copy(ErrorText, Index + 9, Length(ErrorText));
    Index := Pos('] ', Part);
    Delete(Part, Index, Length(Part));
    for Index := 0 to ListBoxStates.Count - 1 do
      if SameText(ListBoxStates.Items[Index], Part) then
      begin
        if Index <> ListBoxStates.ItemIndex then
        begin
          for Selection := ListBoxStates.Count - 1 downto 0 do
            ListBoxStates.Selected[Selection] := False;
          ListBoxStates.Selected[Index] := True;
          ListBoxStates.ItemIndex := Index;
          ListBoxStatesClick(nil);
        end;
        Break;
      end;
  end;
  if Line >= 0 then
  begin
    {$IFDEF LINUX}
    GetAIXEditorState.Editor.CaretPos := Point(Column, Line + 1);
    {$ELSE}
    GetAIXEditorState.Editor.LeftChar := 0;
    GetAIXEditorState.Editor.CaretX := Column;
    GetAIXEditorState.Editor.CaretY := Line + 1;
    {$ENDIF}
    GetAIXEditorState.Editor.SetFocus;
  end;
end;
{ @end $8C5900 }

{ @routine $8C5C1C TAIXEditor_OnSetText }
procedure TAIXEditor.OnSetText(Name, Signature: AnsiString);
begin
  GetAIXEditorState.Editor.SelText := Name;
  GetAIXEditorState.Editor.SetFocus;
  LabelHint.Caption := Signature;
end;
{ @end $8C5C1C }

{ @routine $8C5CA4 TAIXEditor_FormActivate }
procedure TAIXEditor.FormActivate(Sender: TObject);
begin
  FrmScriptFields.HideList;
  DoEnter(Self);
end;
{ @end $8C5CA4 }

{ @routine $8C5CBC TAIXEditor_SynEditKeyUp }
procedure TAIXEditor.SynEditKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  Signature: AnsiString;
begin
  if Key in [VK_LEFT, VK_UP, VK_RIGHT, VK_DOWN] then
  begin
    Signature := FrmScriptFields.GetHintByName(GetSelectedText(False));
    if Signature <> '' then
      LabelHint.Caption := Signature;
  end;
end;
{ @end $8C5CBC }

{ @routine $8C5D3C TAIXEditor_GetSelectedText }
function TAIXEditor.GetSelectedText(SelectWord: Boolean): AnsiString;
var
  Index, StartIndex, EndIndex: Integer;
  Found: Boolean;
begin
  Result := '';
  if GetAIXEditorState.Editor.SelStart < Length(GetAIXEditorState.Editor.Text) then
  begin
    StartIndex := -1;
    EndIndex := -1;
    Found := False;
    for Index := GetAIXEditorState.Editor.SelStart downto 1 do
    begin
      case GetAIXEditorState.Editor.Text[Index] of
        ' ', '!', '?', '%', '&', '.', ',', ':', ';', '(', ')', '{', '}',
        '''', '"', '+', '-', '*', '/', '^', '[', ']', '\', '>', '=', '<': Found := True;
      end;
      if Ord(GetAIXEditorState.Editor.Text[Index]) < 32 then
        Found := True;
      if Found then
      begin
        StartIndex := Index + 1;
        Break;
      end;
    end;
    Found := False;
    if GetAIXEditorState.Editor.SelStart > 0 then
      for Index := GetAIXEditorState.Editor.SelStart to Length(GetAIXEditorState.Editor.Text) do
      begin
        case GetAIXEditorState.Editor.Text[Index] of
          ' ', '!', '?', '%', '&', '.', ',', ':', ';', '(', ')', '{', '}',
          '''', '"', '+', '-', '*', '/', '^', '[', ']', '\', '>', '=', '<': Found := True;
        end;
        if Ord(GetAIXEditorState.Editor.Text[Index]) < 32 then
          Found := True;
        if Found then
        begin
          EndIndex := Index - 1;
          Break;
        end;
      end;
    if (StartIndex >= 0) and (EndIndex >= 0) then
    begin
      Result := Copy(GetAIXEditorState.Editor.Text, StartIndex, EndIndex - StartIndex + 1);
      if (Length(Result) > 0) and SelectWord then
      begin
        GetAIXEditorState.Editor.SelStart := StartIndex - 1;
        GetAIXEditorState.Editor.SelLength := EndIndex - StartIndex + 1;
      end;
    end;
  end;
end;
{ @end $8C5D3C }

{ @routine $8C5FAC TAIXEditor_SearchMenuItemClick }
procedure TAIXEditor.SearchMenuItemClick(Sender: TObject);
begin
  ReplaceDialog.CloseDialog;
  FindDialog.CloseDialog;
  FindDialog.Tag := 0;
  FindDialog.OnFind := FindDialogFind;
  FindDialog.Execute;
end;
{ @end $8C5FAC }

{ @routine $8C5FE4 TAIXEditor_SearchAllStatesMenuItemClick }
procedure TAIXEditor.SearchAllStatesMenuItemClick(Sender: TObject);
begin
  ReplaceDialog.CloseDialog;
  FindDialog.CloseDialog;
  FindDialog.Tag := 0;
  FindDialog.OnFind := FindDialogFindInAllScripts;
  FindDialog.Execute;
end;
{ @end $8C5FE4 }

{ @routine $8C601C TAIXEditor_FindDialogFindInAllScripts }
procedure TAIXEditor.FindDialogFindInAllScripts(Sender: TObject);
var
  Index: Integer;
  {$IFNDEF LINUX}Options: TSynSearchOptions;{$ENDIF}
  Item: TAIXEditorState;
begin
{$IFNDEF LINUX}
  Options := [];
  if frWholeWord in FindDialog.Options then
    Options := Options + [ssoWholeWord];
  if frMatchCase in FindDialog.Options then
    Options := Options + [ssoMatchCase];
{$ENDIF}
  lbErrors.Clear;
  for Index := 0 to ListBoxStates.Count - 1 do
  begin
    Item := TAIXEditorState(ListBoxStates.Items.Objects[Index]);
    {$IFDEF LINUX}
    Item.Editor.CaretPos := Point(0, 0);
    while Pos(FindDialog.FindText, Item.Editor.Text) > 0 do
    {$ELSE}
    Item.Editor.CaretX := 0;
    Item.Editor.CaretY := 0;
    while Item.Editor.SearchReplace(FindDialog.FindText, '', Options) > 0 do
    {$ENDIF}
    begin
      if {$IFDEF LINUX}(GetKeyState(VK_ESCAPE) and $8000) <> 0{$ELSE}GetAsyncKeyState(VK_ESCAPE) < 0{$ENDIF} then
        Break;
      lbErrors.AddItem('state : [' + Item.State.FName + '] Text = ''' +
        FindDialog.FindText + '''   [line: ' + IntToStr(Item.Editor.{$IFDEF LINUX}CaretPos.Y{$ELSE}CaretY{$ENDIF} - 1) +
        ' column: ' + IntToStr(Item.Editor.{$IFDEF LINUX}CaretPos.X{$ELSE}CaretX{$ENDIF}) + ']', nil);
    end;
  end;
  FindDialog.CloseDialog;
end;
{ @end $8C601C }

{ @routine $8C622C TAIXEditor_FindDialogFind }
procedure TAIXEditor.FindDialogFind(Sender: TObject);
{$IFNDEF LINUX}
var
  Options: TSynSearchOptions;
{$ENDIF}
begin
{$IFNDEF LINUX}
  Options := [];
  if frWholeWord in FindDialog.Options then
    Options := Options + [ssoWholeWord];
  if frMatchCase in FindDialog.Options then
    Options := Options + [ssoMatchCase];
{$ENDIF}
  {$IFDEF LINUX}
  if Pos(FindDialog.FindText, GetAIXEditorState.Editor.Text) <= 0 then
  {$ELSE}
  if GetAIXEditorState.Editor.SearchReplace(FindDialog.FindText, '', Options) <= 0 then
  {$ENDIF}
    ShowMessage('Text was not founded');
  if TFindDialog(Sender).Tag = 0 then
    TFindDialog(Sender).Execute;
end;
{ @end $8C622C }

{ @routine $8C6498 TAIXEditor_ToolButtonAutoFormatClick }
procedure TAIXEditor.ToolButtonAutoFormatClick(Sender: TObject);
var
  Lines: TStringList;
  Index: Integer;
  Line: AnsiString;
  Caret: {$IFDEF LINUX}TPoint{$ELSE}TBufferCoord{$ENDIF};
  Indent, OpensBlock, ClosesBlock: Integer;

  // @nested $8C6308 WordPos
  function WordPos(Keyword, Text: AnsiString): Integer; // @addr $8C6308
  const
    Separators = [#0..'~'] - [#34, #39, '0'..'9', 'A'..'Z', '_', #96, 'a'..'z'];
  var
    Start: Integer;
    Matches: Boolean;
  begin
    Keyword := LowerCase(Keyword);
    Text := LowerCase(Text);
    Result := 1;
    while Result <= Length(Text) do
      if not (Text[Result] in Separators) then
      begin
        Start := Result;
        Matches := True;
        for Result := Start to Length(Text) do
        begin
          if Result - Start + 1 > Length(Keyword) then
            Break;
          if Keyword[Result - Start + 1] <> Text[Result] then
          begin
            Matches := False;
            Break;
          end;
        end;
        if Matches and ((Result > Length(Text)) or (Text[Result] in Separators)) then
        begin
          Result := Result - Length(Keyword);
          Exit;
        end;
        for Result := Result to Length(Text) do
          if Text[Result] in Separators then
            Break;
      end
      else
        Result := Result + 1;
    Result := 0;
  end;

begin
  if GetAIXEditorState = nil then Exit;
  Lines := TStringList.Create;
  Lines.Text := GetAIXEditorState.Editor.Text;
  Indent := 0;
  for Index := 0 to Lines.Count - 1 do
  begin
    Line := Trim(Lines[Index]);
    if Line = '' then Continue;
    OpensBlock := WordPos('begin', Line);
    if OpensBlock <= 0 then
      OpensBlock := WordPos('case', Line);
    if OpensBlock <= 0 then
      OpensBlock := WordPos('repeat', Line);
    if OpensBlock <= 0 then
      OpensBlock := WordPos('class', Line);
    if OpensBlock <= 0 then
      OpensBlock := WordPos('record', Line);
    ClosesBlock := WordPos('end', Line);
    if ClosesBlock <= 0 then
      ClosesBlock := WordPos('until', Line);
    if (OpensBlock <= 0) and (ClosesBlock <= 0) then
    begin
      if (WordPos('private', Line) > 0) or (WordPos('protected', Line) > 0) or
         (WordPos('public', Line) > 0) then
        Lines[Index] := StringOfChar(' ', 3 * Max(Indent - 1, 0)) + Line
      else
        Lines[Index] := StringOfChar(' ', 3 * Indent) + Line;
      Continue;
    end;
    if (OpensBlock <> 0) and (ClosesBlock <> 0) then
    begin
      if (WordPos('private', Line) > 0) or (WordPos('protected', Line) > 0) or
         (WordPos('public', Line) > 0) then
        Lines[Index] := StringOfChar(' ', 3 * Max(Indent - 1, 0)) + Line
      else
        Lines[Index] := StringOfChar(' ', 3 * Indent) + Line;
      Continue;
    end;
    if OpensBlock <> 0 then
    begin
      Lines[Index] := StringOfChar(' ', 3 * Indent) + Line;
      Indent := Indent + 1;
      Continue;
    end;
    Indent := Indent - 1;
    if Indent < 0 then
      Indent := 0;
    Lines[Index] := StringOfChar(' ', 3 * Indent) + Line;
  end;
  Caret := GetAIXEditorState.Editor.{$IFDEF LINUX}CaretPos{$ELSE}CaretXY{$ENDIF};
  GetAIXEditorState.Editor.Lines := Lines;
  GetAIXEditorState.Editor.{$IFDEF LINUX}CaretPos{$ELSE}CaretXY{$ENDIF} := Caret;
  GetAIXEditorState.State.FCode.Text := GetAIXEditorState.Editor.Lines.Text;
  FModified := True;
  UpdateLabels;
  Lines.Free;
end;
{ @end $8C6498 }

{ @routine $8C68B4 TAIXEditor_ListBoxStatesClick }
procedure TAIXEditor.ListBoxStatesClick(Sender: TObject);
var
  Index: Integer;
begin
  MEDescription.OnChange := nil;
  if (ListBoxStates.ItemIndex < 0) and (ListBoxStates.Count > 0) then
    ListBoxStates.ItemIndex := 0;
  for Index := ListBoxStates.Count - 1 downto 0 do
  begin
    TAIXEditorState(ListBoxStates.Items.Objects[Index]).Editor.Visible := False;
    GetAIXEditorState.Editor.Align := alNone;
    TAIXEditorState(ListBoxStates.Items.Objects[Index]).Editor.OnChange := nil;
    TAIXEditorState(ListBoxStates.Items.Objects[Index]).Editor.OnKeyDown := nil;
    TAIXEditorState(ListBoxStates.Items.Objects[Index]).Editor.OnKeyPress := nil;
    TAIXEditorState(ListBoxStates.Items.Objects[Index]).Editor.OnKeyUp := nil;
    TAIXEditorState(ListBoxStates.Items.Objects[Index]).Editor.OnMouseDown := nil;
{$IFNDEF LINUX}
    TAIXEditorState(ListBoxStates.Items.Objects[Index]).Editor.OnSpecialLineColors := nil;
    TAIXEditorState(ListBoxStates.Items.Objects[Index]).Editor.OnStatusChange := nil;
    TAIXEditorState(ListBoxStates.Items.Objects[Index]).Editor.OnGutterClick := nil;
{$ENDIF}
  end;
  if (FStateMachine <> nil) and (GetAIXEditorState <> nil) then
  begin
    LabelHint.Caption := '';
    PAState.Visible := True;
    TXFrmTools.SetValue(EDName, GetAIXEditorState.State.FName);
    TXFrmTools.SetValue(MEDescription, GetAIXEditorState.State.FDescription);
    TXFrmTools.SetBoolValue(CheckBoxScenarioRecord, scScenarioRecord in GetAIXEditorState.State.FFlags);
    TXFrmTools.SetBoolValue(CheckBoxLanServerRecord, scLanServerRecord in GetAIXEditorState.State.FFlags);
    TXFrmTools.SetBoolValue(CheckBoxLanClientRecord, scLanClientRecord in GetAIXEditorState.State.FFlags);
    TXFrmTools.SetBoolValue(CheckBoxLanClientExecute, scLanClientExecute in GetAIXEditorState.State.FFlags);
    TXFrmTools.SetBoolValue(CheckBoxDebugger, GetAIXEditorState.State.GetDebugger);
    TXFrmTools.SetBoolValue(CheckBoxRangeChecking, GetAIXEditorState.State.GetRangeChecking);
    TXFrmTools.SetValue(EditUsedFileName, GetAIXEditorState.State.FUsedFileName);
    TXFrmTools.SetBoolValue(CheckBoxUsedFile, scUsedFile in GetAIXEditorState.State.FFlags);
    GetAIXEditorState.Editor.Align := alClient;
    GetAIXEditorState.Editor.Visible := True;
    GetAIXEditorState.Editor.OnChange := SynEditOnChange;
    GetAIXEditorState.Editor.OnKeyDown := SynEditKeyDown;
    GetAIXEditorState.Editor.OnKeyPress := SynEditKeyPress;
    GetAIXEditorState.Editor.OnKeyUp := SynEditKeyUp;
{$IFNDEF LINUX}
    GetAIXEditorState.Editor.OnSpecialLineColors := SynEditSpecialLineColors;
    GetAIXEditorState.Editor.OnStatusChange := SynEditStatusChange;
    GetAIXEditorState.Editor.OnGutterClick := SynEditGutterClick;
{$ELSE}
    GetAIXEditorState.Editor.Lines := GetAIXEditorState.State.FCode;
{$ENDIF}
    MEDescription.Lines.BeginUpdate;
    MEDescription.Lines.Text := GetAIXEditorState.State.FDescription;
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
    if GetAIXEditorState <> nil then
    begin
      GetAIXEditorState.Editor.SetFocus;
      FLastStateFileName := FFileName;
      FLastStateIndex := ListBoxStates.ItemIndex;
      FFindStateName := GetAIXEditorState.State.FName;
      FFindIndex := ListBoxStates.ItemIndex;
    end;
  end;
  UpdateLabels;
end;
{ @end $8C68B4 }

{ @routine $8C6E5C TAIXEditor_PrevStateMenuItemClick }
procedure TAIXEditor.PrevStateMenuItemClick(Sender: TObject);
var
  Index: Integer;
begin
  for Index := ListBoxStates.Count - 1 downto 0 do ListBoxStates.Selected[Index] := False;
  Index := ListBoxStates.ItemIndex - 1;
  if Index < 0 then Index := ListBoxStates.Count - 1;
  ListBoxStates.ItemIndex := Index;
  if (Index >= 0) and (Index < ListBoxStates.Count) then ListBoxStates.Selected[Index] := True;
  ListBoxStatesClick(nil);
end;
{ @end $8C6E5C }

{ @routine $8C6EF4 TAIXEditor_NextStateMenuItemClick }
procedure TAIXEditor.NextStateMenuItemClick(Sender: TObject);
var
  Index: Integer;
begin
  for Index := ListBoxStates.Count - 1 downto 0 do ListBoxStates.Selected[Index] := False;
  Index := ListBoxStates.ItemIndex + 1;
  if Index = ListBoxStates.Count then Index := Min(0, ListBoxStates.Count - 1);
  ListBoxStates.ItemIndex := Index;
  if (Index >= 0) and (Index < ListBoxStates.Count) then ListBoxStates.Selected[Index] := True;
  ListBoxStatesClick(nil);
end;
{ @end $8C6EF4 }

{ @routine $8C6FA4 TAIXEditor_AddStateToList }
procedure TAIXEditor.AddStateToList(State: TXDWSState);
var
  Item: TAIXEditorState;
begin
  Item := TAIXEditorState.Create(State);
  Item.Editor := {$IFDEF LINUX}TMemo{$ELSE}TSynEdit{$ENDIF}.Create(PanelEditor);
  Item.Editor.Parent := PanelEditor;
  Item.Editor.ParentWindow := PanelEditor.Handle;
{$IFNDEF LINUX}
  Item.Editor.Highlighter := FHighlighter;
  Item.Editor.Gutter.ShowLineNumbers := True;
  Item.Editor.Gutter.LineNumberStart := 0;
  Item.Editor.SearchEngine := FSearchEngine;
{$ENDIF}
  Item.Editor.Lines := Item.State.FCode;
  Item.Editor.Hide;
  Item.Editor.WantTabs := True;
  {$IFNDEF LINUX}Item.Editor.WantReturns := True;{$ENDIF}
  Item.Editor.Font.Charset := DEFAULT_CHARSET;
{$IFNDEF LINUX}
  Item.Editor.Options := Item.Editor.Options + [eoTrimTrailingSpaces] - [eoSmartTabs];
  Item.Editor.TabWidth := 3;
  Item.Editor.UndoList.MaxUndoActions := 65000;
{$ENDIF}
  ListBoxStates.AddItem(Item.State.FName, Item);
  FEditorStates.Add(Item);
end;
{ @end $8C6FA4 }

procedure TAIXEditor.DeleteStateFromList(State: TXDWSState);
begin
  ListBoxStates.Items.Delete(ListBoxStates.Items.IndexOfObject(State));
  State.Free;
end;

{ @routine $8C70D8 TAIXEditor_GetAIXEditorState }
function TAIXEditor.GetAIXEditorState: TAIXEditorState;
begin
  Result := nil;
  if ListBoxStates.ItemIndex >= 0 then
    Result := TAIXEditorState(ListBoxStates.Items.Objects[ListBoxStates.ItemIndex]);
end;
{ @end $8C70D8 }

{ @routine $8C7114 TAIXEditor_CheckBoxDebuggerClick }
procedure TAIXEditor.CheckBoxDebuggerClick(Sender: TObject);
var
  I: Integer;
  Item: TAIXEditorState;
begin
  if Assigned(FStateMachine) then
  begin
    if ListBoxStates.SelCount = 0 then
    begin
      Item := GetAIXEditorState;
      if Assigned(Item) then Item.State.SetDebugger(CheckBoxDebugger.Checked);
    end
    else
      for I := 0 to ListBoxStates.Count - 1 do
        if ListBoxStates.Selected[I] then
        begin
          Item := TAIXEditorState(ListBoxStates.Items.Objects[I]);
          Item.State.SetDebugger(CheckBoxDebugger.Checked);
        end;
  end;
end;
{ @end $8C7114 }

{ @routine $8C71C0 TAIXEditor_CheckBoxRangeCheckingClick }
procedure TAIXEditor.CheckBoxRangeCheckingClick(Sender: TObject);
var
  I: Integer;
  Item: TAIXEditorState;
begin
  if Assigned(FStateMachine) then
  begin
    if ListBoxStates.SelCount = 0 then
    begin
      Item := GetAIXEditorState;
      if Assigned(Item) then Item.State.SetRangeChecking(CheckBoxRangeChecking.Checked);
    end
    else
      for I := 0 to ListBoxStates.Count - 1 do
        if ListBoxStates.Selected[I] then
        begin
          Item := TAIXEditorState(ListBoxStates.Items.Objects[I]);
          Item.State.SetRangeChecking(CheckBoxRangeChecking.Checked);
        end;
  end;
end;
{ @end $8C71C0 }

{ @routine $8C726C TAIXEditor_RemoveBPSelectedStateMenuItemClick }
procedure TAIXEditor.RemoveBPSelectedStateMenuItemClick(Sender: TObject);
begin
  if GetAIXEditorState <> nil then
  begin
    GetAIXEditorState.State.FBreakpoints := nil;
    ListBoxStatesClick(nil);
  end;
end;
{ @end $8C726C }

{ @routine $8C72A0 TAIXEditor_DisableDebuggingAllStatesMenuItemClick }
procedure TAIXEditor.DisableDebuggingAllStatesMenuItemClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(FStateMachine) then
  begin
    for I := FStateMachine.StateCount - 1 downto 0 do
      TXDWSState(FStateMachine.GetStates(I)).SetDebugger(False);
    ListBoxStatesClick(nil);
  end;
end;
{ @end $8C72A0 }

{ @routine $8C72E4 TAIXEditor_RemoveBPAllStatesMenuItemClick }
procedure TAIXEditor.RemoveBPAllStatesMenuItemClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(FStateMachine) then
  begin
    for I := FStateMachine.StateCount - 1 downto 0 do
      TXDWSState(FStateMachine.GetStates(I)).FBreakpoints := nil;
    ListBoxStatesClick(nil);
  end;
end;
{ @end $8C72E4 }

{ @routine $8C7330 TAIXEditor_ReplaceDialogReplaceAllStates }
procedure TAIXEditor.ReplaceDialogReplaceAllStates(Sender: TObject);
var
  Index: Integer;
  {$IFNDEF LINUX}Options: TSynSearchOptions;{$ENDIF}
  Item: TAIXEditorState;
begin
  FPromptReplace := False;
{$IFNDEF LINUX}
  Options := [ssoReplaceAll];
  if frWholeWord in ReplaceDialog.Options then
    Options := Options + [ssoWholeWord];
  if frMatchCase in ReplaceDialog.Options then
    Options := Options + [ssoMatchCase];
{$ENDIF}
  if frMatchCase in ReplaceDialog.Options then
  begin
    if ReplaceDialog.FindText = ReplaceDialog.ReplaceText then
      Exit;
  end
  else if SameText(ReplaceDialog.FindText, ReplaceDialog.ReplaceText) then
    Exit;
  for Index := 0 to ListBoxStates.Count - 1 do
  begin
    Item := TAIXEditorState(ListBoxStates.Items.Objects[Index]);
    {$IFDEF LINUX}
    Item.Editor.CaretPos := Point(0, 0);
    {$ELSE}
    Item.Editor.CaretX := 0;
    Item.Editor.CaretY := 0;
    Item.Editor.OnReplaceText := nil;
    Item.Editor.SearchReplace(ReplaceDialog.FindText, ReplaceDialog.ReplaceText, Options);
    {$ENDIF}
    Item.State.FCode.Text := Item.Editor.Lines.Text;
  end;
  ReplaceDialog.CloseDialog;
end;
{ @end $8C7330 }

{ @routine $8C74F8 TAIXEditor_ReplaceDialogReplace }
procedure TAIXEditor.ReplaceDialogReplace(Sender: TObject);
{$IFNDEF LINUX}
var
  Options: TSynSearchOptions;
{$ENDIF}
begin
  FPromptReplace := True;
{$IFNDEF LINUX}
  Options := [ssoReplaceAll, ssoPrompt];
  if frWholeWord in ReplaceDialog.Options then
    Options := Options + [ssoWholeWord];
  if frMatchCase in ReplaceDialog.Options then
    Options := Options + [ssoMatchCase];
{$ENDIF}
  if frMatchCase in ReplaceDialog.Options then
  begin
    if ReplaceDialog.FindText = ReplaceDialog.ReplaceText then
      Exit;
  end
  else if SameText(ReplaceDialog.FindText, ReplaceDialog.ReplaceText) then
    Exit;
  ReplaceDialog.CloseDialog;
{$IFNDEF LINUX}
  GetAIXEditorState.Editor.OnReplaceText := SynEditorReplaceText;
  GetAIXEditorState.Editor.CaretX := 0;
  GetAIXEditorState.Editor.CaretY := 0;
  GetAIXEditorState.Editor.SearchReplace(ReplaceDialog.FindText, ReplaceDialog.ReplaceText, Options);
{$ENDIF}
end;
{ @end $8C74F8 }

{ @routine $8C766C TAIXEditor_ReplaceMenuItemClick }
procedure TAIXEditor.ReplaceMenuItemClick(Sender: TObject);
begin
  FindDialog.CloseDialog;
  ReplaceDialog.CloseDialog;
  ReplaceDialog.OnFind := FindDialogFind;
  ReplaceDialog.Options := ReplaceDialog.Options + [frFindNext];
  ReplaceDialog.OnReplace := ReplaceDialogReplace;
  ReplaceDialog.Execute;
end;
{ @end $8C766C }

{ @routine $8C76C0 TAIXEditor_ReplaceAllStatesMenuItemClick }
procedure TAIXEditor.ReplaceAllStatesMenuItemClick(Sender: TObject);
begin
  FindDialog.CloseDialog;
  ReplaceDialog.CloseDialog;
  ReplaceDialog.OnFind := nil;
  ReplaceDialog.Options := ReplaceDialog.Options - [frFindNext];
  ReplaceDialog.OnReplace := ReplaceDialogReplaceAllStates;
  ReplaceDialog.Execute;
end;
{ @end $8C76C0 }

{ @routine $8C7710 TAIXEditor_FindNextMenuItemClick }
procedure TAIXEditor.FindNextMenuItemClick(Sender: TObject);
begin
  if FindDialog.FindText <> '' then
  begin
    FindDialog.CloseDialog;
    ReplaceDialog.CloseDialog;
    FindDialog.Tag := 10;
    FindDialogFind(FindDialog);
  end
  else
    SearchMenuItem.Click;
end;
{ @end $8C7710 }

{ @routine $8C7794 TAIXEditor_SynEditOnChange }
procedure TAIXEditor.SynEditOnChange(Sender: TObject);
begin
  GetAIXEditorState.State.FCode.Text := GetAIXEditorState.Editor.Lines.Text;
  FModified := True;
  UpdateLabels;
end;
{ @end $8C7794 }

{$IFNDEF LINUX}
{ @routine $8C7808 TAIXEditor_SynEditorReplaceText }
procedure TAIXEditor.SynEditorReplaceText(Sender: TObject; const Search, Replacement: AnsiString;
  Line, Column: Integer; var Action: TSynReplaceAction);
begin
  Action := raReplace;
  if FPromptReplace then
    case MessageDlg('Replace it?', mtConfirmation, [mbYes, mbNo, mbAll, mbCancel], 0) of
      mrNo: Action := raSkip;
      mrCancel: Action := raCancel;
      mrAll:
        begin
          Action := raReplaceAll;
          FPromptReplace := False;
        end;
    end;
end;
{ @end $8C7808 }
{$ENDIF}

{ @routine $8C7874 TAIXEditor_SynEditSpecialLineColors }
procedure TAIXEditor.SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG: TColor);
var
  Item: TAIXEditorState;
  I: Integer;
begin
  Line := Line - 1;
  Item := GetAIXEditorState;
  for I := High(Item.State.FBreakpoints) downto 0 do
    if Item.State.FBreakpoints[I] = Line then
    begin
      Special := True;
      BG := clRed;
      FG := clWhite;
    end;
end;
{ @end $8C7874 }

{$IFNDEF LINUX}
{ @routine $8C78C4 TAIXEditor_SynEditStatusChange }
procedure TAIXEditor.SynEditStatusChange(Sender: TObject; Changes: TSynStatusChanges);
var
  Signature: AnsiString;
begin
  Signature := FrmScriptFields.GetHintByName(GetSelectedText(False));
  if Signature <> '' then
    LabelHint.Caption := Signature;
end;
{ @end $8C78C4 }
{$ENDIF}

{$IFNDEF LINUX}
{ @routine $8C7938 TAIXEditor_SynEditGutterClick }
procedure TAIXEditor.SynEditGutterClick(Sender: TObject; Button: TMouseButton;
  X, Y, Line: Integer; Mark: TSynEditMark);
var
  Selected: TAIXEditorState;
  Breakpoints: TXBreakpoints;
  Index: Integer;
begin
  Selected := GetAIXEditorState;
  Dec(Line);
  if Selected <> nil then
  begin
    for Index := High(Selected.State.FBreakpoints) downto 0 do
      if Line = Selected.State.FBreakpoints[Index] then
      begin
        Breakpoints := Selected.State.FBreakpoints;
        Breakpoints[Index] := Breakpoints[High(Breakpoints)];
        SetLength(Breakpoints, High(Breakpoints));
        Selected.State.FBreakpoints := Breakpoints;
        Selected.Editor.InvalidateLine(Line + 1);
        Exit;
      end;
    Breakpoints := Selected.State.FBreakpoints;
    SetLength(Breakpoints, High(Breakpoints) + 2);
    Breakpoints[High(Breakpoints)] := Line;
    Selected.State.FBreakpoints := Breakpoints;
    Selected.Editor.InvalidateLine(Line + 1);
  end;
end;
{ @end $8C7938 }
{$ENDIF}

{ @routine $8C7A7C TAIXEditor_CheckBoxLanServerRecordClick }
procedure TAIXEditor.CheckBoxLanServerRecordClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(FStateMachine) then
  begin
    if ListBoxStates.SelCount = 0 then
    begin
      if CheckBoxLanServerRecord.Checked then
        GetAIXEditorState.State.FFlags := GetAIXEditorState.State.FFlags + [scLanServerRecord]
      else
        GetAIXEditorState.State.FFlags := GetAIXEditorState.State.FFlags - [scLanServerRecord];
      FModified := True;
      UpdateLabels;
    end
    else
      for I := 0 to ListBoxStates.Count - 1 do
        if ListBoxStates.Selected[I] then
        begin
          if CheckBoxLanServerRecord.Checked then
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.FFlags := TAIXEditorState(ListBoxStates.Items.Objects[I]).State.FFlags + [scLanServerRecord]
          else
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.FFlags := TAIXEditorState(ListBoxStates.Items.Objects[I]).State.FFlags - [scLanServerRecord];
          FModified := True;
          UpdateLabels;
        end;
  end;
end;
{ @end $8C7A7C }

{ @routine $8C7BE8 TAIXEditor_CheckBoxLanClientRecordClick }
procedure TAIXEditor.CheckBoxLanClientRecordClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(FStateMachine) then
  begin
    if ListBoxStates.SelCount = 0 then
    begin
      if CheckBoxLanClientRecord.Checked then
        GetAIXEditorState.State.FFlags := GetAIXEditorState.State.FFlags + [scLanClientRecord]
      else
        GetAIXEditorState.State.FFlags := GetAIXEditorState.State.FFlags - [scLanClientRecord];
      FModified := True;
      UpdateLabels;
    end
    else
      for I := 0 to ListBoxStates.Count - 1 do
        if ListBoxStates.Selected[I] then
        begin
          if CheckBoxLanClientRecord.Checked then
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.FFlags := TAIXEditorState(ListBoxStates.Items.Objects[I]).State.FFlags + [scLanClientRecord]
          else
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.FFlags := TAIXEditorState(ListBoxStates.Items.Objects[I]).State.FFlags - [scLanClientRecord];
          FModified := True;
          UpdateLabels;
        end;
  end;
end;
{ @end $8C7BE8 }

{ @routine $8C7D54 TAIXEditor_CheckBoxLanClientExecuteClick }
procedure TAIXEditor.CheckBoxLanClientExecuteClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(FStateMachine) then
  begin
    if ListBoxStates.SelCount = 0 then
    begin
      if CheckBoxLanClientExecute.Checked then
        GetAIXEditorState.State.FFlags := GetAIXEditorState.State.FFlags + [scLanClientExecute]
      else
        GetAIXEditorState.State.FFlags := GetAIXEditorState.State.FFlags - [scLanClientExecute];
      FModified := True;
      UpdateLabels;
    end
    else
      for I := 0 to ListBoxStates.Count - 1 do
        if ListBoxStates.Selected[I] then
        begin
          if CheckBoxLanClientExecute.Checked then
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.FFlags := TAIXEditorState(ListBoxStates.Items.Objects[I]).State.FFlags + [scLanClientExecute]
          else
            TAIXEditorState(ListBoxStates.Items.Objects[I]).State.FFlags := TAIXEditorState(ListBoxStates.Items.Objects[I]).State.FFlags - [scLanClientExecute];
          FModified := True;
          UpdateLabels;
        end;
  end;
end;
{ @end $8C7D54 }

{ @routine $8C7EC0 TAIXEditor_NextMessageMenuItemClick }
procedure TAIXEditor.NextMessageMenuItemClick(Sender: TObject);
begin
  if lbErrors.Count > 0 then
  begin
    if lbErrors.ItemIndex = lbErrors.Count - 1 then
      lbErrors.ItemIndex := 0
    else
      lbErrors.ItemIndex := lbErrors.ItemIndex + 1;
    lbErrorsDblClick(lbErrors);
  end;
end;
{ @end $8C7EC0 }

{ @routine $8C7F38 TAIXEditor_PrevMessageMenuItemClick }
procedure TAIXEditor.PrevMessageMenuItemClick(Sender: TObject);
begin
  if lbErrors.Count > 0 then
  begin
    if lbErrors.ItemIndex > 0 then
      lbErrors.ItemIndex := lbErrors.ItemIndex - 1
    else
      lbErrors.ItemIndex := lbErrors.Count - 1;
    lbErrorsDblClick(lbErrors);
  end;
end;
{ @end $8C7F38 }

{ @routine $8C7FAC TAIXEditor_CompileAndRunMenuItemClick }
procedure TAIXEditor.CompileAndRunMenuItemClick(Sender: TObject);
var
  PreviousState: TXBaseState;
begin
  try
    if (GetAIXEditorState <> nil) then
      if FDocumentKind = aemLib then
        ACCompileScriptExecute(Sender)
      else
      begin
      ACCompileScriptExecute(nil);
        if GetAIXEditorState.State.FCompiled and not GetAIXEditorState.State.FCompileFailed then
        begin
          PreviousState := FStateMachine.FCurrentState;
          FStateMachine.SetCurrentState(GetAIXEditorState.State);
          FStateMachine.DirectEvaluate;
          FStateMachine.SetCurrentState(PreviousState);
        end;
      end;
  finally
  end;
end;
{ @end $8C7FAC }

{ @routine $8C8058 TAIXEditor_RunMenuItemClick }
procedure TAIXEditor.RunMenuItemClick(Sender: TObject);
var
  PreviousState: TXBaseState;
begin
  try
    if (GetAIXEditorState <> nil) then
      if FDocumentKind = aemLib then
        ACCompileScriptExecute(Sender)
      else
      begin
      if not GetAIXEditorState.State.FCompiled or GetAIXEditorState.State.FCompileFailed then
        ACCompileScriptExecute(nil);
        if GetAIXEditorState.State.FCompiled and not GetAIXEditorState.State.FCompileFailed then
        begin
          PreviousState := FStateMachine.FCurrentState;
          FStateMachine.SetCurrentState(GetAIXEditorState.State);
          FStateMachine.DirectEvaluate;
          FStateMachine.SetCurrentState(PreviousState);
        end;
      end;
  finally
  end;
end;
{ @end $8C8058 }

{ @routine $8C8128 TAIXEditor_SpeedButtonStayOnTopClick }
procedure TAIXEditor.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down and not (fsModal in FormState) then FormStyle := fsStayOnTop
  else FormStyle := fsNormal;
end;
{ @end $8C8128 }

{ @routine $8C8150 TAIXEditor_EditFindStateChange }
procedure TAIXEditor.EditFindStateChange(Sender: TObject);
begin

end;
{ @end $8C8150 }

{ @routine $8C8154 TAIXEditor_ButtonFindNextClick }
procedure TAIXEditor.ButtonFindNextClick(Sender: TObject);
var
  SearchText: AnsiString;
  I: Integer;
  Item: TAIXEditorState;
begin
  SearchText := EditFindState.Text;
  FFindIndex := FFindIndex + 1;
  if (FFindIndex <= 0) or (FFindIndex >= ListBoxStates.Count - 1) then
    FFindIndex := 0;
  for I := FFindIndex to ListBoxStates.Count - 1 do
  begin
    Item := TAIXEditorState(ListBoxStates.Items.Objects[I]);
    if Pos(LowerCase(SearchText), LowerCase(Item.State.FName)) > 0 then
    begin
      FFindIndex := I;
      SetStateIndex(I);
      Exit;
    end;
  end;
  FFindIndex := ListBoxStates.Count - 1;
  if Assigned(Sender) then ButtonFindNextClick(nil);
end;
{ @end $8C8154 }

{ @routine $8C8278 TAIXEditor_ButtonFindPrevClick }
procedure TAIXEditor.ButtonFindPrevClick(Sender: TObject);
var
  SearchText: AnsiString;
  I: Integer;
  Item: TAIXEditorState;
begin
  SearchText := EditFindState.Text;
  FFindIndex := FFindIndex - 1;
  if (FFindIndex <= 0) or (FFindIndex >= ListBoxStates.Count - 1) then
    FFindIndex := ListBoxStates.Count - 1;
  for I := FFindIndex downto 0 do
  begin
    Item := TAIXEditorState(ListBoxStates.Items.Objects[I]);
    if Pos(LowerCase(SearchText), LowerCase(Item.State.FName)) > 0 then
    begin
      FFindIndex := I;
      SetStateIndex(I);
      Exit;
    end;
  end;
  FFindIndex := 0;
  if Assigned(Sender) then ButtonFindPrevClick(nil);
end;
{ @end $8C8278 }

{ @routine $8C8380 TAIXEditor_EditFindStateKeyPress }
procedure TAIXEditor.EditFindStateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    ButtonFindNextClick(Sender);
    EditFindState.SetFocus;
  end;
end;
{ @end $8C8380 }

{ @routine $8C83A0 TAIXEditor_EditUsedFileNameChange }
procedure TAIXEditor.EditUsedFileNameChange(Sender: TObject);
begin
  if (FStateMachine <> nil) and (GetAIXEditorState <> nil) then
  begin
    GetAIXEditorState.State.FUsedFileName := EditUsedFileName.Text;
    GetAIXEditorState.State.FChanged := True;
    if GetAIXEditorState.State.IsUsedFile and FileStreamExists(GetAIXEditorState.State.FUsedFileName) then
      if Application.MessageBox(PChar('Try to load from ' +
        GetAIXEditorState.State.FUsedFileName + ' to state ' + GetAIXEditorState.State.FName +
        ' ?'), 'Used source file', MB_YESNO) = IDYES then
        if GetAIXEditorState.State.ReadUsedFile then
        begin
          GetAIXEditorState.Editor.Lines.Text := GetAIXEditorState.State.FCode.Text;
          GetAIXEditorState.State.FChanged := False;
        end;
    FModified := True;
    UpdateLabels;
  end;
end;
{ @end $8C83A0 }

{ @routine $8C8570 TAIXEditor_CheckBoxUsedFileClick }
procedure TAIXEditor.CheckBoxUsedFileClick(Sender: TObject);
var
  UsedFile: Boolean;
  Index: Integer;
begin
  if FStateMachine <> nil then
  begin
    if ListBoxStates.SelCount = 0 then
    begin
      UsedFile := GetAIXEditorState.State.IsUsedFile;
      if CheckBoxUsedFile.Checked then
        GetAIXEditorState.State.FFlags := GetAIXEditorState.State.FFlags + [scUsedFile]
      else
        GetAIXEditorState.State.FFlags := GetAIXEditorState.State.FFlags - [scUsedFile];
      GetAIXEditorState.State.FChanged := True;
      if GetAIXEditorState.State.IsUsedFile and (GetAIXEditorState.State.IsUsedFile <> UsedFile) and
         FileStreamExists(GetAIXEditorState.State.FUsedFileName) then
        if Application.MessageBox(PChar('Try to load from ' +
          GetAIXEditorState.State.FUsedFileName + ' to state ' + GetAIXEditorState.State.FName +
          ' ?'), 'Used source file', MB_YESNO) = IDYES then
          if GetAIXEditorState.State.ReadUsedFile then
          begin
            GetAIXEditorState.Editor.Lines.Text := GetAIXEditorState.State.FCode.Text;
            GetAIXEditorState.State.FChanged := False;
          end;
      FModified := True;
      UpdateLabels;
    end
    else
      for Index := 0 to ListBoxStates.Count - 1 do
        if ListBoxStates.Selected[Index] then
        begin
          UsedFile := TAIXEditorState(ListBoxStates.Items.Objects[Index]).State.IsUsedFile;
          if CheckBoxUsedFile.Checked then
            TAIXEditorState(ListBoxStates.Items.Objects[Index]).State.FFlags :=
              TAIXEditorState(ListBoxStates.Items.Objects[Index]).State.FFlags + [scUsedFile]
          else
            TAIXEditorState(ListBoxStates.Items.Objects[Index]).State.FFlags :=
              TAIXEditorState(ListBoxStates.Items.Objects[Index]).State.FFlags - [scUsedFile];
          TAIXEditorState(ListBoxStates.Items.Objects[Index]).State.FChanged := True;
          if TAIXEditorState(ListBoxStates.Items.Objects[Index]).State.IsUsedFile and
             (TAIXEditorState(ListBoxStates.Items.Objects[Index]).State.IsUsedFile <> UsedFile) and
             FileStreamExists(TAIXEditorState(ListBoxStates.Items.Objects[Index]).State.FUsedFileName) then
            if Application.MessageBox(PChar('Try to load from ' +
              TAIXEditorState(ListBoxStates.Items.Objects[Index]).State.FUsedFileName + ' to state ' +
              TAIXEditorState(ListBoxStates.Items.Objects[Index]).State.FName + ' ?'),
              'Used source file', MB_YESNO) = IDYES then
              if TAIXEditorState(ListBoxStates.Items.Objects[Index]).State.ReadUsedFile then
              begin
                if (GetAIXEditorState <> nil) and
                   (GetAIXEditorState.State = TAIXEditorState(ListBoxStates.Items.Objects[Index]).State) then
                  GetAIXEditorState.Editor.Lines.Text := GetAIXEditorState.State.FCode.Text;
                TAIXEditorState(ListBoxStates.Items.Objects[Index]).State.FChanged := False;
              end;
          FModified := True;
          UpdateLabels;
        end;
  end;
end;
{ @end $8C8570 }

{ @routine $8C8A30 TAIXEditor_FormDeactivate }
procedure TAIXEditor.FormDeactivate(Sender: TObject);
begin
  DoExit(Self);
end;
{ @end $8C8A30 }

{ @routine $8C8A38 TAIXEditor_FormClose }
procedure TAIXEditor.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DoExit(Self);
end;
{ @end $8C8A38 }

{ @routine $8C8A40 TAIXEditor_DoEnter }
procedure TAIXEditor.DoEnter(Sender: TObject);
begin
  if Assigned(FOnEditorEnter) then FOnEditorEnter(Sender);
end;
{ @end $8C8A40 }

{ @routine $8C8A5C TAIXEditor_DoExit }
procedure TAIXEditor.DoExit(Sender: TObject);
begin
  if Assigned(FOnEditorExit) then FOnEditorExit(Sender);
end;
{ @end $8C8A5C }

{ @routine $8C8A78 TAIXEditor_SetOnEnter }
procedure TAIXEditor.SetOnEnter(Value: TNotifyEvent);
begin
  if not Assigned(Value) then DoExit(Self);
  FOnEditorEnter := Value;
  if Active then DoEnter(Self);
end;
{ @end $8C8A78 }

{ @routine $8C8AB8 TAIXEditor_SetOnExit }
procedure TAIXEditor.SetOnExit(Value: TNotifyEvent);
begin
  if not Assigned(Value) then DoExit(Self);
  FOnEditorExit := Value;
  if not Active then DoExit(Self);
end;
{ @end $8C8AB8 }

{ @routine $8C8AF8 TAIXEditor_LibMenuItemClick }
procedure TAIXEditor.LibMenuItemClick(Sender: TObject);
begin
  if Assigned(FLibrary) then
  begin
    FormStateMachines.SetStateMachineLibrary(FLibrary);
    if (fsModal in FormState) and (Application.MainForm <> Self) then
    begin
      FormStateMachines.Close;
      FormStateMachines.Show;
    end
    else
      FormStateMachines.Show;
  end;
end;
{ @end $8C8AF8 }

{ @routine $8C8B4C TAIXEditor_EditMainMenuItemClick }
procedure TAIXEditor.EditMainMenuItemClick(Sender: TObject);
begin
  if (GetAIXEditorState <> nil) then
  begin
    UndoMenuItem.Enabled := GetAIXEditorState.Editor.CanUndo;
{$IFNDEF LINUX}
    RedoMenuItem.Enabled := GetAIXEditorState.Editor.CanRedo;
    CutMenuItem.Enabled := GetAIXEditorState.Editor.SelAvail;
    CopyMenuItem.Enabled := GetAIXEditorState.Editor.SelAvail;
    PasteMenuItem.Enabled := GetAIXEditorState.Editor.CanPaste;
    DeleteMenuItem.Enabled := GetAIXEditorState.Editor.SelAvail;
{$ENDIF}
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
{ @end $8C8B4C }

{ @routine $8C8C74 TAIXEditor_UndoMenuItemClick }
procedure TAIXEditor.UndoMenuItemClick(Sender: TObject);
begin
  if GetAIXEditorState <> nil then GetAIXEditorState.Editor.Undo;
end;
{ @end $8C8C74 }

{ @routine $8C8C94 TAIXEditor_RedoMenuItemClick }
procedure TAIXEditor.RedoMenuItemClick(Sender: TObject);
begin
  {$IFNDEF LINUX}if GetAIXEditorState <> nil then GetAIXEditorState.Editor.Redo;{$ENDIF}
end;
{ @end $8C8C94 }

{ @routine $8C8CB4 TAIXEditor_CutMenuItemClick }
procedure TAIXEditor.CutMenuItemClick(Sender: TObject);
begin
  if GetAIXEditorState <> nil then GetAIXEditorState.Editor.CutToClipboard;
end;
{ @end $8C8CB4 }

{ @routine $8C8CD4 TAIXEditor_CopyMenuItemClick }
procedure TAIXEditor.CopyMenuItemClick(Sender: TObject);
begin
  if GetAIXEditorState <> nil then GetAIXEditorState.Editor.CopyToClipboard;
end;
{ @end $8C8CD4 }

{ @routine $8C8CF4 TAIXEditor_PasteMenuItemClick }
procedure TAIXEditor.PasteMenuItemClick(Sender: TObject);
begin
  if GetAIXEditorState <> nil then GetAIXEditorState.Editor.PasteFromClipboard;
end;
{ @end $8C8CF4 }

{ @routine $8C8D14 TAIXEditor_DeleteMenuItemClick }
procedure TAIXEditor.DeleteMenuItemClick(Sender: TObject);
begin
  if GetAIXEditorState <> nil then GetAIXEditorState.Editor.ClearSelection;
end;
{ @end $8C8D14 }

{ @routine $8C8D34 TAIXEditor_SelectAllMenuItemClick }
procedure TAIXEditor.SelectAllMenuItemClick(Sender: TObject);
begin
  if GetAIXEditorState <> nil then GetAIXEditorState.Editor.SelectAll;
end;
{ @end $8C8D34 }

{ @routine $8C8D54 TAIXEditor_SpeedButtonRunClick }
procedure TAIXEditor.SpeedButtonRunClick(Sender: TObject);
begin
  RunMenuItemClick(Sender);
end;
{ @end $8C8D54 }

{ @routine $8C8D5C TAIXEditor_SetMode }
procedure TAIXEditor.SetMode(Value: TAIXEditorMode);
begin
  if Value <> FDocumentKind then
  begin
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
    FDocumentKind := Value;
  end;
end;
{ @end $8C8D5C }

{ @routine $8C9268 TAIXEditor_ToolButtonArgumentsClick }
procedure TAIXEditor.ToolButtonArgumentsClick(Sender: TObject);
begin
  ReleaseAIXArgsEditor;
  AIXArgsEditor.SetArguments(FStateMachine.FArgs);
  AIXArgsEditor.Show;
end;
{ @end $8C9268 }

{ @routine $8C9290 TAIXEditor_VariablesMenuItemClick }
procedure TAIXEditor.VariablesMenuItemClick(Sender: TObject);
begin
  ToolButtonVariablesClick(Sender);
end;
{ @end $8C9290 }

{ @routine $8C9298 TAIXEditor_ArgumentsMenuItemClick }
procedure TAIXEditor.ArgumentsMenuItemClick(Sender: TObject);
begin
  ToolButtonArgumentsClick(Sender);
end;
{ @end $8C9298 }

// @unit-initialization $8C92DC
// @unit-finalization $8C92A0
initialization
finalization
  ReleaseAIXEditorList;
  ReleaseAIXEditor;
end.
