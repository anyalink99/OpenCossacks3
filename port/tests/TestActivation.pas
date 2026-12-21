unit TestActivation;
{ The LCL delivers the activation events of the application late (asynchronous calls queued at WM_ACTIVATEAPP).
  A deactivation handled after the game's window took the foreground again minimized the full-screen game and
  restored the desktop's resolution: the window flashed on and off after switching from the windowed to the full
  screen mode. Such late events are dropped (OSWWin32Viewer.ApplicationActivationIsStale). }

{$I oc3.inc}

interface

uses
  Windows, Classes, SysUtils, fpcunit, testregistry, OSWWin32Viewer;

type
  TTestActivation = class(TTestCase)
  published
    procedure TestOwnForegroundWindow;
    procedure TestForeignForegroundWindow;
    procedure TestNoForegroundWindow;
  end;

implementation

function OwnWindow: HWND;
begin
  { a window of this process: a static control (needs no class of its own) }
  Result := CreateWindowEx(0, 'STATIC', 'oc3 test', WS_POPUP, 0, 0, 10, 10, 0, 0, HInstance, nil);
end;

procedure TTestActivation.TestOwnForegroundWindow;
var
  W: HWND;
begin
  W := OwnWindow;
  try
    AssertTrue('window created', W <> 0);
    AssertFalse('activated, the game holds the foreground', ApplicationActivationIsStale(True, W));
    AssertTrue('deactivated, but the game holds the foreground again', ApplicationActivationIsStale(False, W));
  finally
    DestroyWindow(W);
  end;
end;

procedure TTestActivation.TestForeignForegroundWindow;
var
  W: HWND;
  Process: DWORD;
begin
  W := GetShellWindow;                            { the desktop's shell window: another process }
  if W = 0 then W := FindWindow('Shell_TrayWnd', nil);
  if W = 0 then Exit;                             { no shell (a service session) }
  GetWindowThreadProcessId(W, @Process);
  AssertTrue('a window of another process', Process <> GetCurrentProcessId);
  AssertTrue('activated, but another program holds the foreground', ApplicationActivationIsStale(True, W));
  AssertFalse('deactivated, another program holds the foreground', ApplicationActivationIsStale(False, W));
end;

procedure TTestActivation.TestNoForegroundWindow;
begin
  AssertTrue(ApplicationActivationIsStale(True, 0));
  AssertFalse(ApplicationActivationIsStale(False, 0));
end;

initialization
  RegisterTest(TTestActivation);
end.
