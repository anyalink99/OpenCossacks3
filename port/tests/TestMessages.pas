unit TestMessages;
{ The ASAP cadencer ticks from a posted message and asks for the waiting messages inside each tick (the paint of
  the frame above all). The LCL's Application.ProcessMessages only looks at the queue when input arrived since it
  was last looked at, so a message that is already waiting stays there; the game's ProcessQueuedMessages
  (OSWCadencer) takes every one, as the VCL's does. }

{$I oc3.inc}

interface

uses
  Windows, Classes, SysUtils, fpcunit, testregistry, OSWCadencer;

type
  TTestMessages = class(TTestCase)
  private
    FWnd: HWND;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestWaitingMessageIsTaken;
  end;

implementation

const
  WM_PROBE = WM_USER + 77;
  ProbeClass = 'OC3TestMessages';

var
  Handled: Integer;
  ClassDone: Boolean = False;

function ProbeWndProc(Wnd: HWND; Msg: UINT; WParam: WPARAM; LParam: LPARAM): LRESULT; stdcall;
begin
  if Msg = WM_PROBE then
  begin
    Inc(Handled);
    Result := 0;
  end
  else
    Result := DefWindowProcW(Wnd, Msg, WParam, LParam);
end;

procedure TTestMessages.SetUp;
var
  C: WNDCLASSW;
begin
  if not ClassDone then
  begin
    FillChar(C, SizeOf(C), 0);
    C.lpfnWndProc := @ProbeWndProc;
    C.hInstance := HInstance;
    C.lpszClassName := ProbeClass;
    ClassDone := RegisterClassW(C) <> 0;
  end;
  FWnd := CreateWindowExW(0, ProbeClass, '', 0, 0, 0, 0, 0, HWND(-3) { HWND_MESSAGE }, 0, HInstance, nil);
  AssertTrue('test window', FWnd <> 0);
  Handled := 0;
end;

procedure TTestMessages.TearDown;
begin
  DestroyWindow(FWnd);
end;

procedure TTestMessages.TestWaitingMessageIsTaken;
var
  M: Windows.TMsg;
begin
  Windows.PostMessage(FWnd, WM_PROBE, 0, 0);
  Windows.PeekMessage(M, 0, 0, 0, PM_NOREMOVE);       { the queue was looked at: the message is no longer new input }
  ProcessQueuedMessages;
  AssertEquals('the waiting message was handled', 1, Handled);
end;

initialization
  RegisterTest(TTestMessages);
end.
