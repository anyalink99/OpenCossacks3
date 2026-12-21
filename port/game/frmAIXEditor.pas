unit frmAIXEditor;
{$I oc3.inc}

{ The AIX script editor form (native unit frmAIXEditor, code 0x8C3990..0x8C92E3; class TAIXEditor). Layout:
  published components in field-table order (native offsets +2F8..+4E8), then the private state (+4EC..+530).
  The form layout is in frmAIXEditor.lfm (published event names kept). One TSynEdit per state (TAIXEditorState).
  Bodies from this repository's decomp/ recovery, checked against the disassembly of the game binary.
  The native editor is the Delphi SynEdit; here the LCL SynEdit is used: SelStart is 1-based in LCL (the
  native code works with the 0-based value), DisplayXY is CaretXY, SelLength is set through SelEnd. }

interface

uses Windows, Classes, SysUtils, Types, Graphics, Controls, Forms, StdCtrls, ExtCtrls, Buttons, Menus, ActnList,
  ImgList, Dialogs, ComCtrls, SynEdit, SynEditTypes, SynEditMarks, SynHighlighterPas, SynEditSearch,
  OSWPersistentClasses, XStateMachine, XStateMachineLibrary;

type
  TAIXEditorEvent = procedure of object;

  { one editor page per state (native 0x8C3DF4) }
  TAIXEditorState = class(TObject)
  public
    FState: TXDWSState;                          { 04 }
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
    procedure OnSetText(A, B: AnsiString);         { TFrmScriptFields.FField308 callback }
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
  public
    FDebugMode: Byte;                            { 4EC 1 = the framework library machine is edited }
    FOnEditorDeactivate: TAIXEditorEvent;        { 4F0 }
    FOnEditorActivate: TAIXEditorEvent;          { 4F8 }
    FCodeChanged: Boolean;                       { 500 }
    FReplaceInCurrentState: Boolean;             { 501 }
    FStateMachine: TXStateMachine;               { 504 }
    FFindIndex: Integer;                         { 508 }
    FLastStateIndex: Integer;                    { 50C }
    FStateMachines: TXStateMachineLibrary;       { 510 }
    FStateMachineName: AnsiString;               { 514 }
    FLastStateMachineName: AnsiString;           { 518 }
    FLastStateName: AnsiString;                  { 51C }
    FFieldsText: AnsiString;                     { 520 }
    FHighlighter: TSynPasSyn;                    { 524 }
    FUnknown528: Integer;                        { 528 }
    FSearchEngine: TSynEditSearch;               { 52C }
    FStates: TPersistentObjectList;              { 530 TAIXEditorState }
    procedure Sub_008C3A50;                      { make another visible editor the shared one }
    procedure Sub_008C3E68(Index: Integer);      { select a state }
    procedure Sub_008C3EF0;                      { show the "changed" labels }
    procedure Sub_008C4300;                      { new }
    procedure Sub_008C43CC;                      { open }
    procedure Sub_008C4460;                      { fill the state list }
    procedure Sub_008C4558(const FileName: AnsiString);  { load a file }
    procedure Sub_008C46D4;                      { save }
    procedure Sub_008C4858;                      { save as }
    procedure Sub_008C4924;                      { caption }
    function Sub_008C5D3C(Select: Boolean): AnsiString;  { identifier at the caret }
    procedure Sub_008C6FA4(AState: TObject);     { add an editor page for a state }
    procedure Sub_008C8A40;                      { fire OnEditorActivate }
    procedure Sub_008C8A5C;                      { fire OnEditorDeactivate }
    procedure Sub_008C8D5C(AMode: Byte);         { enable the controls for a mode }
    constructor Create(AOwner: TComponent); override;   { 0x8C5618 }
    destructor Destroy; override;                       { 0x8C5744 }
    procedure Sub_008C3F78(AMachine: TXStateMachine);   { edit a machine }
    function Sub_008C70D8: TAIXEditorState;             { state of the selected list item }
    procedure Sub_008C8A78(Value: TAIXEditorEvent); overload;  { set OnEditorActivate }
    procedure Sub_008C8AB8(Value: TAIXEditorEvent); overload;  { set OnEditorDeactivate }
    { the native callers pass the 8-byte method pointer as 0 }
    procedure Sub_008C8A78(Value: Int64); overload;
    procedure Sub_008C8AB8(Value: Int64); overload;
  end;

{ 0x8C3990: show the shared editor modally }
procedure Sub_008C3990;
{ 0x8C39D0: the shared editor window (created on first use) }
function Sub_008C39D0: TAIXEditor;
{ 0x8C39F4: free the shared editor }
procedure Sub_008C39F4;
{ 0x8C3A10: make Editor the shared window (the old one is kept in the list 0x8C3A98) }
procedure Sub_008C3A10(Editor: TAIXEditor);
{ 0x8C3A98: the list of the other editor windows (created on first use) }
function Sub_008C3A98: TPersistentObjectList;
{ 0x8C3AB8: an editor for a machine (the shared one when no window edits it) }
function Sub_008C3AB8(AObject: TXStateMachine; ALibrary: TXStateMachineLibrary): TAIXEditor;
{ 0x8C3B18: an editor for a machine in a separate window }
function Sub_008C3B18(AObject: TXStateMachine; ALibrary: TXStateMachineLibrary): TAIXEditor;
{ 0x8C3C0C: close the other editors }
procedure Sub_008C3C0C(Editor: TAIXEditor);
{ 0x8C3CD4: close the other modal editors }
procedure Sub_008C3CD4(Editor: TAIXEditor);
{ 0x8C3DC0: free the editor list }
procedure Sub_008C3DC0;
{ 0x8C6308: position of the word Sub in S (case-insensitive, whole words), 0 if none }
function Sub_008C6308(Sub, S: AnsiString): Integer;

implementation

{$R *.lfm}

uses
  D7StrFloat, Math, LCLType, frmScriptFieldsList, frmAIXVarsEditor, frmAIXArgsEditor, frmStateMachines, XDMScript, GameUnit429,
  ValueReader, OSWApplicationFileIO;

var
  G009059B8: Integer;                  { unit init counter }
  G009059BC: TAIXEditor;               { the shared editor }
  G009059C0: TPersistentObjectList;    { the other editors }

const
  { 0x8C6488: the word delimiters of Sub_008C6308 }
  C_Delims = [#0..'!', '#'..'&', '('..'/', ':'..'@', '['..'^', '{'..'~'];

{ standalone routines }

procedure Sub_008C3990;
begin
  if Sub_008C39D0.Visible then
    Sub_008C39D0.Visible := False;
  if not Sub_008C39D0.Enabled then
    Sub_008C39D0.Enabled := True;
  Sub_008C39D0.ShowModal;
end;

function Sub_008C39D0: TAIXEditor;
begin
  if G009059BC = nil then
    G009059BC := TAIXEditor.Create(nil);
  Result := G009059BC;
end;

procedure Sub_008C39F4;
begin
  if G009059BC <> nil then
  begin
    G009059BC.Free;
    G009059BC := nil;
  end;
end;

procedure Sub_008C3A10(Editor: TAIXEditor);
begin
  if Editor = G009059BC then
    Exit;
  if G009059BC <> nil then
    if Sub_008C3A98.Sub_0089DF38(G009059BC) = -1 then
      Sub_008C3A98.Sub_0089DD90(G009059BC);
  G009059BC := Editor;
end;

function Sub_008C3A98: TPersistentObjectList;
begin
  if G009059C0 = nil then
    G009059C0 := TPersistentObjectList.Create;
  Result := G009059C0;
end;

function Sub_008C3AB8(AObject: TXStateMachine; ALibrary: TXStateMachineLibrary): TAIXEditor;
var
  I: Integer;
begin
  Result := nil;
  if G009059C0 <> nil then
    for I := 0 to G009059C0.FCount - 1 do
      if AObject = TAIXEditor(G009059C0.FList^[I]).FStateMachine then
      begin
        Result := TAIXEditor(G009059C0.FList^[I]);
        Break;
      end;
  if Result = nil then
  begin
    Result := Sub_008C39D0;
    Result.FStateMachines := ALibrary;
    Result.Sub_008C3F78(AObject);
  end;
end;

function Sub_008C3B18(AObject: TXStateMachine; ALibrary: TXStateMachineLibrary): TAIXEditor;
var
  I: Integer;
begin
  Result := nil;
  if (G009059BC <> nil) and (AObject = G009059BC.FStateMachine) then
    Result := G009059BC
  else if G009059C0 <> nil then
    for I := 0 to G009059C0.FCount - 1 do
      if AObject = TAIXEditor(G009059C0.FList^[I]).FStateMachine then
      begin
        Result := TAIXEditor(G009059C0.FList^[I]);
        Break;
      end;
  if Result = nil then
  begin
    if (G009059BC <> nil) and (G009059BC.FStateMachine = nil) then
      Result := G009059BC
    else if G009059C0 <> nil then
      for I := 0 to G009059C0.FCount - 1 do
        if TAIXEditor(G009059C0.FList^[I]).FStateMachine = nil then
        begin
          Result := TAIXEditor(G009059C0.FList^[I]);
          Break;
        end;
    if Result = nil then
    begin
      Result := TAIXEditor.Create(nil);
      Sub_008C3A98.Sub_0089DD90(Result);
    end;
    Result.FStateMachines := ALibrary;
    Result.Sub_008C3F78(AObject);
  end;
end;

procedure Sub_008C3C0C(Editor: TAIXEditor);
var
  I: Integer;
  E: TAIXEditor;
begin
  if (G009059BC <> nil) and (Application.MainForm <> G009059BC) and (Editor <> G009059BC) then
  begin
    G009059BC.ModalResult := mrCancel;
    G009059BC.Hide;
    G009059BC.Close;
  end;
  if G009059C0 <> nil then
    for I := 0 to G009059C0.FCount - 1 do
    begin
      E := TAIXEditor(Sub_008C3A98.FList^[I]);
      if (E <> Application.MainForm) and (Editor <> E) then
      begin
        E.ModalResult := mrCancel;
        E.Hide;
        E.Close;
      end;
    end;
end;

procedure Sub_008C3CD4(Editor: TAIXEditor);
var
  I: Integer;
  E: TAIXEditor;
begin
  if (G009059BC <> nil) and (Application.MainForm <> G009059BC) and (fsModal in G009059BC.FormState) and
    (Editor <> G009059BC) then
  begin
    G009059BC.ModalResult := mrCancel;
    G009059BC.Hide;
    G009059BC.Close;
  end;
  if G009059C0 <> nil then
    for I := 0 to G009059C0.FCount - 1 do
    begin
      E := TAIXEditor(Sub_008C3A98.FList^[I]);
      if (E <> Application.MainForm) and (fsModal in E.FormState) and (Editor <> E) then
      begin
        E.ModalResult := mrCancel;
        E.Hide;
        E.Close;
      end;
    end;
end;

procedure Sub_008C3DC0;
begin
  if G009059C0 = nil then
    Exit;
  if G009059BC <> nil then
    G009059C0.Sub_0089E038(G009059BC);
  G009059C0.Sub_0089E1B4;
  G009059C0 := nil;
end;

function Sub_008C6308(Sub, S: AnsiString): Integer;
var
  I, J: Integer;
  Ok: Boolean;
begin
  Sub := LowerCase(Sub);
  S := LowerCase(S);
  I := 1;
  while I <= Length(S) do
  begin
    if not (S[I] in C_Delims) then
    begin
      J := I;
      Ok := True;
      while I <= Length(S) do
      begin
        if Length(Sub) < I - J + 1 then
          Break;
        if Sub[I - J + 1] <> S[I] then
        begin
          Ok := False;
          Break;
        end;
        Inc(I);
      end;
      if Ok and ((I > Length(S)) or (S[I] in C_Delims)) then
      begin
        Result := I - Length(Sub);
        Exit;
      end;
      while I <= Length(S) do
      begin
        if S[I] in C_Delims then
          Break;
        Inc(I);
      end;
    end
    else
      Inc(I);
  end;
  Result := 0;
end;

{ helpers for the 0-based native SelStart / SelLength of the Delphi SynEdit }

function GetSelStart0(E: TSynEdit): Integer;
begin
  Result := E.SelStart - 1;
end;

{ TAIXEditorState }

constructor TAIXEditorState.Create(AState: TObject);
begin
  inherited Create;
  FEditor := nil;
  FState := TXDWSState(AState);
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
  { the three components without a published field (LCL streams only published fields) }
  if FileMenuItem = nil then
    FileMenuItem := TMenuItem(FindComponent('FileMenuItem'));
  if FindDialog = nil then
    FindDialog := TFindDialog(FindComponent('FindDialog'));
  if FindNextMenuItem = nil then
    FindNextMenuItem := TMenuItem(FindComponent('FindNextMenuItem'));
  frmScriptFieldsList.Sub_0089FA2C;
  FDebugMode := 0;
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
  FSearchEngine := TSynEditSearch.Create;   // PORT: a component (owner Self) in the original; LCL class has no owner
end;

destructor TAIXEditor.Destroy;
begin
  FStates.Clean;
  FHighlighter.Free;
  FSearchEngine.Free;
  frmScriptFieldsList.Sub_0089FA50;
  inherited Destroy;
end;

procedure TAIXEditor.Sub_008C3A50;
var
  I: Integer;
  E: TAIXEditor;
begin
  if (Self = G009059BC) and (G009059C0 <> nil) then
    for I := 0 to G009059C0.FCount - 1 do
    begin
      E := TAIXEditor(G009059C0.FList^[I]);
      if (E <> Self) and E.Visible then
      begin
        Sub_008C3A10(E);
        Break;
      end;
    end;
end;

procedure TAIXEditor.Sub_008C3E68(Index: Integer);
var
  I: Integer;
begin
  if Index = ListBoxStates.ItemIndex then
    Exit;
  if Index < 0 then
    Exit;
  if Index >= ListBoxStates.Count then
    Exit;
  for I := ListBoxStates.Count - 1 downto 0 do
    ListBoxStates.Selected[I] := False;
  ListBoxStates.ItemIndex := Index;
  ListBoxStates.Selected[Index] := True;
  ListBoxStatesClick(nil);
end;

procedure TAIXEditor.Sub_008C3EF0;
begin
  if FStateMachine <> nil then
  begin
    if Sub_008C70D8 = nil then
      LabelCodeChanged.Visible := False
    else
      LabelCodeChanged.Visible := Sub_008C70D8.FState.FChanged;
    LabelChanged.Visible := FCodeChanged or FStateMachine.Sub_00864544;
    Exit;
  end;
  LabelCodeChanged.Visible := False;
  LabelChanged.Visible := False;
end;

procedure TAIXEditor.Sub_008C3F78(AMachine: TXStateMachine);
var
  S1, S2: AnsiString;
  I: Integer;
begin
  FCodeChanged := False;
  Sub_008C3EF0;
  if AMachine <> nil then
  begin
    FStates.Clean;
    ListBoxStates.Clear;
    FStateMachine := AMachine;
    FStateMachineName := FStateMachine.FFileScript;
    Sub_008C4924;
    S1 := FLastStateMachineName;
    I := FLastStateIndex;
    S2 := FLastStateName;
    Sub_008C4460;
    if (FStateMachineName <> '') and (S1 <> '') and SameText(S1, FStateMachineName) and (I >= 0) and
      (I < ListBoxStates.Count) then
      Sub_008C3E68(I);
  end
  else
    FStateMachine := nil;
  if (Sub_00705944 <> nil) and (Sub_00705944.Sub_00705C50 = FStateMachine) then
    Sub_008C8D5C(1)
  else
    Sub_008C8D5C(0);
end;

procedure TAIXEditor.Sub_008C4300;
begin
  if FStateMachine = nil then
    Exit;
  if FStateMachine.Sub_00863B54 > 0 then
    if MessageDlg('Remove all states?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;
  ListBoxStates.Clear;
  FStates.Clean;
  FStateMachineName := 'noname.aix';
  if FStateMachines = nil then
    FStateMachine.Sub_008628BC
  else
    FStateMachine := FStateMachines.Sub_0056A8F8;
  Sub_008C4924;
  Sub_008C4460;
end;

procedure TAIXEditor.Sub_008C43CC;
var
  S: AnsiString;
begin
  if OpenDialog.Execute then
  begin
    Sub_00846868(Application.ExeName, OpenDialog.FileName, S);
    Sub_008C4558(S);
  end;
end;

procedure TAIXEditor.Sub_008C4460;
var
  Top, Index, I, N: Integer;
begin
  FStates.Clean;
  if FStateMachine <> nil then
  begin
    Top := ListBoxStates.TopIndex;
    Index := Max(ListBoxStates.ItemIndex, 0);
    ListBoxStates.Items.BeginUpdate;
    ListBoxStates.Clear;
    N := FStateMachine.Sub_00863B54;
    for I := 0 to N - 1 do
      Sub_008C6FA4(FStateMachine.Sub_00863AA0(I));
    ListBoxStates.Items.EndUpdate;
    ListBoxStates.ItemIndex := Min(Index, ListBoxStates.Count - 1);
    ListBoxStates.TopIndex := Top;
  end
  else
    ListBoxStates.Clear;
  ListBoxStatesClick(nil);
end;

procedure TAIXEditor.Sub_008C4558(const FileName: AnsiString);
begin
  if FStateMachine <> nil then
  begin
    if FCodeChanged or FStateMachine.Sub_00864544 then
      if Application.MessageBox(PChar('Save changes?'#13#10 + FStateMachine.FFileScript), 'File changed',
        MB_YESNO) = IDYES then
        Sub_008C46D4;
    if not Sub_004C3618(FileName) then
      ShowMessage('Could not open file... deleted?')
    else
    begin
      if FStateMachines = nil then
        FStateMachine.Sub_00862854(FileName)
      else
        FStateMachine := FStateMachines.Sub_0056A838(FileName);
      FStateMachineName := FileName;
      Sub_008C4924;
      Sub_008C4460;
      if FStateMachines <> nil then
        Sub_008C1740.Sub_008C1940(FStateMachines);
    end;
    FCodeChanged := False;
    Sub_008C3EF0;
  end;
  ListBoxStatesClick(nil);
end;

procedure TAIXEditor.Sub_008C46D4;
var
  Lib: TXBaseState;
begin
  if FStateMachine = nil then
    Exit;
  if (FDebugMode = 1) and (FStateMachine.Sub_00863AA0(0) = Sub_00705944.Sub_00705CA0) then
  begin
    Lib := Sub_00705944.Sub_00705CA0;
    if Lib.FChanged and (TXDWSState(Lib).FProgram <> Sub_00705944.F94) then
      if MessageDlg('Compile framework library?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        ACCompileScriptExecute(Self);
    Sub_00705944.Sub_00709724(TXDWSState(Sub_00705944.Sub_00705CA0).FCode.Text);
    Sub_00705944.Sub_007098A8('');
    Sub_00705944.Sub_00705CA0.FChanged := False;
    FCodeChanged := False;
    Sub_008C3EF0;
    Exit;
  end;
  if FStateMachineName = '' then
  begin
    Sub_008C4858;
    Exit;
  end;
  FStateMachine.Sub_008627F4(FStateMachineName);
  FCodeChanged := False;
  Sub_008C3EF0;
  if FStateMachines <> nil then
    Sub_008C1740.Sub_008C1940(FStateMachines);
end;

procedure TAIXEditor.Sub_008C4858;
var
  S: AnsiString;
begin
  if (FStateMachine <> nil) and SaveDialog.Execute and (SaveDialog.FileName <> '') then
  begin
    Sub_00846868(Application.ExeName, SaveDialog.FileName, S);
    FStateMachineName := S;
    Sub_008C46D4;
    Sub_008C4924;
  end;
end;

procedure TAIXEditor.Sub_008C4924;
var
  S: AnsiString;
begin
  S := Sub_00846810(Application.ExeName);
  S := Copy(S, 1, Pos('.', S) - 1);
  if FStateMachineName <> '' then
    Caption := S + ' - ' + FStateMachineName
  else
    Caption := S;
end;

function TAIXEditor.Sub_008C5D3C(Select: Boolean): AnsiString;
var
  A, B, I, Len: Integer;
  Found: Boolean;
  E: TSynEdit;

  function IsDelim(C: AnsiChar): Boolean;
  begin
    Result := C in [' '..'"', '%'..'/', ':'..'?', '['..'^', '{', '}'];
  end;

begin
  Result := '';
  E := Sub_008C70D8.FEditor;
  if Length(E.Text) > GetSelStart0(E) then
  begin
    A := -1;
    B := -1;
    Found := False;
    I := GetSelStart0(E);
    while I >= 1 do
    begin
      if IsDelim(E.Text[I]) then
        Found := True;
      if E.Text[I] < ' ' then
        Found := True;
      if Found then
      begin
        A := I + 1;
        Break;
      end;
      Dec(I);
    end;
    Found := False;
    if GetSelStart0(E) > 0 then
    begin
      I := GetSelStart0(E);
      Len := Length(E.Text);
      while I <= Len do
      begin
        if IsDelim(E.Text[I]) then
          Found := True;
        if E.Text[I] < ' ' then
          Found := True;
        if Found then
        begin
          B := I - 1;
          Break;
        end;
        Inc(I);
      end;
    end;
    if (A >= 0) and (B >= 0) then
    begin
      Result := Copy(E.Text, A, B - A + 1);
      if (Length(Result) > 0) and Select then
      begin
        Sub_008C70D8.FEditor.SelStart := (A - 1) + 1;
        Sub_008C70D8.FEditor.SelEnd := Sub_008C70D8.FEditor.SelStart + (B - A + 1);
      end;
    end;
  end;
end;

procedure TAIXEditor.Sub_008C6FA4(AState: TObject);
var
  X: TAIXEditorState;
begin
  X := TAIXEditorState.Create(AState);
  X.FEditor := TSynEdit.Create(PanelEditor);
  X.FEditor.Parent := PanelEditor;
  // PORT: the original also sets ParentWindow := PanelEditor.Handle, a no-op once Parent is set
  X.FEditor.Highlighter := FHighlighter;
  if X.FEditor.Gutter.LineNumberPart <> nil then
  begin
    X.FEditor.Gutter.LineNumberPart.Visible := True;   { ShowLineNumbers := True }
    X.FEditor.Gutter.LineNumberPart.ZeroStart := True; { LineNumberStart := 0 }
  end;
  // PORT: SearchEngine := FSearchEngine; the LCL TSynEdit uses its own search engine
  X.FEditor.Lines.Assign(X.FState.FCode);
  X.FEditor.Hide;
  X.FEditor.WantTabs := True;
  // PORT: WantReturns := True; the LCL TSynEdit always accepts Return (no such property)
  X.FEditor.Font.Charset := DEFAULT_CHARSET;
  X.FEditor.Options := X.FEditor.Options + [eoTrimTrailingSpaces] - [eoSmartTabs];
  X.FEditor.TabWidth := 3;
  X.FEditor.MaxUndo := 65000;
  ListBoxStates.AddItem(X.FState.FName, X);
  FStates.Sub_0089DD90(X);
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
  if not Assigned(Value) then
    Sub_008C8A5C;
  FOnEditorDeactivate := Value;
  if not Active then   // +22E
    Sub_008C8A5C;
end;

procedure TAIXEditor.Sub_008C8A78(Value: Int64);
var
  N: TAIXEditorEvent;
begin
  N := nil;
  Sub_008C8A78(N);
end;

procedure TAIXEditor.Sub_008C8AB8(Value: Int64);
var
  N: TAIXEditorEvent;
begin
  N := nil;
  Sub_008C8AB8(N);
end;

procedure TAIXEditor.Sub_008C8D5C(AMode: Byte);
var
  E: Boolean;
begin
  if AMode = FDebugMode then
    Exit;
  if AMode = 1 then
  begin
    NewMenuItem.Enabled := False;
    OpenMenuItem.Enabled := False;
    SaveMenuItem.Enabled := True;
    SaveAsMenuItem.Enabled := False;
    AddStateMenuItem.Enabled := False;
    DelStateMenuItem.Enabled := False;
    E := False;
  end
  else if AMode = 2 then
  begin
    NewMenuItem.Enabled := True;
    OpenMenuItem.Enabled := True;
    SaveMenuItem.Enabled := True;
    SaveAsMenuItem.Enabled := True;
    AddStateMenuItem.Enabled := False;
    DelStateMenuItem.Enabled := False;
    E := False;
  end
  else
  begin
    NewMenuItem.Enabled := True;
    OpenMenuItem.Enabled := True;
    SaveMenuItem.Enabled := True;
    SaveAsMenuItem.Enabled := True;
    AddStateMenuItem.Enabled := True;
    DelStateMenuItem.Enabled := True;
    E := True;
  end;
  AddStatePopupMenu.Enabled := AddStateMenuItem.Enabled;
  DelStatePopupMenu.Enabled := DelStateMenuItem.Enabled;
  CompileAndRunMenuItem.Enabled := AMode <> 1;
  RunMenuItem.Enabled := CompileAndRunMenuItem.Enabled;
  LibMenuItem.Enabled := E;
  EDName.Enabled := E;
  MEDescription.Enabled := E;
  EditUsedFileName.Enabled := E;
  CheckBoxUsedFile.Enabled := EditUsedFileName.Enabled;
  CheckBoxScenarioRecord.Enabled := E;
  CheckBoxLanServerRecord.Enabled := E;
  CheckBoxLanClientRecord.Enabled := E;
  CheckBoxLanClientExecute.Enabled := E;
  ToolButtonNew.Enabled := NewMenuItem.Enabled;
  ToolButtonOpen.Enabled := OpenMenuItem.Enabled;
  ToolButtonSave.Enabled := SaveMenuItem.Enabled;
  ToolButtonAddState.Enabled := AddStateMenuItem.Enabled;
  ToolButtonDelState.Enabled := DelStateMenuItem.Enabled;
  ToolButtonVariables.Enabled := E;
  SpeedButtonRun.Enabled := RunMenuItem.Enabled;
  FDebugMode := AMode;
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

  procedure Closed;
  begin
    FStateMachine := nil;
    CanClose := True;
    FindDialog.CloseDialog;
    ReplaceDialog.CloseDialog;
    Sub_008C3A50;
  end;

begin
  if (FStateMachine <> nil) and (FCodeChanged or FStateMachine.Sub_00864544) then
  begin
    case MessageDlg('Save changes?'#13#10 + FStateMachine.FFileScript, mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
      mrYes:
        begin
          Sub_008C46D4;
          Closed;
        end;
      mrNo:
        begin
          if (FDebugMode = 1) and (FStateMachine.Sub_00863AA0(0) = Sub_00705944.Sub_00705CA0) then
            Sub_00705944.Sub_00709724(TXDWSState(Sub_00705944.Sub_00705CA0).FCode.Text);
          Closed;
        end;
      mrCancel:
        CanClose := False;
    end;
  end
  else
    Closed;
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
  frmAIXVarsEditor.Sub_0089F2BC.Sub_0089F2FC(FStateMachine.FStack);
  frmAIXVarsEditor.Sub_0089F2BC.Show;
end;

procedure TAIXEditor.ToolButtonArgumentsClick(Sender: TObject);
begin
  frmAIXArgsEditor.Sub_008C0D6C;
  frmAIXArgsEditor.Sub_008C0D48.Sub_008C0D88(FStateMachine.FArgs);
  frmAIXArgsEditor.Sub_008C0D48.Show;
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
var
  S: AnsiString;
  I: Integer;
begin
  S := EditFindState.Text;
  Inc(FFindIndex);
  I := FFindIndex;
  if (I <= 0) or (I >= ListBoxStates.Count - 1) then
    FFindIndex := 0;
  for I := FFindIndex to ListBoxStates.Count - 1 do
    if Pos(LowerCase(S), LowerCase(TAIXEditorState(ListBoxStates.Items.Objects[I]).FState.FName)) > 0 then
    begin
      FFindIndex := I;
      Sub_008C3E68(I);
      Exit;
    end;
  FFindIndex := ListBoxStates.Count - 1;
  if Sender <> nil then
    ButtonFindNextClick(nil);
end;

procedure TAIXEditor.ButtonFindPrevClick(Sender: TObject);
var
  S: AnsiString;
  I: Integer;
begin
  S := EditFindState.Text;
  Dec(FFindIndex);
  I := FFindIndex;
  if (I <= 0) or (I >= ListBoxStates.Count - 1) then
    FFindIndex := ListBoxStates.Count - 1;
  for I := FFindIndex downto 0 do
    if Pos(LowerCase(S), LowerCase(TAIXEditorState(ListBoxStates.Items.Objects[I]).FState.FName)) > 0 then
    begin
      FFindIndex := I;
      Sub_008C3E68(I);
      Exit;
    end;
  FFindIndex := 0;
  if Sender <> nil then
    ButtonFindPrevClick(nil);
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
  if (FStateMachine <> nil) and (Sub_008C70D8 <> nil) then
  begin
    Sub_008C70D8.FState.FDescription := MEDescription.Text;
    FCodeChanged := True;
    Sub_008C3EF0;
  end;
end;

procedure TAIXEditor.EDNameChange(Sender: TObject);
begin
  if (FStateMachine <> nil) and (Sub_008C70D8 <> nil) then
  begin
    Sub_008C70D8.FState.FName := EDName.Text;
    ListBoxStates.Items[ListBoxStates.ItemIndex] := EDName.Text;
    FCodeChanged := True;
    Sub_008C3EF0;
  end;
end;

{ the flag check boxes: the selected state, or every selected state of the multi-select list }
procedure SetStateFlag(Ed: TAIXEditor; Box: TCheckBox; Bit: Byte);
var
  I: Integer;
  St: TXBaseState;
begin
  if Ed.FStateMachine = nil then
    Exit;
  if Ed.ListBoxStates.SelCount = 0 then
  begin
    St := Ed.Sub_008C70D8.FState;
    if Box.Checked then
      St.FFlags := St.FFlags or Bit
    else
      St.FFlags := St.FFlags and not Bit;
    Ed.FCodeChanged := True;
    Ed.Sub_008C3EF0;
  end
  else
    for I := 0 to Ed.ListBoxStates.Count - 1 do
      if Ed.ListBoxStates.Selected[I] then
      begin
        St := TAIXEditorState(Ed.ListBoxStates.Items.Objects[I]).FState;
        if Box.Checked then
          St.FFlags := St.FFlags or Bit
        else
          St.FFlags := St.FFlags and not Bit;
        Ed.FCodeChanged := True;
        Ed.Sub_008C3EF0;
      end;
end;

procedure TAIXEditor.CheckBoxScenarioRecordClick(Sender: TObject);
begin
  SetStateFlag(Self, CheckBoxScenarioRecord, $01);
end;

procedure TAIXEditor.CheckBoxDebuggerClick(Sender: TObject);
var
  O: TAIXEditorState;
  I: Integer;
begin
  if FStateMachine = nil then
    Exit;
  if ListBoxStates.SelCount = 0 then
  begin
    O := Sub_008C70D8;
    if O <> nil then
      O.FState.Sub_00864A88(CheckBoxDebugger.Checked);
  end
  else
    for I := 0 to ListBoxStates.Count - 1 do
      if ListBoxStates.Selected[I] then
      begin
        O := TAIXEditorState(ListBoxStates.Items.Objects[I]);
        O.FState.Sub_00864A88(CheckBoxDebugger.Checked);
      end;
end;

procedure TAIXEditor.CheckBoxLanServerRecordClick(Sender: TObject);
begin
  SetStateFlag(Self, CheckBoxLanServerRecord, $02);
end;

procedure TAIXEditor.CheckBoxLanClientRecordClick(Sender: TObject);
begin
  SetStateFlag(Self, CheckBoxLanClientRecord, $04);
end;

procedure TAIXEditor.CheckBoxLanClientExecuteClick(Sender: TObject);
begin
  SetStateFlag(Self, CheckBoxLanClientExecute, $08);
end;

procedure TAIXEditor.EditUsedFileNameChange(Sender: TObject);
var
  O: TAIXEditorState;
begin
  if (FStateMachine <> nil) and (Sub_008C70D8 <> nil) then
  begin
    O := Sub_008C70D8;
    O.FState.FUsedFileName := EditUsedFileName.Text;
    O.FState.FChanged := True;
    if O.FState.Sub_00864888 then
      if Sub_004C3618(O.FState.FUsedFileName) then
        if Application.MessageBox(PChar('Try to load from ' + O.FState.FUsedFileName + ' to state ' +
          O.FState.FName + ' ?'), 'Used source file', MB_YESNO) = IDYES then
          if O.FState.Sub_00864DA0 then
          begin
            O.FEditor.Lines.Text := O.FState.FCode.Text;
            O.FState.FChanged := False;
          end;
    FCodeChanged := True;
    Sub_008C3EF0;
  end;
end;

procedure TAIXEditor.CheckBoxUsedFileClick(Sender: TObject);
var
  B: Boolean;
  I: Integer;
  St: TXDWSState;
begin
  if FStateMachine = nil then
    Exit;
  if ListBoxStates.SelCount = 0 then
  begin
    St := Sub_008C70D8.FState;
    B := St.Sub_00864888;
    if CheckBoxUsedFile.Checked then
      St.FFlags := St.FFlags or $10
    else
      St.FFlags := St.FFlags and not $10;
    St.FChanged := True;
    if St.Sub_00864888 and (St.Sub_00864888 <> B) and Sub_004C3618(St.FUsedFileName) and
      (Application.MessageBox(PChar('Try to load from ' + St.FUsedFileName + ' to state ' + St.FName + ' ?'),
        'Used source file', MB_YESNO) = IDYES) and St.Sub_00864DA0 then
    begin
      Sub_008C70D8.FEditor.Lines.Text := Sub_008C70D8.FState.FCode.Text;
      St.FChanged := False;
    end;
    FCodeChanged := True;
    Sub_008C3EF0;
  end
  else
    for I := 0 to ListBoxStates.Count - 1 do
      if ListBoxStates.Selected[I] then
      begin
        St := TAIXEditorState(ListBoxStates.Items.Objects[I]).FState;
        B := St.Sub_00864888;
        if CheckBoxUsedFile.Checked then
          St.FFlags := St.FFlags or $10
        else
          St.FFlags := St.FFlags and not $10;
        St.FChanged := True;
        if St.Sub_00864888 and (St.Sub_00864888 <> B) and Sub_004C3618(St.FUsedFileName) and
          (Application.MessageBox(PChar('Try to load from ' + St.FUsedFileName + ' to state ' + St.FName + ' ?'),
            'Used source file', MB_YESNO) = IDYES) and St.Sub_00864DA0 then
        begin
          if (Sub_008C70D8 <> nil) and (St = Sub_008C70D8.FState) then
            Sub_008C70D8.FEditor.Lines.Text := Sub_008C70D8.FState.FCode.Text;
          St.FChanged := False;
        end;
        FCodeChanged := True;
        Sub_008C3EF0;
      end;
end;

procedure TAIXEditor.CheckBoxRangeCheckingClick(Sender: TObject);
var
  R: TAIXEditorState;
  I: Integer;
begin
  if FStateMachine = nil then
    Exit;
  if ListBoxStates.SelCount = 0 then
  begin
    R := Sub_008C70D8;
    if R <> nil then
      R.FState.Sub_00864A44(CheckBoxRangeChecking.Checked);
  end
  else
    for I := 0 to ListBoxStates.Count - 1 do
      if ListBoxStates.Selected[I] then
      begin
        R := TAIXEditorState(ListBoxStates.Items.Objects[I]);
        R.FState.Sub_00864A44(CheckBoxRangeChecking.Checked);
      end;
end;

procedure TAIXEditor.lbErrorsDblClick(Sender: TObject);
var
  Line, Col, P, I, J: Integer;
  S, T: AnsiString;
begin
  if lbErrors.ItemIndex < 0 then
    Exit;
  S := LowerCase(lbErrors.Items[lbErrors.ItemIndex]);
  Line := Pos('line: ', S);
  if Line <> 0 then
  begin
    T := '';
    for I := Line + 6 to Length(S) do
    begin
      if not (S[I] in ['0'..'9']) then
        Break;
      T := T + S[I];
    end;
    Line := D7StrToIntDef(T, 0);
  end;
  Col := Pos('column: ', S);
  if Col <> 0 then
  begin
    T := '';
    for I := Col + 8 to Length(S) do
    begin
      if not (S[I] in ['0'..'9']) then
        Break;
      T := T + S[I];
    end;
    Col := D7StrToIntDef(T, 0);
  end;
  P := Pos('state : [', S);
  if P <> 0 then
  begin
    T := Copy(S, P + 9, Length(S));
    P := Pos('] ', T);
    Delete(T, P, Length(T));
    for I := 0 to ListBoxStates.Count - 1 do
      if SameText(ListBoxStates.Items[I], T) then
      begin
        if I = ListBoxStates.ItemIndex then
          Break;
        for J := ListBoxStates.Count - 1 downto 0 do
          ListBoxStates.Selected[J] := False;
        ListBoxStates.Selected[I] := True;
        ListBoxStates.ItemIndex := I;
        ListBoxStatesClick(nil);
        Break;
      end;
  end;
  if Line >= 0 then
  begin
    Sub_008C70D8.FEditor.LeftChar := 0;
    Sub_008C70D8.FEditor.CaretX := Col;
    Sub_008C70D8.FEditor.CaretY := Line + 1;
    Sub_008C70D8.FEditor.SetFocus;
  end;
end;

procedure TAIXEditor.lbErrorsDrawItem(Control: TWinControl; Index: Integer; ARect: TRect; State: TOwnerDrawState);
var
  LB: TListBox;
begin
  LB := Control as TListBox;
  if not (LCLType.odSelected in State) then
  begin
    if PtrInt(LB.Items.Objects[Index]) = 1 then
      LB.Canvas.Brush.Color := $FF
    else if PtrInt(LB.Items.Objects[Index]) = 1 then   { native quirk: the same test twice }
      LB.Canvas.Brush.Color := $FFFFFF;
  end;
  LB.Canvas.FillRect(ARect);
  LB.Canvas.TextOut(ARect.Left + 2, ARect.Top, LB.Items[Index]);
end;

procedure TAIXEditor.ListBoxStatesClick(Sender: TObject);
var
  I: Integer;
  E: TSynEdit;
  St: TXDWSState;
begin
  MEDescription.OnChange := nil;
  if (ListBoxStates.ItemIndex < 0) and (ListBoxStates.Count > 0) then
    ListBoxStates.ItemIndex := 0;
  for I := ListBoxStates.Count - 1 downto 0 do
  begin
    E := TAIXEditorState(ListBoxStates.Items.Objects[I]).FEditor;
    E.Visible := False;
    Sub_008C70D8.FEditor.Align := alNone;
    E.OnChange := nil;
    E.OnKeyDown := nil;
    E.OnKeyPress := nil;
    E.OnKeyUp := nil;
    E.OnMouseDown := nil;
    E.OnSpecialLineColors := nil;
    E.OnStatusChange := nil;
    E.OnGutterClick := nil;
  end;
  if (FStateMachine <> nil) and (Sub_008C70D8 <> nil) then
  begin
    LabelHint.Caption := '';
    PAState.Visible := True;
    St := Sub_008C70D8.FState;
    TXFrmTools.Sub_008C2178(EDName, St.FName);
    TXFrmTools.Sub_008C2178(MEDescription, St.FDescription);
    TXFrmTools.Sub_008C23E8(CheckBoxScenarioRecord, St.FFlags and $01 <> 0);
    TXFrmTools.Sub_008C23E8(CheckBoxLanServerRecord, St.FFlags and $02 <> 0);
    TXFrmTools.Sub_008C23E8(CheckBoxLanClientRecord, St.FFlags and $04 <> 0);
    TXFrmTools.Sub_008C23E8(CheckBoxLanClientExecute, St.FFlags and $08 <> 0);
    TXFrmTools.Sub_008C23E8(CheckBoxDebugger, St.Sub_00864A80);
    TXFrmTools.Sub_008C23E8(CheckBoxRangeChecking, St.Sub_00864A3C);
    TXFrmTools.Sub_008C2178(EditUsedFileName, St.FUsedFileName);
    TXFrmTools.Sub_008C23E8(CheckBoxUsedFile, St.FFlags and $10 <> 0);
    E := Sub_008C70D8.FEditor;
    E.Align := alClient;
    E.Visible := True;
    E.OnChange := SynEditOnChange;
    E.OnKeyDown := SynEditKeyDown;
    E.OnKeyPress := SynEditKeyPress;
    E.OnKeyUp := SynEditKeyUp;
    E.OnSpecialLineColors := SynEditSpecialLineColors;
    E.OnStatusChange := SynEditStatusChange;
    E.OnGutterClick := SynEditGutterClick;
    MEDescription.Lines.BeginUpdate;
    MEDescription.Lines.Text := Sub_008C70D8.FState.FDescription;
    MEDescription.Lines.EndUpdate;
  end
  else
    PAState.Visible := False;
  ACAddState.Enabled := True;
  ACDelState.Enabled := ListBoxStates.ItemIndex >= 0;
  ACCompileScript.Enabled := ListBoxStates.ItemIndex >= 0;
  ACUp.Enabled := (ListBoxStates.ItemIndex >= 0) and (ListBoxStates.Count > 1);
  ACDown.Enabled := (ListBoxStates.ItemIndex < ListBoxStates.Items.Count - 1) and (ListBoxStates.Count > 1);
  MEDescription.OnChange := MEDescriptionChange;
  if Visible then
  begin
    Application.ProcessMessages;
    if Sub_008C70D8 <> nil then
    begin
      Sub_008C70D8.FEditor.SetFocus;
      FLastStateMachineName := FStateMachineName;
      FLastStateIndex := ListBoxStates.ItemIndex;
      FLastStateName := Sub_008C70D8.FState.FName;
      FFindIndex := ListBoxStates.ItemIndex;
    end;
  end;
  Sub_008C3EF0;
end;

procedure TAIXEditor.LibMenuItemClick(Sender: TObject);
begin
  if FStateMachines = nil then
    Exit;
  Sub_008C1740.Sub_008C1940(FStateMachines);
  if (fsModal in FormState) and (Application.MainForm <> Self) then
  begin
    Sub_008C1740.Close;
    Sub_008C1740.Show;
  end
  else
    Sub_008C1740.Show;
end;

procedure TAIXEditor.EditMainMenuItemClick(Sender: TObject);
var
  E: TSynEdit;
begin
  if Sub_008C70D8 <> nil then
  begin
    E := Sub_008C70D8.FEditor;
    UndoMenuItem.Enabled := E.CanUndo;
    RedoMenuItem.Enabled := E.CanRedo;
    CutMenuItem.Enabled := E.SelAvail;
    CopyMenuItem.Enabled := E.SelAvail;
    PasteMenuItem.Enabled := E.CanPaste;
    DeleteMenuItem.Enabled := E.SelAvail;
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

procedure TAIXEditor.UndoMenuItemClick(Sender: TObject);
begin
  if Sub_008C70D8 <> nil then
    Sub_008C70D8.FEditor.Undo;
end;

procedure TAIXEditor.RedoMenuItemClick(Sender: TObject);
begin
  if Sub_008C70D8 <> nil then
    Sub_008C70D8.FEditor.Redo;
end;

procedure TAIXEditor.CutMenuItemClick(Sender: TObject);
begin
  if Sub_008C70D8 <> nil then
    Sub_008C70D8.FEditor.CutToClipboard;
end;

procedure TAIXEditor.CopyMenuItemClick(Sender: TObject);
begin
  if Sub_008C70D8 <> nil then
    Sub_008C70D8.FEditor.CopyToClipboard;
end;

procedure TAIXEditor.PasteMenuItemClick(Sender: TObject);
begin
  if Sub_008C70D8 <> nil then
    Sub_008C70D8.FEditor.PasteFromClipboard;
end;

procedure TAIXEditor.DeleteMenuItemClick(Sender: TObject);
begin
  if Sub_008C70D8 <> nil then
    Sub_008C70D8.FEditor.ClearSelection;
end;

procedure TAIXEditor.SelectAllMenuItemClick(Sender: TObject);
begin
  if Sub_008C70D8 <> nil then
    Sub_008C70D8.FEditor.SelectAll;
end;

procedure TAIXEditor.ReplaceMenuItemClick(Sender: TObject);
begin
  FindDialog.CloseDialog;
  ReplaceDialog.CloseDialog;
  ReplaceDialog.OnFind := FindDialogFind;
  ReplaceDialog.Options := ReplaceDialog.Options + [frFindNext];
  ReplaceDialog.OnReplace := ReplaceDialogReplace;
  ReplaceDialog.Execute;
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

procedure TAIXEditor.ToolButtonAutoFormatClick(Sender: TObject);

  function IsSection(const Line: AnsiString): Boolean;
  begin
    Result := (Sub_008C6308('private', Line) > 0) or (Sub_008C6308('protected', Line) > 0) or
      (Sub_008C6308('public', Line) > 0);
  end;

var
  SL: TStringList;
  I, Level, A, B: Integer;
  Line: AnsiString;
  P: TPoint;
begin
  if Sub_008C70D8 = nil then
    Exit;
  SL := TStringList.Create;
  SL.Text := Sub_008C70D8.FEditor.Text;
  Level := 0;
  for I := 0 to SL.Count - 1 do
  begin
    Line := Trim(SL[I]);
    if Line = '' then
      Continue;
    A := Sub_008C6308('begin', Line);
    if A <= 0 then A := Sub_008C6308('case', Line);
    if A <= 0 then A := Sub_008C6308('repeat', Line);
    if A <= 0 then A := Sub_008C6308('class', Line);
    if A <= 0 then A := Sub_008C6308('record', Line);
    B := Sub_008C6308('end', Line);
    if B <= 0 then B := Sub_008C6308('until', Line);
    if (A <= 0) and (B <= 0) then
    begin
      if IsSection(Line) then
        SL[I] := StringOfChar(' ', Max(Level - 1, 0) * 3) + Line
      else
        SL[I] := StringOfChar(' ', Level * 3) + Line;
    end
    else if (A <> 0) and (B <> 0) then
    begin
      if IsSection(Line) then
        SL[I] := StringOfChar(' ', Max(Level - 1, 0) * 3) + Line
      else
        SL[I] := StringOfChar(' ', Level * 3) + Line;
    end
    else if A <> 0 then
    begin
      SL[I] := StringOfChar(' ', Level * 3) + Line;
      Inc(Level);
    end
    else
    begin
      Dec(Level);
      if Level < 0 then
        Level := 0;
      SL[I] := StringOfChar(' ', Level * 3) + Line;
    end;
  end;
  P := Sub_008C70D8.FEditor.CaretXY;
  Sub_008C70D8.FEditor.Lines.Assign(SL);
  Sub_008C70D8.FEditor.CaretXY := P;
  Sub_008C70D8.FState.FCode.Text := Sub_008C70D8.FEditor.Lines.Text;
  FCodeChanged := True;
  Sub_008C3EF0;
  SL.Free;
end;

procedure TAIXEditor.NextMessageMenuItemClick(Sender: TObject);
begin
  if lbErrors.Count <= 0 then
    Exit;
  if lbErrors.ItemIndex = lbErrors.Count - 1 then
    lbErrors.ItemIndex := 0
  else
    lbErrors.ItemIndex := lbErrors.ItemIndex + 1;
  lbErrorsDblClick(lbErrors);
end;

procedure TAIXEditor.PrevMessageMenuItemClick(Sender: TObject);
begin
  if lbErrors.Count <= 0 then
    Exit;
  if lbErrors.ItemIndex > 0 then
    lbErrors.ItemIndex := lbErrors.ItemIndex - 1
  else
    lbErrors.ItemIndex := lbErrors.Count - 1;
  lbErrorsDblClick(lbErrors);
end;

procedure TAIXEditor.CompileScriptAllMenuItemClick(Sender: TObject);
var
  Save: Boolean;
  I, J: Integer;
  Item: TAIXEditorState;
  Lib: TXDWSState;
begin
  lbErrors.Clear;
  LabelHint.Caption := Hint;
  Save := False;
  for I := 0 to ListBoxStates.Count - 1 do
  begin
    Item := TAIXEditorState(ListBoxStates.Items.Objects[I]);
    if FDebugMode = 1 then
    begin
      Save := Sub_00705944.F49;
      Sub_00705944.F49 := True;
    end;
    try
      Item.FState.Sub_00864C6C;
    except
    end;
    if FDebugMode = 1 then
      Sub_00705944.F49 := Save;
    if (Item.FState.FProgram <> nil) and Sub_00705944.F48 then
      for J := 0 to Sub_00705944.F44.Count - 1 do
        lbErrors.AddItem('state : [' + Item.FState.FName + '] ' + Sub_00705944.F44[J], TObject(1));
  end;
  if lbErrors.Count = 0 then
  begin
    if (FDebugMode = 1) and (Sub_00705944.Sub_00705CA0 <> nil) then
    begin
      Lib := TXDWSState(Sub_00705944.Sub_00705CA0);
      Sub_00705944.Sub_00709724(Lib.FCode.Text);
      Sub_00705944.Sub_00709000(False, False, Lib.Sub_00864A80, Lib.Sub_00864A3C);
      TXDWSState(Sub_00705944.Sub_00705CA0).Sub_00864AC4(Sub_00705944.F94);
    end;
    ShowMessage('Compiled.');
  end
  else
  begin
    lbErrors.ItemIndex := 0;
    lbErrorsDblClick(lbErrors);
  end;
end;

procedure TAIXEditor.RemoveBPSelectedStateMenuItemClick(Sender: TObject);
begin
  if Sub_008C70D8 <> nil then
  begin
    Sub_008C70D8.FState.FBreakpoints := nil;
    ListBoxStatesClick(nil);
  end;
end;

procedure TAIXEditor.RemoveBPAllStatesMenuItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FStateMachine <> nil then
  begin
    for I := FStateMachine.Sub_00863B54 - 1 downto 0 do
      TXDWSState(FStateMachine.Sub_00863AA0(I)).FBreakpoints := nil;
    ListBoxStatesClick(nil);
  end;
end;

procedure TAIXEditor.DisableDebuggingAllStatesMenuItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FStateMachine <> nil then
  begin
    for I := FStateMachine.Sub_00863B54 - 1 downto 0 do
      TXDWSState(FStateMachine.Sub_00863AA0(I)).Sub_00864A88(False);
    ListBoxStatesClick(nil);
  end;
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
var
  Saved: TXBaseState;
begin
  try
    if Sub_008C70D8 <> nil then
      if FDebugMode = 1 then
        ACCompileScriptExecute(Sender)
      else
      begin
        if not Sub_008C70D8.FState.FCompiled or Sub_008C70D8.FState.FField0176 then
          ACCompileScriptExecute(nil);
        if Sub_008C70D8.FState.FCompiled and not Sub_008C70D8.FState.FField0176 then
        begin
          Saved := FStateMachine.FCurrentState;
          FStateMachine.Sub_00863AC8(Sub_008C70D8.FState);
          FStateMachine.Sub_008639CC;
          FStateMachine.Sub_00863AC8(Saved);
        end;
      end;
  finally
  end;
end;

procedure TAIXEditor.CompileAndRunMenuItemClick(Sender: TObject);
var
  Saved: TXBaseState;
begin
  try
    if Sub_008C70D8 <> nil then
      if FDebugMode = 1 then
        ACCompileScriptExecute(Sender)
      else
      begin
        ACCompileScriptExecute(nil);
        if Sub_008C70D8.FState.FCompiled and not Sub_008C70D8.FState.FField0176 then
        begin
          Saved := FStateMachine.FCurrentState;
          FStateMachine.Sub_00863AC8(Sub_008C70D8.FState);
          FStateMachine.Sub_008639CC;
          FStateMachine.Sub_00863AC8(Saved);
        end;
      end;
  finally
  end;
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
var
  S: TXDWSState;
begin
  LabelHint.Caption := Hint;
  if FStateMachine = nil then
    Exit;
  S := TXDWSState.Create;
  Sub_008C6FA4(S);
  FStateMachine.Sub_00863B5C(S);
  ListBoxStates.ItemIndex := ListBoxStates.Count - 1;
  ListBoxStatesClick(nil);
  FCodeChanged := True;
  Sub_008C3EF0;
end;

procedure TAIXEditor.ACDelStateExecute(Sender: TObject);
var
  Top, Index: Integer;
  O: TAIXEditorState;
begin
  if FStateMachine = nil then
    Exit;
  if MessageDlg('Delete state?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
    Exit;
  Top := ListBoxStates.TopIndex;
  Index := ListBoxStates.ItemIndex;
  if Sub_008C70D8 <> nil then
  begin
    FStateMachine.Sub_00863C0C(Sub_008C70D8.FState);
    FStates.Sub_0089E038(Sub_008C70D8);
    O := Sub_008C70D8;
    O.Free;
    ListBoxStates.Items.Delete(ListBoxStates.ItemIndex);
    FCodeChanged := True;
    Sub_008C3EF0;
  end;
  ListBoxStates.ItemIndex := Min(Index, ListBoxStates.Count - 1);
  ListBoxStates.TopIndex := Top;
  ListBoxStatesClick(nil);
end;

procedure TAIXEditor.ACCompileScriptExecute(Sender: TObject);
var
  Saved: Boolean;
  Obj: TXDWSState;
  I: Integer;
begin
  lbErrors.Clear;
  LabelHint.Caption := Hint;
  if Sub_008C70D8 <> nil then
    Obj := Sub_008C70D8.FState
  else
    Obj := nil;
  Saved := False;
  if Obj <> nil then
  begin
    if FDebugMode = 1 then
    begin
      Saved := Sub_00705944.F49;
      Sub_00705944.F49 := True;
    end;
    try
      Obj.Sub_00864C6C;
    except
      lbErrors.Items.Add('Errors founds!');
    end;
    if FDebugMode = 1 then
      Sub_00705944.F49 := Saved;
    if (Obj.FProgram <> nil) and Sub_00705944.F48 then
      for I := 0 to Sub_00705944.F44.Count - 1 do
        lbErrors.AddItem('state : [' + Obj.FName + '] ' + Sub_00705944.F44[I], TObject(1));
  end;
  if lbErrors.Count = 0 then
  begin
    if (FDebugMode = 1) and (Obj <> nil) then
    begin
      Sub_00705944.Sub_00709724(Obj.FCode.Text);
      Sub_00705944.Sub_00709000(False, False, Obj.Sub_00864A80, Obj.Sub_00864A3C);
      Obj.Sub_00864AC4(Sub_00705944.F94);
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

procedure TAIXEditor.ACUpExecute(Sender: TObject);
var
  I: Integer;
begin
  if ListBoxStates.Count < 2 then
    Exit;
  if (FStateMachine <> nil) and (ListBoxStates.ItemIndex >= 0) then
  begin
    I := ListBoxStates.ItemIndex;
    if I > 0 then
    begin
      FStateMachine.Sub_00863EAC(I, I - 1);
      ListBoxStates.Items.Exchange(I, I - 1);
      ListBoxStates.ItemIndex := I - 1;
      FCodeChanged := True;
      Sub_008C3EF0;
    end;
  end;
  ListBoxStatesClick(nil);
end;

procedure TAIXEditor.ACDownExecute(Sender: TObject);
var
  I: Integer;
begin
  if ListBoxStates.Count < 2 then
    Exit;
  if (FStateMachine <> nil) and (ListBoxStates.ItemIndex >= 0) then
  begin
    I := ListBoxStates.ItemIndex;
    if I < FStateMachine.Sub_00863B54 - 1 then
    begin
      FStateMachine.Sub_00863EAC(I, I + 1);
      ListBoxStates.Items.Exchange(I, I + 1);
      ListBoxStates.ItemIndex := I + 1;
      FCodeChanged := True;
      Sub_008C3EF0;
    end;
  end;
  ListBoxStatesClick(nil);
end;

procedure TAIXEditor.FindDialogFindInAllScripts(Sender: TObject);
var
  I: Integer;
  Opts: TSynSearchOptions;
  Item: TAIXEditorState;
begin
  Opts := [];
  if frWholeWord in FindDialog.Options then
    Opts := Opts + [ssoWholeWord];
  if frMatchCase in FindDialog.Options then
    Opts := Opts + [ssoMatchCase];
  lbErrors.Clear;
  for I := 0 to ListBoxStates.Count - 1 do
  begin
    Item := TAIXEditorState(ListBoxStates.Items.Objects[I]);
    Item.FEditor.CaretX := 0;
    Item.FEditor.CaretY := 0;
    while Item.FEditor.SearchReplace(FindDialog.FindText, '', Opts) > 0 do
    begin
      if GetAsyncKeyState(27) < 0 then
        Break;
      lbErrors.AddItem('state : [' + Item.FState.FName + '] Text = ''' + FindDialog.FindText + '''   [line: ' +
        IntToStr(Item.FEditor.CaretY - 1) + ' column: ' + IntToStr(Item.FEditor.CaretX) + ']', TObject(0));
    end;
  end;
  FindDialog.CloseDialog;
end;

procedure TAIXEditor.ReplaceDialogReplace(Sender: TObject);
var
  O: TSynSearchOptions;
begin
  FReplaceInCurrentState := True;
  O := [ssoReplaceAll, ssoPrompt];
  if frWholeWord in ReplaceDialog.Options then
    O := O + [ssoWholeWord];
  if frMatchCase in ReplaceDialog.Options then
    O := O + [ssoMatchCase];
  if frMatchCase in ReplaceDialog.Options then
  begin
    if ReplaceDialog.FindText = ReplaceDialog.ReplaceText then
      Exit;
  end
  else if SameText(ReplaceDialog.FindText, ReplaceDialog.ReplaceText) then
    Exit;
  ReplaceDialog.CloseDialog;
  Sub_008C70D8.FEditor.OnReplaceText := SynEditorReplaceText;
  Sub_008C70D8.FEditor.CaretX := 0;
  Sub_008C70D8.FEditor.CaretY := 0;
  Sub_008C70D8.FEditor.SearchReplace(ReplaceDialog.FindText, ReplaceDialog.ReplaceText, O);
end;

procedure TAIXEditor.FindDialogFind(Sender: TObject);
var
  Opts: TSynSearchOptions;
begin
  Opts := [];
  if frWholeWord in FindDialog.Options then
    Opts := Opts + [ssoWholeWord];
  if frMatchCase in FindDialog.Options then
    Opts := Opts + [ssoMatchCase];
  if Sub_008C70D8.FEditor.SearchReplace(FindDialog.FindText, '', Opts) <= 0 then
    ShowMessage('Text was not founded');
  if TComponent(Sender).Tag = 0 then
    TCommonDialog(Sender).Execute;
end;

procedure TAIXEditor.ReplaceDialogReplaceAllStates(Sender: TObject);
var
  I: Integer;
  O: TSynSearchOptions;
  Item: TAIXEditorState;
begin
  FReplaceInCurrentState := False;
  O := [ssoReplaceAll];
  if frWholeWord in ReplaceDialog.Options then
    O := O + [ssoWholeWord];
  if frMatchCase in ReplaceDialog.Options then
    O := O + [ssoMatchCase];
  if frMatchCase in ReplaceDialog.Options then
  begin
    if ReplaceDialog.FindText = ReplaceDialog.ReplaceText then
      Exit;
  end
  else if SameText(ReplaceDialog.ReplaceText, ReplaceDialog.FindText) then
    Exit;
  for I := 0 to ListBoxStates.Count - 1 do
  begin
    Item := TAIXEditorState(ListBoxStates.Items.Objects[I]);
    Item.FEditor.CaretX := 0;
    Item.FEditor.CaretY := 0;
    Item.FEditor.OnReplaceText := nil;
    Item.FEditor.SearchReplace(ReplaceDialog.FindText, ReplaceDialog.ReplaceText, O);
    Item.FState.FCode.Text := Item.FEditor.Lines.Text;
  end;
  ReplaceDialog.CloseDialog;
end;

procedure TAIXEditor.OnSetText(A, B: AnsiString);
begin
  Sub_008C70D8.FEditor.SelText := A;
  Sub_008C70D8.FEditor.SetFocus;
  LabelHint.Caption := B;
end;

procedure TAIXEditor.SynEditGutterClick(Sender: TObject; X, Y, Line: Integer; Mark: TSynEditMark);
var
  A: TXBreakpoints;
  E: TAIXEditorState;
  I: Integer;
begin
  E := Sub_008C70D8;
  Dec(Line);
  if E = nil then
    Exit;
  for I := High(E.FState.FBreakpoints) downto 0 do
    if E.FState.FBreakpoints[I] = Line then
    begin
      A := E.FState.FBreakpoints;
      A[I] := A[High(A)];
      SetLength(A, High(A));
      E.FState.FBreakpoints := A;
      E.FEditor.InvalidateLine(Line + 1);
      Exit;
    end;
  A := E.FState.FBreakpoints;
  SetLength(A, High(A) + 2);
  A[High(A)] := Line;
  E.FState.FBreakpoints := A;
  E.FEditor.InvalidateLine(Line + 1);
end;

procedure TAIXEditor.SynEditKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  C: TPoint;
  E: TSynEdit;
begin
  if (Key = 32) and (Shift = [ssCtrl]) then
  begin
    FFieldsText := Sub_008C5D3C(True);
    E := Sub_008C70D8.FEditor;
    C := E.ClientToScreen(E.RowColumnToPixels(E.CaretXY));
    frmScriptFieldsList.Sub_0089FA2C.Left := C.X;
    frmScriptFieldsList.Sub_0089FA2C.Top := Abs(Sub_008C70D8.FEditor.Font.Height) + C.Y + 2;
    if frmScriptFieldsList.Sub_0089FA2C.Top + frmScriptFieldsList.Sub_0089FA2C.Height > Screen.Height then
      frmScriptFieldsList.Sub_0089FA2C.Top := C.Y - 2 - frmScriptFieldsList.Sub_0089FA2C.Height;
    frmScriptFieldsList.Sub_0089FA2C.FField308 := OnSetText;
    frmScriptFieldsList.Sub_0089FA2C.Sub_008A02BC(FFieldsText);
  end;
end;

procedure TAIXEditor.SynEditKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  T: AnsiString;
begin
  if (Key >= 37) and (Key <= 40) then
  begin
    T := frmScriptFieldsList.Sub_0089FA2C.Sub_008A041C(Sub_008C5D3C(False));
    if T <> '' then
      LabelHint.Caption := T;
  end;
end;

procedure TAIXEditor.SynEditKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = ' ') and (GetAsyncKeyState($11) < 0) then
    Key := #0;
end;

procedure TAIXEditor.SynEditOnChange(Sender: TObject);
begin
  Sub_008C70D8.FState.FCode.Text := Sub_008C70D8.FEditor.Lines.Text;
  FCodeChanged := True;
  Sub_008C3EF0;
end;

procedure TAIXEditor.SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG: TColor);
var
  I: Integer;
  St: TXDWSState;
begin
  Dec(Line);
  St := Sub_008C70D8.FState;
  for I := High(St.FBreakpoints) downto 0 do
    if Line = St.FBreakpoints[I] then
    begin
      Special := True;
      BG := $FF;
      FG := $FFFFFF;
    end;
end;

procedure TAIXEditor.SynEditStatusChange(Sender: TObject; Changes: TSynStatusChanges);
var
  T: AnsiString;
begin
  T := frmScriptFieldsList.Sub_0089FA2C.Sub_008A041C(Sub_008C5D3C(False));
  if T = '' then
    Exit;
  LabelHint.Caption := T;
end;

procedure TAIXEditor.SynEditorReplaceText(Sender: TObject; const ASearch, AReplace: string; Line, Column: Integer; var ReplaceAction: TSynReplaceAction);
begin
  ReplaceAction := raReplace;
  if FReplaceInCurrentState then
    case MessageDlg('Replace it?', mtConfirmation, [mbYes, mbNo, mbCancel, mbAll], 0) of
      mrNo: ReplaceAction := raSkip;
      mrCancel: ReplaceAction := raCancel;
      mrAll:
        begin
          ReplaceAction := raReplaceAll;
          FReplaceInCurrentState := False;
        end;
    end;
end;

initialization
  Dec(G009059B8);   { 0x8C92DC }
finalization
  Inc(G009059B8);   { 0x8C92A0 }
  if G009059B8 = 0 then
  begin
    Sub_008C3DC0;
    Sub_008C39F4;
  end;
end.
