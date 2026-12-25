unit frmAIXEditor;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

constructor TAIXEditorState.Create(AState: TXDWSState); {@00656650}
begin
end;

destructor TAIXEditorState.Destroy; {@00656694}
begin
end;

procedure TAIXEditor.AboutMenuItemClick(Sender: TObject); {@00657250}
begin
end;

procedure TAIXEditor.FormCreate(Sender: TObject); {@00656908}
begin
end;

procedure TAIXEditor.FormCloseQuery(Sender: TObject; var CanClose: Boolean); {@00656994}
begin
end;

procedure TAIXEditor.ACNewExecute(Sender: TObject); {@00657280}
begin
end;

procedure TAIXEditor.ACOpenExecute(Sender: TObject); {@00657288}
begin
end;

procedure TAIXEditor.ACSaveExecute(Sender: TObject); {@00657290}
begin
end;

procedure TAIXEditor.ACExitExecute(Sender: TObject); {@00657298}
begin
end;

procedure TAIXEditor.ACSaveAsExecute(Sender: TObject); {@006572A0}
begin
end;

procedure TAIXEditor.ACAddStateExecute(Sender: TObject); {@006572A8}
begin
end;

procedure TAIXEditor.ACDelStateExecute(Sender: TObject); {@00657324}
begin
end;

procedure TAIXEditor.EDNameChange(Sender: TObject); {@00657584}
begin
end;

procedure TAIXEditor.MEDescriptionChange(Sender: TObject); {@006577A8}
begin
end;

procedure TAIXEditor.ACCompileScriptExecute(Sender: TObject); {@00657828}
begin
end;

procedure TAIXEditor.ACUpExecute(Sender: TObject); {@0065743C}
begin
end;

procedure TAIXEditor.ACDownExecute(Sender: TObject); {@006574D8}
begin
end;

procedure TAIXEditor.ToolButtonVariablesClick(Sender: TObject); {@00657E4C}
begin
end;

procedure TAIXEditor.SynEditKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); {@00657FEC}
begin
end;

procedure TAIXEditor.SynEditKeyPress(Sender: TObject; var Key: Char); {@00658140}
begin
end;

procedure TAIXEditor.lbErrorsDblClick(Sender: TObject); {@0065815C}
begin
end;

procedure TAIXEditor.OnSetText(Text, Hint: string); {@00658478}
begin
end;

procedure TAIXEditor.FormActivate(Sender: TObject); {@00658500}
begin
end;

procedure TAIXEditor.SynEditKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); {@00658518}
begin
end;

procedure TAIXEditor.SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG: TColor); {@0065A0D0}
begin
end;

procedure TAIXEditor.SynEditStatusChange(Sender: TObject; Changes: TSynStatusChanges); {@0065A120}
begin
end;

procedure TAIXEditor.SearchMenuItemClick(Sender: TObject); {@00658808}
begin
end;

procedure TAIXEditor.FindDialogFind(Sender: TObject); {@00658A88}
begin
end;

procedure TAIXEditor.ToolButtonAutoFormatClick(Sender: TObject); {@00658CF4}
begin
end;

procedure TAIXEditor.ListBoxStatesClick(Sender: TObject); {@00659110}
begin
end;

procedure TAIXEditor.PrevStateMenuItemClick(Sender: TObject); {@006596B8}
begin
end;

procedure TAIXEditor.NextStateMenuItemClick(Sender: TObject); {@00659750}
begin
end;

procedure TAIXEditor.CompileScriptAllMenuItemClick(Sender: TObject); {@00657ABC}
begin
end;

procedure TAIXEditor.lbErrorsDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState); {@00657D68}
begin
end;

procedure TAIXEditor.SearchAllStatesMenuItemClick(Sender: TObject); {@00658840}
begin
end;

procedure TAIXEditor.FindDialogFindInAllScripts(Sender: TObject); {@00658878}
begin
end;

procedure TAIXEditor.CheckBoxScenarioRecordClick(Sender: TObject); {@0065763C}
begin
end;

procedure TAIXEditor.CheckBoxDebuggerClick(Sender: TObject); {@00659970}
begin
end;

procedure TAIXEditor.RemoveBPSelectedStateMenuItemClick(Sender: TObject); {@00659AC8}
begin
end;

procedure TAIXEditor.DisableDebuggingAllStatesMenuItemClick(Sender: TObject); {@00659AFC}
begin
end;

procedure TAIXEditor.RemoveBPAllStatesMenuItemClick(Sender: TObject); {@00659B40}
begin
end;

procedure TAIXEditor.ReplaceDialogReplaceAllStates(Sender: TObject); {@00659B8C}
begin
end;

procedure TAIXEditor.ReplaceMenuItemClick(Sender: TObject); {@00659EC8}
begin
end;

procedure TAIXEditor.ReplaceAllStatesMenuItemClick(Sender: TObject); {@00659F1C}
begin
end;

procedure TAIXEditor.ReplaceDialogReplace(Sender: TObject); {@00659D54}
begin
end;

procedure TAIXEditor.FindNextMenuItemClick(Sender: TObject); {@00659F6C}
begin
end;

procedure TAIXEditor.SynEditOnChange(Sender: TObject); {@00659FF0}
begin
end;

procedure TAIXEditor.SynEditorReplaceText(Sender: TObject; const ASearch, AReplace: string; Line, Column: Integer; var Action: TSynReplaceAction); {@0065A064}
begin
end;

procedure TAIXEditor.SynEditGutterClick(Sender: TObject; Button: TMouseButton; X, Y, Line: Integer; Mark: TSynEditMark); {@0065A194}
begin
end;

procedure TAIXEditor.CheckBoxLanServerRecordClick(Sender: TObject); {@0065A2D8}
begin
end;

procedure TAIXEditor.CheckBoxLanClientRecordClick(Sender: TObject); {@0065A444}
begin
end;

procedure TAIXEditor.CheckBoxLanClientExecuteClick(Sender: TObject); {@0065A5B0}
begin
end;

procedure TAIXEditor.NextMessageMenuItemClick(Sender: TObject); {@0065A71C}
begin
end;

procedure TAIXEditor.CompileAndRunMenuItemClick(Sender: TObject); {@0065A808}
begin
end;

procedure TAIXEditor.PrevMessageMenuItemClick(Sender: TObject); {@0065A794}
begin
end;

procedure TAIXEditor.SpeedButtonStayOnTopClick(Sender: TObject); {@0065A984}
begin
end;

procedure TAIXEditor.EditFindStateChange(Sender: TObject); {@0065A9AC}
begin
end;

procedure TAIXEditor.ButtonFindNextClick(Sender: TObject); {@0065A9B0}
begin
end;

procedure TAIXEditor.ButtonFindPrevClick(Sender: TObject); {@0065AAD4}
begin
end;

procedure TAIXEditor.EditFindStateKeyPress(Sender: TObject; var Key: Char); {@0065ABDC}
begin
end;

procedure TAIXEditor.EditUsedFileNameChange(Sender: TObject); {@0065ABFC}
begin
end;

procedure TAIXEditor.CheckBoxUsedFileClick(Sender: TObject); {@0065ADCC}
begin
end;

procedure TAIXEditor.FormDeactivate(Sender: TObject); {@0065B28C}
begin
end;

procedure TAIXEditor.FormClose(Sender: TObject; var Action: TCloseAction); {@0065B294}
begin
end;

procedure TAIXEditor.RunMenuItemClick(Sender: TObject); {@0065A8B4}
begin
end;

procedure TAIXEditor.LibMenuItemClick(Sender: TObject); {@0065B354}
begin
end;

procedure TAIXEditor.EditMainMenuItemClick(Sender: TObject); {@0065B3A8}
begin
end;

procedure TAIXEditor.UndoMenuItemClick(Sender: TObject); {@0065B4D0}
begin
end;

procedure TAIXEditor.RedoMenuItemClick(Sender: TObject); {@0065B4F0}
begin
end;

procedure TAIXEditor.CutMenuItemClick(Sender: TObject); {@0065B510}
begin
end;

procedure TAIXEditor.CopyMenuItemClick(Sender: TObject); {@0065B530}
begin
end;

procedure TAIXEditor.PasteMenuItemClick(Sender: TObject); {@0065B550}
begin
end;

procedure TAIXEditor.DeleteMenuItemClick(Sender: TObject); {@0065B570}
begin
end;

procedure TAIXEditor.SelectAllMenuItemClick(Sender: TObject); {@0065B590}
begin
end;

procedure TAIXEditor.SpeedButtonRunClick(Sender: TObject); {@0065B5B0}
begin
end;

procedure TAIXEditor.ToolButtonArgumentsClick(Sender: TObject); {@0065BAC4}
begin
end;

procedure TAIXEditor.VariablesMenuItemClick(Sender: TObject); {@0065BAEC}
begin
end;

procedure TAIXEditor.ArgumentsMenuItemClick(Sender: TObject); {@0065BAF4}
begin
end;

procedure TAIXEditor.CheckBoxRangeCheckingClick(Sender: TObject); {@00659A1C}
begin
end;

procedure TAIXEditor.AddStateToList(State: TXDWSState); {@00659800}
begin
end;

procedure TAIXEditor.DoOnCreateNewStatesList; {@00656CBC}
begin
end;

function TAIXEditor.GetAIXEditorState: TAIXEditorState; {@00659934}
begin
end;

function TAIXEditor.GetSelectedText(Select: Boolean): string; {@00658598}
begin
end;

procedure TAIXEditor.SetMode(Value: TAIXEditorMode); {@0065B5B8}
begin
end;

procedure TAIXEditor.SetOnEnter(const Value: TNotifyEvent); {@0065B2D4}
begin
end;

procedure TAIXEditor.SetOnExit(const Value: TNotifyEvent); {@0065B314}
begin
end;

procedure TAIXEditor.SetStateMachine(Value: TXStateMachine); {@006567D4}
begin
end;

procedure TAIXEditor.UpdateCaptionBar; {@00657180}
begin
end;

procedure TAIXEditor.UpdateLabels; {@0065674C}
begin
end;

constructor TAIXEditor.Create(AOwner: TComponent); {@00657E74}
begin
end;

destructor TAIXEditor.Destroy; {@00657FA0}
begin
end;

procedure TAIXEditor.DoEnter(Sender: TObject); {@0065B29C}
begin
end;

procedure TAIXEditor.DoExit(Sender: TObject); {@0065B2B8}
begin
end;

procedure TAIXEditor.DoNew; {@00656B5C}
begin
end;

procedure TAIXEditor.DoOpen; {@00656C28}
begin
end;

procedure TAIXEditor.DoOpenFile(const FileName: string); {@00656DB4}
begin
end;

procedure TAIXEditor.DoSave; {@00656F30}
begin
end;

procedure TAIXEditor.DoSaveAs; {@006570B4}
begin
end;

procedure TAIXEditor.SetStateIndex(Index: Integer); {@006566C4}
begin
end;

procedure AIXEditorShowModal; {@006561EC}
begin
end;

function AIXEditor: TAIXEditor; {@0065622C}
begin
end;

procedure ReleaseAIXEditor; {@00656250}
begin
end;

procedure SetAIXEditor(Editor: TAIXEditor); {@0065626C}
begin
end;

procedure CloseAIXEditor(Editor: TAIXEditor); {@006562AC}
begin
end;

function AIXEditorList: TPersistentObjectList; {@006562F4}
begin
end;

function GetAIXEditorList(StateMachine: TXStateMachine; StateMachineLibrary: TXStateMachineLibrary): TAIXEditor; {@00656314}
begin
end;

function GetOrAddAIXEditorList(StateMachine: TXStateMachine; StateMachineLibrary: TXStateMachineLibrary): TAIXEditor; {@00656374}
begin
end;

procedure CloseAIXEditorList(Editor: TAIXEditor); {@00656468}
begin
end;

procedure CloseModalAIXEditorList(Editor: TAIXEditor); {@00656530}
begin
end;

procedure ReleaseAIXEditorList; {@0065661C}
begin
end;

end.
