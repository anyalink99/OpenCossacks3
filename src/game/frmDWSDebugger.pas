unit frmDWSDebugger;

interface

uses {$IFNDEF LINUX}Windows, {$ENDIF}ActnList, Buttons, Classes, ComCtrls, Controls,
  ExtCtrls, Forms, Graphics, StdCtrls, {$IFNDEF LINUX}SynEdit, SynEditTypes,
  SynHighlighterPas, {$ENDIF}Types, dsDebugger, dsProgram;

type
  TDebuggerStatus = (dsStep, dsBreakpoint); // @size $01

  TFormDWSDebugger = class(TForm, IDSDebugger) // @size $3C0
  published
    ActionList: TActionList; // @offset $2F8
    ActionDebugStepOver: TAction; // @offset $2FC
    Splitter2: TSplitter; // @offset $300
    ImageList: TImageList; // @offset $304
    ActionDebugSetBreakpoint: TAction; // @offset $308
    ActionDebugRun: TAction; // @offset $30C
    ActionEditWatch: TAction; // @offset $310
    PanelMenu: TPanel; // @offset $314
    PanelToolbar2: TPanel; // @offset $318
    PanelToolbar1: TPanel; // @offset $31C
    ToolBar: TToolBar; // @offset $320
    ToolButtonStepOver: TToolButton; // @offset $324
    ToolButtonDebugRun: TToolButton; // @offset $328
    ToolButtonBreakpoint: TToolButton; // @offset $32C
    ToolButton1: TToolButton; // @offset $330
    PanelWatches: TPanel; // @offset $334
    Panel1: TPanel; // @offset $338
    ListBoxWatches: TListBox; // @offset $33C
    PanelWatchStack: TPanel; // @offset $340
    Panel2: TPanel; // @offset $344
    ListBoxStack: TListBox; // @offset $348
    SpeedButtonAddStackVariable: TSpeedButton; // @offset $34C
    SpeedButtonDeleteStackVariable: TSpeedButton; // @offset $350
    SpeedButtonEvaluate: TSpeedButton; // @offset $354
    Splitter1: TSplitter; // @offset $358
    ToolButtonStepInto: TToolButton; // @offset $35C
    ActionDebugStepInto: TAction; // @offset $360
    ToolButton2: TToolButton; // @offset $364
    ActionAddStackVariable: TAction; // @offset $368
    ActionDeleteStackVariable: TAction; // @offset $36C
    ActionEvaluateScript: TAction; // @offset $370
    ToolButtonDeleteAllBreakpoints: TToolButton; // @offset $374
    ToolButtonDebugger: TToolButton; // @offset $378
    SpeedButtonDeleteWatch: TSpeedButton; // @offset $37C
    SpeedButtonAddWatch: TSpeedButton; // @offset $380
    ActionDeleteWatch: TAction; // @offset $384
    ActionAddWatch: TAction; // @offset $388
    PanelEditor: TPanel; // @offset $38C
    CheckBoxWatches: TCheckBox; // @offset $390
    procedure ActionDebugStepOverExecute(Sender: TObject); // @addr $8CA9D8
    procedure FormClose(Sender: TObject; var Action: TCloseAction); // @addr $8CAA48
    procedure ActionDebugRunExecute(Sender: TObject); // @addr $8CAA28
    procedure ActionEditWatchExecute(Sender: TObject); // @addr $8CAFA0
    procedure ListBoxStackDblClick(Sender: TObject); // @addr $8CB180
    procedure ActionDebugStepIntoExecute(Sender: TObject); // @addr $8CAA08
    procedure ActionAddStackVariableExecute(Sender: TObject); // @addr $8CB65C
    procedure ActionDeleteStackVariableExecute(Sender: TObject); // @addr $8CB7B4
    procedure ActionEvaluateScriptExecute(Sender: TObject); // @addr $8CB8CC
    procedure ListBoxWatchesDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState); // @addr $8CB914
    procedure ToolButtonDeleteAllBreakpointsClick(Sender: TObject); // @addr $8CBC34
    procedure ToolButtonDebuggerClick(Sender: TObject); // @addr $8CBC90
    procedure ListBoxStackDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState); // @addr $8CBD1C
    procedure ActionDeleteWatchExecute(Sender: TObject); // @addr $8CBF74
    procedure ActionAddWatchExecute(Sender: TObject); // @addr $8CBFDC
    procedure ListBoxWatchesMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $8CC0A4
    procedure FormCreate(Sender: TObject); // @addr $8CC0EC
{$IFNDEF LINUX}
    procedure SynEditGutterClick(Sender: TObject; Button: TMouseButton; X, Y, Line: Integer; Mark: TSynEditMark); // @addr $8CC2E8
{$ENDIF}
    procedure SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean; var Foreground, Background: TColor); // @addr $8CC328
    procedure SynEditMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); // @addr $8CC4F0
    procedure SynEditMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer); // @addr $8CC6C0
  public
    FEditor: {$IFDEF LINUX}TMemo{$ELSE}TSynEdit{$ENDIF}; // @offset $394
{$IFNDEF LINUX}
    FHighlighter: TSynPasSyn; // @offset $398
{$ENDIF}
    FActivePrograms: Integer; // @offset $39C
    FStepStackDepth: Integer; // @offset $3A0
    FPreviousWatches: TStringList; // @offset $3A4
    FPreviousStack: TStringList; // @offset $3A8
    FReserved3AC: Cardinal; // @offset $3AC
    FWatcher: TDSWatcher; // @offset $3B0
    FWatchNames: TStringList; // @offset $3B4
    FResume: Boolean; // @offset $3B8
    FStatus: TDebuggerStatus; // @offset $3B9
    function GetKeyAtMouse(Editor: {$IFDEF LINUX}TMemo{$ELSE}TSynEdit{$ENDIF}): AnsiString; // @addr $8CC3A8
    procedure RefreshScript; // @addr $8CAA5C
    constructor Create(AOwner: TComponent); override; // @addr $8CB594 @slot $2C
    destructor Destroy; override; // @addr $8CB614
    function IsDisabled: Boolean; // @addr $8CB514
    function IsBreakpoint(Line: Integer): Boolean; // @addr $8CB2E4
    procedure SetBreakpoint(Line: Integer; Enabled: Boolean); // @addr $8CB3AC
    procedure EnableUI(Enabled: Boolean); // @addr $8CB844
    procedure OnStart(Watcher: TDSWatcher); // @addr $8CC9F4
    procedure OnEvalLine(Watcher: TDSWatcher); // @addr $8CC794
    procedure OnEnd(Watcher: TDSWatcher); // @addr $8CC754
  end;

{$IF DEFINED(LINUX) OR DEFINED(FPC)}
function GetOrCreateFormDebugger: TFormDWSDebugger;
{$IFEND}

implementation

uses {$IFDEF FPC}LCLType, {$ENDIF}Dialogs, Math, SysUtils, dsBase, frmDMScriptEvaluate, XDMScript, XStateMachine{$IFNDEF LINUX}, SynEditHighlighter,
  SynEditMiscClasses, SynEditTextBuffer{$ENDIF};

{$R *.dfm}

var
  DebuggerForm: TFormDWSDebugger; // @addr $9059D0

{$IF DEFINED(LINUX) OR DEFINED(FPC)}
function GetOrCreateFormDebugger: TFormDWSDebugger;
begin
  if DebuggerForm = nil then
  begin
    DebuggerForm := TFormDWSDebugger.Create(nil);
    SetDScriptDebuger(DebuggerForm);
  end;
  Result := DebuggerForm;
end;
{$IFEND}

{ @routine $8CA9D8 TFormDWSDebugger_ActionDebugStepOverExecute }
procedure TFormDWSDebugger.ActionDebugStepOverExecute(Sender: TObject);
begin
  if not IsDisabled then
  begin
    FResume := True;
    FStatus := dsBreakpoint;
    FStepStackDepth := FWatcher.StackDepth;
  end;
end;
{ @end $8CA9D8 }

{ @routine $8CAA08 TFormDWSDebugger_ActionDebugStepIntoExecute }
procedure TFormDWSDebugger.ActionDebugStepIntoExecute(Sender: TObject);
begin
  if not IsDisabled then
  begin
    FResume := True;
    FStatus := dsStep;
  end;
end;
{ @end $8CAA08 }

{ @routine $8CAA28 TFormDWSDebugger_ActionDebugRunExecute }
procedure TFormDWSDebugger.ActionDebugRunExecute(Sender: TObject);
begin
  if not IsDisabled then
  begin
    FStatus := dsBreakpoint;
    FResume := True;
  end;
end;
{ @end $8CAA28 }

{ @routine $8CAA48 TFormDWSDebugger_FormClose }
procedure TFormDWSDebugger.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caHide;
  FResume := True;
  FStatus := dsBreakpoint;
end;
{ @end $8CAA48 }

{ @routine $8CAA5C TFormDWSDebugger_RefreshScript }
procedure TFormDWSDebugger.RefreshScript;
var
  Index, LeftChar, TopLine, TopIndex, ItemIndex: Integer;
  StackValue: AnsiString;
  Symbol: TDSBaseObject;
  Value: Variant;
  Cursor: {$IFDEF LINUX}TPoint{$ELSE}TBufferCoord{$ENDIF};
  {$IFNDEF LINUX}Editor: TSynEdit;{$ENDIF}
begin
  if not IsDisabled then
  begin
    TopIndex := ListBoxWatches.TopIndex;
    ItemIndex := ListBoxWatches.ItemIndex;
    FPreviousWatches.Assign(ListBoxWatches.Items);
    FPreviousStack.Assign(ListBoxStack.Items);
    ListBoxWatches.Items.BeginUpdate;
    ListBoxWatches.Items.Clear;
    try
      for Index := 0 to FWatchNames.Count - 1 do
      begin
        FWatcher.WatchValue(FWatchNames[Index], Symbol, Value);
        if Symbol is TDSVariable then
          ListBoxWatches.AddItem(LowerCase(TDSVariable(Symbol).ValueType.Name[1]) + ': ' +
            FWatchNames[Index] + '=' + AnsiString(Value), Symbol)
        else if Symbol is TDSTypeBase then
          ListBoxWatches.AddItem(LowerCase(Symbol.Name[1]) + ': ' +
            FWatchNames[Index] + ' = ' + AnsiString(Value), Symbol)
        else if Assigned(Symbol) then
          ListBoxWatches.AddItem('*: ' + Symbol.ToString, nil)
        else
          ListBoxWatches.AddItem(FWatchNames[Index] + ' = <nil>', nil);
      end;
    finally
      ListBoxWatches.ItemIndex := Min(ItemIndex, ListBoxWatches.Count - 1);
      ListBoxWatches.TopIndex := TopIndex;
      ListBoxWatches.Items.EndUpdate;
    end;
    TopIndex := ListBoxStack.TopIndex;
    ItemIndex := ListBoxStack.ItemIndex;
    ListBoxStack.Items.BeginUpdate;
    ListBoxStack.Items.Clear;
    try
      if Assigned(DMScript.FCurrentStateMachine) then
        for Index := 0 to DMScript.FCurrentStateMachine.FStack.GetCount - 1 do
        begin
          StackValue := DMScript.FCurrentStateMachine.FStack.GetValueByIndex(Index);
          ListBoxStack.AddItem(IntToStr(Index) + ': ' +
            DMScript.FCurrentStateMachine.FStack.GetNameByIndex(Index) + ' = ' + StackValue, nil);
        end;
    finally
      ListBoxStack.ItemIndex := Min(ItemIndex, ListBoxStack.Count - 1);
      ListBoxStack.TopIndex := TopIndex;
      ListBoxStack.Items.EndUpdate;
    end;
    {$IFDEF LINUX}
    FEditor.Lines.Text := FWatcher.GetCurrentProgram.SourceName;
    {$ELSE}
    Cursor := FEditor.CaretXY;
    Editor := FEditor;
    LeftChar := Editor.LeftChar;
    TopLine := Editor.TopLine;
    Editor.Lines.Text := FWatcher.GetCurrentProgram.SourceName;
    FEditor.LeftChar := LeftChar;
    FEditor.TopLine := TopLine;
    FEditor.CaretXY := Cursor;
    {$ENDIF}
  end;
end;
{ @end $8CAA5C }

{ @routine $8CAFA0 TFormDWSDebugger_ActionEditWatchExecute }
procedure TFormDWSDebugger.ActionEditWatchExecute(Sender: TObject);
var
  Text: AnsiString;
  Value: Variant;
  Symbol: TDSBaseObject;
begin
  if not IsDisabled and (ListBoxWatches.ItemIndex >= 0) then
  begin
    if FWatcher.WatchValue(FWatchNames[ListBoxWatches.ItemIndex], Symbol, Value) and
       ((Symbol is TDSVariable) or (Symbol is TDSTypeBase)) then
    begin
      Text := Value;
      if InputQuery('Edit ''' + FWatchNames[ListBoxWatches.ItemIndex] + #39,
        'Enter new value', Text) then
        if not FWatcher.SetWatchValue(FWatchNames[ListBoxWatches.ItemIndex], Text) then
          ShowMessage('Can' + #39 + 't set value');
    end;
    RefreshScript;
  end;
end;
{ @end $8CAFA0 }

{ @routine $8CB180 TFormDWSDebugger_ListBoxStackDblClick }
procedure TFormDWSDebugger.ListBoxStackDblClick(Sender: TObject);
var
  Value: AnsiString;
begin
  if not IsDisabled and Assigned(DMScript.FCurrentStateMachine) and
     (ListBoxStack.ItemIndex >= 0) then
  begin
    Value := DMScript.FCurrentStateMachine.FStack.GetValueByIndex(ListBoxStack.ItemIndex);
    Value := InputBox('Edit ''' +
      DMScript.FCurrentStateMachine.FStack.GetNameByIndex(ListBoxStack.ItemIndex) +
      ''' stack variable', 'Enter new value', Value);
    DMScript.FCurrentStateMachine.FStack.SetValueByIndex(ListBoxStack.ItemIndex, Value);
    RefreshScript;
  end;
end;
{ @end $8CB180 }

{ @routine $8CB2E4 TFormDWSDebugger_IsBreakpoint }
function TFormDWSDebugger.IsBreakpoint(Line: Integer): Boolean;
var
  Breakpoints: TXBreakpoints;
  Index: Integer;
begin
  Breakpoints := nil;
  Result := False;
  if IsDisabled then Exit;
  if not (FWatcher.GetCurrentProgram.GetLevel0Program.DebugOwner is TXDWSState) then Exit;
  Breakpoints := TXDWSState(FWatcher.GetCurrentProgram.GetLevel0Program.DebugOwner).FBreakpoints;
  for Index := High(Breakpoints) downto 0 do
    if Line = Breakpoints[Index] then
    begin
      Result := True;
      Exit;
    end;
end;
{ @end $8CB2E4 }

{ @routine $8CB3AC TFormDWSDebugger_SetBreakpoint }
procedure TFormDWSDebugger.SetBreakpoint(Line: Integer; Enabled: Boolean);
var
  Breakpoints: TXBreakpoints;
  Index: Integer;
begin
  if not IsDisabled then
    if FWatcher.GetCurrentProgram.GetLevel0Program.DebugOwner is TXDWSState then
    begin
      Breakpoints := TXDWSState(FWatcher.GetCurrentProgram.GetLevel0Program.DebugOwner).FBreakpoints;
      if Enabled then
      begin
        if IsBreakpoint(Line) then Exit;
        SetLength(Breakpoints, High(Breakpoints) + 2);
        Breakpoints[High(Breakpoints)] := Line;
      end
      else
        for Index := High(Breakpoints) downto 0 do
          if Line = Breakpoints[Index] then
          begin
            Breakpoints[Index] := Breakpoints[High(Breakpoints)];
            SetLength(Breakpoints, High(Breakpoints));
            Break;
          end;
      TXDWSState(FWatcher.GetCurrentProgram.GetLevel0Program.DebugOwner).FBreakpoints := Breakpoints;
    end;
end;
{ @end $8CB3AC }

{ @routine $8CB514 TFormDWSDebugger_IsDisabled }
function TFormDWSDebugger.IsDisabled: Boolean;
begin
  try
    Result := not (Assigned(FWatcher) and (FWatcher.GetCurrentProgram <> nil));
  except
    Result := True;
    FActivePrograms := 0;
    FWatcher := nil;
    FResume := False;
    Close;
  end;
end;
{ @end $8CB514 }

{ @routine $8CB594 TFormDWSDebugger_Create }
constructor TFormDWSDebugger.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FPreviousWatches := TStringList.Create;
  FPreviousStack := TStringList.Create;
  FWatchNames := TStringList.Create;
  FWatchNames.CaseSensitive := False;
end;
{ @end $8CB594 }

{ @routine $8CB614 TFormDWSDebugger_Destroy }
destructor TFormDWSDebugger.Destroy;
begin
  FPreviousWatches.Free;
  FPreviousStack.Free;
  FWatchNames.Free;
  inherited Destroy;
end;
{ @end $8CB614 }

{ @routine $8CB65C TFormDWSDebugger_ActionAddStackVariableExecute }
procedure TFormDWSDebugger.ActionAddStackVariableExecute(Sender: TObject);
var
  Entry: AnsiString;
  Separator: Integer;
begin
  if not IsDisabled and Assigned(DMScript.FCurrentStateMachine) then
  begin
    Entry := InputBox('Add new stack variable', 'Name = value', Entry);
    Separator := Pos('=', Entry);
    if Separator <= 1 then
      ShowMessage('Invalid format')
    else
    begin
      DMScript.FCurrentStateMachine.FStack.SetValueByName(Copy(Entry, 1, Separator - 1),
        Trim(Copy(Entry, Separator + 1, Length(Entry))));
      RefreshScript;
    end;
  end;
end;
{ @end $8CB65C }

{ @routine $8CB7B4 TFormDWSDebugger_ActionDeleteStackVariableExecute }
procedure TFormDWSDebugger.ActionDeleteStackVariableExecute(Sender: TObject);
begin
  if not IsDisabled and Assigned(DMScript.FCurrentStateMachine) and
     (DMScript.FCurrentStateMachine.FStack.GetCount > 0) and (ListBoxStack.ItemIndex >= 0) and
     (ListBoxStack.ItemIndex < DMScript.FCurrentStateMachine.FStack.GetCount) then
  begin
    DMScript.FCurrentStateMachine.FStack.Delete(ListBoxStack.ItemIndex);
    RefreshScript;
  end;
end;
{ @end $8CB7B4 }

{ @routine $8CB844 TFormDWSDebugger_EnableUI }
procedure TFormDWSDebugger.EnableUI(Enabled: Boolean);
begin
  Application.MainForm.Enabled := not Enabled;
  ActionDebugStepOver.Enabled := Enabled;
  ActionDebugStepInto.Enabled := Enabled;
  ActionDebugRun.Enabled := Enabled;
  ActionDebugSetBreakpoint.Enabled := Enabled;
  ActionDeleteStackVariable.Enabled := Enabled;
  ActionAddStackVariable.Enabled := Enabled;
  ActionEditWatch.Enabled := Enabled;
  ActionEvaluateScript.Enabled := Enabled;
end;
{ @end $8CB844 }

{ @routine $8CB8CC TFormDWSDebugger_ActionEvaluateScriptExecute }
procedure TFormDWSDebugger.ActionEvaluateScriptExecute(Sender: TObject);
begin
  if not IsDisabled then
  begin
    EnableUI(False);
    FormScriptEvaluate.Show;
    FormScriptEvaluate.OnEnter := nil;
    FormScriptEvaluate.OnExit := nil;
    EnableUI(True);
  end;
end;
{ @end $8CB8CC }

{ @routine $8CB914 TFormDWSDebugger_ListBoxWatchesDrawItem }
procedure TFormDWSDebugger.ListBoxWatchesDrawItem(Control: TWinControl; Index: Integer;
  Rect: TRect; State: TOwnerDrawState);
var
  Changed: Boolean;
  PreviousIndex: Integer;
begin
  Changed := False;
  if (Index >= 0) and (Index < ListBoxWatches.Count) then
  begin
    if (FPreviousWatches.Count > 0) and Assigned(ListBoxWatches.Items.Objects[Index]) then
    begin
      Changed := True;
      PreviousIndex := FPreviousWatches.IndexOfObject(ListBoxWatches.Items.Objects[Index]);
      if (PreviousIndex >= 0) and (ListBoxWatches.Count > PreviousIndex) then
        Changed := FPreviousWatches[PreviousIndex] <> ListBoxWatches.Items[PreviousIndex];
    end;
    if not Assigned(ListBoxWatches.Items.Objects[Index]) then
    begin
      ListBoxWatches.Canvas.Brush.Color := ListBoxWatches.Color;
      ListBoxWatches.Canvas.Pen.Color := clGrayText;
      ListBoxWatches.Canvas.Font.Color := clGrayText;
      ListBoxWatches.Canvas.Brush.Style := bsSolid;
    end
    else if (odSelected in State) or (odFocused in State) then
    begin
      ListBoxWatches.Canvas.Brush.Color := $F0CAA6;
      ListBoxWatches.Canvas.Pen.Color := clBlack;
      ListBoxWatches.Canvas.Font.Color := clBlack;
      ListBoxWatches.Canvas.Brush.Style := bsSolid;
    end
    else
    begin
      ListBoxWatches.Canvas.Brush.Color := ListBoxWatches.Color;
      ListBoxWatches.Canvas.Pen.Color := clBlack;
      ListBoxWatches.Canvas.Font.Color := clBlack;
      ListBoxWatches.Canvas.Brush.Style := bsSolid;
    end;
    ListBoxWatches.Canvas.FillRect(Rect);
    if Changed then
      ImageList.Draw(ListBoxWatches.Canvas, Rect.Left - 2, Rect.Top - 1, 0, True);
    ListBoxWatches.Canvas.Brush.Style := bsClear;
    ListBoxWatches.Canvas.TextOut(Rect.Left + 18, Rect.Top, ListBoxWatches.Items[Index]);
    if (odSelected in State) or (odFocused in State) then
    begin
      ListBoxWatches.Canvas.Pen.Color := clNavy;
      ListBoxWatches.Canvas.Rectangle(Rect);
    end;
  end;
end;
{ @end $8CB914 }

{ @routine $8CBC34 TFormDWSDebugger_ToolButtonDeleteAllBreakpointsClick }
procedure TFormDWSDebugger.ToolButtonDeleteAllBreakpointsClick(Sender: TObject);
begin
  if not IsDisabled then
  begin
    if FWatcher.GetCurrentProgram.GetLevel0Program.DebugOwner is TXDWSState then
      TXDWSState(FWatcher.GetCurrentProgram.GetLevel0Program.DebugOwner).FBreakpoints := nil;
    RefreshScript;
  end;
end;
{ @end $8CBC34 }

{ @routine $8CBC90 TFormDWSDebugger_ToolButtonDebuggerClick }
procedure TFormDWSDebugger.ToolButtonDebuggerClick(Sender: TObject);
begin
  if not IsDisabled then
    if FWatcher.GetCurrentProgram.GetLevel0Program.DebugOwner is TXDWSState then
    begin
      TXDWSState(FWatcher.GetCurrentProgram.GetLevel0Program.DebugOwner).SetDebugger(
        not TXDWSState(FWatcher.GetCurrentProgram.GetLevel0Program.DebugOwner).GetDebugger);
      ToolButtonDebugger.Down := TXDWSState(FWatcher.GetCurrentProgram.GetLevel0Program.DebugOwner).GetDebugger;
    end;
end;
{ @end $8CBC90 }

{ @routine $8CBD1C TFormDWSDebugger_ListBoxStackDrawItem }
procedure TFormDWSDebugger.ListBoxStackDrawItem(Control: TWinControl; Index: Integer;
  Rect: TRect; State: TOwnerDrawState);
var
  Changed: Boolean;
begin
  if (Index >= 0) and (Index < ListBoxStack.Count) then
  begin
    Changed := False;
    if (FPreviousStack.Count > 0) and (Index < FPreviousStack.Count) then
      Changed := FPreviousStack[Index] <> ListBoxStack.Items[Index];
    if (odSelected in State) or (odFocused in State) then
    begin
      ListBoxStack.Canvas.Brush.Color := $F0CAA6;
      ListBoxStack.Canvas.Pen.Color := clBlack;
      ListBoxStack.Canvas.Font.Color := clBlack;
      ListBoxStack.Canvas.Brush.Style := bsSolid;
    end
    else
    begin
      ListBoxStack.Canvas.Brush.Color := ListBoxStack.Color;
      ListBoxStack.Canvas.Pen.Color := clBlack;
      ListBoxStack.Canvas.Font.Color := clBlack;
      ListBoxStack.Canvas.Brush.Style := bsSolid;
    end;
    ListBoxStack.Canvas.FillRect(Rect);
    if Changed then
      ImageList.Draw(ListBoxStack.Canvas, Rect.Left - 2, Rect.Top - 1, 0, True);
    ListBoxStack.Canvas.Brush.Style := bsClear;
    ListBoxStack.Canvas.TextOut(Rect.Left + 18, Rect.Top, ListBoxStack.Items[Index]);
    if (odSelected in State) or (odFocused in State) then
    begin
      ListBoxStack.Canvas.Pen.Color := clNavy;
      ListBoxStack.Canvas.Rectangle(Rect);
    end;
  end;
end;
{ @end $8CBD1C }

{ @routine $8CBF74 TFormDWSDebugger_ActionDeleteWatchExecute }
procedure TFormDWSDebugger.ActionDeleteWatchExecute(Sender: TObject);
begin
  if not IsDisabled and (ListBoxWatches.ItemIndex >= 0) and
     (ListBoxWatches.ItemIndex < FWatchNames.Count) then
  begin
    FWatchNames.Delete(ListBoxWatches.ItemIndex);
    RefreshScript;
  end;
end;
{ @end $8CBF74 }

{ @routine $8CBFDC TFormDWSDebugger_ActionAddWatchExecute }
procedure TFormDWSDebugger.ActionAddWatchExecute(Sender: TObject);
var
  WatchName: AnsiString;
begin
  if not IsDisabled then
  begin
    WatchName := InputBox('Add new watch variable', 'Name', WatchName);
    if FWatchNames.IndexOf(WatchName) = -1 then
      FWatchNames.AddObject(WatchName, nil);
    RefreshScript;
  end;
end;
{ @end $8CBFDC }

{ @routine $8CC0A4 TFormDWSDebugger_ListBoxWatchesMouseDown }
procedure TFormDWSDebugger.ListBoxWatchesMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if (ssDouble in Shift) and (ListBoxWatches.ItemAtPos(Classes.Point(X, Y), True) = -1) then
    ActionAddWatch.Execute;
end;
{ @end $8CC0A4 }

{ @routine $8CC0EC TFormDWSDebugger_FormCreate }
procedure TFormDWSDebugger.FormCreate(Sender: TObject);
begin
  {$IFDEF LINUX}
  FEditor := TMemo.Create(Self);
  {$ELSE}
  FHighlighter := TSynPasSyn.Create(Self);
  FHighlighter.CommentAttri.Foreground := clGreen;
  FHighlighter.NumberAttri.Foreground := clMaroon;
  FHighlighter.NumberAttri.Style := [fsBold];
  FHighlighter.FloatAttri.Foreground := clMaroon;
  FHighlighter.FloatAttri.Style := [fsBold];
  FHighlighter.StringAttri.Foreground := clNavy;
  FHighlighter.StringAttri.Style := [fsBold];
  FEditor := TSynEdit.Create(Self);
  {$ENDIF}
  FEditor.Parent := PanelEditor;
  FEditor.ParentWindow := PanelEditor.Handle;
  FEditor.Align := alClient;
{$IFNDEF LINUX}
  FEditor.Highlighter := FHighlighter;
  FEditor.Gutter.ShowLineNumbers := True;
  FEditor.Gutter.LineNumberStart := 0;
{$ENDIF}
  FEditor.WantTabs := True;
  {$IFNDEF LINUX}FEditor.WantReturns := True;{$ENDIF}
  FEditor.Font.Charset := DEFAULT_CHARSET;
{$IFNDEF LINUX}
  FEditor.Options := (FEditor.Options + [eoTrimTrailingSpaces]) - [eoSmartTabs];
  FEditor.TabWidth := 3;
  FEditor.UndoList.MaxUndoActions := 65000;
  FEditor.OnGutterClick := SynEditGutterClick;
  FEditor.OnSpecialLineColors := SynEditSpecialLineColors;
{$ENDIF}
  FEditor.OnMouseMove := SynEditMouseMove;
  FEditor.OnMouseDown := SynEditMouseDown;
end;
{ @end $8CC0EC }

{$IFNDEF LINUX}
{ @routine $8CC2E8 TFormDWSDebugger_SynEditGutterClick }
procedure TFormDWSDebugger.SynEditGutterClick(Sender: TObject; Button: TMouseButton; X, Y, Line: Integer; Mark: TSynEditMark);
begin
  if not IsDisabled then
  begin
    SetBreakpoint(Line - 1, not IsBreakpoint(Line - 1));
    RefreshScript;
  end;
end;
{ @end $8CC2E8 }
{$ENDIF}

{ @routine $8CC328 TFormDWSDebugger_SynEditSpecialLineColors }
procedure TFormDWSDebugger.SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean; var Foreground, Background: TColor);
begin
  Line := Line - 1;
  if Line = FEditor.Tag then
  begin
    Special := True;
    if IsBreakpoint(Line) then
    begin
      Special := True;
      Background := clNavy;
      Foreground := clRed;
    end
    else
    begin
      Background := clNavy;
      Foreground := clWhite;
    end;
  end
  else if IsBreakpoint(Line) then
  begin
    Special := True;
    Background := clRed;
    Foreground := clWhite;
  end;
end;
{ @end $8CC328 }

{ @routine $8CC3A8 TFormDWSDebugger_GetKeyAtMouse }
function TFormDWSDebugger.GetKeyAtMouse(Editor: {$IFDEF LINUX}TMemo{$ELSE}TSynEdit{$ENDIF}): AnsiString;
{$IFDEF LINUX}
begin
  Result := '';
{$ELSE}
var
  Position: TBufferCoord;
  LineText: AnsiString;
  LineLength, WordEnd: Integer;
  WordChars: set of AnsiChar;
begin
  if Editor.GetPositionOfMouse(Position) then
  begin
    Result := '';
    if (Position.Line >= 1) and (Position.Line <= Editor.Lines.Count) then
    begin
      LineText := Editor.Lines[Position.Line - 1];
      LineLength := Length(LineText);
      if LineLength <> 0 then
      begin
        WordChars := ['.', '0'..'9', 'A'..'Z', '[', ']', '_', 'a'..'z',
          #192..#214, #216..#246, #248..#255];
        if (Position.Char >= 1) and (Position.Char <= LineLength + 1) and
          (LineText[Position.Char] in WordChars) then
        begin
          WordEnd := Position.Char;
          while (WordEnd <= LineLength) and (LineText[WordEnd] in WordChars) do
            Inc(WordEnd);
          while (Position.Char > 1) and (LineText[Position.Char - 1] in WordChars) do
            Dec(Position.Char);
          if WordEnd > Position.Char then
            Result := Copy(LineText, Position.Char, WordEnd - Position.Char);
        end;
      end;
    end;
  end;
{$ENDIF}
end;
{ @end $8CC3A8 }

{ @routine $8CC4F0 TFormDWSDebugger_SynEditMouseMove }
procedure TFormDWSDebugger.SynEditMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  Symbol: TDSBaseObject;
  Cursor: TPoint;
  Value: Variant;
{$IFDEF LINUX}
begin
  TMemo(Sender).Hint := '';
  if not IsDisabled and CheckBoxWatches.Checked then Application.HideHint;
{$ELSE}
begin
  TSynEdit(Sender).Hint := '';
  if not IsDisabled and CheckBoxWatches.Checked then
  begin
    if FWatcher.WatchValue(GetKeyAtMouse(TSynEdit(Sender)), Symbol, Value) then
    begin
      if IsVariable(Symbol) or IsType(Symbol) then
      begin
        Cursor := Mouse.CursorPos;
        TSynEdit(Sender).Hint := AnsiString(Value) + #13 + Symbol.ToString;
        Dec(Cursor.Y, 3 * (TSynEdit(Sender).LineHeight + 1));
        if TSynEdit(Sender).ScreenToClient(Cursor).Y < 0 then
          Cursor := Mouse.CursorPos;
      end
      else
      begin
        Cursor := Mouse.CursorPos;
        TSynEdit(Sender).Hint := Symbol.ToString;
        Dec(Cursor.Y, 2 * (TSynEdit(Sender).LineHeight + 1));
        if TSynEdit(Sender).ScreenToClient(Cursor).Y < 0 then
          Cursor := Mouse.CursorPos;
      end;
      TSynEdit(Sender).ShowHint := True;
      Application.ActivateHint(Cursor);
    end
    else
      Application.HideHint;
  end;
{$ENDIF}
end;
{ @end $8CC4F0 }

{ @routine $8CC6C0 TFormDWSDebugger_SynEditMouseDown }
procedure TFormDWSDebugger.SynEditMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  WatchName: AnsiString;
begin
  {$IFNDEF LINUX}
  if (Button = mbLeft) and (ssCtrl in Shift) then
  if Sender is TSynEdit then
  begin
    WatchName := GetKeyAtMouse(TSynEdit(Sender));
    if WatchName <> '' then
    begin
      if FWatchNames.IndexOf(WatchName) = -1 then
        FWatchNames.AddObject(WatchName, nil);
      RefreshScript;
    end;
  end;
  {$ENDIF}
end;
{ @end $8CC6C0 }

{ @routine $8CC754 TFormDWSDebugger_OnEnd }
procedure TFormDWSDebugger.OnEnd(Watcher: TDSWatcher);
begin
  if FActivePrograms > 0 then
  begin
    Dec(FActivePrograms);
    if FStepStackDepth = Watcher.StackDepth then
      FStatus := dsStep;
    if FActivePrograms = 0 then
    begin
      FWatcher := nil;
      FResume := False;
      Close;
    end;
  end;
end;
{ @end $8CC754 }

{ @routine $8CC794 TFormDWSDebugger_OnEvalLine }
procedure TFormDWSDebugger.OnEvalLine(Watcher: TDSWatcher);
begin
  FWatcher := Watcher;
  if FStatus = dsBreakpoint then
    if (Watcher.StackDepth = FStepStackDepth) or IsBreakpoint(Watcher.Line) then
      FStatus := dsStep;
  if FStatus = dsStep then
  begin
    FStepStackDepth := 0;
    Show;
    if FWatcher.GetCurrentProgram.GetLevel0Program.DebugOwner is TXDWSState then
    begin
      Caption := 'Script Debuger: state = ' +
        TXDWSState(FWatcher.GetCurrentProgram.GetLevel0Program.DebugOwner).FName +
        '  Prog = ' + Watcher.GetCurrentProgram.ToString;
      ToolButtonDebugger.Down :=
        TXDWSState(FWatcher.GetCurrentProgram.GetLevel0Program.DebugOwner).GetDebugger;
    end
    else
      Caption := 'Script Debuger: Prog = ' + Watcher.GetCurrentProgram.ToString;
    FEditor.Lines.BeginUpdate;
    FEditor.Tag := Watcher.Line;
    RefreshScript;
    {$IFDEF LINUX}
    FEditor.CaretPos := Classes.Point(Watcher.Line + 1, Watcher.Column);
    {$ELSE}
    FEditor.CaretY := Watcher.Line + 1;
    FEditor.CaretX := Watcher.Column;
    if FEditor.CaretY - FEditor.TopLine + 2 > FEditor.LinesInWindow then
      FEditor.TopLine := FEditor.CaretY - (FEditor.LinesInWindow - 1) div 2;
    {$ENDIF}
    FEditor.Lines.EndUpdate;
    EnableUI(True);
    FStatus := dsStep;
    FResume := False;
    while not FResume do
      Application.ProcessMessages;
    EnableUI(False);
  end;
end;
{ @end $8CC794 }

{ @routine $8CC9F4 TFormDWSDebugger_OnStart }
procedure TFormDWSDebugger.OnStart(Watcher: TDSWatcher);
begin
  FActivePrograms := FActivePrograms + 1;
  if FActivePrograms = 1 then
    FStatus := dsBreakpoint;
end;
{ @end $8CC9F4 }

// @unit-initialization $8CCA58
// @unit-finalization $8CCA0C
initialization
  DebuggerForm := {$IF DEFINED(LINUX) OR DEFINED(FPC)}nil{$ELSE}TFormDWSDebugger.Create(nil){$IFEND};
  SetDScriptDebuger(DebuggerForm);
finalization
  SetDScriptDebuger(nil);
  if DebuggerForm <> nil then
    FreeAndNil(DebuggerForm);
end.
