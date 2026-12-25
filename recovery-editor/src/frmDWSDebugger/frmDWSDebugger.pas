unit frmDWSDebugger;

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

uses
  Math, Variants, dsBase, dsProgram, SynEditTypes, XStateMachine, XDMScript, frmDMScriptEvaluate;

{$R *.dfm}

procedure TFormDWSDebugger.ActionDebugStepOverExecute(Sender: TObject);
begin
  if not IsDisabled then
  begin
    FResume := True;
    FRunning := True;
    FStepFrame := FWatcher.Frame;
  end;
end;

procedure TFormDWSDebugger.ActionDebugStepIntoExecute(Sender: TObject);
begin
  if not IsDisabled then
  begin
    FResume := True;
    FRunning := False;
  end;
end;

procedure TFormDWSDebugger.ActionDebugRunExecute(Sender: TObject);
begin
  if not IsDisabled then
  begin
    FRunning := True;
    FResume := True;
  end;
end;

procedure TFormDWSDebugger.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caHide;
  FResume := True;
  FRunning := True;
end;

procedure TFormDWSDebugger.RefreshScript;
var
  TopIndex, ItemIndex, I: Integer;
  S: string;
  Symbol: TDSBaseObject;
  Value: Variant;
  Caret: TBufferCoord;
  LeftChar, TopLine: Integer;
begin
  if not IsDisabled then
  begin
    TopIndex := ListBoxWatches.TopIndex;
    ItemIndex := ListBoxWatches.ItemIndex;
    FWatchLines.Assign(ListBoxWatches.Items);
    FStackLines.Assign(ListBoxStack.Items);
    ListBoxWatches.Items.BeginUpdate;
    ListBoxWatches.Items.Clear;
    try
      for I := 0 to FWatches.Count - 1 do
      begin
        FWatcher.WatchValue(FWatches[I], Symbol, Value);
        if Symbol is TDSVariable then
          ListBoxWatches.AddItem(LowerCase(TDSVariable(Symbol).DataType.Name[1]) + ': ' + FWatches[I] + '=' +
            string(Value), Symbol)
        else if Symbol is TDSTypeBase then
          ListBoxWatches.AddItem(LowerCase(Symbol.Name[1]) + ': ' + FWatches[I] + ' = ' + string(Value), Symbol)
        else if Symbol <> nil then
          ListBoxWatches.AddItem('*: ' + Symbol.ToString, nil)
        else
          ListBoxWatches.AddItem(FWatches[I] + ' = <nil>', nil);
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
      if DMScript.CurrentMachine <> nil then
        for I := 0 to DMScript.CurrentMachine.Stack.GetCount - 1 do
        begin
          S := DMScript.CurrentMachine.Stack.GetValueByIndex(I);
          ListBoxStack.AddItem(IntToStr(I) + ': ' + DMScript.CurrentMachine.Stack.GetNameByIndex(I) + ' = ' + S, nil);
        end;
    finally
      ListBoxStack.ItemIndex := Min(ItemIndex, ListBoxStack.Count - 1);
      ListBoxStack.TopIndex := TopIndex;
      ListBoxStack.Items.EndUpdate;
    end;
    Caret := FSynEdit.CaretXY;
    LeftChar := FSynEdit.LeftChar;
    TopLine := FSynEdit.TopLine;
    FSynEdit.Lines.Text := FWatcher.CurrentProgram.Source;
    FSynEdit.LeftChar := LeftChar;
    FSynEdit.TopLine := TopLine;
    FSynEdit.CaretXY := Caret;
  end;
end;

procedure TFormDWSDebugger.ActionEditWatchExecute(Sender: TObject);
var
  S: string;
  Symbol: TDSBaseObject;
  Value: Variant;
begin
  if not IsDisabled and (ListBoxWatches.ItemIndex >= 0) then
  begin
    if FWatcher.WatchValue(FWatches[ListBoxWatches.ItemIndex], Symbol, Value) then
      if (Symbol is TDSVariable) or (Symbol is TDSTypeBase) then
      begin
        S := Value;
        if InputQuery('Edit ''' + FWatches[ListBoxWatches.ItemIndex] + '''', 'Enter new value', S) then
          if not FWatcher.SetWatchValue(FWatches[ListBoxWatches.ItemIndex], S) then
            ShowMessage('Can''t set value');
      end;
    RefreshScript;
  end;
end;

procedure TFormDWSDebugger.ListBoxStackDblClick(Sender: TObject);
var
  S: string;
begin
  if not IsDisabled and (DMScript.CurrentMachine <> nil) and (ListBoxStack.ItemIndex >= 0) then
  begin
    S := DMScript.CurrentMachine.Stack.GetValueByIndex(ListBoxStack.ItemIndex);
    S := InputBox('Edit ''' + DMScript.CurrentMachine.Stack.GetNameByIndex(ListBoxStack.ItemIndex) +
      ''' stack variable', 'Enter new value', S);
    DMScript.CurrentMachine.Stack.SetValueByIndex(ListBoxStack.ItemIndex, S);
    RefreshScript;
  end;
end;

function TFormDWSDebugger.IsBreakPoint(Line: Integer): Boolean;
var
  Breakpoints: TXBreakpoints;
  I: Integer;
begin
  Breakpoints := nil;
  Result := False;
  if IsDisabled then
    Exit;
  if FWatcher.CurrentProgram.GetLevel0Program.TagObject is TXDWSState then
  begin
    Breakpoints := TXDWSState(FWatcher.CurrentProgram.GetLevel0Program.TagObject).Breakpoints;
    for I := High(Breakpoints) downto 0 do
      if Breakpoints[I] = Line then
      begin
        Result := True;
        Break;
      end;
  end;
end;

procedure TFormDWSDebugger.SetBreakPoint(Line: Integer; Add: Boolean);
var
  Breakpoints: TXBreakpoints;
  I: Integer;
begin
  if not IsDisabled then
    if FWatcher.CurrentProgram.GetLevel0Program.TagObject is TXDWSState then
    begin
      Breakpoints := TXDWSState(FWatcher.CurrentProgram.GetLevel0Program.TagObject).Breakpoints;
      if Add then
      begin
        if IsBreakPoint(Line) then
          Exit;
        SetLength(Breakpoints, High(Breakpoints) + 2);
        Breakpoints[High(Breakpoints)] := Line;
      end
      else
        for I := High(Breakpoints) downto 0 do
          if Breakpoints[I] = Line then
          begin
            Breakpoints[I] := Breakpoints[High(Breakpoints)];
            SetLength(Breakpoints, High(Breakpoints));
            Break;
          end;
      TXDWSState(FWatcher.CurrentProgram.GetLevel0Program.TagObject).Breakpoints := Breakpoints;
    end;
end;

function TFormDWSDebugger.IsDisabled: Boolean;
begin
  try
    Result := (FWatcher = nil) or (FWatcher.CurrentProgram = nil);
  except
    Result := True;
    FProgramLevel := 0;
    FWatcher := nil;
    FResume := False;
    Close;
  end;
end;

constructor TFormDWSDebugger.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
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

procedure TFormDWSDebugger.ActionAddStackVariableExecute(Sender: TObject);
var
  S: string;
  Index: Integer;
begin
  if not IsDisabled and (DMScript.CurrentMachine <> nil) then
  begin
    S := InputBox('Add new stack variable', 'Name = value', S);
    Index := Pos('=', S);
    if Index <= 1 then
      ShowMessage('Invalid format')
    else
    begin
      DMScript.CurrentMachine.Stack.SetValueByName(Copy(S, 1, Index - 1), Trim(Copy(S, Index + 1, Length(S))));
      RefreshScript;
    end;
  end;
end;

procedure TFormDWSDebugger.ActionDeleteStackVariableExecute(Sender: TObject);
begin
  if not IsDisabled then
    if DMScript.CurrentMachine <> nil then
      if (DMScript.CurrentMachine.Stack.GetCount > 0) and (ListBoxStack.ItemIndex >= 0) and
        (ListBoxStack.ItemIndex < DMScript.CurrentMachine.Stack.GetCount) then
      begin
        DMScript.CurrentMachine.Stack.Delete(ListBoxStack.ItemIndex);
        RefreshScript;
      end;
end;

procedure TFormDWSDebugger.EnableUI(Debugging: Boolean);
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
  if not IsDisabled then
  begin
    EnableUI(False);
    FormScriptEvaluate.Show;
    FormScriptEvaluate.SetOnEnter(nil);
    FormScriptEvaluate.SetOnExit(nil);
    EnableUI(True);
  end;
end;

procedure TFormDWSDebugger.ListBoxWatchesDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
var
  Changed: Boolean;
  LineIndex: Integer;
begin
  Changed := False;
  if (Index >= 0) and (Index < ListBoxWatches.Count) then
  begin
    if (FWatchLines.Count > 0) and (ListBoxWatches.Items.Objects[Index] <> nil) then
    begin
      Changed := True;
      LineIndex := FWatchLines.IndexOfObject(ListBoxWatches.Items.Objects[Index]);
      if (LineIndex >= 0) and (LineIndex < ListBoxWatches.Count) then
        Changed := FWatchLines[LineIndex] <> ListBoxWatches.Items[LineIndex];
    end;
    if ListBoxWatches.Items.Objects[Index] = nil then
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
      ImageList.Draw(ListBoxWatches.Canvas, Rect.Left - 2, Rect.Top - 1, 0);
    ListBoxWatches.Canvas.Brush.Style := bsClear;
    ListBoxWatches.Canvas.TextOut(Rect.Left + 18, Rect.Top, ListBoxWatches.Items[Index]);
    if (odSelected in State) or (odFocused in State) then
    begin
      ListBoxWatches.Canvas.Pen.Color := clNavy;
      ListBoxWatches.Canvas.Rectangle(Rect);
    end;
  end;
end;

procedure TFormDWSDebugger.ToolButtonDeleteAllBreakpointsClick(Sender: TObject);
begin
  if not IsDisabled then
  begin
    if FWatcher.CurrentProgram.GetLevel0Program.TagObject is TXDWSState then
      TXDWSState(FWatcher.CurrentProgram.GetLevel0Program.TagObject).Breakpoints := nil;
    RefreshScript;
  end;
end;

procedure TFormDWSDebugger.ToolButtonDebuggerClick(Sender: TObject);
begin
  if not IsDisabled then
  begin
    if FWatcher.CurrentProgram.GetLevel0Program.TagObject is TXDWSState then
    begin
      TXDWSState(FWatcher.CurrentProgram.GetLevel0Program.TagObject).Debugger := not TXDWSState(FWatcher.CurrentProgram.GetLevel0Program.TagObject).Debugger;
      ToolButtonDebugger.Down := TXDWSState(FWatcher.CurrentProgram.GetLevel0Program.TagObject).Debugger;
    end;
  end;
end;

procedure TFormDWSDebugger.ListBoxStackDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
var
  Changed: Boolean;
begin
  if (Index >= 0) and (Index < ListBoxStack.Count) then
  begin
    Changed := False;
    if (FStackLines.Count > 0) and (Index < FStackLines.Count) then
      Changed := FStackLines[Index] <> ListBoxStack.Items[Index];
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
      ImageList.Draw(ListBoxStack.Canvas, Rect.Left - 2, Rect.Top - 1, 0);
    ListBoxStack.Canvas.Brush.Style := bsClear;
    ListBoxStack.Canvas.TextOut(Rect.Left + 18, Rect.Top, ListBoxStack.Items[Index]);
    if (odSelected in State) or (odFocused in State) then
    begin
      ListBoxStack.Canvas.Pen.Color := clNavy;
      ListBoxStack.Canvas.Rectangle(Rect);
    end;
  end;
end;

procedure TFormDWSDebugger.ActionDeleteWatchExecute(Sender: TObject);
begin
  if not IsDisabled and (ListBoxWatches.ItemIndex >= 0) and (ListBoxWatches.ItemIndex < FWatches.Count) then
  begin
    FWatches.Delete(ListBoxWatches.ItemIndex);
    RefreshScript;
  end;
end;

procedure TFormDWSDebugger.ActionAddWatchExecute(Sender: TObject);
var
  S: string;
begin
  if not IsDisabled then
  begin
    S := InputBox('Add new watch variable', 'Name', S);
    if FWatches.IndexOf(S) = -1 then
      FWatches.AddObject(S, nil);
    RefreshScript;
  end;
end;

procedure TFormDWSDebugger.ListBoxWatchesMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if ssDouble in Shift then
    if ListBoxWatches.ItemAtPos(Point(X, Y), True) = -1 then
      ActionAddWatch.Execute;
end;

procedure TFormDWSDebugger.FormCreate(Sender: TObject);
begin
  FHighlighter := TSynPasSyn.Create(Self);
  FHighlighter.CommentAttri.Foreground := clGreen;
  FHighlighter.NumberAttri.Foreground := clMaroon;
  FHighlighter.NumberAttri.Style := [fsBold];
  FHighlighter.FloatAttri.Foreground := clMaroon;
  FHighlighter.FloatAttri.Style := [fsBold];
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

procedure TFormDWSDebugger.SynEditGutterClick(Sender: TObject; Button: TMouseButton; X, Y, Line: Integer; Mark: TSynEditMark);
begin
  if not IsDisabled then
  begin
    SetBreakPoint(Line - 1, not IsBreakPoint(Line - 1));
    RefreshScript;
  end;
end;

procedure TFormDWSDebugger.SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG: TColor);
begin
  Dec(Line);
  if Line = FSynEdit.Tag then
  begin
    Special := True;
    if IsBreakPoint(Line) then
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
  else if IsBreakPoint(Line) then
  begin
    Special := True;
    BG := clRed;
    FG := clWhite;
  end;
end;

function TFormDWSDebugger.GetIdentifierAtMouse(Editor: TSynEdit): string;
var
  P: TBufferCoord;
  Line: string;
  Len, Stop: Integer;
  IdentChars: set of Char;
begin
  if Editor.GetPositionOfMouse(P) then
  begin
    Result := '';
    if (P.Line >= 1) and (P.Line <= Editor.Lines.Count) then
    begin
      Line := Editor.Lines[P.Line - 1];
      Len := Length(Line);
      if Len <> 0 then
      begin
        IdentChars := ['.', '0'..'9', 'A'..'[', ']', '_', 'a'..'z', #192..#214, #216..#246, #248..#255];
        if (P.Char >= 1) and (P.Char <= Len + 1) and (Line[P.Char] in IdentChars) then
        begin
          Stop := P.Char;
          while (Stop <= Len) and (Line[Stop] in IdentChars) do
            Inc(Stop);
          while (P.Char > 1) and (Line[P.Char - 1] in IdentChars) do
            Dec(P.Char);
          if Stop > P.Char then
            Result := Copy(Line, P.Char, Stop - P.Char);
        end;
      end;
    end;
  end;
end;

procedure TFormDWSDebugger.SynEditMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  Symbol: TDSBaseObject;
  P: TPoint;
  Value: Variant;
begin
  TSynEdit(Sender).Hint := '';
  if not IsDisabled and CheckBoxWatches.Checked then
    if FWatcher.WatchValue(GetIdentifierAtMouse(TSynEdit(Sender)), Symbol, Value) then
    begin
      if IsVariable(Symbol) or IsType(Symbol) then
      begin
        P := Mouse.CursorPos;
        with TSynEdit(Sender) do
        begin
          Hint := string(Value) + #13 + Symbol.ToString;
          Dec(P.Y, (LineHeight + 1) * 3);
          if ScreenToClient(P).Y < 0 then
            P := Mouse.CursorPos;
        end;
      end
      else
      begin
        P := Mouse.CursorPos;
        with TSynEdit(Sender) do
        begin
          Hint := Symbol.ToString;
          Dec(P.Y, (LineHeight + 1) * 2);
          if ScreenToClient(P).Y < 0 then
            P := Mouse.CursorPos;
        end;
      end;
      TSynEdit(Sender).ShowHint := True;
      Application.ActivateHint(P);
    end
    else
      Application.HideHint;
end;

procedure TFormDWSDebugger.SynEditMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  S: string;
begin
  if Button = mbLeft then
    if (ssCtrl in Shift) and (Sender is TSynEdit) then
    begin
      S := GetIdentifierAtMouse(TSynEdit(Sender));
      if S <> '' then
      begin
        if FWatches.IndexOf(S) = -1 then
          FWatches.AddObject(S, nil);
        RefreshScript;
      end;
    end;
end;

procedure TFormDWSDebugger.LeaveProgram(Watcher: TDSWatcher);
begin
  if FProgramLevel > 0 then
  begin
    Dec(FProgramLevel);
    if FStepFrame = Watcher.Frame then
      FRunning := False;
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
    if (Watcher.Frame = FStepFrame) or IsBreakPoint(Watcher.Line) then
      FRunning := False;
  if FRunning = False then
  begin
    FStepFrame := nil;
    Show;
    if FWatcher.CurrentProgram.GetLevel0Program.TagObject is TXDWSState then
    begin
      Caption := 'Script Debuger: state = ' + TXDWSState(FWatcher.CurrentProgram.GetLevel0Program.TagObject).Name +
        '  Prog = ' + Watcher.CurrentProgram.ToString;
      ToolButtonDebugger.Down := TXDWSState(FWatcher.CurrentProgram.GetLevel0Program.TagObject).Debugger;
    end
    else
      Caption := 'Script Debuger: Prog = ' + Watcher.CurrentProgram.ToString;
    FSynEdit.Lines.BeginUpdate;
    FSynEdit.Tag := Watcher.Line;
    RefreshScript;
    FSynEdit.CaretY := Watcher.Line + 1;
    FSynEdit.CaretX := Watcher.Column;
    with FSynEdit do
      if CaretY - TopLine + 2 > LinesInWindow then
        TopLine := CaretY - (LinesInWindow - 1) div 2;
    FSynEdit.Lines.EndUpdate;
    EnableUI(True);
    FRunning := False;
    FResume := False;
    while not FResume do
      Application.ProcessMessages;
    EnableUI(False);
  end;
end;

procedure TFormDWSDebugger.EnterProgram(Watcher: TDSWatcher);
begin
  Inc(FProgramLevel);
  if FProgramLevel = 1 then
    FRunning := True;
end;

initialization
  FormDWSDebugger := TFormDWSDebugger.Create(nil);
  SetDScriptDebuger(FormDWSDebugger);

finalization
  SetDScriptDebuger(nil);
  if FormDWSDebugger <> nil then
    FreeAndNil(FormDWSDebugger);

end.
