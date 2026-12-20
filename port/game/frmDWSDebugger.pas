unit frmDWSDebugger;
{$I oc3.inc}

{ The game's script debugger form (native unit frmDWSDebugger, TFormDWSDebugger VMT 0x8CA28C, size 0x3C0), ported to
  the LCL. It implements DSDebugger.IDSDebugger (EnterProgram / SourcePoint / LeaveProgram) and is installed as the
  script debugger by the unit initialization.
  Published components in native FieldTable order (0x2F8..0x390), published methods as the native method table.
  The form's DFM is not among the recovered form resources: the components are created in code
  (CreateComponents) with the event wiring of the method table; their layout is descriptive.
  Private fields: 394 editor, 398 highlighter, 39C program depth, 3A0 step frame, 3A4/3A8 last shown watch / stack
  lines, 3AC unused, 3B0 current watcher, 3B4 watch names, 3B8 resume flag, 3B9 running flag. }

interface

uses Windows, SysUtils, Classes, Variants, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, ActnList,
  ImgList, Buttons, Dialogs, Math, Types, LCLType, SynEdit, SynEditTypes, SynEditMarks, SynHighlighterPas,
  DSDebugger;

type
  TFormDWSDebugger = class(TForm, IDSDebugger)
    ActionList: TActionList;                     { 2F8 }
    ActionDebugStepOver: TAction;                { 2FC }
    Splitter2: TSplitter;                        { 300 }
    ImageList: TImageList;                       { 304 }
    ActionDebugSetBreakpoint: TAction;           { 308 }
    ActionDebugRun: TAction;                     { 30C }
    ActionEditWatch: TAction;                    { 310 }
    PanelMenu: TPanel;                           { 314 }
    PanelToolbar2: TPanel;                       { 318 }
    PanelToolbar1: TPanel;                       { 31C }
    ToolBar: TToolBar;                           { 320 }
    ToolButtonStepOver: TToolButton;             { 324 }
    ToolButtonDebugRun: TToolButton;             { 328 }
    ToolButtonBreakpoint: TToolButton;           { 32C }
    ToolButton1: TToolButton;                    { 330 }
    PanelWatches: TPanel;                        { 334 }
    Panel1: TPanel;                              { 338 }
    ListBoxWatches: TListBox;                    { 33C }
    PanelWatchStack: TPanel;                     { 340 }
    Panel2: TPanel;                              { 344 }
    ListBoxStack: TListBox;                      { 348 }
    SpeedButtonAddStackVariable: TSpeedButton;   { 34C }
    SpeedButtonDeleteStackVariable: TSpeedButton; { 350 }
    SpeedButtonEvaluate: TSpeedButton;           { 354 }
    Splitter1: TSplitter;                        { 358 }
    ToolButtonStepInto: TToolButton;             { 35C }
    ActionDebugStepInto: TAction;                { 360 }
    ToolButton2: TToolButton;                    { 364 }
    ActionAddStackVariable: TAction;             { 368 }
    ActionDeleteStackVariable: TAction;          { 36C }
    ActionEvaluateScript: TAction;               { 370 }
    ToolButtonDeleteAllBreakpoints: TToolButton; { 374 }
    ToolButtonDebugger: TToolButton;             { 378 }
    SpeedButtonDeleteWatch: TSpeedButton;        { 37C }
    SpeedButtonAddWatch: TSpeedButton;           { 380 }
    ActionDeleteWatch: TAction;                  { 384 }
    ActionAddWatch: TAction;                     { 388 }
    PanelEditor: TPanel;                         { 38C }
    CheckBoxWatches: TCheckBox;                  { 390 }
    procedure ActionDebugStepOverExecute(Sender: TObject);                          { 0x8CA9D8 }
    procedure FormClose(Sender: TObject; var Action: TCloseAction);                 { 0x8CAA48 }
    procedure ActionDebugRunExecute(Sender: TObject);                               { 0x8CAA28 }
    procedure ActionEditWatchExecute(Sender: TObject);                              { 0x8CAFA0 }
    procedure ListBoxStackDblClick(Sender: TObject);                                { 0x8CB180 }
    procedure ActionDebugStepIntoExecute(Sender: TObject);                          { 0x8CAA08 }
    procedure ActionAddStackVariableExecute(Sender: TObject);                       { 0x8CB65C }
    procedure ActionDeleteStackVariableExecute(Sender: TObject);                    { 0x8CB7B4 }
    procedure ActionEvaluateScriptExecute(Sender: TObject);                         { 0x8CB8CC }
    procedure ListBoxWatchesDrawItem(Control: TWinControl; Index: Integer; ARect: TRect;
      State: TOwnerDrawState);                                                      { 0x8CB914 }
    procedure ToolButtonDeleteAllBreakpointsClick(Sender: TObject);                 { 0x8CBC34 }
    procedure ToolButtonDebuggerClick(Sender: TObject);                             { 0x8CBC90 }
    procedure ListBoxStackDrawItem(Control: TWinControl; Index: Integer; ARect: TRect;
      State: TOwnerDrawState);                                                      { 0x8CBD1C }
    procedure ActionDeleteWatchExecute(Sender: TObject);                            { 0x8CBF74 }
    procedure ActionAddWatchExecute(Sender: TObject);                               { 0x8CBFDC }
    procedure ListBoxWatchesMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer);                                                               { 0x8CC0A4 }
    procedure FormCreate(Sender: TObject);                                          { 0x8CC0EC }
    procedure SynEditGutterClick(Sender: TObject; X, Y, Line: Integer; Mark: TSynEditMark); { 0x8CC2E8 }
    procedure SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean;
      var FG, BG: TColor);                                                          { 0x8CC328 }
    procedure SynEditMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); { 0x8CC4F0 }
    procedure SynEditMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); { 0x8CC6C0 }
  private
    FSynEdit: TSynEdit;                          { 394 }
    FHighlighter: TSynPasSyn;                    { 398 }
    FProgramLevel: Integer;                      { 39C }
    FStepFrame: Pointer;                         { 3A0 }
    FWatchLines: TStringList;                    { 3A4 }
    FStackLines: TStringList;                    { 3A8 }
    FUnused3AC: Integer;                         { 3AC }
    FWatcher: TDSWatcher;                        { 3B0 }
    FWatches: TStringList;                       { 3B4 }
    FResume: Boolean;                            { 3B8 }
    FRunning: Boolean;                           { 3B9 }
    procedure CreateComponents;
    { IDSDebugger }
    procedure EnterProgram(Watcher: TDSWatcher);                                    { 0x8CC9F4 }
    procedure SourcePoint(Watcher: TDSWatcher);                                     { 0x8CC794 }
    procedure LeaveProgram(Watcher: TDSWatcher);                                    { 0x8CC754 }
  public
    constructor Create(AOwner: TComponent); override;                               { 0x8CB594 }
    destructor Destroy; override;                                                   { 0x8CB614 }
    procedure Sub_008CAA5C;                      { refresh the watch and stack lists and the source }
    function Sub_008CB2E4(Line: Integer): Boolean; { breakpoint at Line }
    procedure Sub_008CB3AC(Line: Integer; Add: Boolean); { add / remove a breakpoint }
    function Sub_008CB514: Boolean;              { no program to debug }
    procedure Sub_008CB844(Debugging: Boolean);  { enable the debug actions, disable the main form }
    function Sub_008CC3A8(Editor: TObject): AnsiString; { the identifier under the mouse }
    procedure Sub_008CC754(Watcher: TDSWatcher);
    procedure Sub_008CC794(Watcher: TDSWatcher);
    procedure Sub_008CC9F4(Watcher: TDSWatcher);
  end;

var
  G009059D0: TFormDWSDebugger;                   { the debugger form }

implementation

uses dsBase, XStateMachine, XDMScript, DSProgram, frmDMScriptEvaluate;

const
  { identifier characters of the hint / watch pick (the set at 0x8CC4D0) }
  IdentChars: set of AnsiChar = ['.', '0'..'9', 'A'..'[', ']', '_', 'a'..'z', #192..#214, #216..#246, #248..#255];
  clSelectedItem = TColor($F0CAA6);

{ ---------------------------------------------------------------------------------------------------------------- }

procedure TFormDWSDebugger.CreateComponents;

  function NewAction(const AName, ACaption: string; AOnExecute: TNotifyEvent): TAction;
  begin
    Result := TAction.Create(Self);
    Result.Name := AName;
    Result.Caption := ACaption;
    Result.ActionList := ActionList;
    Result.OnExecute := AOnExecute;
  end;

  function NewPanel(const AName: string; AParent: TWinControl; AAlign: TAlign): TPanel;
  begin
    Result := TPanel.Create(Self);
    Result.Name := AName;
    Result.Caption := '';
    Result.BevelOuter := bvNone;
    Result.Align := AAlign;
    Result.Parent := AParent;
  end;

  function NewToolButton(const AName: string; AAction: TAction): TToolButton;
  begin
    Result := TToolButton.Create(Self);
    Result.Name := AName;
    Result.Parent := ToolBar;
    if AAction <> nil then Result.Action := AAction
    else Result.Style := tbsSeparator;
  end;

  function NewSpeedButton(const AName: string; AParent: TWinControl; AAction: TAction): TSpeedButton;
  begin
    Result := TSpeedButton.Create(Self);
    Result.Name := AName;
    Result.Parent := AParent;
    Result.Align := alLeft;
    Result.Width := 24;
    Result.Action := AAction;
  end;

begin
  ActionList := TActionList.Create(Self);
  ActionList.Name := 'ActionList';
  ImageList := TImageList.Create(Self);
  ImageList.Name := 'ImageList';
  ActionList.Images := ImageList;
  ActionDebugStepOver := NewAction('ActionDebugStepOver', 'Step over', ActionDebugStepOverExecute);
  ActionDebugSetBreakpoint := NewAction('ActionDebugSetBreakpoint', 'Breakpoint', nil);
  ActionDebugRun := NewAction('ActionDebugRun', 'Run', ActionDebugRunExecute);
  ActionEditWatch := NewAction('ActionEditWatch', 'Edit watch', ActionEditWatchExecute);
  ActionDebugStepInto := NewAction('ActionDebugStepInto', 'Step into', ActionDebugStepIntoExecute);
  ActionAddStackVariable := NewAction('ActionAddStackVariable', 'Add', ActionAddStackVariableExecute);
  ActionDeleteStackVariable := NewAction('ActionDeleteStackVariable', 'Delete', ActionDeleteStackVariableExecute);
  ActionEvaluateScript := NewAction('ActionEvaluateScript', 'Evaluate', ActionEvaluateScriptExecute);
  ActionDeleteWatch := NewAction('ActionDeleteWatch', 'Delete', ActionDeleteWatchExecute);
  ActionAddWatch := NewAction('ActionAddWatch', 'Add', ActionAddWatchExecute);

  PanelMenu := NewPanel('PanelMenu', Self, alTop);
  PanelMenu.Height := 26;
  PanelToolbar1 := NewPanel('PanelToolbar1', PanelMenu, alClient);
  PanelToolbar2 := NewPanel('PanelToolbar2', PanelMenu, alRight);
  ToolBar := TToolBar.Create(Self);
  ToolBar.Name := 'ToolBar';
  ToolBar.Parent := PanelToolbar1;
  ToolBar.Images := ImageList;
  ToolButtonStepOver := NewToolButton('ToolButtonStepOver', ActionDebugStepOver);
  ToolButtonStepInto := NewToolButton('ToolButtonStepInto', ActionDebugStepInto);
  ToolButtonDebugRun := NewToolButton('ToolButtonDebugRun', ActionDebugRun);
  ToolButton1 := NewToolButton('ToolButton1', nil);
  ToolButtonBreakpoint := NewToolButton('ToolButtonBreakpoint', ActionDebugSetBreakpoint);
  ToolButtonDeleteAllBreakpoints := NewToolButton('ToolButtonDeleteAllBreakpoints', nil);
  ToolButtonDeleteAllBreakpoints.Style := tbsButton;
  ToolButtonDeleteAllBreakpoints.Caption := 'Delete all breakpoints';
  ToolButtonDeleteAllBreakpoints.OnClick := ToolButtonDeleteAllBreakpointsClick;
  ToolButton2 := NewToolButton('ToolButton2', nil);
  ToolButtonDebugger := NewToolButton('ToolButtonDebugger', nil);
  ToolButtonDebugger.Style := tbsCheck;
  ToolButtonDebugger.Caption := 'Debugger';
  ToolButtonDebugger.OnClick := ToolButtonDebuggerClick;

  PanelWatches := NewPanel('PanelWatches', Self, alRight);
  PanelWatches.Width := 250;
  Splitter1 := TSplitter.Create(Self);
  Splitter1.Name := 'Splitter1';
  Splitter1.Align := alRight;
  Splitter1.Parent := Self;
  Panel1 := NewPanel('Panel1', PanelWatches, alTop);
  Panel1.Height := 24;
  CheckBoxWatches := TCheckBox.Create(Self);
  CheckBoxWatches.Name := 'CheckBoxWatches';
  CheckBoxWatches.Caption := 'Hints';
  CheckBoxWatches.Align := alRight;
  CheckBoxWatches.Parent := Panel1;
  SpeedButtonAddWatch := NewSpeedButton('SpeedButtonAddWatch', Panel1, ActionAddWatch);
  SpeedButtonDeleteWatch := NewSpeedButton('SpeedButtonDeleteWatch', Panel1, ActionDeleteWatch);
  ListBoxWatches := TListBox.Create(Self);
  ListBoxWatches.Name := 'ListBoxWatches';
  ListBoxWatches.Align := alClient;
  ListBoxWatches.Style := lbOwnerDrawFixed;
  ListBoxWatches.Parent := PanelWatches;
  ListBoxWatches.OnDrawItem := ListBoxWatchesDrawItem;
  ListBoxWatches.OnMouseDown := ListBoxWatchesMouseDown;
  ListBoxWatches.OnDblClick := ActionEditWatchExecute;
  Splitter2 := TSplitter.Create(Self);
  Splitter2.Name := 'Splitter2';
  Splitter2.Align := alBottom;
  Splitter2.Parent := PanelWatches;
  PanelWatchStack := NewPanel('PanelWatchStack', PanelWatches, alBottom);
  PanelWatchStack.Height := 200;
  Panel2 := NewPanel('Panel2', PanelWatchStack, alTop);
  Panel2.Height := 24;
  SpeedButtonAddStackVariable := NewSpeedButton('SpeedButtonAddStackVariable', Panel2, ActionAddStackVariable);
  SpeedButtonDeleteStackVariable := NewSpeedButton('SpeedButtonDeleteStackVariable', Panel2,
    ActionDeleteStackVariable);
  SpeedButtonEvaluate := NewSpeedButton('SpeedButtonEvaluate', Panel2, ActionEvaluateScript);
  ListBoxStack := TListBox.Create(Self);
  ListBoxStack.Name := 'ListBoxStack';
  ListBoxStack.Align := alClient;
  ListBoxStack.Style := lbOwnerDrawFixed;
  ListBoxStack.Parent := PanelWatchStack;
  ListBoxStack.OnDrawItem := ListBoxStackDrawItem;
  ListBoxStack.OnDblClick := ListBoxStackDblClick;

  PanelEditor := NewPanel('PanelEditor', Self, alClient);
  OnClose := FormClose;
  OnCreate := FormCreate;
end;

constructor TFormDWSDebugger.Create(AOwner: TComponent);
begin
  { PORT: no form resource: CreateNew, then the components of the field table and the OnCreate handler }
  inherited CreateNew(AOwner);
  Caption := 'Script Debuger';
  Width := 800;
  Height := 600;
  FormStyle := fsStayOnTop;
  CreateComponents;
  FormCreate(Self);
  FWatchLines := TStringList.Create;
  FStackLines := TStringList.Create;
  FWatches := TStringList.Create;
  FWatches.CaseSensitive := False;
end;

destructor TFormDWSDebugger.Destroy;
begin
  FWatchLines.Free;
  FStackLines.Free;
  FWatches.Free;
  inherited Destroy;
end;

{ ---------------------------------------------------------------------------------------------------------------- }

function RootState(W: TDSWatcher): TObject; inline;
begin
  Result := TDSProgram(W.Sub_0051B760).Sub_0051D710.F60;
end;

procedure TFormDWSDebugger.ActionDebugStepOverExecute(Sender: TObject);
begin
  if Sub_008CB514 then Exit;
  FResume := True;
  FRunning := True;
  FStepFrame := FWatcher.Frame;
end;

procedure TFormDWSDebugger.ActionDebugStepIntoExecute(Sender: TObject);
begin
  if Sub_008CB514 then Exit;
  FResume := True;
  FRunning := False;
end;

procedure TFormDWSDebugger.ActionDebugRunExecute(Sender: TObject);
begin
  if Sub_008CB514 then Exit;
  FRunning := True;
  FResume := True;
end;

procedure TFormDWSDebugger.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caHide;
  FResume := True;
  FRunning := True;
end;

procedure TFormDWSDebugger.Sub_008CAA5C;
var
  TopIdx, Sel, I: Integer;
  S: AnsiString;
  Sym: TObject;
  V: Variant;
  P: TPoint;
  LeftCh, TopLn: Integer;
  Machine: TXStateMachine;
begin
  if Sub_008CB514 then Exit;
  TopIdx := ListBoxWatches.TopIndex;
  Sel := ListBoxWatches.ItemIndex;
  FWatchLines.Assign(ListBoxWatches.Items);
  FStackLines.Assign(ListBoxStack.Items);
  ListBoxWatches.Items.BeginUpdate;
  ListBoxWatches.Items.Clear;
  try
    for I := 0 to FWatches.Count - 1 do
    begin
      FWatcher.Sub_0051B770(FWatches[I], Sym, V);
      if Sym is TDSVariable then
        ListBoxWatches.AddItem(LowerCase(PAnsiChar(Pointer(TDSVariable(Sym).DataType.Name))^) + ': ' + FWatches[I] +
          '=' + AnsiString(V), Sym)
      else if Sym is TDSTypeBase then
        ListBoxWatches.AddItem(LowerCase(PAnsiChar(Pointer(TDSBaseObject(Sym).Name))^) + ': ' + FWatches[I] + ' = ' + AnsiString(V),
          Sym)
      else if Sym <> nil then
        ListBoxWatches.AddItem('*: ' + TDSBaseObject(Sym).Sub_0051FB9C, nil)
      else
        ListBoxWatches.AddItem(FWatches[I] + ' = <nil>', nil);
    end;
  finally
    ListBoxWatches.ItemIndex := Min(Sel, ListBoxWatches.Count - 1);
    ListBoxWatches.TopIndex := TopIdx;
    ListBoxWatches.Items.EndUpdate;
  end;
  TopIdx := ListBoxStack.TopIndex;
  Sel := ListBoxStack.ItemIndex;
  ListBoxStack.Items.BeginUpdate;
  ListBoxStack.Items.Clear;
  try
    if XDMScript.Sub_00705944.F50 <> nil then
    begin
      Machine := XDMScript.Sub_00705944.F50;
      for I := 0 to Machine.Stack.Sub_00865328 - 1 do
      begin
        S := XDMScript.Sub_00705944.F50.Stack.Sub_008653AC(I);
        ListBoxStack.AddItem(IntToStr(I) + ': ' + XDMScript.Sub_00705944.F50.Stack.Sub_00865374(I) + ' = ' + S, nil);
      end;
    end;
  finally
    ListBoxStack.ItemIndex := Min(Sel, ListBoxStack.Count - 1);
    ListBoxStack.TopIndex := TopIdx;
    ListBoxStack.Items.EndUpdate;
  end;
  P := FSynEdit.CaretXY;
  LeftCh := FSynEdit.LeftChar;
  TopLn := FSynEdit.TopLine;
  FSynEdit.Lines.Text := TDSTypeCompileBase(FWatcher.Sub_0051B760).F44;
  FSynEdit.LeftChar := LeftCh;
  FSynEdit.TopLine := TopLn;
  FSynEdit.CaretXY := P;
end;

procedure TFormDWSDebugger.ActionEditWatchExecute(Sender: TObject);
var
  S: AnsiString;
  O: TObject;
  V: Variant;
begin
  if Sub_008CB514 then Exit;
  if ListBoxWatches.ItemIndex < 0 then Exit;
  if FWatcher.Sub_0051B770(FWatches[ListBoxWatches.ItemIndex], O, V) then
    if (O is TDSVariable) or (O is TDSTypeBase) then
    begin
      S := AnsiString(V);
      if InputQuery('Edit ''' + FWatches[ListBoxWatches.ItemIndex] + '''', 'Enter new value', S) then
        if not FWatcher.Sub_0051B920(FWatches[ListBoxWatches.ItemIndex], S) then
          ShowMessage('Can''t set value');
    end;
  Sub_008CAA5C;
end;

procedure TFormDWSDebugger.ListBoxStackDblClick(Sender: TObject);
var
  S: AnsiString;
begin
  if not Sub_008CB514 and (XDMScript.Sub_00705944.F50 <> nil) and (ListBoxStack.ItemIndex >= 0) then
  begin
    S := XDMScript.Sub_00705944.F50.Stack.Sub_008653AC(ListBoxStack.ItemIndex);
    S := InputBox('Edit ''' + XDMScript.Sub_00705944.F50.Stack.Sub_00865374(ListBoxStack.ItemIndex) +
      ''' stack variable', 'Enter new value', S);
    XDMScript.Sub_00705944.F50.Stack.Sub_00865418(ListBoxStack.ItemIndex, S);
    Sub_008CAA5C;
  end;
end;

function TFormDWSDebugger.Sub_008CB2E4(Line: Integer): Boolean;
var
  A: TXBreakpoints;
  I: Integer;
begin
  A := nil;
  Result := False;
  if not Sub_008CB514 then
    if RootState(FWatcher) is TXDWSState then
    begin
      A := TXDWSState(RootState(FWatcher)).Breakpoints;
      for I := High(A) downto 0 do
        if A[I] = Line then
        begin
          Result := True;
          Break;
        end;
    end;
end;

procedure TFormDWSDebugger.Sub_008CB3AC(Line: Integer; Add: Boolean);
var
  A: TXBreakpoints;
  I: Integer;
begin
  A := nil;
  if Sub_008CB514 then Exit;
  if not (RootState(FWatcher) is TXDWSState) then Exit;
  A := TXDWSState(RootState(FWatcher)).Breakpoints;
  if Add then
  begin
    if Sub_008CB2E4(Line) then Exit;
    SetLength(A, High(A) + 2);
    A[High(A)] := Line;
  end
  else
    for I := High(A) downto 0 do
      if A[I] = Line then
      begin
        A[I] := A[High(A)];
        SetLength(A, High(A));
        Break;
      end;
  TXDWSState(RootState(FWatcher)).Breakpoints := A;
end;

function TFormDWSDebugger.Sub_008CB514: Boolean;
var
  W: TDSWatcher;
begin
  try
    W := FWatcher;
    Result := (W = nil) or (W.Sub_0051B760 = nil);
  except
    Result := True;
    FProgramLevel := 0;
    FWatcher := nil;
    FResume := False;
    Close;
  end;
end;

procedure TFormDWSDebugger.ActionAddStackVariableExecute(Sender: TObject);
var
  S: AnsiString;
  I: Integer;
begin
  if not Sub_008CB514 and (XDMScript.Sub_00705944.F50 <> nil) then
  begin
    S := InputBox('Add new stack variable', 'Name = value', S);
    I := Pos('=', S);
    if I <= 1 then
      ShowMessage('Invalid format')
    else
    begin
      XDMScript.Sub_00705944.F50.Stack.Sub_00865458(Copy(S, 1, I - 1), Trim(Copy(S, I + 1, Length(S))));
      Sub_008CAA5C;
    end;
  end;
end;

procedure TFormDWSDebugger.ActionDeleteStackVariableExecute(Sender: TObject);
var
  I: Integer;
begin
  if Sub_008CB514 then Exit;
  if XDMScript.Sub_00705944.F50 = nil then Exit;
  if XDMScript.Sub_00705944.F50.Stack.Sub_00865328 <= 0 then Exit;
  if ListBoxStack.ItemIndex < 0 then Exit;
  I := ListBoxStack.ItemIndex;
  if I >= XDMScript.Sub_00705944.F50.Stack.Sub_00865328 then Exit;
  XDMScript.Sub_00705944.F50.Stack.Sub_0086581C(ListBoxStack.ItemIndex);
  Sub_008CAA5C;
end;

procedure TFormDWSDebugger.Sub_008CB844(Debugging: Boolean);
begin
  Application.MainForm.Enabled := not Debugging;
  ActionDebugStepOver.Enabled := Debugging;
  ActionDebugStepInto.Enabled := Debugging;
  ActionDebugRun.Enabled := Debugging;
  ActionDebugSetBreakpoint.Enabled := Debugging;
  ActionDeleteStackVariable.Enabled := Debugging;
  ActionAddStackVariable.Enabled := Debugging;
  ActionEditWatch.Enabled := Debugging;
  ActionEvaluateScript.Enabled := Debugging;
end;

procedure TFormDWSDebugger.ActionEvaluateScriptExecute(Sender: TObject);
begin
  if not Sub_008CB514 then
  begin
    Sub_008CB844(False);
    frmDMScriptEvaluate.Sub_008C9798.Show;
    frmDMScriptEvaluate.Sub_008C9798.OnEnter := nil;
    frmDMScriptEvaluate.Sub_008C9798.OnExit := nil;
    Sub_008CB844(True);
  end;
end;

procedure TFormDWSDebugger.ListBoxWatchesDrawItem(Control: TWinControl; Index: Integer; ARect: TRect;
  State: TOwnerDrawState);
var
  Changed: Boolean;
  P: Integer;
  C: TCanvas;
begin
  Changed := False;
  if (Index >= 0) and (Index < ListBoxWatches.Count) then
  begin
    C := ListBoxWatches.Canvas;
    if (FWatchLines.Count > 0) and (ListBoxWatches.Items.Objects[Index] <> nil) then
    begin
      Changed := True;
      P := FWatchLines.IndexOfObject(ListBoxWatches.Items.Objects[Index]);
      if (P >= 0) and (ListBoxWatches.Count > P) then
        Changed := FWatchLines[P] <> ListBoxWatches.Items[P];
    end;
    if ListBoxWatches.Items.Objects[Index] = nil then
    begin
      C.Brush.Color := ListBoxWatches.Color;
      C.Pen.Color := clGrayText;
      C.Font.Color := clGrayText;
      C.Brush.Style := bsSolid;
    end
    else if (LCLType.odSelected in State) or (LCLType.odFocused in State) then
    begin
      C.Brush.Color := clSelectedItem;
      C.Pen.Color := clBlack;
      C.Font.Color := clBlack;
      C.Brush.Style := bsSolid;
    end
    else
    begin
      C.Brush.Color := ListBoxWatches.Color;
      C.Pen.Color := clBlack;
      C.Font.Color := clBlack;
      C.Brush.Style := bsSolid;
    end;
    C.FillRect(ARect);
    if Changed then
      ImageList.Draw(C, ARect.Left - 2, ARect.Top - 1, 0, True);
    C.Brush.Style := bsClear;
    C.TextOut(ARect.Left + 18, ARect.Top, ListBoxWatches.Items[Index]);
    if (LCLType.odSelected in State) or (LCLType.odFocused in State) then
    begin
      C.Pen.Color := clNavy;
      C.Rectangle(ARect);
    end;
  end;
end;

procedure TFormDWSDebugger.ToolButtonDeleteAllBreakpointsClick(Sender: TObject);
begin
  if Sub_008CB514 then Exit;
  if RootState(FWatcher) is TXDWSState then
    TXDWSState(RootState(FWatcher)).Breakpoints := nil;
  Sub_008CAA5C;
end;

procedure TFormDWSDebugger.ToolButtonDebuggerClick(Sender: TObject);
begin
  if not Sub_008CB514 then
    if RootState(FWatcher) is TXDWSState then
    begin
      TXDWSState(RootState(FWatcher)).Sub_00864A88(not TXDWSState(RootState(FWatcher)).Sub_00864A80);
      ToolButtonDebugger.Down := TXDWSState(RootState(FWatcher)).Sub_00864A80;
    end;
end;

procedure TFormDWSDebugger.ListBoxStackDrawItem(Control: TWinControl; Index: Integer; ARect: TRect;
  State: TOwnerDrawState);
var
  Changed: Boolean;
  C: TCanvas;
begin
  if (Index >= 0) and (Index < ListBoxStack.Count) then
  begin
    C := ListBoxStack.Canvas;
    Changed := False;
    if (FStackLines.Count > 0) and (Index < FStackLines.Count) then
      Changed := FStackLines[Index] <> ListBoxStack.Items[Index];
    if (LCLType.odSelected in State) or (LCLType.odFocused in State) then
    begin
      C.Brush.Color := clSelectedItem;
      C.Pen.Color := clBlack;
      C.Font.Color := clBlack;
      C.Brush.Style := bsSolid;
    end
    else
    begin
      C.Brush.Color := ListBoxStack.Color;
      C.Pen.Color := clBlack;
      C.Font.Color := clBlack;
      C.Brush.Style := bsSolid;
    end;
    C.FillRect(ARect);
    if Changed then
      ImageList.Draw(C, ARect.Left - 2, ARect.Top - 1, 0, True);
    C.Brush.Style := bsClear;
    C.TextOut(ARect.Left + 18, ARect.Top, ListBoxStack.Items[Index]);
    if (LCLType.odSelected in State) or (LCLType.odFocused in State) then
    begin
      C.Pen.Color := clNavy;
      C.Rectangle(ARect);
    end;
  end;
end;

procedure TFormDWSDebugger.ActionDeleteWatchExecute(Sender: TObject);
begin
  if Sub_008CB514 then Exit;
  if ListBoxWatches.ItemIndex < 0 then Exit;
  if ListBoxWatches.ItemIndex >= FWatches.Count then Exit;
  FWatches.Delete(ListBoxWatches.ItemIndex);
  Sub_008CAA5C;
end;

procedure TFormDWSDebugger.ActionAddWatchExecute(Sender: TObject);
var
  S: AnsiString;
begin
  if not Sub_008CB514 then
  begin
    S := InputBox('Add new watch variable', 'Name', S);
    if FWatches.IndexOf(S) = -1 then FWatches.AddObject(S, nil);
    Sub_008CAA5C;
  end;
end;

procedure TFormDWSDebugger.ListBoxWatchesMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  if ssDouble in Shift then
    if ListBoxWatches.ItemAtPos(Point(X, Y), True) = -1 then
      ActionAddWatch.Execute;
end;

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
  { PORT: the game also sets ParentWindow := PanelEditor.Handle; the LCL parents through Parent }
  FSynEdit.Align := alClient;
  FSynEdit.Highlighter := FHighlighter;
  { game: Gutter.ShowLineNumbers := True; Gutter.LineNumberStart := 0 (the LCL gutter's line number part) }
  FSynEdit.Gutter.LineNumberPart.Visible := True;
  FSynEdit.Gutter.LineNumberPart.ZeroStart := True;
  FSynEdit.WantTabs := True;
  { PORT: TSynEdit.WantReturns has no LCL counterpart (returns are always accepted) }
  FSynEdit.Font.CharSet := DEFAULT_CHARSET;
  FSynEdit.Options := FSynEdit.Options + [eoTrimTrailingSpaces] - [eoSmartTabs];
  FSynEdit.TabWidth := 3;
  FSynEdit.MaxUndo := 65000;
  FSynEdit.OnGutterClick := SynEditGutterClick;
  {$WARN SYMBOL_DEPRECATED OFF}
  FSynEdit.OnSpecialLineColors := SynEditSpecialLineColors;
  {$WARN SYMBOL_DEPRECATED ON}
  FSynEdit.OnMouseMove := SynEditMouseMove;
  FSynEdit.OnMouseDown := SynEditMouseDown;
end;

procedure TFormDWSDebugger.SynEditGutterClick(Sender: TObject; X, Y, Line: Integer; Mark: TSynEditMark);
begin
  if not Sub_008CB514 then
  begin
    Sub_008CB3AC(Line - 1, not Sub_008CB2E4(Line - 1));
    Sub_008CAA5C;
  end;
end;

procedure TFormDWSDebugger.SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean;
  var FG, BG: TColor);
begin
  Dec(Line);
  if Line = FSynEdit.Tag then
  begin
    Special := True;
    if Sub_008CB2E4(Line) then
    begin
      Special := True;
      BG := clNavy;
      FG := clRed;
    end
    else
    begin
      BG := clNavy;
      FG := clWhite;
    end;
  end
  else if Sub_008CB2E4(Line) then
  begin
    Special := True;
    BG := clRed;
    FG := clWhite;
  end;
end;

{ SynEdit's GetPositionOfMouse: the buffer position under the mouse when it is over the text area }
function PositionOfMouse(Editor: TSynEdit; out Pos: TPoint): Boolean;
var
  P: TPoint;
begin
  P := Editor.ScreenToClient(Mouse.CursorPos);
  if (P.X < 0) or (P.Y < 0) or (P.X >= Editor.ClientWidth) or (P.Y >= Editor.ClientHeight) then
  begin
    Result := False;
    Exit;
  end;
  Pos := Editor.PhysicalToLogicalPos(Editor.PixelsToRowColumn(P));
  Result := True;
end;

function TFormDWSDebugger.Sub_008CC3A8(Editor: TObject): AnsiString;
var
  P: TPoint;
  S: AnsiString;
  I, L: Integer;
begin
  Result := '';
  if PositionOfMouse(TSynEdit(Editor), P) then
  begin
    Result := '';
    if (P.Y >= 1) and (P.Y <= TSynEdit(Editor).Lines.Count) then
    begin
      S := TSynEdit(Editor).Lines[P.Y - 1];
      L := Length(S);
      if L <> 0 then
        if (P.X >= 1) and (P.X <= L + 1) and (PAnsiChar(Pointer(S))[P.X - 1] in IdentChars) then
        begin
          I := P.X;
          while (I <= L) and (S[I] in IdentChars) do Inc(I);
          while (P.X > 1) and (S[P.X - 1] in IdentChars) do Dec(P.X);
          if I > P.X then Result := Copy(S, P.X, I - P.X);
        end;
    end;
  end;
end;

procedure TFormDWSDebugger.SynEditMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  Sym: TObject;
  P: TPoint;
  V: Variant;
  Ed: TSynEdit;
begin
  Ed := TSynEdit(Sender);
  Ed.Hint := '';
  if not Sub_008CB514 and CheckBoxWatches.Checked then
  begin
    if FWatcher.Sub_0051B770(Sub_008CC3A8(Sender), Sym, V) then
    begin
      if TDSBaseObject(Sym).Sub_0051F254 or TDSBaseObject(Sym).Sub_0051F28C then
      begin
        P := Mouse.CursorPos;
        Ed.Hint := AnsiString(V) + #13 + TDSBaseObject(Sym).Sub_0051FB9C;
        Dec(P.Y, (Ed.LineHeight + 1) * 3);
        if Ed.ScreenToClient(P).Y < 0 then
          P := Mouse.CursorPos;
      end
      else
      begin
        P := Mouse.CursorPos;
        Ed.Hint := TDSBaseObject(Sym).Sub_0051FB9C;
        Dec(P.Y, (Ed.LineHeight + 1) * 2);
        if Ed.ScreenToClient(P).Y < 0 then
          P := Mouse.CursorPos;
      end;
      Ed.ShowHint := True;
      Application.ActivateHint(P);
    end
    else
      Application.HideHint;
  end;
end;

procedure TFormDWSDebugger.SynEditMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
var
  S: AnsiString;
begin
  if Button <> mbLeft then Exit;
  if (ssCtrl in Shift) and (Sender is TSynEdit) then
  begin
    S := Sub_008CC3A8(Sender);
    if S <> '' then
    begin
      if FWatches.IndexOf(S) = -1 then FWatches.AddObject(S, nil);
      Sub_008CAA5C;
    end;
  end;
end;

procedure TFormDWSDebugger.LeaveProgram(Watcher: TDSWatcher);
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

procedure TFormDWSDebugger.SourcePoint(Watcher: TDSWatcher);
begin
  FWatcher := Watcher;
  if FRunning = True then
    if (Watcher.Frame = FStepFrame) or Sub_008CB2E4(Watcher.Line) then FRunning := False;
  if FRunning = False then
  begin
    FStepFrame := nil;
    Show;
    if RootState(FWatcher) is TXDWSState then
    begin
      Caption := 'Script Debuger: state = ' + TXDWSState(RootState(FWatcher)).Name + '  Prog = ' +
        TDSBaseObject(Watcher.Sub_0051B760).Sub_0051FB9C;
      ToolButtonDebugger.Down := TXDWSState(RootState(FWatcher)).Sub_00864A80;
    end
    else
      Caption := 'Script Debuger: Prog = ' + TDSBaseObject(Watcher.Sub_0051B760).Sub_0051FB9C;
    FSynEdit.Lines.BeginUpdate;
    FSynEdit.Tag := Watcher.Line;
    Sub_008CAA5C;
    FSynEdit.CaretY := Watcher.Line + 1;
    FSynEdit.CaretX := Watcher.Column;
    if FSynEdit.CaretY - FSynEdit.TopLine + 2 > FSynEdit.LinesInWindow then
      FSynEdit.TopLine := FSynEdit.CaretY - (FSynEdit.LinesInWindow - 1) div 2;
    FSynEdit.Lines.EndUpdate;
    Sub_008CB844(True);
    FRunning := False;
    FResume := False;
    while not FResume do Application.ProcessMessages;
    Sub_008CB844(False);
  end;
end;

procedure TFormDWSDebugger.EnterProgram(Watcher: TDSWatcher);
begin
  Inc(FProgramLevel);
  if FProgramLevel = 1 then FRunning := True;
end;

procedure TFormDWSDebugger.Sub_008CC754(Watcher: TDSWatcher); begin LeaveProgram(Watcher); end;
procedure TFormDWSDebugger.Sub_008CC794(Watcher: TDSWatcher); begin SourcePoint(Watcher); end;
procedure TFormDWSDebugger.Sub_008CC9F4(Watcher: TDSWatcher); begin EnterProgram(Watcher); end;

initialization
  { 0x8CCA58 }
  G009059D0 := TFormDWSDebugger.Create(nil);
  DSDebugger.Sub_0051B69C(G009059D0);

finalization
  { 0x8CCA0C }
  DSDebugger.Sub_0051B69C(nil);
  if G009059D0 <> nil then
    FreeAndNil(G009059D0);
end.
