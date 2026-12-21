unit OC3DiagWindow;

{$I oc3.inc}

{ OpenCossacks3 port: the error window of OC3Diag (port-only code). Plain Win32, so that it still works when the
  LCL or the game's forms are broken: an intro text, the error details in a read-only text box and buttons.

  An error the game goes on after (CanContinue): the window does not stop the game. It is shown over the game
  window (owned by it, so above it, but not above the user's other windows) without taking the focus and is run by the game's own message loop; the game keeps the keyboard and the mouse until
  the player clicks the window. There is one such window: a later error while it is open replaces its text and
  counts in its title. Buttons: "Copy report", "Open logs folder", "Ignore this error" (this error is not shown
  again in this session), "Ignore all errors" (no window for the rest of the session), "Close" and "Quit".
  The reports are written either way; OC3Diag decides when the window may be shown.

  A fatal error: a modal window ("Copy report", "Open logs folder", "Quit"); the game ends after it.
  While the window is active the mouse is freed (the game hides and clips the cursor) and given back after.
  Texts are UTF-8 literals or ANSI game text. }

interface

uses
  Windows, OC3Diag;

function DiagShowWindow(const Title, Intro, Details: string; const Files: array of string;
  CanContinue: Boolean; const Key: string): TDiagAnswer;

implementation

uses
  SysUtils, Messages, ShellApi;

const
  idCopy = 101;
  idFolder = 102;
  idContinue = 103;                  { "Close" in the window of an error the game goes on after }
  idQuit = 104;
  idIgnore = 105;
  idIgnoreAll = 106;
  cClass = 'OC3DiagWindow';

var
  Answer: TDiagAnswer;
  Done: Boolean;
  Modal: Boolean;                      { the window of a fatal error }
  CurWnd: HWND = 0;                    { the window now open }
  CurKey: string;                      { the error it shows (for "Ignore this error") }
  ErrorCount: Integer;                 { errors shown in it since it opened }
  BaseTitle: string;
  CursorShows: Integer;                { ShowCursor(True) calls to undo when the window is left }
  DetailsW: WideString;
  FirstFile: string;
  EditFont, UiFont: HFONT;

function GetUserDefaultUILanguage: Word; stdcall; external kernel32 name 'GetUserDefaultUILanguage';

function Utf8W(const S: string): WideString;
var
  N: Integer;
begin
  Result := '';
  if S = '' then Exit;
  N := MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS, PAnsiChar(S), Length(S), nil, 0);
  if N = 0 then
  begin
    { not UTF-8: game text in the ANSI code page }
    N := MultiByteToWideChar(CP_ACP, 0, PAnsiChar(S), Length(S), nil, 0);
    SetLength(Result, N);
    MultiByteToWideChar(CP_ACP, 0, PAnsiChar(S), Length(S), PWideChar(Result), N);
  end
  else
  begin
    SetLength(Result, N);
    MultiByteToWideChar(CP_UTF8, 0, PAnsiChar(S), Length(S), PWideChar(Result), N);
  end;
end;

function Tr(const En, Ru: string): string;
begin
  if (GetUserDefaultUILanguage and $3FF) = LANG_RUSSIAN then
    Result := Ru
  else
    Result := En;
end;

procedure CopyToClipboard(Wnd: HWND; const Text: WideString);
var
  H: HGLOBAL;
  P: Pointer;
  Size: PtrUInt;
begin
  if not OpenClipboard(Wnd) then Exit;
  try
    EmptyClipboard;
    Size := (Length(Text) + 1) * SizeOf(WideChar);
    H := GlobalAlloc(GMEM_MOVEABLE, Size);
    if H = 0 then Exit;
    P := GlobalLock(H);
    Move(PWideChar(Text)^, P^, Size);
    GlobalUnlock(H);
    SetClipboardData(CF_UNICODETEXT, H);
  finally
    CloseClipboard;
  end;
end;

procedure OpenFolder;
var
  Args: WideString;
begin
  if FirstFile <> '' then
  begin
    Args := '/select,"' + Utf8W(FirstFile) + '"';
    ShellExecuteW(0, 'open', 'explorer.exe', PWideChar(Args), nil, SW_SHOWNORMAL);
  end
  else
    ShellExecuteW(0, 'open', PWideChar(Utf8W(DiagLogDir)), nil, nil, SW_SHOWNORMAL);
end;

{ the largest visible top-level window of this thread: the game window when it was not in front }
var
  BestWnd: HWND;
  BestArea: Int64;

function EnumMainWindow(W: HWND; L: LPARAM): BOOL; stdcall;
var
  R: TRect;
begin
  if (W <> CurWnd) and IsWindowVisible(W) and GetWindowRect(W, R) and
    (Int64(R.Right - R.Left) * (R.Bottom - R.Top) > BestArea) then
  begin
    BestArea := Int64(R.Right - R.Left) * (R.Bottom - R.Top);
    BestWnd := W;
  end;
  Result := True;
end;

function ThreadMainWindow: HWND;
begin
  BestWnd := 0;
  BestArea := 0;
  EnumThreadWindows(GetCurrentThreadId, @EnumMainWindow, 0);
  Result := BestWnd;
end;

{ the game hides the cursor (ShowCursor) and clips it: free it while the window is active, give it back after }
procedure FreeCursor;
begin
  ClipCursor(nil);
  ReleaseCapture;
  while ShowCursor(True) < 0 do
    Inc(CursorShows);
  Inc(CursorShows);
end;

procedure RestoreCursor;
begin
  while CursorShows > 0 do
  begin
    ShowCursor(False);
    Dec(CursorShows);
  end;
end;

procedure QuitGame;
begin
  if Assigned(DiagQuitProc) then
    DiagQuitProc()
  else
    TerminateProcess(GetCurrentProcess, 3);
end;

{$IFDEF OC3DEVBUILD}
{ development builds: what the mouse and the keyboard of the game thread do while the window is open, into the
  session log (changes only, at most 200 lines a window), to see why a window does not take a click }
var
  TraceLast: string = '';
  TraceLines: Integer = 0;
  TracePaints: Integer = 0;            { WM_PAINT of the window }
  TraceChildPaints: Integer = 0;       { WM_CTLCOLOR* : a button, the text or the edit field draws itself }

function TraceName(W: HWND): string;
var
  C: array[0..63] of WideChar;
begin
  if W = 0 then Exit('0');
  GetClassNameW(W, C, 64);
  Result := Format('%x %s', [W, string(WideString(C))]);
end;

procedure TraceInput(const Event: string);
var
  P: TPoint;
  S: string;
begin
  if TraceLines >= 200 then Exit;
  GetCursorPos(P);
  S := Format('capture %s, active %s, focus %s, foreground %s, under the cursor %s, paints %d, child paints %d',
    [TraceName(GetCapture), TraceName(GetActiveWindow), TraceName(GetFocus), TraceName(GetForegroundWindow),
    TraceName(WindowFromPoint(P)), TracePaints, TraceChildPaints]);
  if (Event = '') and (S = TraceLast) then Exit;
  TraceLast := S;
  Inc(TraceLines);
  if Event <> '' then S := Event + '; ' + S;
  DiagSessionWrite('error window input: ' + S);
end;
{$ENDIF}

function WndProc(Wnd: HWND; Msg: UINT; WP: WPARAM; LP: LPARAM): LRESULT; stdcall;
var
  R: TRect;
  W, H, BW, BH, Y, X: Integer;
  Child: HWND;
begin
  Result := 0;
  {$IFDEF OC3DEVBUILD}
  case Msg of
    WM_TIMER: TraceInput('');
    WM_MOUSEACTIVATE: TraceInput('mouse activate');
    WM_PARENTNOTIFY: if LoWord(WP) = WM_LBUTTONDOWN then TraceInput('button down on a child');
    WM_ACTIVATE: TraceInput(Format('activate %d', [LoWord(WP)]));
    WM_COMMAND: TraceInput(Format('command %d', [LoWord(WP)]));
    WM_PAINT: Inc(TracePaints);
    WM_CTLCOLORBTN, WM_CTLCOLORSTATIC, WM_CTLCOLOREDIT: Inc(TraceChildPaints);
  end;
  {$ENDIF}
  case Msg of
    {$IFDEF OC3DEVBUILD}
    WM_TIMER: ;
    {$ENDIF}
    WM_COMMAND:
      case LoWord(WP) of
        idCopy:
          CopyToClipboard(Wnd, DetailsW);
        idFolder:
          OpenFolder;
        idContinue:
          begin
            Answer := daContinue;
            DestroyWindow(Wnd);
          end;
        idIgnore:
          begin
            DiagIgnoreError(CurKey);
            Answer := daContinue;
            DestroyWindow(Wnd);
          end;
        idIgnoreAll:
          begin
            DiagIgnoreAllErrors;
            Answer := daContinue;
            DestroyWindow(Wnd);
          end;
        idQuit:
          begin
            Answer := daQuit;
            if Modal then
              DestroyWindow(Wnd)
            else
              QuitGame;
          end;
      end;
    WM_ACTIVATE:
      begin
        if LoWord(WP) <> WA_INACTIVE then
          FreeCursor
        else
          RestoreCursor;
        Result := DefWindowProcW(Wnd, Msg, WP, LP);
      end;
    WM_SIZE:
      begin
        GetClientRect(Wnd, R);
        W := R.Right;
        H := R.Bottom;
        BH := 30;
        Child := GetDlgItem(Wnd, 100);
        MoveWindow(Child, 12, 10, W - 24, 56, True);
        Child := GetDlgItem(Wnd, 99);
        MoveWindow(Child, 12, 70, W - 24, H - 70 - 2 * BH - 32, True);
        { two rows: the report on the left; the answers on the right }
        BW := (W - 24 - 2 * 8) div 3;
        Y := H - 2 * BH - 20;
        MoveWindow(GetDlgItem(Wnd, idCopy), 12, Y, BW, BH, True);
        MoveWindow(GetDlgItem(Wnd, idFolder), 12, Y + BH + 8, BW, BH, True);
        X := 12 + BW + 8;
        MoveWindow(GetDlgItem(Wnd, idIgnore), X, Y, BW, BH, True);
        MoveWindow(GetDlgItem(Wnd, idIgnoreAll), X, Y + BH + 8, BW, BH, True);
        X := X + BW + 8;
        MoveWindow(GetDlgItem(Wnd, idContinue), X, Y, BW, BH, True);
        if Modal then
          MoveWindow(GetDlgItem(Wnd, idQuit), X, Y, BW, BH, True)
        else
          MoveWindow(GetDlgItem(Wnd, idQuit), X, Y + BH + 8, BW, BH, True);
      end;
    WM_CLOSE:
      begin
        Answer := daContinue;
        DestroyWindow(Wnd);
      end;
    WM_DESTROY:
      begin
        RestoreCursor;
        Done := True;
        if Wnd = CurWnd then
        begin
          CurWnd := 0;
          if not Modal then
            DiagWindowClosed;
        end;
      end;
  else
    Result := DefWindowProcW(Wnd, Msg, WP, LP);
  end;
end;

function AddButton(Parent: HWND; Id: Integer; const Text: string; Default: Boolean): HWND;
var
  Style: DWORD;
begin
  Style := WS_CHILD or WS_VISIBLE or WS_TABSTOP;
  if Default then
    Style := Style or BS_DEFPUSHBUTTON
  else
    Style := Style or BS_PUSHBUTTON;
  Result := CreateWindowExW(0, 'BUTTON', PWideChar(Utf8W(Text)), Style, 0, 0, 10, 10, Parent, HMENU(Id),
    HInstance, nil);
  SendMessageW(Result, WM_SETFONT, WPARAM(UiFont), 1);
end;

procedure RegisterWindowClass;
var
  WC: TWndClassExW;
begin
  FillChar(WC, SizeOf(WC), 0);
  WC.cbSize := SizeOf(WC);
  if GetClassInfoExW(HInstance, cClass, @WC) then Exit;
  WC.cbSize := SizeOf(WC);
  WC.lpfnWndProc := @WndProc;
  WC.hInstance := HInstance;
  WC.hCursor := LoadCursor(0, IDC_ARROW);
  WC.hIcon := LoadIcon(0, IDI_HAND);
  WC.hbrBackground := HBRUSH(COLOR_BTNFACE + 1);
  WC.lpszClassName := cClass;
  RegisterClassExW(WC);
end;

function WindowTitle: string;
begin
  Result := BaseTitle;
  if ErrorCount > 1 then
    Result := Result + ' (' + IntToStr(ErrorCount) + ' ' + Tr('errors', 'ошибок') + ')';
end;

procedure SetTexts(const Title, Intro, Details: string; const Files: array of string; const Key: string);
var
  Text: WideString;
begin
  Text := Utf8W(StringReplace(StringReplace(Details, #13#10, #10, [rfReplaceAll]), #10, #13#10, [rfReplaceAll]));
  DetailsW := Utf8W(Title) + #13#10 + Utf8W(Intro) + #13#10#13#10 + Text;
  if Length(Files) > 0 then FirstFile := Files[0] else FirstFile := '';
  CurKey := Key;
  BaseTitle := Title;
  SetWindowTextW(CurWnd, PWideChar(Utf8W(WindowTitle)));
  SetWindowTextW(GetDlgItem(CurWnd, 100), PWideChar(Utf8W(Intro)));
  SetWindowTextW(GetDlgItem(CurWnd, 99), PWideChar(Text));
end;

function DiagShowWindow(const Title, Intro, Details: string; const Files: array of string;
  CanContinue: Boolean; const Key: string): TDiagAnswer;
var
  Wnd, Edit, Owner, Txt: HWND;
  Msg: TMsg;
  Mon, OR_: TRect;
  W, H: Integer;
  ExStyle: DWORD;
begin
  Result := daContinue;
  { an error while the window of another one is open: the same window shows it }
  if CanContinue and (CurWnd <> 0) and not Modal then
  begin
    Inc(ErrorCount);
    SetTexts(Title, Intro, Details, Files, Key);
    FlashWindow(CurWnd, True);
    Exit;
  end;
  if not CanContinue and (CurWnd <> 0) then
    DestroyWindow(CurWnd);                       { the fatal one replaces it }

  Modal := not CanContinue;
  if Modal then Answer := daQuit else Answer := daContinue;
  Done := False;
  ErrorCount := 1;
  RegisterWindowClass;

  { owned by the game window: it stays above it (no need to be above all windows) and the game gets the focus
    back when it closes; it is placed over the game window, not over the user's other windows }
  Owner := GetForegroundWindow;
  if (Owner <> 0) and (GetWindowThreadProcessId(Owner, nil) <> GetCurrentThreadId) then
    Owner := 0;
  if Owner = 0 then
    Owner := ThreadMainWindow;
  SystemParametersInfo(SPI_GETWORKAREA, 0, @Mon, 0);
  if (Owner <> 0) and GetWindowRect(Owner, OR_) and (OR_.Right - OR_.Left >= 320) and
    (OR_.Bottom - OR_.Top >= 240) then
    Mon := OR_;
  W := 900;
  H := 640;
  if W > Mon.Right - Mon.Left then W := Mon.Right - Mon.Left;
  if H > Mon.Bottom - Mon.Top then H := Mon.Bottom - Mon.Top;
  { without an owner (a fatal error on another thread) it must still come above the game }
  if Owner = 0 then
    ExStyle := WS_EX_TOPMOST or WS_EX_DLGMODALFRAME
  else
    ExStyle := WS_EX_DLGMODALFRAME;
  if UiFont = 0 then
    UiFont := GetStockObject(DEFAULT_GUI_FONT);
  if EditFont = 0 then
    EditFont := CreateFontW(-14, 0, 0, 0, FW_NORMAL, 0, 0, 0, DEFAULT_CHARSET, OUT_DEFAULT_PRECIS,
      CLIP_DEFAULT_PRECIS, DEFAULT_QUALITY, FIXED_PITCH or FF_MODERN, 'Consolas');

  Wnd := CreateWindowExW(ExStyle, cClass, PWideChar(Utf8W(Title)),
    WS_POPUP or WS_CAPTION or WS_SYSMENU or WS_THICKFRAME or WS_CLIPCHILDREN,
    Mon.Left + (Mon.Right - Mon.Left - W) div 2, Mon.Top + (Mon.Bottom - Mon.Top - H) div 2, W, H,
    Owner, 0, HInstance, nil);
  if Wnd = 0 then
    raise Exception.Create('error window not created');
  CurWnd := Wnd;

  Txt := CreateWindowExW(0, 'STATIC', nil, WS_CHILD or WS_VISIBLE, 0, 0, 10, 10, Wnd, HMENU(100), HInstance, nil);
  SendMessageW(Txt, WM_SETFONT, WPARAM(UiFont), 1);
  Edit := CreateWindowExW(WS_EX_CLIENTEDGE, 'EDIT', nil, WS_CHILD or WS_VISIBLE or WS_VSCROLL or
    WS_HSCROLL or ES_MULTILINE or ES_READONLY or ES_AUTOVSCROLL or ES_AUTOHSCROLL, 0, 0, 10, 10, Wnd,
    HMENU(99), HInstance, nil);
  SendMessageW(Edit, EM_SETLIMITTEXT, 4 shl 20, 0);
  SendMessageW(Edit, WM_SETFONT, WPARAM(EditFont), 1);
  AddButton(Wnd, idCopy, Tr('Copy report', 'Копировать отчёт'), False);
  AddButton(Wnd, idFolder, Tr('Open logs folder', 'Открыть папку логов'), False);
  if not Modal then
  begin
    AddButton(Wnd, idIgnore, Tr('Ignore this error', 'Игнорировать эту ошибку'), False);
    AddButton(Wnd, idIgnoreAll, Tr('Ignore all errors (this session)', 'Игнорировать все ошибки (до выхода)'),
      False);
    AddButton(Wnd, idContinue, Tr('Close', 'Закрыть'), True);
  end;
  AddButton(Wnd, idQuit, Tr('Quit the game', 'Выйти из игры'), Modal);
  SetTexts(Title, Intro, Details, Files, Key);
  SendMessageW(Wnd, WM_SIZE, 0, 0);

  if not Modal then
  begin
    { the game goes on: shown without the focus, run by the game's own message loop }
    ShowWindow(Wnd, SW_SHOWNOACTIVATE);
    {$IFDEF OC3DEVBUILD}
    TraceLines := 0;
    TraceLast := '';
    TracePaints := 0;
    TraceChildPaints := 0;
    TraceInput('shown');
    SetTimer(Wnd, 1, 250, nil);
    {$ENDIF}
    Exit(daContinue);
  end;

  { fatal: the game ends after this window; only its own messages are run, so that no game code runs on }
  ShowWindow(Wnd, SW_SHOWNORMAL);
  SetForegroundWindow(Wnd);
  while not Done and (LongInt(GetMessageW(Msg, Wnd, 0, 0)) > 0) do
    if not IsDialogMessageW(Wnd, Msg) then
    begin
      TranslateMessage(Msg);
      DispatchMessageW(Msg);
    end;
  Result := Answer;
end;

initialization
  OC3Diag.DiagWindow := @DiagShowWindow;

end.
