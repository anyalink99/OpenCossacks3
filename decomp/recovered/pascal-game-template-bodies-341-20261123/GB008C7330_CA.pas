unit GB008C7330_CA;
{ frmAIXEditor: TAIXEditor.ReplaceDialogReplaceAllStates, the ReplaceDialog handler of "replace in all states": builds
  the SynEdit search options from the dialog, leaves when the find and replace texts are equal (case-sensitively when
  frMatchCase is set), then runs SearchReplace in the editor of every state of the list box and stores the editor text
  back into the state's code.  dcc32 keeps Self.ReplaceDialog in edi for the WholeWord test and the FindText reads. }
interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Menus, ActnList, ImgList,
  ExtCtrls, StdCtrls, ComCtrls, ToolWin, Buttons, SynEditTypes, SynEditMiscClasses, SynHighlighterPas,
  SynEditSearch, SynEdit;
type
  { SynEdit.pas: the event parameter types of the editor handlers }
  TSynStatusChange = (scAll, scCaretX, scCaretY, scLeftChar, scTopLine,
    scInsertMode, scModified, scSelection, scReadOnly);
  TSynStatusChanges = set of TSynStatusChange;
  TSynReplaceAction = (raCancel, raSkip, raReplace, raReplaceAll);

  { _Unit323: the AIX script, a list of states }
  TAIXScript = class(TObject)
  public
    function dep_00863B54: Integer;   // Count: FStates.Count
    procedure dep_00863EAC(Index1, Index2: Integer);   // Exchange: FStates.Exchange
  end;

  { OSWPersistentClasses.TPersistentObjectList (VMT 0x89D228, size 0x1C) }
  TPersistentObjectList = class(TPersistent)
  public
    constructor Create;   // 0x89DD0C
  end;

  { _Unit323.TXBaseState (VMT 0x862548, size 0x20) / TXDWSState (VMT 0x862630, size 0x30): a script state }
  TXBaseState = class(TObject)
  private
    F4: Integer;
    FName: string;                    // 08
    FDescription: string;             // 0C
    F10: Integer;
    F14: string;                      // 14
    F18: Boolean;                     // 18
    F1C: Integer;
  end;
  TXDWSState = class(TXBaseState)
  private
    FCode: TStrings;                  // 20
    F24: Integer;
    FBreakpoints: TObject;            // 28 (TXBreakpoints)
    F2C: Integer;
  public
    property Code: TStrings read FCode;
  end;

  { frmAIXEditor.TAIXEditorState (VMT 0x8C2548, size 0x0C): the list box object of a state, Create 0x8C3DF4 }
  TAIXEditorState = class(TObject)
  private
    FState: TXDWSState;               // 04
    FEditor: TSynEdit;                // 08 (freed by Destroy 0x8C3E38)
  public
    property State: TXDWSState read FState;
    property Editor: TSynEdit read FEditor;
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
    procedure OnSetText(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure SynEditKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG: TColor);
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
    procedure SynEditorReplaceText(Sender: TObject; const ASearch, AReplace: string; Line, Column: Integer; var Action: TSynReplaceAction);
    procedure SynEditGutterClick(Sender: TObject; Button: TMouseButton; X, Y, Line: Integer; Mark: TSynEditMark);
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
    F4EC: Boolean;
    F4F0: TNotifyEvent;
    F4F8: TNotifyEvent;
    FModified: Boolean;
    F501: Boolean;
    FScript: TAIXScript;
    F508: Integer;
    F50C: Integer;
    F510: Integer;
    F514: Integer;
    F518: Integer;
    F51C: Integer;
    F520: Integer;
    FHighlighter: TSynPasSyn;
    F528: Integer;
    FSearch: TSynEditSearch;
    F530: TPersistentObjectList;
    procedure dep_008C3EF0;   // UpdateCaption
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  end;

implementation

function TAIXScript.dep_00863B54: Integer; begin Result := 0; end;
procedure TAIXScript.dep_00863EAC(Index1, Index2: Integer); begin end;
constructor TPersistentObjectList.Create; begin end;
constructor TAIXEditor.Create(AOwner: TComponent); begin end;
destructor TAIXEditor.Destroy; begin end;
procedure TAIXEditor.dep_008C3EF0; begin end;
procedure TAIXEditor.AboutMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.FormCreate(Sender: TObject); begin end;
procedure TAIXEditor.FormCloseQuery(Sender: TObject; var CanClose: Boolean); begin end;
procedure TAIXEditor.ACNewExecute(Sender: TObject); begin end;
procedure TAIXEditor.ACOpenExecute(Sender: TObject); begin end;
procedure TAIXEditor.ACSaveExecute(Sender: TObject); begin end;
procedure TAIXEditor.ACExitExecute(Sender: TObject); begin end;
procedure TAIXEditor.ACSaveAsExecute(Sender: TObject); begin end;
procedure TAIXEditor.ACAddStateExecute(Sender: TObject); begin end;
procedure TAIXEditor.ACDelStateExecute(Sender: TObject); begin end;
procedure TAIXEditor.EDNameChange(Sender: TObject); begin end;
procedure TAIXEditor.MEDescriptionChange(Sender: TObject); begin end;
procedure TAIXEditor.ACCompileScriptExecute(Sender: TObject); begin end;
procedure TAIXEditor.ACUpExecute(Sender: TObject); begin end;
procedure TAIXEditor.ToolButtonVariablesClick(Sender: TObject); begin end;
procedure TAIXEditor.SynEditKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); begin end;
procedure TAIXEditor.SynEditKeyPress(Sender: TObject; var Key: Char); begin end;
procedure TAIXEditor.lbErrorsDblClick(Sender: TObject); begin end;
procedure TAIXEditor.OnSetText(Sender: TObject); begin end;
procedure TAIXEditor.FormActivate(Sender: TObject); begin end;
procedure TAIXEditor.SynEditKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); begin end;
procedure TAIXEditor.SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG: TColor); begin end;
procedure TAIXEditor.SynEditStatusChange(Sender: TObject; Changes: TSynStatusChanges); begin end;
procedure TAIXEditor.SearchMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.FindDialogFind(Sender: TObject); begin end;
procedure TAIXEditor.ToolButtonAutoFormatClick(Sender: TObject); begin end;
procedure TAIXEditor.ListBoxStatesClick(Sender: TObject); begin end;
procedure TAIXEditor.PrevStateMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.NextStateMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.CompileScriptAllMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.lbErrorsDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState); begin end;
procedure TAIXEditor.SearchAllStatesMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.FindDialogFindInAllScripts(Sender: TObject); begin end;
procedure TAIXEditor.CheckBoxScenarioRecordClick(Sender: TObject); begin end;
procedure TAIXEditor.CheckBoxDebuggerClick(Sender: TObject); begin end;
procedure TAIXEditor.RemoveBPSelectedStateMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.DisableDebuggingAllStatesMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.RemoveBPAllStatesMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.ReplaceDialogReplaceAllStates(Sender: TObject);
var
  I: Integer;
  SearchOptions: TSynSearchOptions;
  MatchCase: Boolean;
begin
  F501 := False;
  SearchOptions := [ssoReplaceAll];
  if frWholeWord in ReplaceDialog.Options then
    SearchOptions := SearchOptions + [ssoWholeWord];
  MatchCase := frMatchCase in ReplaceDialog.Options;
  if MatchCase then
    SearchOptions := SearchOptions + [ssoMatchCase];
  case frMatchCase in ReplaceDialog.Options of
    True: ;  { empty branch kept for byte identity }
  end;
  if MatchCase then
  begin
    if ReplaceDialog.FindText = ReplaceDialog.ReplaceText then Exit;
  end
  else if SameText(ReplaceDialog.FindText, ReplaceDialog.ReplaceText) then Exit;
  for I := 0 to ListBoxStates.Count - 1 do
  begin
    with TAIXEditorState(ListBoxStates.Items.Objects[I]) do
    begin
      Editor.CaretX := 0;
      Editor.CaretY := 0;
      Editor.OnReplaceText := nil;
      Editor.SearchReplace(ReplaceDialog.FindText, ReplaceDialog.ReplaceText, SearchOptions);
      State.Code.Text := Editor.Lines.Text;
    end;
  end;
  ReplaceDialog.CloseDialog;
end;
procedure TAIXEditor.ReplaceMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.ReplaceAllStatesMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.ReplaceDialogReplace(Sender: TObject); begin end;
procedure TAIXEditor.FindNextMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.SynEditOnChange(Sender: TObject); begin end;
procedure TAIXEditor.SynEditorReplaceText(Sender: TObject; const ASearch, AReplace: string; Line, Column: Integer; var Action: TSynReplaceAction); begin end;
procedure TAIXEditor.SynEditGutterClick(Sender: TObject; Button: TMouseButton; X, Y, Line: Integer; Mark: TSynEditMark); begin end;
procedure TAIXEditor.CheckBoxLanServerRecordClick(Sender: TObject); begin end;
procedure TAIXEditor.CheckBoxLanClientRecordClick(Sender: TObject); begin end;
procedure TAIXEditor.CheckBoxLanClientExecuteClick(Sender: TObject); begin end;
procedure TAIXEditor.NextMessageMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.CompileAndRunMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.PrevMessageMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.SpeedButtonStayOnTopClick(Sender: TObject); begin end;
procedure TAIXEditor.EditFindStateChange(Sender: TObject); begin end;
procedure TAIXEditor.ButtonFindNextClick(Sender: TObject); begin end;
procedure TAIXEditor.ButtonFindPrevClick(Sender: TObject); begin end;
procedure TAIXEditor.EditFindStateKeyPress(Sender: TObject; var Key: Char); begin end;
procedure TAIXEditor.EditUsedFileNameChange(Sender: TObject); begin end;
procedure TAIXEditor.CheckBoxUsedFileClick(Sender: TObject); begin end;
procedure TAIXEditor.FormDeactivate(Sender: TObject); begin end;
procedure TAIXEditor.FormClose(Sender: TObject; var Action: TCloseAction); begin end;
procedure TAIXEditor.RunMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.LibMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.EditMainMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.UndoMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.RedoMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.CutMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.CopyMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.PasteMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.DeleteMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.SelectAllMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.SpeedButtonRunClick(Sender: TObject); begin end;
procedure TAIXEditor.ToolButtonArgumentsClick(Sender: TObject); begin end;
procedure TAIXEditor.VariablesMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.ArgumentsMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.CheckBoxRangeCheckingClick(Sender: TObject); begin end;

procedure TAIXEditor.ACDownExecute(Sender: TObject); begin end;

end.
