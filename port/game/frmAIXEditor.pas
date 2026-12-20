unit frmAIXEditor;
{$I oc3.inc}

{ The AIX script editor form. Layout: published components in field-table order (native offsets +2F8..+4E8),
  then the private state (+4EC..+530). The form layout is in frmAIXEditor.lfm (published event names kept).
  Routines marked "PORT: not yet ported" still need their body from the bundle/disassembly. }

interface

uses Windows, Classes, SysUtils, Types, Graphics, Controls, Forms, StdCtrls, ExtCtrls, Buttons, Menus, ActnList,
  ImgList, Dialogs, ComCtrls, SynEdit, SynEditTypes, SynEditMarks, SynHighlighterPas, SynEditSearch,
  OSWPersistentClasses;

type
  TAIXEditorEvent = procedure of object;

  { one editor page per state (native 0x8C3DF4) }
  TAIXEditorState = class(TObject)
  public
    FState: TObject;                             { 04 }
    FEditor: TSynEdit;                           { 08 }
    constructor Create(AState: TObject);
    destructor Destroy; override;
  end;

  TAIXEditor = class(TForm)
    MainMenu: TMainMenu;                         { 2F8 }
    ActionList: TActionList;                     { 2FC }
    ImageList: TImageList;                       { 300 }
    ACNew: TAction;                              { 308 }
    ACOpen: TAction;                             { 30C }
    ACSave: TAction;                             { 310 }
    NewMenuItem: TMenuItem;                      { 314 }
    N1MenuItem: TMenuItem;                       { 318 }
    OpenMenuItem: TMenuItem;                     { 31C }
    SaveMenuItem: TMenuItem;                     { 320 }
    ACExit: TAction;                             { 324 }
    N2MenuItem: TMenuItem;                       { 328 }
    ExitMenuItem: TMenuItem;                     { 32C }
    Splitter: TSplitter;                         { 330 }
    LabelSpace: TLabel;                          { 334 }
    HelpMenuItem: TMenuItem;                     { 338 }
    AboutMenuItem: TMenuItem;                    { 33C }
    SaveAsMenuItem: TMenuItem;                   { 340 }
    ACSaveAs: TAction;                           { 344 }
    SaveDialog: TSaveDialog;                     { 348 }
    OpenDialog: TOpenDialog;                     { 34C }
    ACAddState: TAction;                         { 350 }
    ACDelState: TAction;                         { 354 }
    PARight: TPanel;                             { 358 }
    PAState: TPanel;                             { 35C }
    StatesMenuItem: TMenuItem;                   { 360 }
    AddStateMenuItem: TMenuItem;                 { 364 }
    DelStateMenuItem: TMenuItem;                 { 368 }
    ACCompileScript: TAction;                    { 36C }
    N3MenuItem: TMenuItem;                       { 370 }
    CompileScriptMenuItem: TMenuItem;            { 374 }
    ACUp: TAction;                               { 378 }
    ACDown: TAction;                             { 37C }
    PopupMenu: TPopupMenu;                       { 380 }
    MoveUpPopupMenu: TMenuItem;                  { 384 }
    MoveDownPopupMenu: TMenuItem;                { 388 }
    DelStatePopupMenu: TMenuItem;                { 38C }
    AddStatePopupMenu: TMenuItem;                { 390 }
    N4PopupMenu: TMenuItem;                      { 394 }
    CompileScriptPopupMenu: TMenuItem;           { 398 }
    Panel1: TPanel;                              { 39C }
    Panel2: TPanel;                              { 3A0 }
    LabelDescription: TLabel;                    { 3A4 }
    MEDescription: TMemo;                        { 3A8 }
    LabelCode: TLabel;                           { 3AC }
    PanelEditor: TPanel;                         { 3B0 }
    lbErrors: TListBox;                          { 3B4 }
    Splitter1: TSplitter;                        { 3B8 }
    LabelHint: TLabel;                           { 3BC }
    EditMainMenuItem: TMenuItem;                 { 3C0 }
    SearchMenuItem: TMenuItem;                   { 3C4 }
    ListBoxStates: TListBox;                     { 3CC }
    N6MenuItem: TMenuItem;                       { 3D0 }
    PrevStateMenuItem: TMenuItem;                { 3D4 }
    NextStateMenuItem: TMenuItem;                { 3D8 }
    CompileScriptAllMenuItem: TMenuItem;         { 3DC }
    SearchAllStatesMenuItem: TMenuItem;          { 3E0 }
    N7MenuItem: TMenuItem;                       { 3E4 }
    AutoFormatMenuItem: TMenuItem;               { 3E8 }
    LabelName: TLabel;                           { 3EC }
    EDName: TEdit;                               { 3F0 }
    CheckBoxScenarioRecord: TCheckBox;           { 3F4 }
    CheckBoxDebugger: TCheckBox;                 { 3F8 }
    N4MenuItem: TMenuItem;                       { 3FC }
    RemoveBPSelectedStateMenuItem: TMenuItem;    { 400 }
    RemoveBPAllStatesMenuItem: TMenuItem;        { 404 }
    DisableDebuggingAllStatesMenuItem: TMenuItem; { 408 }
    ReplaceDialog: TReplaceDialog;               { 40C }
    ReplaceMenuItem: TMenuItem;                  { 410 }
    ReplaceAllStatesMenuItem: TMenuItem;         { 414 }
    N10MenuItem: TMenuItem;                      { 418 }
    CheckBoxLanServerRecord: TCheckBox;          { 420 }
    CheckBoxLanClientRecord: TCheckBox;          { 424 }
    CheckBoxLanClientExecute: TCheckBox;         { 428 }
    N11MenuItem: TMenuItem;                      { 42C }
    NextMessageMenuItem: TMenuItem;              { 430 }
    N13MenuItem: TMenuItem;                      { 434 }
    CompileAndRunMenuItem: TMenuItem;            { 438 }
    PrevMessageMenuItem: TMenuItem;              { 43C }
    SpeedButtonStayOnTop: TSpeedButton;          { 440 }
    ToolBar: TToolBar;                           { 444 }
    ToolButtonNew: TToolButton;                  { 448 }
    ToolButtonSplit1: TToolButton;               { 44C }
    ToolButtonOpen: TToolButton;                 { 450 }
    ToolButtonSave: TToolButton;                 { 454 }
    ToolButtonSplit2: TToolButton;               { 458 }
    ToolButtonAddState: TToolButton;             { 45C }
    ToolButtonDelState: TToolButton;             { 460 }
    ToolButtonCompile: TToolButton;              { 464 }
    ToolButtonSplit3: TToolButton;               { 468 }
    ToolButtonUp: TToolButton;                   { 46C }
    ToolButtonDown: TToolButton;                 { 470 }
    ToolButtonSplit4: TToolButton;               { 474 }
    ToolButtonVariables: TToolButton;            { 478 }
    ToolButtonArguments: TToolButton;            { 47C }
    ToolButtonSplit5: TToolButton;               { 480 }
    ToolButtonSplit6: TToolButton;               { 484 }
    EditFindState: TEdit;                        { 488 }
    ButtonFindNext: TButton;                     { 48C }
    ButtonFindPrev: TButton;                     { 490 }
    EditUsedFileName: TEdit;                     { 494 }
    LabelUsedFileName: TLabel;                   { 498 }
    CheckBoxUsedFile: TCheckBox;                 { 49C }
    LabelCodeChanged: TLabel;                    { 4A0 }
    LabelChanged: TLabel;                        { 4A4 }
    RunMenuItem: TMenuItem;                      { 4A8 }
    N4MenuIterm: TMenuItem;                      { 4AC }
    LibMenuItem: TMenuItem;                      { 4B0 }
    N9MenuItem: TMenuItem;                       { 4B4 }
    UndoMenuItem: TMenuItem;                     { 4B8 }
    RedoMenuItem: TMenuItem;                     { 4BC }
    N8MenuItem: TMenuItem;                       { 4C0 }
    CutMenuItem: TMenuItem;                      { 4C4 }
    CopyMenuItem: TMenuItem;                     { 4C8 }
    PasteMenuItem: TMenuItem;                    { 4CC }
    DeleteMenuItem: TMenuItem;                   { 4D0 }
    SelectAllMenuItem: TMenuItem;                { 4D4 }
    SpeedButtonRun: TSpeedButton;                { 4D8 }
    N14MenuItem: TMenuItem;                      { 4DC }
    VariablesMenuItem: TMenuItem;                { 4E0 }
    ArgumentsMenuItem: TMenuItem;                { 4E4 }
    CheckBoxRangeChecking: TCheckBox;            { 4E8 }
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure ToolButtonVariablesClick(Sender: TObject);
    procedure ToolButtonArgumentsClick(Sender: TObject);
    procedure SpeedButtonRunClick(Sender: TObject);
    procedure EditFindStateChange(Sender: TObject);
    procedure EditFindStateKeyPress(Sender: TObject; var Key: Char);
    procedure ButtonFindNextClick(Sender: TObject);
    procedure ButtonFindPrevClick(Sender: TObject);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
    procedure MEDescriptionChange(Sender: TObject);
    procedure EDNameChange(Sender: TObject);
    procedure CheckBoxScenarioRecordClick(Sender: TObject);
    procedure CheckBoxDebuggerClick(Sender: TObject);
    procedure CheckBoxLanServerRecordClick(Sender: TObject);
    procedure CheckBoxLanClientRecordClick(Sender: TObject);
    procedure CheckBoxLanClientExecuteClick(Sender: TObject);
    procedure EditUsedFileNameChange(Sender: TObject);
    procedure CheckBoxUsedFileClick(Sender: TObject);
    procedure CheckBoxRangeCheckingClick(Sender: TObject);
    procedure lbErrorsDblClick(Sender: TObject);
    procedure lbErrorsDrawItem(Control: TWinControl; Index: Integer; ARect: TRect; State: TOwnerDrawState);
    procedure ListBoxStatesClick(Sender: TObject);
    procedure LibMenuItemClick(Sender: TObject);
    procedure EditMainMenuItemClick(Sender: TObject);
    procedure SearchMenuItemClick(Sender: TObject);
    procedure SearchAllStatesMenuItemClick(Sender: TObject);
    procedure FindNextMenuItemClick(Sender: TObject);
    procedure UndoMenuItemClick(Sender: TObject);
    procedure RedoMenuItemClick(Sender: TObject);
    procedure CutMenuItemClick(Sender: TObject);
    procedure CopyMenuItemClick(Sender: TObject);
    procedure PasteMenuItemClick(Sender: TObject);
    procedure DeleteMenuItemClick(Sender: TObject);
    procedure SelectAllMenuItemClick(Sender: TObject);
    procedure ReplaceMenuItemClick(Sender: TObject);
    procedure ReplaceAllStatesMenuItemClick(Sender: TObject);
    procedure PrevStateMenuItemClick(Sender: TObject);
    procedure NextStateMenuItemClick(Sender: TObject);
    procedure ToolButtonAutoFormatClick(Sender: TObject);
    procedure NextMessageMenuItemClick(Sender: TObject);
    procedure PrevMessageMenuItemClick(Sender: TObject);
    procedure CompileScriptAllMenuItemClick(Sender: TObject);
    procedure RemoveBPSelectedStateMenuItemClick(Sender: TObject);
    procedure RemoveBPAllStatesMenuItemClick(Sender: TObject);
    procedure DisableDebuggingAllStatesMenuItemClick(Sender: TObject);
    procedure VariablesMenuItemClick(Sender: TObject);
    procedure ArgumentsMenuItemClick(Sender: TObject);
    procedure RunMenuItemClick(Sender: TObject);
    procedure CompileAndRunMenuItemClick(Sender: TObject);
    procedure AboutMenuItemClick(Sender: TObject);
    procedure ACNewExecute(Sender: TObject);
    procedure ACOpenExecute(Sender: TObject);
    procedure ACSaveExecute(Sender: TObject);
    procedure ACExitExecute(Sender: TObject);
    procedure ACSaveAsExecute(Sender: TObject);
    procedure ACAddStateExecute(Sender: TObject);
    procedure ACDelStateExecute(Sender: TObject);
    procedure ACCompileScriptExecute(Sender: TObject);
    procedure ACUpExecute(Sender: TObject);
    procedure ACDownExecute(Sender: TObject);
    procedure FindDialogFindInAllScripts(Sender: TObject);
    procedure ReplaceDialogReplace(Sender: TObject);
    procedure FindDialogFind(Sender: TObject);
    procedure ReplaceDialogReplaceAllStates(Sender: TObject);
    procedure OnSetText(Sender: TObject);
    procedure SynEditGutterClick(Sender: TObject; X, Y, Line: Integer; Mark: TSynEditMark);
    procedure SynEditKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SynEditKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SynEditKeyPress(Sender: TObject; var Key: Char);
    procedure SynEditOnChange(Sender: TObject);
    procedure SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG: TColor);
    procedure SynEditStatusChange(Sender: TObject; Changes: TSynStatusChanges);
    procedure SynEditorReplaceText(Sender: TObject; const ASearch, AReplace: string; Line, Column: Integer; var ReplaceAction: TSynReplaceAction);
  private
    FileMenuItem: TMenuItem;                     { 304 }
    FindDialog: TFindDialog;                     { 3C8 }
    FindNextMenuItem: TMenuItem;                 { 41C }
    FDebugMode: Boolean;                         { 4EC }
    FOnEditorDeactivate: TAIXEditorEvent;        { 4F0 }
    FOnEditorActivate: TAIXEditorEvent;          { 4F8 }
    FCodeChanged: Boolean;                       { 500 }
    FReplaceInCurrentState: Boolean;             { 501 }
    FStateMachine: TObject;                      { 504 }
    FFindIndex: Integer;                         { 508 }
    FLastStateIndex: Integer;                    { 50C }
    FStateMachines: TObject;                     { 510 }
    FStateMachineName: String;                   { 514 }
    FLastStateMachineName: String;               { 518 }
    FLastStateName: String;                      { 51C }
    FFieldsText: String;                         { 520 }
    FHighlighter: TSynPasSyn;                     { 524 TSynPasSyn }
    FUnknown528: Integer;                        { 528 }
    FSearchEngine: TSynEditSearch;                 { 52C TSynEditSearch }
    FStates: TPersistentObjectList;              { 530 }
    procedure Sub_008C4300;                      { new }
    procedure Sub_008C43CC;                      { open }
    procedure Sub_008C46D4;                      { save }
    procedure Sub_008C4858;                      { save as }
    procedure Sub_008C8A40;                      { fire OnEditorActivate }
    procedure Sub_008C8A5C;                      { fire OnEditorDeactivate }
  public
    constructor Create(AOwner: TComponent); override;   { 0x8C5618 }
    destructor Destroy; override;                       { 0x8C5744 }
    function Sub_008C70D8: TAIXEditorState;             { state of the selected list item }
    procedure Sub_008C8A78(Value: TAIXEditorEvent);     { set OnEditorActivate }
    procedure Sub_008C8AB8(Value: TAIXEditorEvent);     { set OnEditorDeactivate }
  end;

implementation

{$R *.lfm}

uses frmScriptFieldsList, frmAIXVarsEditor, XStateMachine;

{ TAIXEditorState }

constructor TAIXEditorState.Create(AState: TObject);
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

constructor TAIXEditor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  frmScriptFieldsList.Sub_0089FA2C;
  FDebugMode := False;
  FStates := TPersistentObjectList.Create;
  FUnknown528 := 0;
  FHighlighter := TSynPasSyn.Create(Self);
  FHighlighter.CommentAttri.Foreground := clGreen;
  FHighlighter.KeyAttri.Foreground := clMaroon;
  FHighlighter.KeyAttri.Style := [fsBold];
  FHighlighter.NumberAttri.Foreground := clMaroon;
  FHighlighter.NumberAttri.Style := [fsBold];
  FHighlighter.StringAttri.Foreground := clNavy;
  FHighlighter.StringAttri.Style := [fsBold];
  FSearchEngine := TSynEditSearch.Create;   // PORT: a component (owner Self) in the original
end;

destructor TAIXEditor.Destroy;
begin
  FStates.Sub_0089E1B4;
  FHighlighter.Free;
  FSearchEngine.Free;
  frmScriptFieldsList.Sub_0089FA50;
  inherited Destroy;
end;

function TAIXEditor.Sub_008C70D8: TAIXEditorState;
begin
  Result := nil;
  if ListBoxStates.ItemIndex >= 0 then
    Result := TAIXEditorState(ListBoxStates.Items.Objects[ListBoxStates.ItemIndex]);
end;

procedure TAIXEditor.Sub_008C8A40;
begin
  if Assigned(FOnEditorActivate) then
    FOnEditorActivate;
end;

procedure TAIXEditor.Sub_008C8A5C;
begin
  if Assigned(FOnEditorDeactivate) then
    FOnEditorDeactivate;
end;

procedure TAIXEditor.Sub_008C8A78(Value: TAIXEditorEvent);
begin
  if not Assigned(Value) then
    Sub_008C8A5C;
  FOnEditorActivate := Value;
  if Active then   // +22E
    Sub_008C8A40;
end;

procedure TAIXEditor.Sub_008C8AB8(Value: TAIXEditorEvent);
begin
  // PORT: not yet ported (0x8C8AB8, mirror of 0x8C8A78 for OnEditorDeactivate)
  FOnEditorDeactivate := Value;
end;

procedure TAIXEditor.Sub_008C4300;
begin
  // PORT: not yet ported (0x8C4300)
end;

procedure TAIXEditor.Sub_008C43CC;
begin
  // PORT: not yet ported (0x8C43CC)
end;

procedure TAIXEditor.Sub_008C46D4;
begin
  // PORT: not yet ported (0x8C46D4)
end;

procedure TAIXEditor.Sub_008C4858;
begin
  // PORT: not yet ported (0x8C4858)
end;

procedure TAIXEditor.FormActivate(Sender: TObject);
begin
  frmScriptFieldsList.Sub_0089FA2C.Sub_008A02B4;
  Sub_008C8A40;
end;

procedure TAIXEditor.FormClose(Sender: TObject; var CloseAction: TCloseAction);
begin
  Sub_008C8A5C;
end;

procedure TAIXEditor.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  // PORT: not yet ported (0x8c4138, 428 bytes)
end;

procedure TAIXEditor.FormCreate(Sender: TObject);
begin
  OpenDialog.InitialDir := ExtractFilePath(Application.ExeName);
  SaveDialog.InitialDir := OpenDialog.InitialDir;
  Sub_008C4300;
  Sub_008C8A40;
end;

procedure TAIXEditor.FormDeactivate(Sender: TObject);
begin
  Sub_008C8A5C;
end;

procedure TAIXEditor.ToolButtonVariablesClick(Sender: TObject);
begin
  frmAIXVarsEditor.Sub_0089F2E0;
  frmAIXVarsEditor.Sub_0089F2BC.Sub_0089F2FC(TXStateMachineStack(PPointer(PByte(FStateMachine) + $18)^));  // PORT: FStateMachine +18 (variables stack)
  frmAIXVarsEditor.Sub_0089F2BC.Show;
end;

procedure TAIXEditor.ToolButtonArgumentsClick(Sender: TObject);
begin
  // PORT: frmAIXArgsEditor not ported yet: Sub_008C0D6C; Sub_008C0D48.Sub_008C0D88(FStateMachine +1C); Sub_008C0D48.Show
end;

procedure TAIXEditor.SpeedButtonRunClick(Sender: TObject);
begin
  RunMenuItemClick(Sender);
end;

procedure TAIXEditor.EditFindStateChange(Sender: TObject);
begin

end;

procedure TAIXEditor.EditFindStateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key <> #13 then
    Exit;
  ButtonFindNextClick(Sender);
  EditFindState.SetFocus;
end;

procedure TAIXEditor.ButtonFindNextClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c8154, 290 bytes)
end;

procedure TAIXEditor.ButtonFindPrevClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c8278, 262 bytes)
end;

procedure TAIXEditor.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down and not (fsModal in FormState) then  // form state +2F4 bit 3
  begin
    FormStyle := fsStayOnTop;
    Exit;
  end;
  FormStyle := fsNormal;
end;

procedure TAIXEditor.MEDescriptionChange(Sender: TObject);
begin
  // PORT: not yet ported (0x8c4f4c, 126 bytes)
end;

procedure TAIXEditor.EDNameChange(Sender: TObject);
begin
  // PORT: not yet ported (0x8c4d28, 184 bytes)
end;

procedure TAIXEditor.CheckBoxScenarioRecordClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c4de0, 358 bytes)
end;

procedure TAIXEditor.CheckBoxDebuggerClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c7114, 171 bytes)
end;

procedure TAIXEditor.CheckBoxLanServerRecordClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c7a7c, 358 bytes)
end;

procedure TAIXEditor.CheckBoxLanClientRecordClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c7be8, 358 bytes)
end;

procedure TAIXEditor.CheckBoxLanClientExecuteClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c7d54, 358 bytes)
end;

procedure TAIXEditor.EditUsedFileNameChange(Sender: TObject);
begin
  // PORT: not yet ported (0x8c83a0, 383 bytes)
end;

procedure TAIXEditor.CheckBoxUsedFileClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c8570, 1130 bytes)
end;

procedure TAIXEditor.CheckBoxRangeCheckingClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c71c0, 171 bytes)
end;

procedure TAIXEditor.lbErrorsDblClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c5900, 725 bytes)
end;

procedure TAIXEditor.lbErrorsDrawItem(Control: TWinControl; Index: Integer; ARect: TRect; State: TOwnerDrawState);
begin
  // PORT: not yet ported (0x8c550c, 227 bytes)
end;

procedure TAIXEditor.ListBoxStatesClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c68b4, 1448 bytes)
end;

procedure TAIXEditor.LibMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c8af8, 83 bytes)
end;

procedure TAIXEditor.EditMainMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c8b4c, 294 bytes)
end;

procedure TAIXEditor.SearchMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c5fac, 53 bytes)
end;

procedure TAIXEditor.SearchAllStatesMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c5fe4, 53 bytes)
end;

procedure TAIXEditor.FindNextMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c7710, 132 bytes)
end;

procedure TAIXEditor.UndoMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c8c74, 31 bytes)
end;

procedure TAIXEditor.RedoMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c8c94, 31 bytes)
end;

procedure TAIXEditor.CutMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c8cb4, 31 bytes)
end;

procedure TAIXEditor.CopyMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c8cd4, 31 bytes)
end;

procedure TAIXEditor.PasteMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c8cf4, 31 bytes)
end;

procedure TAIXEditor.DeleteMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c8d14, 31 bytes)
end;

procedure TAIXEditor.SelectAllMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c8d34, 31 bytes)
end;

procedure TAIXEditor.ReplaceMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c766c, 77 bytes)
end;

procedure TAIXEditor.ReplaceAllStatesMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c76c0, 76 bytes)
end;

procedure TAIXEditor.PrevStateMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c6e5c, 150 bytes)
end;

procedure TAIXEditor.NextStateMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c6ef4, 173 bytes)
end;

procedure TAIXEditor.ToolButtonAutoFormatClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c6498, 889 bytes)
end;

procedure TAIXEditor.NextMessageMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c7ec0, 120 bytes)
end;

procedure TAIXEditor.PrevMessageMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c7f38, 116 bytes)
end;

procedure TAIXEditor.CompileScriptAllMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c5260, 630 bytes)
end;

procedure TAIXEditor.RemoveBPSelectedStateMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c726c, 49 bytes)
end;

procedure TAIXEditor.RemoveBPAllStatesMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c72e4, 74 bytes)
end;

procedure TAIXEditor.DisableDebuggingAllStatesMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c72a0, 67 bytes)
end;

procedure TAIXEditor.VariablesMenuItemClick(Sender: TObject);
begin
  ToolButtonVariablesClick(Sender);
end;

procedure TAIXEditor.ArgumentsMenuItemClick(Sender: TObject);
begin
  ToolButtonArgumentsClick(Sender);
end;

procedure TAIXEditor.RunMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c8058, 208 bytes)
end;

procedure TAIXEditor.CompileAndRunMenuItemClick(Sender: TObject);
begin
  // PORT: not yet ported (0x8c7fac, 172 bytes)
end;

procedure TAIXEditor.AboutMenuItemClick(Sender: TObject);
begin
  ShowMessage(#13#10'     AIX Editor     '#13#10);
end;

procedure TAIXEditor.ACNewExecute(Sender: TObject);
begin
  Sub_008C4300;
end;

procedure TAIXEditor.ACOpenExecute(Sender: TObject);
begin
  Sub_008C43CC;
end;

procedure TAIXEditor.ACSaveExecute(Sender: TObject);
begin
  Sub_008C46D4;
end;

procedure TAIXEditor.ACExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TAIXEditor.ACSaveAsExecute(Sender: TObject);
begin
  Sub_008C4858;
end;

procedure TAIXEditor.ACAddStateExecute(Sender: TObject);
begin
  // PORT: not yet ported (0x8c4a4c, 121 bytes)
end;

procedure TAIXEditor.ACDelStateExecute(Sender: TObject);
begin
  // PORT: not yet ported (0x8c4ac8, 250 bytes)
end;

procedure TAIXEditor.ACCompileScriptExecute(Sender: TObject);
begin
  // PORT: not yet ported (0x8c4fcc, 581 bytes)
end;

procedure TAIXEditor.ACUpExecute(Sender: TObject);
begin
  // PORT: not yet ported (0x8c4be0, 155 bytes)
end;

procedure TAIXEditor.ACDownExecute(Sender: TObject);
begin
  // PORT: not yet ported (0x8c4c7c, 171 bytes)
end;

procedure TAIXEditor.FindDialogFindInAllScripts(Sender: TObject);
begin
  // PORT: not yet ported (0x8c601c, 421 bytes)
end;

procedure TAIXEditor.ReplaceDialogReplace(Sender: TObject);
begin
  // PORT: not yet ported (0x8c74f8, 359 bytes)
end;

procedure TAIXEditor.FindDialogFind(Sender: TObject);
begin
  // PORT: not yet ported (0x8c622c, 173 bytes)
end;

procedure TAIXEditor.ReplaceDialogReplaceAllStates(Sender: TObject);
begin
  // PORT: not yet ported (0x8c7330, 442 bytes)
end;

procedure TAIXEditor.OnSetText(Sender: TObject);
begin
  // PORT: not yet ported (0x8c5c1c, 134 bytes)
end;

procedure TAIXEditor.SynEditGutterClick(Sender: TObject; X, Y, Line: Integer; Mark: TSynEditMark);
begin
  // PORT: not yet ported (0x8c7938, 322 bytes)
end;

procedure TAIXEditor.SynEditKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  // PORT: not yet ported (0x8c5790, 334 bytes)
end;

procedure TAIXEditor.SynEditKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  // PORT: not yet ported (0x8c5cbc, 127 bytes)
end;

procedure TAIXEditor.SynEditKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = ' ') and (GetAsyncKeyState($11) < 0) then
    Key := #0;
end;

procedure TAIXEditor.SynEditOnChange(Sender: TObject);
begin
  // PORT: not yet ported (0x8c7794, 116 bytes)
end;

procedure TAIXEditor.SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG: TColor);
begin
  // PORT: not yet ported (0x8c7874, 80 bytes)
end;

procedure TAIXEditor.SynEditStatusChange(Sender: TObject; Changes: TSynStatusChanges);
begin
  // PORT: not yet ported (0x8c78c4, 113 bytes)
end;

procedure TAIXEditor.SynEditorReplaceText(Sender: TObject; const ASearch, AReplace: string; Line, Column: Integer; var ReplaceAction: TSynReplaceAction);
begin
  // PORT: not yet ported (0x8c7808, 84 bytes)
end;

end.
