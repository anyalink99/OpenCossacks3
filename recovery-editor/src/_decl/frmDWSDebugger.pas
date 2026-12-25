unit frmDWSDebugger;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, ActnList, ExtCtrls, ComCtrls, StdCtrls,
  Buttons, SynEdit, SynHighlighterPas, dsDebugger;

type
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
    FWatchLines: TStringList;
    FStackLines: TStringList;
    FReserved: Integer;
    FWatcher: TDSWatcher;
    FWatches: TStringList;
    FResume: Boolean;
    FRunning: Boolean;
    function GetIdentifierAtMouse(Editor: TSynEdit): string;
    procedure EnterProgram(Watcher: TDSWatcher);
    procedure SourcePoint(Watcher: TDSWatcher);
    procedure LeaveProgram(Watcher: TDSWatcher);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure RefreshScript;
    function IsBreakPoint(Line: Integer): Boolean;
    procedure SetBreakPoint(Line: Integer; Add: Boolean);
    function IsDisabled: Boolean;
    procedure EnableUI(Debugging: Boolean);
  end;

var
  FormDWSDebugger: TFormDWSDebugger;

implementation

procedure TFormDWSDebugger.ActionDebugStepOverExecute(Sender: TObject); {@00728554}
begin
end;

procedure TFormDWSDebugger.FormClose(Sender: TObject; var Action: TCloseAction); {@007285C4}
begin
end;

procedure TFormDWSDebugger.ActionDebugRunExecute(Sender: TObject); {@007285A4}
begin
end;

procedure TFormDWSDebugger.ActionEditWatchExecute(Sender: TObject); {@00728B1C}
begin
end;

procedure TFormDWSDebugger.ListBoxStackDblClick(Sender: TObject); {@00728CFC}
begin
end;

procedure TFormDWSDebugger.ActionDebugStepIntoExecute(Sender: TObject); {@00728584}
begin
end;

procedure TFormDWSDebugger.ActionAddStackVariableExecute(Sender: TObject); {@007291D8}
begin
end;

procedure TFormDWSDebugger.ActionDeleteStackVariableExecute(Sender: TObject); {@00729330}
begin
end;

procedure TFormDWSDebugger.ActionEvaluateScriptExecute(Sender: TObject); {@00729448}
begin
end;

procedure TFormDWSDebugger.ListBoxWatchesDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState); {@00729490}
begin
end;

procedure TFormDWSDebugger.ToolButtonDeleteAllBreakpointsClick(Sender: TObject); {@007297B0}
begin
end;

procedure TFormDWSDebugger.ToolButtonDebuggerClick(Sender: TObject); {@0072980C}
begin
end;

procedure TFormDWSDebugger.ListBoxStackDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState); {@00729898}
begin
end;

procedure TFormDWSDebugger.ActionDeleteWatchExecute(Sender: TObject); {@00729AF0}
begin
end;

procedure TFormDWSDebugger.ActionAddWatchExecute(Sender: TObject); {@00729B58}
begin
end;

procedure TFormDWSDebugger.ListBoxWatchesMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); {@00729C20}
begin
end;

procedure TFormDWSDebugger.FormCreate(Sender: TObject); {@00729C68}
begin
end;

procedure TFormDWSDebugger.SynEditGutterClick(Sender: TObject; Button: TMouseButton; X, Y, Line: Integer; Mark: TSynEditMark); {@00729E64}
begin
end;

procedure TFormDWSDebugger.SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG: TColor); {@00729EA4}
begin
end;

procedure TFormDWSDebugger.SynEditMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); {@0072A06C}
begin
end;

procedure TFormDWSDebugger.SynEditMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); {@0072A23C}
begin
end;

function TFormDWSDebugger.GetIdentifierAtMouse(Editor: TSynEdit): string; {@00729F24}
begin
end;

procedure TFormDWSDebugger.EnterProgram(Watcher: TDSWatcher); {@0072A570}
begin
end;

procedure TFormDWSDebugger.SourcePoint(Watcher: TDSWatcher); {@0072A310}
begin
end;

procedure TFormDWSDebugger.LeaveProgram(Watcher: TDSWatcher); {@0072A2D0}
begin
end;

constructor TFormDWSDebugger.Create(AOwner: TComponent); {@00729110}
begin
end;

destructor TFormDWSDebugger.Destroy; {@00729190}
begin
end;

procedure TFormDWSDebugger.RefreshScript; {@007285D8}
begin
end;

function TFormDWSDebugger.IsBreakPoint(Line: Integer): Boolean; {@00728E60}
begin
end;

procedure TFormDWSDebugger.SetBreakPoint(Line: Integer; Add: Boolean); {@00728F28}
begin
end;

function TFormDWSDebugger.IsDisabled: Boolean; {@00729090}
begin
end;

procedure TFormDWSDebugger.EnableUI(Debugging: Boolean); {@007293C0}
begin
end;

end.
