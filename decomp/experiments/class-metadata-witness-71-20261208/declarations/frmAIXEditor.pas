unit frmAIXEditor;

{ Classes of the native unit frmAIXEditor declared by the seventy-first class witness route
  (class-metadata-witness-71, META19, wave 14).
  The AIX script editor form.
  Only the layout and the published properties are described: the methods stay native
  (dep_<VA> boundaries of the installed accessors). }

interface

uses Classes, Controls, Forms, StdCtrls, ExtCtrls, Buttons, Menus, ActnList, ImgList, Dialogs, ComCtrls, OSWPersistentClasses;

type

  { Seventy-first route (META19): the activate / deactivate events of TAIXEditor (no TypeInfo: type name descriptive, not evidenced;
    the fire routines 0x8C8A40 / 0x8C8A5C pass only Data in eax). }
  TAIXEditorEvent = procedure of object;

  { Seventy-first route (META19): the AIX script editor (published components from the FieldTable). }
  TAIXEditor = class(TForm)
  private
    MainMenu: TMainMenu;                         { 2F8 }
    ActionList: TActionList;                     { 2FC }
    ImageList: TImageList;                       { 300 }
    FileMenuItem: TMenuItem;                     { 304 }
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
    FindDialog: TFindDialog;                     { 3C8 }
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
    FindNextMenuItem: TMenuItem;                 { 41C }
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
    FDebugMode: Boolean;                         { 4EC; identifier not evidenced; role from code }
    FOnEditorDeactivate: TAIXEditorEvent;        { 4F0; identifier not evidenced; role from code }
    FOnEditorActivate: TAIXEditorEvent;          { 4F8; identifier not evidenced; role from code }
    FCodeChanged: Boolean;                       { 500; identifier not evidenced; role from code }
    FReplaceInCurrentState: Boolean;             { 501; identifier not evidenced; role from code }
    FStateMachine: TObject;                      { 504; identifier not evidenced; role from code }
    FFindIndex: Integer;                         { 508; identifier not evidenced; role from code }
    FLastStateIndex: Integer;                    { 50C; identifier not evidenced; role from code }
    FStateMachines: TObject;                     { 510; identifier not evidenced; role from code }
    FStateMachineName: String;                   { 514; identifier not evidenced; role from code }
    FLastStateMachineName: String;               { 518; identifier not evidenced; role from code }
    FLastStateName: String;                      { 51C; identifier not evidenced; role from code }
    FFieldsText: String;                         { 520; identifier not evidenced; role from code }
    FHighlighter: TComponent;                    { 524 TSynPasSyn; identifier not evidenced; role from code }
    FUnknown528: Integer;                        { 528; only written (zero) by the constructor; role not evidenced }
    FSearchEngine: TComponent;                   { 52C TSynEditSearch; identifier not evidenced; role from code }
    FStates: TPersistentObjectList;              { 530; identifier not evidenced; role from code }
  end;

implementation

end.
