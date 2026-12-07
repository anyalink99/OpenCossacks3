unit frmDWSDebugger;
{ The game's script debugger form (RTTI unit frmDWSDebugger, TFormDWSDebugger VMT 0x8CA28C, parent TForm, size 0x3C0,
  no InitTable). It implements the game's dsDebugger.IDSDebugger (IntfTable 0x8CA21F: zero GUID, IOffset 0x3BC):
  EnterProgram 0x8CC9F4, SourcePoint 0x8CC794 and LeaveProgram 0x8CC754 (wave 14 THUNK16 source revision).
  Published fields: the FieldTable's 39 components and their classes. Private fields, typed by their accesses in
  every build (DRM-free and oldest Steam image, whole-image scan of 0x394..0x3BB):
    394 the script editor (FormCreate 0x8CC1AD: TSynEdit.Create(Self)),
    398 its Pascal highlighter (FormCreate 0x8CC100: TSynPasSyn.Create(Self)),
    39C the nesting depth of the debugged programs (EnterProgram Inc, LeaveProgram Dec),
    3A0 the frame of a step over (the watcher's frame, compared with Watcher.Frame),
    3A4/3A8/3B4 string lists created by Create 0x8CB594 (TStringList.Create) and freed by Destroy 0x8CB614;
        3B4 sets CaseSensitive (a TStringList member),
    3AC no access in any build (owner decision 2026-12-07),
    3B0 the current watcher (SourcePoint stores it; LeaveProgram clears it),
    3B8/3B9 Booleans (stores 0/1): leave the wait loop / run until a breakpoint or the step frame.
  3BA..3BB is the alignment before the interface pointer. Names do not reach the image (descriptive).
  Boundaries: the form's other methods (accepted in other layers) as dep_<VA>; FormCreate and the published handlers
  are declared with the form (FormCreate with its round 273 body). No DFM: the components are not created here. }
{$G+}
interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, ActnList, ImgList,
  Buttons, SynEdit, SynEditTypes, SynHighlighterPas, dsDebugger, DsLocations, GC008CC794;

type
  { unused declaration dropped by the linker; the native thunk/IMT alignment shows one more DCU item here (size 1 mod
    4); no build keeps a trace of it; owner rule (b) extension 2026-12-07 }
  TUnused = record
    S: string;
  end;

  TFormDWSDebugger = class(TForm, IDSDebugger)
    ActionList: TActionList;
    ActionDebugStepOver: TAction;
    Splitter2: TSplitter;
    ImageList: TImageList;
    ActionDebugSetBreakpoint: TAction;
    ActionDebugRun: TAction;
    ActionEditWatch: TAction;
    PanelMenu: TPanel;
    PanelToolbar2: TPanel;
    PanelToolbar1: TPanel;
    ToolBar: TToolBar;
    ToolButtonStepOver: TToolButton;
    ToolButtonDebugRun: TToolButton;
    ToolButtonBreakpoint: TToolButton;
    ToolButton1: TToolButton;
    PanelWatches: TPanel;
    Panel1: TPanel;
    ListBoxWatches: TListBox;
    PanelWatchStack: TPanel;
    Panel2: TPanel;
    ListBoxStack: TListBox;
    SpeedButtonAddStackVariable: TSpeedButton;
    SpeedButtonDeleteStackVariable: TSpeedButton;
    SpeedButtonEvaluate: TSpeedButton;
    Splitter1: TSplitter;
    ToolButtonStepInto: TToolButton;
    ActionDebugStepInto: TAction;
    ToolButton2: TToolButton;
    ActionAddStackVariable: TAction;
    ActionDeleteStackVariable: TAction;
    ActionEvaluateScript: TAction;
    ToolButtonDeleteAllBreakpoints: TToolButton;
    ToolButtonDebugger: TToolButton;
    SpeedButtonDeleteWatch: TSpeedButton;
    SpeedButtonAddWatch: TSpeedButton;
    ActionDeleteWatch: TAction;
    ActionAddWatch: TAction;
    PanelEditor: TPanel;
    CheckBoxWatches: TCheckBox;
    procedure ActionDebugStepOverExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionDebugRunExecute(Sender: TObject);
    procedure ActionEditWatchExecute(Sender: TObject);
    procedure ListBoxStackDblClick(Sender: TObject);
    procedure ActionDebugStepIntoExecute(Sender: TObject);
    procedure ActionAddStackVariableExecute(Sender: TObject);
    procedure ActionDeleteStackVariableExecute(Sender: TObject);
    procedure ActionEvaluateScriptExecute(Sender: TObject);
    procedure ListBoxWatchesDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
    procedure ToolButtonDeleteAllBreakpointsClick(Sender: TObject);
    procedure ToolButtonDebuggerClick(Sender: TObject);
    procedure ListBoxStackDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
    procedure ActionDeleteWatchExecute(Sender: TObject);
    procedure ActionAddWatchExecute(Sender: TObject);
    procedure ListBoxWatchesMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure FormCreate(Sender: TObject);
    procedure SynEditGutterClick(Sender: TObject; Button: TMouseButton; X, Y, Line: Integer; Mark: TSynEditMark);
    procedure SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG: TColor);
    procedure SynEditMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure SynEditMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
  private
    FSynEdit: TSynEdit;
    FHighlighter: TSynPasSyn;
    FProgramLevel: Integer;
    FStepFrame: Pointer;
    FWatchValues: TStringList;
    FStackValues: TStringList;
    FUnknown3AC: Integer;   // no access in any build; type not evidenced; owner decision 2026-12-07
    FWatcher: TWatcherView;
    FBreakpoints: TStringList;
    FResume: Boolean;
    FRunning: Boolean;
    procedure dep_008CAA5C;
    function dep_008CB2E4(Line: Integer): Boolean;
    procedure dep_008CB844(Debugging: Boolean);
    { IDSDebugger }
    procedure EnterProgram(Watcher: TWatcherView);
    procedure SourcePoint(Watcher: TWatcherView);
    procedure LeaveProgram(Watcher: TWatcherView);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  end;

  { View of the script state the debugger shows (_Unit323 TXBaseState VMT 0x862548 size 0x20 / TXDWSState VMT 0x862630
    size 0x30; no RTTI names their unit): round 341's view up to the name, round 241's state flag getter 0x864A80 as a
    boundary; TXDWSState named by its native VMT-76 slot for the checked class-reference binding (as round 273's
    TSynPasSyn; declared after the form, whose interface block opens the unit as natively). Borrowed view: no
    allocation, destruction or VMT installation. }
  TXBaseState = class(TObject)
  private
    F4: Integer;
    FName: string;                    // 08
  public
    function dep_00864A80: Boolean;   // the state flag $20 of +12
    property Name: string read FName;
  end;
  TC008625E4 = class(TXBaseState)
  end;
  TXDWSState = TC008625E4;

implementation

constructor TFormDWSDebugger.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FWatchValues := TStringList.Create;
  FStackValues := TStringList.Create;
  FBreakpoints := TStringList.Create;
  FBreakpoints.CaseSensitive := False;
end;

destructor TFormDWSDebugger.Destroy;
begin
  FWatchValues.Free;
  FStackValues.Free;
  FBreakpoints.Free;
  inherited Destroy;
end;

function TXBaseState.dep_00864A80: Boolean; begin Result := False; end;

procedure TFormDWSDebugger.dep_008CAA5C; begin end;
function TFormDWSDebugger.dep_008CB2E4(Line: Integer): Boolean; begin Result := False; end;
procedure TFormDWSDebugger.dep_008CB844(Debugging: Boolean); begin end;

procedure TFormDWSDebugger.ActionDebugStepOverExecute(Sender: TObject); begin end;
procedure TFormDWSDebugger.FormClose(Sender: TObject; var Action: TCloseAction); begin end;
procedure TFormDWSDebugger.ActionDebugRunExecute(Sender: TObject); begin end;
procedure TFormDWSDebugger.ActionEditWatchExecute(Sender: TObject); begin end;
procedure TFormDWSDebugger.ListBoxStackDblClick(Sender: TObject); begin end;
procedure TFormDWSDebugger.ActionDebugStepIntoExecute(Sender: TObject); begin end;
procedure TFormDWSDebugger.ActionAddStackVariableExecute(Sender: TObject); begin end;
procedure TFormDWSDebugger.ActionDeleteStackVariableExecute(Sender: TObject); begin end;
procedure TFormDWSDebugger.ActionEvaluateScriptExecute(Sender: TObject); begin end;
procedure TFormDWSDebugger.ListBoxWatchesDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState); begin end;
procedure TFormDWSDebugger.ToolButtonDeleteAllBreakpointsClick(Sender: TObject); begin end;
procedure TFormDWSDebugger.ToolButtonDebuggerClick(Sender: TObject); begin end;
procedure TFormDWSDebugger.ListBoxStackDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState); begin end;
procedure TFormDWSDebugger.ActionDeleteWatchExecute(Sender: TObject); begin end;
procedure TFormDWSDebugger.ActionAddWatchExecute(Sender: TObject); begin end;
procedure TFormDWSDebugger.ListBoxWatchesMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); begin end;
procedure TFormDWSDebugger.SynEditGutterClick(Sender: TObject; Button: TMouseButton; X, Y, Line: Integer; Mark: TSynEditMark); begin end;
procedure TFormDWSDebugger.SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG: TColor); begin end;
procedure TFormDWSDebugger.SynEditMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); begin end;
procedure TFormDWSDebugger.SynEditMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); begin end;

procedure TFormDWSDebugger.FormCreate(Sender: TObject);
begin
  FHighlighter := TSynPasSyn.Create(Self);
  FHighlighter.CommentAttri.Foreground := clGreen;
  FHighlighter.KeyAttri.Foreground := clMaroon;
  FHighlighter.KeyAttri.Style := [fsBold];
  FHighlighter.NumberAttri.Foreground := clMaroon;
  FHighlighter.NumberAttri.Style := [fsBold];
  FHighlighter.StringAttri.Foreground := clNavy;
  FHighlighter.StringAttri.Style := [fsBold];
  FSynEdit := TSynEdit.Create(Self);
  FSynEdit.Parent := PanelEditor;
  FSynEdit.ParentWindow := PanelEditor.Handle;
  FSynEdit.Align := alClient;
  FSynEdit.Highlighter := FHighlighter;
  FSynEdit.Gutter.ShowLineNumbers := True;
  FSynEdit.Gutter.LineNumberStart := 0;
  FSynEdit.WantTabs := True;
  FSynEdit.WantReturns := True;
  FSynEdit.Font.Charset := DEFAULT_CHARSET;
  with FSynEdit do
    Options := Options + [eoTrimTrailingSpaces] - [eoSmartTabs];
  FSynEdit.TabWidth := 3;
  FSynEdit.UndoList.MaxUndoActions := 65000;
  with FSynEdit do
  begin
    OnGutterClick := SynEditGutterClick;
    OnSpecialLineColors := SynEditSpecialLineColors;
    OnMouseMove := SynEditMouseMove;
    OnMouseDown := SynEditMouseDown;
  end;
end;

procedure TFormDWSDebugger.LeaveProgram(Watcher: TWatcherView);
begin
  if FProgramLevel > 0 then
  begin
    Dec(FProgramLevel);
    if FStepFrame = Watcher.Frame then FRunning := False;
    if FProgramLevel = 0 then
    begin
      FWatcher := nil;
      FResume := False;
      Close;
    end;
  end;
end;

procedure TFormDWSDebugger.SourcePoint(Watcher: TWatcherView);
begin
  FWatcher := Watcher;
  if FRunning = True then
    if (Watcher.Frame = FStepFrame) or dep_008CB2E4(Watcher.Line) then FRunning := False;
  if FRunning = False then
  begin
    FStepFrame := nil;
    Show;
    if TObject(FWatcher.ProgramObject.RootProgram.Native60) is TXDWSState then
    begin
      Caption := 'Script Debuger: state = ' + TXDWSState(FWatcher.ProgramObject.RootProgram.Native60).Name +
        '  Prog = ' + Watcher.ProgramObject.Slot1C;
      ToolButtonDebugger.Down := TXDWSState(FWatcher.ProgramObject.RootProgram.Native60).dep_00864A80;
    end
    else
      Caption := 'Script Debuger: Prog = ' + Watcher.ProgramObject.Slot1C;
    FSynEdit.Lines.BeginUpdate;
    FSynEdit.Tag := Watcher.Line;
    dep_008CAA5C;
    FSynEdit.CaretY := Watcher.Line + 1;
    FSynEdit.CaretX := Watcher.Column;
    with FSynEdit do
      if CaretY - TopLine + 2 > LinesInWindow then TopLine := CaretY - (LinesInWindow - 1) div 2;
    FSynEdit.Lines.EndUpdate;
    dep_008CB844(True);
    FRunning := False;
    FResume := False;
    while not FResume do dep_00900034.ProcessMessages;
    dep_008CB844(False);
  end;
end;

procedure TFormDWSDebugger.EnterProgram(Watcher: TWatcherView);
begin
  Inc(FProgramLevel);
  if FProgramLevel = 1 then FRunning := True;
end;

end.
