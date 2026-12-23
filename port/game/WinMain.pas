unit WinMain;
{$I oc3.inc}

{ The game's main form (native unit WinMain, RTTI unit name), ported to the LCL. Field order and types as in
  port/decl/WinMain.pas (ApplicationEvents 0x2F8, FProject 0x2FC .. FVideoInfoFileName 0x31C). The form data is
  WinMain.lfm, converted from the recovered DFM of TMainForm. The project field keeps its declared type
  (TComponent); the implementation reads it as TXProject. }

interface

uses Windows, Messages, Classes, SysUtils, Types, Controls, Forms, ExtCtrls, Dialogs, StdCtrls, LMessages, LCLType,
  AppEvnts, OSWMisc, XVideoPlayer;

const
  { the hot key identifiers registered on the main window }
  HotKeyPrintScreen = 101;
  HotKeyAltPrintScreen = 102;
  HotKeyAltF4 = 103;

type
  TMainForm = class(TForm)
    ApplicationEvents: TApplicationEvents;
    procedure FormResize(Sender: TObject);                                          { 0x8EED3C }
    procedure FormDestroy(Sender: TObject);                                         { 0x8EEE1C }
    procedure FormCreate(Sender: TObject);                                          { 0x8EEE74 }
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);               { 0x8EFFF0 }
    procedure MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); reintroduce; { 0x8F001C }
    procedure MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); reintroduce;        { 0x8F0068 }
    procedure MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); reintroduce; { 0x8F00B0 }
    procedure MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
      var Handled: Boolean);                                                        { 0x8F00FC }
    procedure MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); { 0x8F0150 }
    procedure MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); { 0x8F0188 }
    procedure KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); reintroduce;          { 0x8F01C0 }
    procedure KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); reintroduce;            { 0x8F01E0 }
    procedure KeyPress(Sender: TObject; var Key: Char); reintroduce;                             { 0x8F0200 }
    procedure FormPaint(Sender: TObject);                                           { 0x8F0214 }
    procedure ApplicationEventsActivate(Sender: TObject);                           { 0x8F0884 }
    procedure ApplicationEventsDeactivate(Sender: TObject);                         { 0x8F0918 }
  private
    FProject: TComponent;                        { 2FC TXProject }
    FResolution: Integer;                        { 300 }
    FActivating: Boolean;                        { 304 }
    FHideHelloScreen: Boolean;                   { 305 }
    FPaintTimer: TTimer;                         { 308 }
    FVideoForm: TForm;                           { 30C }
    FVideoTimer: TTimer;                         { 310 }
    FVideoPlayList: TXVideoPlayList;             { 314 }
    FVideoRunned: Integer;                       { 318 }
    FVideoInfoFileName: String;                  { 31C }
    FPortActivationTimer: TTimer;                { PORT: see PortCheckActivation }
    FPortPausedByDeactivation: Boolean;          { PORT: the deactivation paused the cadencer (0x717840) }
    procedure PortCheckActivation(Sender: TObject);
    procedure WMSysCommand(var Msg: TLMSysCommand); message LM_SYSCOMMAND;         { 0x8F0548 }
    procedure WMHotKey(var Msg: TLMessage); message WM_HOTKEY;                        { 0x8F05B0 }
    procedure CNChar(var Msg: TLMKeyUp); message CN_CHAR;                           { 0x8F0630 }
    procedure CNKeyDown(var Msg: TLMKeyDown); message CN_KEYDOWN;                   { 0x8F0658 }
    procedure CNKeyUp(var Msg: TLMKeyUp); message CN_KEYUP;                         { 0x8F069C }
    procedure CNSysChar(var Msg: TLMKeyUp); message CN_SYSCHAR;                     { 0x8F06E0 }
    procedure CNSysKeyDown(var Msg: TLMKeyDown); message CN_SYSKEYDOWN;             { 0x8F0708 }
    procedure CNSysKeyUp(var Msg: TLMKeyUp); message CN_SYSKEYUP;                   { 0x8F0758 }
    { video intro handlers }
    procedure VideoPlayListEnd(Sender: TObject);                                    { 0x8F0A08 }
    procedure VideoTimer(Sender: TObject);                                          { 0x8F0A1C }
    procedure VideoFormKeyPress(Sender: TObject; var Key: Char);                    { 0x8F0A50 }
    procedure VideoFormClick(Sender: TObject);                                      { 0x8F0A64 }
    procedure PaintTimer(Sender: TObject);                                          { 0x8F0A78 }
  protected
    procedure CreateParams(var Params: TCreateParams); override;                    { 0x8EFFD4 }
  public
    constructor Create(AOwner: TComponent); override;                               { 0x8F0808 }
    destructor Destroy; override;                                                   { 0x8F0858 }
    function IsShortcut(var Message: TLMKey): Boolean; override;                    { 0x8F07A8 }
    { localized text: the table entry Key when ID is empty, else the list entry ID/Key; line breaks become blanks }
    function Sub_008EE3A0(const ID, Key: AnsiString; Table: TObject; List: TObject): AnsiString;
    { message box with localized button captions; returns the modal result }
    function Sub_008EE490(const Msg, Title, Yes, No, OK, Cancel: AnsiString; DlgType: TMsgDlgType;
      Buttons: TMsgDlgButtons): Integer;
    { applies the display mode and creates the project }
    procedure Sub_008EE5B8(Mode: Byte);
    procedure Sub_008F07B0;                      { register the print screen hot keys }
    procedure Sub_008F07E4;                      { unregister them }
    property Project: TComponent read FProject;
  end;

var
  MainForm: TMainForm;                           { 906068 }

{ Application.Title := S (0x8F0AD4) }
procedure SetApplicationTitle(App: TApplication; const S: string);
procedure Sub_008F0AD4(App: TApplication; const S: string);

implementation

{$R *.lfm}

uses
  D7StrFloat, OC3Random, Graphics, OSWApplicationFileIO, OSWCrossPlatform, OSWGeometry, OSWSerializer, OSWUtils,
  OSWScene, OSWTexture, OSWVectorTypes, OSWFullScreenViewer, OSWWin32Viewer, OSWCadencer, XProject, XViewer, XTypes, XResource,
  XLocaleTable, XWideTable, XHardwareInfo, XDMScript, XLan, XRecordManager, GameUnit296, DPIAwareness, frmConfig, D7IniChange,
  frmHelloScreen, debug, XDScriptMisc, GameUnit352, OSWMod, OC3Diag, OC3Hang, OC3FrameMarker, OC3Handles, OC3SyncGuard, DSProgram, OSWScreen, XDScriptGui;

function PortHangState: string; forward;

{ PORT: the active mods, for the error reports of OC3Diag }
function DiagMods: string;
var
  I: Integer;
  M: TOSWModLib;
begin
  Result := '';
  if (OSWApplicationFileIO.vAFIO = nil) or (OSWApplicationFileIO.vAFIO.FMods = nil) then Exit;
  for I := 0 to OSWApplicationFileIO.vAFIO.FMods.Sub_0089339C - 1 do
  begin
    M := OSWApplicationFileIO.vAFIO.FMods.Sub_008933A4(I);
    if (M = nil) or M.FDisabled then Continue;
    if Result <> '' then Result := Result + ', ';
    Result := Result + M.Sub_00892900;
    if M.FFileID <> 0 then
      Result := Result + ' (' + IntToStr(M.FFileID) + ')';
  end;
  if Result = '' then Result := 'none';
end;

{ PORT: reads a game file for the error reports the way the game reads it (mods, then .pak files and the game
  folder), and says where it came from }
function DiagReadFile(const Name: string; out Text, Origin: string): Boolean;
var
  I: Integer;
  M: TOSWModLib;
  Rel: AnsiString;
begin
  Result := OSWApplicationFileIO.Sub_004C3618(Name);
  Text := '';
  Origin := '';
  if not Result then Exit;
  Text := OSWUtils.Sub_0089A764(Name);
  Origin := 'game data';
  if (OSWApplicationFileIO.vAFIO <> nil) and (OSWApplicationFileIO.vAFIO.FMods <> nil) and
    not OSWApplicationFileIO.vAFIO.FMods.FDisabled then
  begin
    Rel := OSWApplicationFileIO.vAFIO.FMods.Sub_008940FC(Name);
    for I := OSWApplicationFileIO.vAFIO.FMods.Sub_0089339C - 1 downto 0 do
    begin
      M := OSWApplicationFileIO.vAFIO.FMods.Sub_008933A4(I);
      if (M <> nil) and not M.FDisabled and (M.Sub_00892AB4(Rel) >= 0) then
      begin
        Origin := 'mod ' + M.Sub_00892900;
        Break;
      end;
    end;
  end;
end;

{ PORT: test errors, to check the error window and the reports.
  -diagtest:<kind> makes one error 3 s after the start-up; in development builds (OC3DEVBUILD) and with the switch
  -diagkeys, Ctrl+Shift+<digit> makes one at any time (the keys of the main row; Windows keeps Ctrl+Shift+0 for
  the keyboard layouts):
    1 av           access violation in the main loop (the game may go on)
    2 handled      exception the game catches itself: only a line in logs\session_*.log, no window
    3 script       script compile error
    4 scriptfault  division by zero inside script code (script call stack)
    5 divzero      integer division by zero in the engine
    6 index        list index out of bounds (EListError, a Pascal exception)
    7 oom          out of memory (a 1.9 GB allocation); critical: a dump is written
    8 stack        stack overflow (endless recursion); critical
    9 fatal        fault in a thread nobody handles: the game ends
  -diagtest:raise makes a plain Pascal exception (EConvertError).
  The same builds look for logs\diagtest.txt ten times a second: a file with a kind (or a digit of the list) makes
  that error and is removed; for automated runs that should not take the focus to press keys. The file may also
  drive the interface: "click:x,y" (client coordinates of the game window: the game's cursor is put there, then
  the button is pressed on the next poll), "move:x,y", "wheel:n" (n notches, negative: towards the user), "mouse:off" (the real cursor again), "key:esc",
  "key:enter", "key:<virtual key code>", "script:<file>" (a script file run as -startscript runs one),
  "shot:<file.bmp>" (a screenshot made by the game itself), "dump:scene" (the scene tree into logs\scene.txt), "dump:gui" (capture, focus, cursor clip into the session log),
  "trace:render" (the objects and matrices of the frames of half a second into logs\render.txt). }
const
  cDiagTestKinds: array['1'..'9'] of string =
    ('av', 'handled', 'script', 'scriptfault', 'divzero', 'index', 'oom', 'stack', 'fatal');

type
  TDiagSelfTest = class
    Kind: string;
    Timer: TTimer;
    procedure Run(Sender: TObject);
    procedure Poll(Sender: TObject);
  end;

var
  DiagKeyTest: TDiagSelfTest = nil;
  DiagKeyHook: HHOOK = 0;

function DiagSelfTestThread(P: Pointer): PtrInt;
begin
  PInteger(PtrUInt($20))^ := 1;
  Result := 0;
end;

function DiagSelfTestRecurse(N: Integer): Integer;
var
  Pad: array[0..1023] of Byte;
begin
  Pad[N and 1023] := N;
  Result := DiagSelfTestRecurse(N + 1) + Pad[(N + 7) and 1023];
end;

procedure TDiagSelfTest.Run(Sender: TObject);
var
  Prog: TDSProgram;
  P: Pointer;
  A, B: Integer;
  L: TList;
begin
  Timer.Enabled := False;
  OC3Diag.DiagSessionWrite('diagnostics self test: ' + Kind);
  if Kind = 'av' then
    PInteger(PtrUInt($10))^ := 1
  else if Kind = 'raise' then
    raise EConvertError.Create('diagnostics self test (' + Kind + ')')
  else if Kind = 'handled' then
    try
      raise EListError.Create('diagnostics self test (handled): the game catches this one');
    except
      OC3Diag.DiagHandled('diagnostics self test (handled by the game)');
    end
  else if Kind = 'script' then
  begin
    OC3Diag.DiagCompileContext := 'diagnostics self test';
    Prog := XDMScript.Sub_00705944.Sub_0070653C('var a: Integer;'#13#10'begin'#13#10'  a := ;'#13#10'end', $80);
    OC3Diag.DiagCompileContext := '';
    Prog.Free;
  end
  else if Kind = 'scriptfault' then
  begin
    OC3Diag.DiagCompileContext := 'diagnostics self test';
    Prog := XDMScript.Sub_00705944.Sub_0070653C('var a, b: Integer;'#13#10'begin'#13#10'  a := 1;'#13#10 +
      '  b := 0;'#13#10'  a := a div b;'#13#10'end', $80);
    OC3Diag.DiagCompileContext := '';
    if Prog <> nil then
      try
        Prog.Sub_0051D464;
      finally
        Prog.Free;
      end;
  end
  else if Kind = 'divzero' then
  begin
    A := Length(Kind);
    B := A - Length(Kind);
    A := A div B;
    Timer.Tag := A;
  end
  else if Kind = 'oom' then
  begin
    GetMem(P, $78000000);
    FreeMem(P);
  end
  else if Kind = 'index' then
  begin
    L := TList.Create;
    try
      L.Add(nil);
      Timer.Tag := PtrInt(L[Length(Kind)]);
    finally
      L.Free;
    end;
  end
  else if Kind = 'stack' then
    Timer.Tag := DiagSelfTestRecurse(0)
  else if Kind = 'fatal' then
    BeginThread(@DiagSelfTestThread, nil);
end;

var
  DiagTraceStarted: Boolean = False;
  DiagPendingClick: Boolean = False;
  DiagClickPoint: TPoint;          { client point of DiagClickWindow }
  DiagClickWindow: HWND;

{ the window the game draws in and takes the mouse from: the form of the full screen viewer (the main form is
  hidden while the game runs) }
function DiagGameWindow: HWND;
var
  F: TComponent;
  P: TXProject;
begin
  Result := 0;
  if Application.MainForm is TMainForm then
  begin
    F := TMainForm(Application.MainForm).FProject;
    if F <> nil then
    begin
      P := TXProject(F);
      if (P.Viewer <> nil) and (P.Viewer.FullScreenViewer <> nil) and (P.Viewer.FullScreenViewer.Form <> nil) then
        Result := P.Viewer.FullScreenViewer.Form.Handle;
    end;
  end;
  if (Result = 0) and (Application.MainForm <> nil) then
    Result := Application.MainForm.Handle;
end;

function DiagWindowName(W: HWND): string;
var
  C, T: array[0..63] of AnsiChar;
  Ctl: TWinControl;
begin
  if W = 0 then Exit('0');
  GetClassNameA(W, C, 64);
  GetWindowTextA(W, T, 64);
  Result := Format('%x %s "%s"', [W, StrPas(C), StrPas(T)]);
  Ctl := FindControl(W);
  if Ctl <> nil then
    Result := Result + ' ' + Ctl.ClassName + ' ' + Ctl.Name;
end;

function DiagChildWindow(W: HWND; L: LPARAM): BOOL; stdcall;
begin
  OC3Diag.DiagSessionWrite('gui: child ' + DiagWindowName(W) + ' of ' + DiagWindowName(GetParent(W)));
  Result := True;
end;

{ "dump:gui": who has the mouse and the keyboard of the game thread, into the session log }
procedure DiagDumpGui;
var
  R: TRect;
  P: TPoint;
begin
  GetClipCursor(R);
  GetCursorPos(P);
  OC3Diag.DiagSessionWrite(Format('gui: capture %s; active %s; focus %s; foreground %s; clip %d,%d-%d,%d; ' +
    'cursor %d,%d; under cursor %s', [DiagWindowName(GetCapture), DiagWindowName(GetActiveWindow),
    DiagWindowName(GetFocus), DiagWindowName(GetForegroundWindow), R.Left, R.Top, R.Right, R.Bottom, P.X, P.Y,
    DiagWindowName(WindowFromPoint(P))]));
  OC3Diag.DiagSessionWrite('gui: game window ' + DiagWindowName(DiagGameWindow));
  EnumChildWindows(DiagGameWindow, @DiagChildWindow, 0);
end;

{ "dump:scene": the scene tree into logs\scene.txt: class, name, visibility, children and the absolute position of
  every object (to the depth of 8, at most 3000 lines) }
procedure DiagDumpScene;
var
  L: TStringList;

  procedure Walk(O: TOSWBaseSceneObject; Depth: Integer);
  var
    I: Integer;
    P: TVector;
  begin
    if (O = nil) or (L.Count >= 3000) then Exit;
    P := O.Sub_004CA428;
    L.Add(Format('%s%s "%s" visible=%s children=%d abs=(%.2f %.2f %.2f)',
      [StringOfChar(' ', Depth * 2), O.ClassName, O.Name, BoolToStr(O.Visible, '1', '0'), O.Count, P[0], P[1],
       P[2]]));
    if Depth < 8 then
      for I := 0 to O.Count - 1 do
        Walk(O.Children[I], Depth + 1);
  end;

var
  F: TComponent;
begin
  L := TStringList.Create;
  try
    if Application.MainForm is TMainForm then
    begin
      F := TMainForm(Application.MainForm).FProject;
      if (F <> nil) and (TXProject(F).Scene <> nil) then
      begin
        L.Add('objects:');
        Walk(TXProject(F).Scene.FObjects, 1);
        L.Add('cameras:');
        Walk(TXProject(F).Scene.FCameras, 1);
      end;
    end;
    L.SaveToFile(OC3Diag.DiagLogDir + 'scene.txt');
  finally
    L.Free;
  end;
end;

{ the interface commands of logs\diagtest.txt; False: not one of them }
function DiagTestInput(const S: string): Boolean;
var
  H: HWND;
  P: TPoint;
  T: string;
  VK, I: Integer;
begin
  Result := True;
  H := DiagGameWindow;
  if (Pos('click:', S) = 1) or (Pos('move:', S) = 1) then
  begin
    T := Copy(S, Pos(':', S) + 1, MaxInt);
    I := Pos(',', T);
    P.X := D7StrToIntDef(Trim(Copy(T, 1, I - 1)), 0);
    P.Y := D7StrToIntDef(Trim(Copy(T, I + 1, MaxInt)), 0);
    Windows.ClientToScreen(H, P);
    OSWScreen.OC3TestCursorPos := P;
    OSWScreen.OC3TestCursor := True;
    { the mouse goes to the innermost visible window at the point (the drawing control over the form) }
    DiagClickWindow := H;
    repeat
      DiagClickPoint := P;
      Windows.ScreenToClient(DiagClickWindow, DiagClickPoint);
      VK := ChildWindowFromPointEx(DiagClickWindow, DiagClickPoint, CWP_SKIPINVISIBLE or CWP_SKIPTRANSPARENT);
      if (VK = 0) or (HWND(VK) = DiagClickWindow) then Break;
      DiagClickWindow := HWND(VK);
    until False;
    PostMessage(DiagClickWindow, WM_MOUSEMOVE, 0, MakeLParam(DiagClickPoint.X, DiagClickPoint.Y));
    DiagPendingClick := Pos('click:', S) = 1;      { pressed on the next poll: the interface sees the cursor first }
    OC3Diag.DiagSessionWrite('test input: ' + S);
  end
  else if Pos('script:', S) = 1 then
  begin
    { a script file run in the global script context, as -startscript does: e.g.
      _gui_SendTagToState('EventMainMenu', 107); opens the editor from the main menu }
    T := Trim(Copy(S, 8, MaxInt));
    OC3Diag.DiagSessionWrite('test input: ' + S + ' -> ' +
      BoolToStr(XDMScript.Sub_00705944.Sub_0070ACA0(T), 'run', 'not found'));
  end
  else if Pos('shot:', S) = 1 then
  begin
    { the game's own picture of its window (the scene and the interface, read back from OpenGL): test runs
      on a hidden desktop, where no screen copy of the window exists }
    T := Trim(Copy(S, 6, MaxInt));
    XDScriptGui.CreateSnapShotExt(True, T, 0, 0);
    OC3Diag.DiagSessionWrite('test input: ' + S);
  end
  else if S = 'trace:render' then
  begin
    { the frames rendered until the next poll (half a second) go to logs\render.txt }
    if OSWScene.OC3RenderTrace = nil then
      OSWScene.OC3RenderTrace := TStringList.Create;
    DiagTraceStarted := True;
    OC3Diag.DiagSessionWrite('test input: ' + S);
  end
  else if S = 'dump:scene' then
  begin
    DiagDumpScene;
    OC3Diag.DiagSessionWrite('test input: ' + S);
  end
  else if S = 'dump:gui' then
    DiagDumpGui
  else if S = 'handles' then
    OC3Handles.HandleReport               { the counts of Diagnostics.HandleCheck so far }
  else if S = 'heap' then
    { the bytes the program holds: unlike the private bytes without the free memory of the heap }
    OC3Diag.DiagSessionWrite(Format('heap: %d bytes in use, %d from the system', [Int64(GetFPCHeapStatus.CurrHeapUsed),
      Int64(GetFPCHeapStatus.CurrHeapSize)]))
  else if S = 'mouse:off' then
    OSWScreen.OC3TestCursor := False
  else if S = 'quit' then
  begin
    { the game closes as by the close box of its window (a heap report of a -gh build is written at the exit) }
    OC3Diag.DiagSessionWrite('test input: ' + S);
    BackTraceStrFunc := @SysBackTraceStr;    { addresses only: with names the report of a -gh build takes hours }
    if Application.MainForm <> nil then
      PostMessage(Application.MainForm.Handle, WM_CLOSE, 0, 0);
  end
  else if Pos('wheel:', S) = 1 then
  begin
    { the wheel goes to the window with the focus, as Windows sends it; the position is that of the test cursor }
    I := D7StrToIntDef(Trim(Copy(S, 7, MaxInt)), 1);
    PostMessage(H, WM_MOUSEWHEEL, WPARAM(LongWord(SmallInt(I * WHEEL_DELTA)) shl 16),
      MakeLParam(Word(OSWScreen.OC3TestCursorPos.X), Word(OSWScreen.OC3TestCursorPos.Y)));
    OC3Diag.DiagSessionWrite('test input: ' + S);
  end
  else if Pos('key:', S) = 1 then
  begin
    T := Copy(S, 5, MaxInt);
    if T = 'esc' then VK := VK_ESCAPE
    else if T = 'enter' then VK := VK_RETURN
    else if T = 'space' then VK := VK_SPACE
    else VK := D7StrToIntDef(T, 0);
    if VK <> 0 then
    begin
      PostMessage(H, WM_KEYDOWN, VK, 1);
      PostMessage(H, WM_KEYUP, VK, LPARAM($C0000001));
    end;
    OC3Diag.DiagSessionWrite('test input: ' + S);
  end
  else
    Result := False;
end;

{ logs\diagtest.txt: a kind or a digit; the error is made here, in the game's message loop }
procedure TDiagSelfTest.Poll(Sender: TObject);
var
  F, S: string;
  L: TStringList;
begin
  if (OSWScene.OC3RenderTrace <> nil) and not DiagTraceStarted then
  begin
    OSWScene.OC3RenderTrace.SaveToFile(OC3Diag.DiagLogDir + 'render.txt');
    FreeAndNil(OSWScene.OC3RenderTrace);
  end;
  DiagTraceStarted := False;
  if DiagPendingClick then
  begin
    DiagPendingClick := False;
    PostMessage(DiagClickWindow, WM_LBUTTONDOWN, MK_LBUTTON, MakeLParam(DiagClickPoint.X, DiagClickPoint.Y));
    PostMessage(DiagClickWindow, WM_LBUTTONUP, 0, MakeLParam(DiagClickPoint.X, DiagClickPoint.Y));
  end;
  F := OC3Diag.DiagLogDir + 'diagtest.txt';
  if not FileExists(F) then Exit;
  L := TStringList.Create;
  try
    try
      L.LoadFromFile(F);
      S := LowerCase(Trim(L.Text));
    except
      Exit;                                      { still being written: the next poll }
    end;
  finally
    L.Free;
  end;
  if not DeleteFile(F) then Exit;
  if (Length(S) = 1) and (S[1] in ['1'..'9']) then
    S := cDiagTestKinds[S[1]];
  if S = '' then Exit;
  if DiagTestInput(S) then Exit;
  Kind := S;
  try
    Run(nil);                                    { stops the timer: the error leaves this routine }
  finally
    Timer.Enabled := True;
  end;
end;

function DiagSelfTestCreate(const Kind: string; Delay: Cardinal): TDiagSelfTest;
begin
  Result := TDiagSelfTest.Create;
  Result.Kind := Kind;
  Result.Timer := TTimer.Create(nil);
  Result.Timer.Enabled := False;
  Result.Timer.Interval := Delay;
  Result.Timer.OnTimer := Result.Run;
end;

{ Ctrl+Shift+<digit> on the main thread: the hook only notes the kind; the error is made by the timer, in the
  game's own message loop, as an error of the game would be }
function DiagKeyHookProc(Code: Integer; W: WPARAM; L: LPARAM): LRESULT; stdcall;
begin
  if (Code = HC_ACTION) and (W >= Ord('1')) and (W <= Ord('9')) and (GetKeyState(VK_CONTROL) < 0) and
    (GetKeyState(VK_SHIFT) < 0) and (GetKeyState(VK_MENU) >= 0) then
  begin
    { key down without auto repeat: bits 30 and 31 clear }
    if (L and $C0000000 = 0) and (DiagKeyTest <> nil) and not DiagKeyTest.Timer.Enabled then
    begin
      DiagKeyTest.Kind := cDiagTestKinds[Chr(W)];
      DiagKeyTest.Timer.Enabled := True;
    end;
    Exit(1);                                     { the game does not get these keys }
  end;
  Result := CallNextHookEx(DiagKeyHook, Code, W, L);
end;

procedure DiagSelfTestStart;
var
  I: Integer;
  Keys: Boolean;
begin
  Keys := {$IFDEF OC3DEVBUILD} True {$ELSE} False {$ENDIF};
  for I := 1 to ParamCount do
    if Pos('-diagtest:', LowerCase(ParamStr(I))) = 1 then
      DiagSelfTestCreate(LowerCase(Copy(ParamStr(I), 11, MaxInt)), 3000).Timer.Enabled := True
    else if SameText(ParamStr(I), '-diagkeys') then
      Keys := True
    else if SameText(ParamStr(I), '-nodiagkeys') then
      Keys := False;
  if Keys and OC3Diag.DiagEnabled and (DiagKeyHook = 0) then
  begin
    with DiagSelfTestCreate('', 100) do
    begin
      Timer.OnTimer := Poll;
      Timer.Enabled := True;
    end;
    DiagKeyTest := DiagSelfTestCreate('', 1);
    DiagKeyHook := SetWindowsHookExW(WH_KEYBOARD, @DiagKeyHookProc, 0, GetCurrentThreadId);
    if DiagKeyHook <> 0 then
      OC3Diag.DiagSessionWrite('test errors on Ctrl+Shift+<digit>: 1 av, 2 handled, 3 script, ' +
        '4 scriptfault, 5 divzero, 6 index, 7 oom, 8 stack, 9 fatal');
  end;
end;

const
  { the colour constant passed for the ambient colour (0x8F590C, white) }
  cAmbientWhite: TVector = (1, 1, 1, 1);

function Prj(O: TComponent): TXProject; inline;
begin
  Result := TXProject(O);
end;

{ ---------------------------------------------------------------------------------------------------------------- }

procedure SetApplicationTitle(App: TApplication; const S: string);
begin
  App.Title := S;
end;

procedure Sub_008F0AD4(App: TApplication; const S: string);
begin
  SetApplicationTitle(App, S);
end;

{ ---------------------------------------------------------------------------------------------------------------- }

function TMainForm.Sub_008EE3A0(const ID, Key: AnsiString; Table: TObject; List: TObject): AnsiString;
begin
  if ID = '' then
    Result := TXLocaleTable(Table).Sub_005DDBE8(Key)
  else
    Result := TXLocaleTableList(List).Sub_005DE22C(ID, Key, TXLocaleTableList(List).FField10);
  if Result = '' then Result := Key;
  Result := StringReplace(Result, #13#10, ' ', [rfReplaceAll, rfIgnoreCase]);
  Result := StringReplace(Result, #10#13, ' ', [rfReplaceAll, rfIgnoreCase]);
end;

function TMainForm.Sub_008EE490(const Msg, Title, Yes, No, OK, Cancel: AnsiString; DlgType: TMsgDlgType;
  Buttons: TMsgDlgButtons): Integer;
var
  Dlg: TForm;
  I: Integer;
  B: TCustomButton;
begin
  Dlg := CreateMessageDialog(Msg, DlgType, Buttons);
  Dlg.HelpContext := 0;
  Dlg.HelpFile := '';
  Dlg.Position := poScreenCenter;
  Dlg.Caption := Title;
  for I := 0 to Dlg.ComponentCount - 1 do
    if Dlg.Components[I] is TCustomButton then
    begin
      B := TCustomButton(Dlg.Components[I]);
      if B.ModalResult = mrYes then B.Caption := Yes
      else if B.ModalResult = mrNo then B.Caption := No
      else if B.ModalResult = mrOk then B.Caption := OK
      else if B.ModalResult = mrCancel then B.Caption := Cancel;
    end;
  Result := Dlg.ShowModal;
  Dlg.Free;
end;

procedure TMainForm.Sub_008EE5B8(Mode: Byte);
var
  Windowed: Boolean;
  P: TXProject;
  V: TXViewer;
  W: WideString;
  ScriptMsg: AnsiString;                         { PORT }
begin
  if Mode = 1 then
  begin
    Windowed := True;
    Top := 0;
    Left := 0;
    Width := OSWGeometry.Sub_004A6E54(1280, 0, Screen.Width);
    Height := OSWGeometry.Sub_004A6E54(768, 0, Screen.Height);
    OnPaint := FormPaint;
    BorderStyle := bsSizeable;
    BorderIcons := [biSystemMenu, biMinimize, biMaximize];
  end
  else if Mode = 2 then
  begin
    Windowed := True;
    Top := 0;
    Left := 0;
    Width := Screen.Width;
    Height := Screen.Height;
    OnPaint := FormPaint;
    BorderStyle := bsNone;
    BorderIcons := [];
  end
  else
  begin
    Windowed := False;
    Top := 0;
    Left := 0;
    { PORT: Delphi TControl.FWidth/FHeight (0x48/0x4C), the form's streamed size }
    Width := OSWGeometry.Sub_004A6E54(Width, 0, Screen.Width);
    Height := OSWGeometry.Sub_004A6E54(Height, 0, Screen.Height);
    OnPaint := nil;
    BorderStyle := bsNone;
    BorderIcons := [];
  end;
  if not FHideHelloScreen then
    frmHelloScreen.Sub_008D34BC.Show;
  OSWCadencer.ProcessQueuedMessages;          { PORT: VCL semantics, see there }
  OC3Random.Randomize;
  FProject := TXProject.Create(MainForm, 'data\projects\project.main.prj', Windowed, MainForm.Handle, Self);
  P := Prj(FProject);
  P.Cadencer.Enabled := False;
  { PORT: with the diagnostics on, the native text goes to the OC3Diag window with the errors and the session log }
  ScriptMsg := '';
  if XDMScript.Sub_00705944.F48 and (OSWApplicationFileIO.vAFIO <> nil) and
    (OSWApplicationFileIO.vAFIO.FMods.Count > 0) then
    ScriptMsg := 'Warning. Error compiling scripts. Try to disable some mods via Mod Manager or verify steam cache.'
  else if XDMScript.Sub_00705944.F48 then
    ScriptMsg := 'Warning. Error compiling scripts. Try to verify steam cache.';
  if ScriptMsg <> '' then
    if OC3Diag.DiagEnabled and OC3Diag.DiagShowDialog then
      OC3Diag.DiagScriptErrorsDialog(ScriptMsg)
    else
      ShowMessage(ScriptMsg);
  OC3Diag.DiagStartupDone := True;
  if OC3Diag.DiagEnabled then                                            { PORT: hang watchdog }
  begin
    OC3Hang.HangDescribe := PortHangState;
    OC3Hang.HangStart;
  end;
  DiagSelfTestStart;                                                     { PORT }
  Application.Title := P.Resource.LocaleTable.Sub_005DDBE8('CORE.APP.TITLE');
  if Application.Title = '' then
  begin
    Application.Title := Application.ExeName;
    if P.Resource.WideTable.Sub_005DED98('CORE.APP.TITLE') <> '' then
    begin
      W := P.Resource.WideTable.Sub_005DED98('CORE.APP.TITLE');
      SetWindowTextW(Application.Handle, PWideChar(W));
    end;
  end;
  if FVideoPlayList <> nil then
  begin
    FVideoPlayList.Sub_008D242C(P.Resource.PreviewVideoLibraryFileName);
    FVideoPlayList.Sub_008D240C;
    if FVideoTimer <> nil then
      FVideoTimer.Enabled := True;
  end;
  frmHelloScreen.Sub_008D34E0;
  if FVideoForm <> nil then
  begin
    FVideoForm.Cursor := crNone;
    FVideoForm.ShowModal;
  end;
  Visible := True;
  SetFocus;
  BringToFront;
  ShowWindow(Application.Handle, SW_HIDE);
  SetWindowLong(Application.Handle, GWL_EXSTYLE,
    GetWindowLong(Application.Handle, GWL_EXSTYLE) and not WS_EX_APPWINDOW or WS_EX_TOOLWINDOW);
  ShowWindow(Application.Handle, SW_SHOW);
  D7IniChange.HookIniChange(Application.Handle);   { PORT: WM_WININICHANGE as the VCL's TApplication (D7IniChange) }
  FActivating := False;
  ApplicationEvents.OnActivate := ApplicationEventsActivate;
  ApplicationEvents.OnDeactivate := ApplicationEventsDeactivate;
  FPortActivationTimer := TTimer.Create(Self);
  FPortActivationTimer.Interval := 500;
  FPortActivationTimer.OnTimer := PortCheckActivation;
  FPortActivationTimer.Enabled := True;
  V := P.Viewer;
  if Windowed then
  begin
    V.ViewerMode := vmWindow;
    FResolution := V.FullScreenViewer.ScreenMode;
  end
  else
  begin
    V.ViewerMode := vmFullScreen;
    FResolution := V.FullScreenViewer.ScreenMode;
    V.FullScreenViewer.Sub_0057B1C4(FResolution);
  end;
  V.Sub_0057D2C0;
  V.FullScreenViewer.OnPaint := FormPaint;
  V.Left := 0;
  V.Top := 0;
  V.Buffer.FogEnvironment.FogStart := 25;
  V.Buffer.FogEnvironment.FogEnd := 50;
  V.Buffer.FogEnvironment.FogDistance := fdEyeRadial;
  V.Buffer.BackgroundColor := clBlack;
  V.Buffer.AmbientColor.Sub_004E9A90(cAmbientWhite);
  V.Buffer.FogEnable := True;
  V.Buffer.ShadeModel := smSmooth;
  V.RefreshRate := 0;
  if not (roTwoSideLighting in V.Buffer.ContextOptions) then
    V.Buffer.ContextOptions := V.Buffer.ContextOptions + [roTwoSideLighting];
  if V.ViewerMode = vmWindow then
  begin
    V.Align := alClient;
    V.Sub_0057D3E4(ClientWidth, ClientHeight);
  end;
  V.OnMouseUp := MouseUp;
  V.OnMouseDown := MouseDown;
  V.OnMouseMove := MouseMove;
  V.OnMouseWheel := MouseWheel;
  V.FullScreenViewer.ScreenDepth := sd32bits;
  V.Sub_0057D2F4;
  P.Cadencer.Enabled := True;
end;

procedure TMainForm.FormResize(Sender: TObject);
var
  P: TXProject;
begin
  P := Prj(FProject);
  if P <> nil then
  begin
    if (P.Viewer <> nil) and (P.Viewer.ViewerMode = vmWindow) then
    begin
      P.Viewer.Sub_0057D2C0;
      P.Viewer.Sub_0057D3E4(ClientWidth, ClientHeight);
      P.Viewer.Sub_0057D2F4;
      P.Sub_00717384(Sender);
    end;
    UnregisterHotKey(Handle, HotKeyPrintScreen);
    UnregisterHotKey(Handle, HotKeyAltPrintScreen);
    UnregisterHotKey(Handle, HotKeyAltF4);
    RegisterHotKey(Handle, HotKeyPrintScreen, 0, VK_SNAPSHOT);
    RegisterHotKey(Handle, HotKeyAltPrintScreen, MOD_ALT, VK_SNAPSHOT);
    RegisterHotKey(Handle, HotKeyAltF4, MOD_ALT, VK_F4);
  end;
end;

procedure TMainForm.FormDestroy(Sender: TObject);
begin
  OC3Hang.HangStop;                                                      { PORT }
  OC3Handles.HandleReport;                                               { PORT }
  if FProject = nil then Exit;
  if FPaintTimer <> nil then
  begin
    FPaintTimer.Enabled := False;
    FPaintTimer.OnTimer := nil;
    FPaintTimer.Free;
    FPaintTimer := nil;
  end;
  FProject.Destroy;
  FProject := nil;
end;

procedure TMainForm.FormCreate(Sender: TObject);
const
  SHardwareInfo = 'hardware.info';
  SVideoInfo = 'video.info';
var
  HardwareInfoFile, RemoteVersion, Answer, ResourceFile: string;
  SaveToGameRoot: Boolean;
  BuildVersion, SockDataFile, HttpDataFile, VerHost, UpdHost, Sock, KeyHost: string;
  OutHost, MaxHost: Integer;
  ReserveMB: Integer;
  DisableHost: Boolean;
  Table: TXLocaleTable;
  List: TXLocaleTableList;
  MsgID, MsgKey, CapID, CapKey, YesID, YesKey, NoID, NoKey, OkID, OkKey, CancelID, CancelKey: string;
  HardwareOk, ShowConfig, ConfigParams: Boolean;
  Doc: TOSWParserEx;
  Guard: TSyncGuard;
  ModalResult_: Integer;
  Mode: Byte;
  HW: TXHardwareInfo;
begin
  FVideoForm := nil;
  FVideoTimer := nil;
  FVideoPlayList := nil;
  FPaintTimer := nil;
  FProject := nil;
  { PORT: OutHost, MaxHost and DisableHost are read with their own (uninitialized in the image) value as default }
  OutHost := 0;
  MaxHost := 0;
  DisableHost := False;
  ModalResult_ := mrOk;
  { PORT: the settings of the port are in the ini of the executable (OpenCossacks3.ini; the original reads cossacks.ini
    here and <exe name>.ini for the save folder). A missing one is made with the defaults; the Diagnostics.* keys
    are added (with comments) when missing. cossacks.ini is not read. }
  OC3Diag.DiagEnsureSettingsFile(ExtractFilePath(Application.ExeName) + OSWCrossPlatform.Sub_0089208C);
  OC3Diag.DiagModsInfo := DiagMods;
  OC3Diag.DiagReadFile := DiagReadFile;
  Doc := TOSWParserEx.Create;
  if Doc.Sub_008990CC(OSWCrossPlatform.Sub_0089208C) and (Doc.Sub_0089909C > 0) then   { PORT: 'cossacks.ini' }
  begin
    debug.LogFileEnabled := Doc.Sub_008990A4(0).Sub_008967B4('LogFileEnabled', debug.LogFileEnabled);
    debug.LogFileRoot := Doc.Sub_008990A4(0).Sub_008967B4('LogFileRoot', debug.LogFileRoot);
    debug.LogFileName := Doc.Sub_008990A4(0).Sub_00896BAC('LogFileName', debug.LogFileName);
    FHideHelloScreen := Doc.Sub_008990A4(0).Sub_008967B4('HideHelloScreen', False);
    with Doc.Sub_008990A4(0) do                                            { PORT }
      OC3Diag.DiagApplySettings(Sub_008967B4('Diagnostics.Enabled', OC3Diag.DiagEnabled),
        Sub_008967B4('Diagnostics.ScriptTrace', OC3Diag.DiagScriptTrace),
        Sub_008967B4('Diagnostics.ErrorDialog', OC3Diag.DiagShowDialog),
        Sub_008967B4('Diagnostics.FullDump', OC3Diag.DiagFullDump),
        Sub_00896A8C('Diagnostics.MaxDumps', OC3Diag.DiagMaxDumps));
  end;
  Doc.Free;
  { PORT: the development switches from the ini of the executable (CossacksTest.ini for the test copy of run.py) }
  Doc := TOSWParserEx.Create;
  if Doc.Sub_008990CC(OSWCrossPlatform.Sub_0089208C) and (Doc.Sub_0089909C > 0) then
  begin
    OSWScene.OC3GLArrayCheck := Doc.Sub_008990A4(0).Sub_008967B4('Diagnostics.GLArrayCheck', False);
    { PORT: the overlay (frames per second, frame times, memory) at the top (on by default in development builds) }
    OC3Handles.HandleCheck := Doc.Sub_008990A4(0).Sub_008967B4('Diagnostics.HandleCheck', False);
    OC3Handles.HandleGuard := Doc.Sub_008990A4(0).Sub_008967B4('Compatibility.HandleGuard', False);
    OC3FrameMarker.FpsCounterOn := Doc.Sub_008990A4(0).Sub_008967B4('Diagnostics.ShowFPS',
      OC3FrameMarker.FpsCounterOn);
    XProject.PauseAfterLoad := Doc.Sub_008990A4(0).Sub_008967B4('Diagnostics.PauseAfterLoad', False);   { PORT: saves.py }
    for Guard := Low(TSyncGuard) to High(TSyncGuard) do                  { PORT: protections against desynchronisation }
      SyncGuardOn[Guard] := Doc.Sub_008990A4(0).Sub_008967B4('Sync.' + cSyncGuardName[Guard],
        Guard = sgSkipBadClientOrder);                 { sends nothing else; without it such an order stops the host }
    SyncGuardReportSeconds := Doc.Sub_008990A4(0).Sub_00896A8C('Sync.ReportSeconds', 0);
    ReserveMB := Doc.Sub_008990A4(0).Sub_00896A8C('Diagnostics.ReserveLowMB', 0);
    while ReserveMB > 0 do                       { EXPERIMENT: takes address space below 2 GB }
    begin
      if Windows.VirtualAlloc(nil, 16 shl 20, MEM_RESERVE, PAGE_NOACCESS) = nil then
        Break;
      Dec(ReserveMB, 16);
    end;
  end;
  Doc.Free;
  if OSWUtils.Sub_0089B514 then
  begin
    debug.LogFileEnabled := OSWUtils.Sub_0089B680('logfileenabled', debug.LogFileEnabled);
    debug.LogFileRoot := OSWUtils.Sub_0089B680('logfileroot', debug.LogFileRoot);
    debug.LogFileName := OSWUtils.Sub_0089B5FC('logfilename', debug.LogFileName);
    FHideHelloScreen := OSWUtils.Sub_0089B680('hidehello', FHideHelloScreen);
  end;
  Doc := TOSWParserEx.Create;
  Doc.Sub_008990CC('data\projects\project.main.prj');
  if Doc.Sub_0089909C = 0 then Doc.Sub_00899DBC(nil, '', '', '');
  ResourceFile := Doc.Sub_008990A4(0).Sub_00896BAC('Resource.LoadFromFile', '');
  SaveToGameRoot := Doc.Sub_008990A4(0).Sub_008967B4('SaveToGameRoot', False);
  BuildVersion := Trim(Doc.Sub_008990A4(0).Sub_00896BAC('BuildVersion', ''));
  SockDataFile := Trim(Doc.Sub_008990A4(0).Sub_00896BAC('SockDataFile', ''));
  HttpDataFile := Trim(Doc.Sub_008990A4(0).Sub_00896BAC('HttpDataFile', ''));
  Doc.Free;
  if SaveToGameRoot then HardwareInfoFile := SHardwareInfo
  else HardwareInfoFile := OSWCrossPlatform.Sub_00891EE0 + SHardwareInfo;
  HW := TXHardwareInfo.Create;
  if not HW.FHardwareAcceleration then
    ShowMessage('Your video card does not support hardware acceleration. Try to update your video card drivers.');
  HardwareOk := HW.Sub_008D2F14(HardwareInfoFile);
  ShowConfig := OSWUtils.Sub_0089B520('showconfig', 1) > 0;
  ConfigParams := (OSWUtils.Sub_0089B520('res', 1) > 0) or (OSWUtils.Sub_0089B520('eng', 1) > 0) or
    (OSWUtils.Sub_0089B520('var', 1) > 0);
  if (not HardwareOk) or ShowConfig or ConfigParams then
  begin
    frmConfig.Sub_008E9950;
    if not ConfigParams then
      ModalResult_ := frmConfig.ConfigForm.ShowModal
    else
    begin
      frmConfig.ConfigForm.Sub_008ED038;
      frmConfig.ConfigForm.Sub_008EB0B8;
      ModalResult_ := mrOk;
    end;
  end;
  HW.Destroy;
  if ModalResult_ <> mrOk then
  begin
    frmConfig.Sub_008E9970;
    Exit;
  end;
  if FileExists('update.bin') then
  begin
    MoveFileExA('update.bin', 'update.exe', MOVEFILE_REPLACE_EXISTING or MOVEFILE_COPY_ALLOWED);
    OSWCrossPlatform.Sub_00891628(100);
  end;
  if FileExists('update.exe') then
  begin
    Doc := TOSWParserEx.Create;
    Doc.Sub_008990CC(HttpDataFile);
    if Doc.Sub_0089909C > 0 then
    begin
      VerHost := Trim(Doc.Sub_008990A4(0).Sub_00896BAC('verh', ''));
      UpdHost := Trim(Doc.Sub_008990A4(0).Sub_00896BAC('updh', ''));
      Sock := Trim(Doc.Sub_008990A4(0).Sub_00896BAC('sock', ''));
      KeyHost := Trim(Doc.Sub_008990A4(0).Sub_00896BAC('keyh', KeyHost));
      OutHost := Doc.Sub_008990A4(0).Sub_00896A8C('outh', OutHost);
      MaxHost := Doc.Sub_008990A4(0).Sub_00896A8C('maxh', MaxHost);
      DisableHost := Doc.Sub_008990A4(0).Sub_008967B4('dish', DisableHost);
      if not DisableHost and (VerHost <> '') and (BuildVersion <> '') then
      begin
        Answer := GameUnit296.Sub_0067E180(VerHost, OutHost, OutHost, OutHost, MaxHost);
        if (Answer <> '') and ((KeyHost = '') or (Pos(KeyHost, Answer) = 1)) then
        begin
          if KeyHost = '' then RemoteVersion := Answer
          else if Pos(KeyHost, Answer) = 1 then RemoteVersion := Copy(Answer, Length(KeyHost) + 1, Length(Answer));
          if RemoteVersion <> BuildVersion then
          begin
            MsgID := Doc.Sub_008990A4(0).Sub_00896BAC('msgid', '');
            MsgKey := Doc.Sub_008990A4(0).Sub_00896BAC('msgkey', '');
            CapID := Doc.Sub_008990A4(0).Sub_00896BAC('capid', '');
            CapKey := Doc.Sub_008990A4(0).Sub_00896BAC('capkey', '');
            YesID := Doc.Sub_008990A4(0).Sub_00896BAC('yesid', '');
            YesKey := Doc.Sub_008990A4(0).Sub_00896BAC('yeskey', '');
            NoID := Doc.Sub_008990A4(0).Sub_00896BAC('noid', '');
            NoKey := Doc.Sub_008990A4(0).Sub_00896BAC('nokey', '');
            OkID := Doc.Sub_008990A4(0).Sub_00896BAC('okid', '');
            OkKey := Doc.Sub_008990A4(0).Sub_00896BAC('okkey', '');
            CancelID := Doc.Sub_008990A4(0).Sub_00896BAC('cancelid', '');
            CancelKey := Doc.Sub_008990A4(0).Sub_00896BAC('cancelkey', '');
            Table := TXLocaleTable.Create;
            List := TXLocaleTableList.Create;
            List.FLocaleTable := Table;
            List.FField10 := True;
            Doc.Sub_00898698;
            if not SaveToGameRoot and
              OSWApplicationFileIO.Sub_004C3618(OSWCrossPlatform.Sub_00891EE0 + ExtractFileName(ResourceFile)) then
              Doc.Sub_008990CC(OSWCrossPlatform.Sub_00891EE0 + ExtractFileName(ResourceFile))
            else
              Doc.Sub_008990CC(ResourceFile);
            if Doc.Sub_0089909C > 0 then
            begin
              XDScriptMisc.G00904464 := Doc.Sub_008990A4(0);
              XDMScript.Sub_00705944.Sub_0070ACA0(Doc.Sub_008990A4(0).Sub_00896BAC('OnLoadScriptFileName', ''));
              XDScriptMisc.G00904464 := nil;
              Table.Sub_005DDA5C(Doc.Sub_008990A4(0).Sub_00896BAC('LocaleTableFileName', ''));
              List.Sub_005DE590(Doc.Sub_008990A4(0).Sub_00896BAC('LocaleTableListFileName', ''));
            end;
            if Sub_008EE490(Sub_008EE3A0(MsgID, MsgKey, Table, List), Sub_008EE3A0(CapID, CapKey, Table, List),
              Sub_008EE3A0(YesID, YesKey, Table, List), Sub_008EE3A0(NoID, NoKey, Table, List),
              Sub_008EE3A0(OkID, OkKey, Table, List), Sub_008EE3A0(CancelID, CancelKey, Table, List),
              mtConfirmation, [mbYes, mbNo]) = mrYes then
            begin
              Doc.Free;
              Table.Free;
              List.Free;
              ShellExecuteA(0, 'open', 'update.exe', nil, nil, SW_SHOWNORMAL);
              Exit;
            end;
            Table.Free;
            List.Free;
          end;
        end;
      end;
    end;
    Doc.Free;
  end;
  if SaveToGameRoot then FVideoInfoFileName := SVideoInfo
  else FVideoInfoFileName := OSWCrossPlatform.Sub_00891EE0 + SVideoInfo;
  Doc := TOSWParserEx.Create;
  if FileExists(FVideoInfoFileName) then Doc.Sub_008990CC(FVideoInfoFileName);
  if Doc.Sub_0089909C = 0 then Doc.Sub_00899DBC(nil, '', '', '');
  FVideoRunned := Doc.Sub_008990A4(0).Sub_00896A8C('Run', 0);
  if OSWUtils.Sub_0089B514 then FVideoRunned := OSWUtils.Sub_0089B700('videorunned', FVideoRunned);
  Doc.Sub_008990A4(0).Sub_008970B0('Run', 1);
  Doc.Sub_0089940C(FVideoInfoFileName);
  Doc.Free;
  Color := clBlack;
  if FVideoRunned = 0 then
  begin
    FVideoForm := TForm.CreateNew(Self);
    FVideoForm.Visible := False;
    FVideoForm.BorderStyle := bsNone;
    FVideoForm.FormStyle := fsStayOnTop;
    FVideoForm.Width := Screen.Width;
    FVideoForm.Height := Screen.Height;
    FVideoForm.OnKeyPress := VideoFormKeyPress;
    FVideoForm.OnClick := VideoFormClick;
    FVideoForm.Color := clBlack;
    FVideoTimer := TTimer.Create(FVideoForm);
    FVideoTimer.Interval := 55;
    FVideoTimer.OnTimer := VideoTimer;
    FVideoTimer.Enabled := False;
    FVideoPlayList := TXVideoPlayList.Create;
    FVideoPlayList.VideoPlayer.Handle := FVideoForm.Handle;
    FVideoPlayList.VideoPlayer.Sub_008D1CF8(FVideoForm.ClientWidth, FVideoForm.ClientHeight);
    FVideoPlayList.OnPlayListEnd := VideoPlayListEnd;
  end
  else
  begin
    FVideoForm := nil;
    FVideoTimer := nil;
    FVideoPlayList := nil;
  end;
  Doc := TOSWParserEx.Create;
  if not SaveToGameRoot and
    OSWApplicationFileIO.Sub_004C3618(OSWCrossPlatform.Sub_00891EE0 + ExtractFileName(ResourceFile)) then
    Doc.Sub_008990CC(OSWCrossPlatform.Sub_00891EE0 + ExtractFileName(ResourceFile))
  else
    Doc.Sub_008990CC(ResourceFile);
  if Doc.Sub_0089909C > 0 then
    Mode := OSWSerializer.Sub_00895358(GameUnit352.G008F5E90, Doc.Sub_008990A4(0).Sub_00896BAC('DisplayMode', ''), 3)
  else
    Mode := 3;
  Sub_008EE5B8(Mode);
  Doc.Free;
  if FVideoPlayList <> nil then begin FVideoPlayList.Free; FVideoPlayList := nil; end;
  if FVideoTimer <> nil then begin FVideoTimer.Free; FVideoTimer := nil; end;
  if FVideoForm <> nil then begin FVideoForm.Free; FVideoForm := nil; end;
  frmConfig.Sub_008E9970;
end;

procedure TMainForm.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.ExStyle := (Params.ExStyle and not WS_EX_TOOLWINDOW) or WS_EX_APPWINDOW;
end;

procedure TMainForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if FPaintTimer <> nil then
  begin
    FPaintTimer.Enabled := False;
    FPaintTimer.OnTimer := nil;
  end;
  CanClose := True;
end;

procedure TMainForm.MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if (FProject <> nil) and (Prj(FProject).Scene.CurrentBuffer <> nil) then
    Prj(FProject).Sub_00716B80(Sender, Button, Shift, X, Y);
end;

procedure TMainForm.MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if (FProject <> nil) and (Prj(FProject).Scene.CurrentBuffer <> nil) then
    Prj(FProject).Sub_00716A2C(Sender, Shift, X, Y);
end;

procedure TMainForm.MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if (FProject <> nil) and (Prj(FProject).Scene.CurrentBuffer <> nil) then
    Prj(FProject).Sub_00716CE0(Sender, Button, Shift, X, Y);
end;

procedure TMainForm.MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
begin
  if (FProject <> nil) and (Prj(FProject).Scene.CurrentBuffer <> nil) then
    Prj(FProject).Sub_007170A4(Sender, Shift, WheelDelta, MousePos, Handled);
end;

procedure TMainForm.MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  if FProject <> nil then
    Prj(FProject).Sub_00716E2C(Sender, Shift, MousePos, Handled);
end;

procedure TMainForm.MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  if FProject <> nil then
    Prj(FProject).Sub_00716F68(Sender, Shift, MousePos, Handled);
end;

procedure TMainForm.KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if FProject <> nil then Prj(FProject).Sub_007171E4(Sender, Key, Shift);
end;

procedure TMainForm.KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if FProject <> nil then Prj(FProject).Sub_007172B0(Sender, Key, Shift);
end;

procedure TMainForm.KeyPress(Sender: TObject; var Key: Char);
begin
  if FProject <> nil then Prj(FProject).Sub_00717378(Sender, Key);
end;

procedure TMainForm.FormPaint(Sender: TObject);
const
  SStartScript = 'startscript';
  SStartThread = 'startthread';
var
  P: TXProject;
  Doc: TOSWParserEx;
begin
  P := Prj(FProject);
  if (P <> nil) and (P.Viewer <> nil) and (P.Render <> nil) and (P.Scene <> nil) and
    (P.Scene.CurrentBuffer = nil) then
  begin
    if P.Viewer.ViewerMode = vmWindow then
      OnPaint := nil;
    P.Viewer.FullScreenViewer.OnPaint := nil;
    P.Viewer.FullScreenViewer.NoRender := False;
    P.Viewer.Sub_0057D3B0(P.RenderTree.FProgressBar);
    P.Mode := TXProjectMode(2);
    if OSWUtils.Sub_0089B514 then
      P.StartMapFile := OSWUtils.Sub_0089B5FC('startmapfile', P.StartMapFile);
    if (P.StartMapFile <> '') and OSWApplicationFileIO.Sub_004C3618(P.StartMapFile) then
      P.Sub_00714270(P.StartMapFile, '', False)
    else if P.NeededGenMap then
      P.Sub_00712FB4(False);
    if OSWUtils.Sub_0089B514 then
    begin
      if OSWUtils.Sub_0089B520(SStartScript, 1) > 0 then
        P.Sub_0071801C(OSWUtils.Sub_0089B5FC(SStartScript, ''));
      if OSWUtils.Sub_0089B520(SStartThread, 1) > 0 then
        P.Sub_00718030(OSWUtils.Sub_0089B5FC(SStartThread, ''));
    end;
    if FVideoRunned = 0 then
    begin
      Doc := TOSWParserEx.Create;
      if FileExists(FVideoInfoFileName) then
        Doc.Sub_008990CC(FVideoInfoFileName);
      if Doc.Sub_0089909C = 0 then
        Doc.Sub_00899DBC(nil, '', '', '');
      Doc.Sub_008990A4(0).Sub_008970B0('Run', 0);
      Doc.Sub_0089940C(FVideoInfoFileName);
      Doc.Free;
    end;
    if FPaintTimer = nil then
    begin
      FPaintTimer := TTimer.Create(Self);
      FPaintTimer.Interval := 1000;
      FPaintTimer.OnTimer := PaintTimer;
      FPaintTimer.Enabled := True;
    end;
    if P.Viewer.ViewerMode = vmFullScreen then
    begin
      ShowWindow(P.Viewer.FullScreenViewer.Sub_0057BBD4, SW_RESTORE);
      ShowWindow(P.Viewer.FullScreenViewer.Sub_0057BBD4, SW_SHOWMAXIMIZED);
    end;
  end;
end;

procedure TMainForm.WMSysCommand(var Msg: TLMSysCommand);
begin
  case Msg.CmdType and $FFF0 of
    SC_SCREENSAVE, SC_MONITORPOWER:
      Msg.Result := 0;
    SC_MINIMIZE:
      begin
        ShowWindow(Handle, SW_MINIMIZE);
        Msg.Result := 0;
      end;
    SC_RESTORE:
      begin
        ShowWindow(Handle, SW_RESTORE);
        Msg.Result := 0;
      end;
  else
    inherited;
  end;
end;

function GameKeys(P: TXProject): Boolean; inline;
begin
  Result := (P <> nil) and (Byte(P.Mode) = 2) and P.Cadencer.Enabled;
end;

procedure TMainForm.WMHotKey(var Msg: TLMessage);
var
  K: Word;
begin
  Msg.Result := 0;
  if GameKeys(Prj(FProject)) then
  begin
    if (Msg.WParam >= HotKeyPrintScreen) and (Msg.WParam <= HotKeyAltPrintScreen) then
    begin
      K := VK_SNAPSHOT;
      Prj(FProject).Sub_007171E4(Self, K, KeyboardStateToShiftState);
    end
    else if Msg.WParam = HotKeyAltF4 then
    begin
      K := VK_F4;
      Prj(FProject).Sub_007171E4(Self, K, KeyboardStateToShiftState);
    end;
  end
  else
    inherited;
end;

procedure TMainForm.CNChar(var Msg: TLMKeyUp);
begin
  if GameKeys(Prj(FProject)) then
  begin
    Msg.Result := 1;
    Exit;
  end;
  inherited;
end;

procedure TMainForm.CNKeyDown(var Msg: TLMKeyDown);
begin
  if GameKeys(Prj(FProject)) then
    Prj(FProject).Sub_007171E4(Self, Msg.CharCode, KeyDataToShiftState(Msg.KeyData))
  else
    inherited;
end;

procedure TMainForm.CNKeyUp(var Msg: TLMKeyUp);
begin
  if GameKeys(Prj(FProject)) then
    Prj(FProject).Sub_007172B0(Self, Msg.CharCode, KeyDataToShiftState(Msg.KeyData))
  else
    inherited;
end;

procedure TMainForm.CNSysChar(var Msg: TLMKeyUp);
begin
  if GameKeys(Prj(FProject)) then
  begin
    Msg.Result := 1;
    Exit;
  end;
  inherited;
end;

procedure TMainForm.CNSysKeyDown(var Msg: TLMKeyDown);
begin
  if GameKeys(Prj(FProject)) then
  begin
    Msg.Result := 1;
    Prj(FProject).Sub_007171E4(Self, Msg.CharCode, KeyDataToShiftState(Msg.KeyData));
  end
  else
    inherited;
end;

procedure TMainForm.CNSysKeyUp(var Msg: TLMKeyUp);
begin
  if GameKeys(Prj(FProject)) then
  begin
    Msg.Result := 1;
    Prj(FProject).Sub_007172B0(Self, Msg.CharCode, KeyDataToShiftState(Msg.KeyData));
  end
  else
    DefaultHandler(Msg);
end;

function TMainForm.IsShortcut(var Message: TLMKey): Boolean;
begin
  Result := inherited IsShortcut(Message);
end;

procedure TMainForm.Sub_008F07B0;
begin
  Sub_008F07E4;
  RegisterHotKey(Handle, HotKeyPrintScreen, 0, VK_SNAPSHOT);
  RegisterHotKey(Handle, HotKeyAltPrintScreen, MOD_ALT, VK_SNAPSHOT);
end;

procedure TMainForm.Sub_008F07E4;
begin
  UnregisterHotKey(Handle, HotKeyPrintScreen);
  UnregisterHotKey(Handle, HotKeyAltPrintScreen);
end;

constructor TMainForm.Create(AOwner: TComponent);
begin
  DPIAwareness.Sub_00607E30(True);
  DPIAwareness.Sub_00607E5C(True);
  inherited Create(AOwner);
  Sub_008F07B0;
end;

destructor TMainForm.Destroy;
begin
  Sub_008F07E4;
  inherited Destroy;
end;

procedure TMainForm.ApplicationEventsActivate(Sender: TObject);
var
  P: TXProject;
begin
  if OSWWin32Viewer.ApplicationActivationIsStale(True, GetForegroundWindow) then
    Exit;                                         { PORT: a late event of the LCL, see there }
  P := Prj(FProject);
  if (P <> nil) and (P.Viewer <> nil) and (Byte(P.Mode) = 2) and (FVideoForm = nil) and not FActivating then
  begin
    FActivating := True;
    if P.Viewer.ViewerMode = vmFullScreen then
      P.Viewer.FullScreenViewer.Sub_0057B1C4(FResolution);
    if P.Cadencer.Enabled then
      P.Sub_007179A4(P.ClipCursor);
    P.Sub_0071777C;
    FPortPausedByDeactivation := False;
    FActivating := False;
    Sub_008F07B0;
  end;
end;

procedure TMainForm.ApplicationEventsDeactivate(Sender: TObject);
var
  P: TXProject;
  RM: TXRecordManager;
begin
  if OSWWin32Viewer.ApplicationActivationIsStale(False, GetForegroundWindow) then
  begin
    PortCheckActivation(nil);                     { PORT: a late event of the LCL, see there }
    Exit;
  end;
  P := Prj(FProject);
  if (P <> nil) and (P.Viewer <> nil) and (Byte(P.Mode) = 2) and (FVideoForm = nil) and not FActivating then
  begin
    FActivating := True;
    RM := P.RecordManager;
    if (TXLan(RM).FMode = 0) and not TXLan(RM).Sub_005B72C0 then
    begin
      P.Sub_00717840;
      FPortPausedByDeactivation := True;
    end else
      P.Sub_007179A4(False);
    if P.Viewer.ViewerMode = vmFullScreen then
    begin
      FResolution := P.Viewer.FullScreenViewer.ScreenMode;
      if P.Viewer.FullScreenViewer.SwitchedResolution then
        P.Viewer.FullScreenViewer.Sub_0057B2CC;
      ShowWindow(Handle, SW_MINIMIZE);
      Width := 0;
      Height := 0;
    end;
    FActivating := False;
    Sub_008F07E4;
  end;
end;

procedure TMainForm.VideoPlayListEnd(Sender: TObject);
begin
  if FVideoForm <> nil then FVideoForm.Close;
end;

procedure TMainForm.VideoTimer(Sender: TObject);
var
  T: TProgressTimes;
begin
  if FVideoPlayList <> nil then
  begin
    T.deltaTime := 55;
    T.newTime := 0;
    FVideoPlayList.Sub_00890850(T);
  end;
end;

procedure TMainForm.VideoFormKeyPress(Sender: TObject; var Key: Char);
begin
  if FVideoPlayList <> nil then FVideoPlayList.Sub_008D23C0;
end;

procedure TMainForm.VideoFormClick(Sender: TObject);
begin
  if FVideoPlayList <> nil then FVideoPlayList.Sub_008D23C0;
end;

{ PORT: the deactivation of the application pauses the game's cadencer and the activation resumes it (0x8F0884 /
  0x8F0918). The LCL delivers these events late (posted), late ones are dropped (ApplicationActivationIsStale), and
  an activation could be lost: the game then stayed on its last frame for good while it held the foreground (the
  editor "hung"; the main thread only waited for messages). Twice a second, and at every dropped deactivation, a
  game that holds the foreground with its cadencer paused by the deactivation runs the activation itself (a
  cadencer stopped for another reason, such as repeated errors, stays stopped). }
procedure TMainForm.PortCheckActivation(Sender: TObject);
var
  P: TXProject;
begin
  Inc(OC3Hang.HangPulse);                                                { PORT: hang watchdog }
  P := Prj(FProject);
  if FPortPausedByDeactivation and (P <> nil) and (P.Viewer <> nil) and (Byte(P.Mode) = 2) and (FVideoForm = nil) and
    not FActivating and OSWWin32Viewer.ActivationWasLost(GetForegroundWindow, P.Cadencer.Enabled) then
  begin
    OC3Diag.DiagSessionWrite('activation lost: the game holds the foreground with its cadencer paused, resumed');
    ApplicationEventsActivate(Self);
  end;
end;

{ PORT: the state for the hang watchdog (OC3Hang); read from its thread: text of plain fields only }
function PortHangState: string;
var
  P: TXProject;
begin
  if (MainForm = nil) or (MainForm.FProject = nil) then Exit('no project');
  P := Prj(MainForm.FProject);
  Result := Format('mode %d, cadencer enabled %s, paused by deactivation %s, activating %s, video %s; %s',
    [Byte(P.Mode), BoolToStr(P.Cadencer.Enabled, True), BoolToStr(MainForm.FPortPausedByDeactivation, True),
     BoolToStr(MainForm.FActivating, True), BoolToStr(MainForm.FVideoForm <> nil, True),
     OSWCadencer.PortCadencerState]);
end;

procedure TMainForm.PaintTimer(Sender: TObject);
begin
  if FProject <> nil then
  begin
    Prj(FProject).Sub_00717F94;
    Prj(FProject).Viewer.Sub_0057D1B8;
  end;
end;

initialization
  { 0x8F0ACC: unit reference counter only }
end.
