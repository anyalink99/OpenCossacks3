unit OC3Hang;

{$I oc3.inc}

{ OpenCossacks3 port: the hang watchdog (port-only code, no counterpart in the original game).

  A thread of its own looks once a second at three counters the game moves: the cadencer's progress steps
  (HangFrame, OSWCadencer), the frames shown (HangSwap, SwapBuffers of the GL context) and a pulse of the main
  thread (HangPulse, a timer of the main form). While the game's window holds the foreground and no frame was shown
  for HangStallSeconds, the session log gets a line HANG with the counters and the state the game describes
  (HangDescribe, set by WinMain); when the main thread gave no pulse either, it is blocked or busy: its stack is
  written too (the thread is suspended for the copy of its stack only, the names are looked up after it runs
  again). While the stall lasts the line is repeated every HangRepeatSeconds, and its end is written. Every
  HangAliveSeconds a line ALIVE gives the rates, so that a log shows the game ran before. A game that does not hold
  the foreground (another program in front) is not watched: the original pauses then.

  tools/port/watch.py follows the session log and attaches gdb at the first HANG line. }

interface

uses
  Windows, Classes, SysUtils;

var
  HangFrame: LongInt = 0;                   { cadencer progress steps }
  HangSwap: LongInt = 0;                    { frames shown }
  HangPulse: LongInt = 0;                   { main thread pulses }
  HangDescribe: function: string = nil;     { the game's state, read from the watchdog thread (racy, text only) }

const
  HangStallSeconds = 3;
  HangRepeatSeconds = 10;
  HangAliveSeconds = 30;

{ start the watchdog; call from the main thread }
procedure HangStart;
procedure HangStop;
function HangRunning: Boolean;

{ the stack of a thread, suspended for the copy of its frames: up to MaxFrames return addresses, EIP first }
function HangThreadStack(Thread: THandle; MaxFrames: Integer): string;

{ the decision of one check, separate for the tests: Stalled = the window holds the foreground and no frame was
  shown for StallSeconds }
type
  THangCheck = record
    LastSwap, LastPulse: LongInt;
    SwapStill, PulseStill: Integer;         { seconds without a change }
    StallLogged: Integer;                   { seconds of the stall at the last HANG line, 0 = none }
  end;
  THangVerdict = (hvNone, hvStall, hvStallRepeat, hvResumed);

function HangStep(var C: THangCheck; Foreground: Boolean; Swap, Pulse: LongInt): THangVerdict;

implementation

uses
  OC3Diag;

type
  THangThread = class(TThread)
  protected
    procedure Execute; override;
  end;

var
  Watchdog: THangThread = nil;
  MainThread: THandle = 0;

function ForegroundIsOurs: Boolean;
var
  W: HWND;
  P: DWORD;
begin
  W := GetForegroundWindow;
  P := 0;
  if W <> 0 then
    GetWindowThreadProcessId(W, @P);
  Result := (W <> 0) and (P = GetCurrentProcessId);
end;

function HangStep(var C: THangCheck; Foreground: Boolean; Swap, Pulse: LongInt): THangVerdict;
begin
  Result := hvNone;
  if Swap <> C.LastSwap then C.SwapStill := 0 else Inc(C.SwapStill);
  if Pulse <> C.LastPulse then C.PulseStill := 0 else Inc(C.PulseStill);
  C.LastSwap := Swap;
  C.LastPulse := Pulse;
  if not Foreground then
  begin
    C.SwapStill := 0;
    C.PulseStill := 0;
  end;
  if C.SwapStill >= HangStallSeconds then
  begin
    if C.StallLogged = 0 then
    begin
      C.StallLogged := C.SwapStill;
      Result := hvStall;
    end
    else if C.SwapStill - C.StallLogged >= HangRepeatSeconds then
    begin
      C.StallLogged := C.SwapStill;
      Result := hvStallRepeat;
    end;
  end
  else if (C.StallLogged > 0) and (C.SwapStill = 0) then
  begin
    C.StallLogged := 0;
    Result := hvResumed;
  end;
end;

function SafeRead(Addr: PtrUInt; out V: PtrUInt): Boolean;
var
  Done: PtrUInt;
begin
  V := 0;
  Done := 0;
  Result := ReadProcessMemory(GetCurrentProcess, Pointer(Addr), @V, SizeOf(V), Done) and (Done = SizeOf(V));
end;

function HangThreadStack(Thread: THandle; MaxFrames: Integer): string;
var
  Ctx: TContext;
  Frames: array[0..63] of PtrUInt;
  N, I: Integer;
  Ebp, Next, Ret: PtrUInt;
  Got: Boolean;
begin
  Result := '';
  if MaxFrames > Length(Frames) then MaxFrames := Length(Frames);
  N := 0;
  if SuspendThread(Thread) = DWORD(-1) then Exit('    (the thread could not be suspended)');
  try
    FillChar(Ctx, SizeOf(Ctx), 0);
    Ctx.ContextFlags := CONTEXT_CONTROL or CONTEXT_INTEGER;
    Got := GetThreadContext(Thread, Ctx);
    if Got then
    begin
      Frames[0] := Ctx.Eip;
      N := 1;
      { the return address on top of the stack, for a leaf without a frame (a system call) }
      if SafeRead(Ctx.Esp, Ret) and (N < MaxFrames) then
      begin
        Frames[N] := Ret;
        Inc(N);
      end;
      Ebp := Ctx.Ebp;
      while (N < MaxFrames) and (Ebp <> 0) and SafeRead(Ebp, Next) and SafeRead(Ebp + 4, Ret) and (Ret <> 0) do
      begin
        Frames[N] := Ret;
        Inc(N);
        if Next <= Ebp then Break;              { the frames go up the stack }
        Ebp := Next;
      end;
    end;
  finally
    ResumeThread(Thread);
  end;
  if not Got then Exit('    (no context of the thread)');
  for I := 0 to N - 1 do
    Result := Result + '    ' + DiagDescribeAddress(Pointer(Frames[I]), I > 0) + LineEnding;
end;

function StateText: string;
begin
  Result := '';
  if Assigned(HangDescribe) then
    try
      Result := HangDescribe();
    except
      Result := '(the state could not be read)';
    end;
end;

procedure THangThread.Execute;
var
  C: THangCheck;
  Fg: Boolean;
  Swap, Pulse, Frame, AliveSwap, AliveFrame: LongInt;
  Alive: Integer;
  Line: string;
begin
  FillChar(C, SizeOf(C), 0);
  Alive := 0;
  AliveSwap := HangSwap;
  AliveFrame := HangFrame;
  while not Terminated do
  begin
    Sleep(1000);
    if Terminated then Break;
    Fg := ForegroundIsOurs;
    Swap := HangSwap;
    Pulse := HangPulse;
    Frame := HangFrame;
    case HangStep(C, Fg, Swap, Pulse) of
      hvStall, hvStallRepeat:
        begin
          Line := Format('HANG: no frame shown for %d s (foreground: ours; frames shown %d, cadencer steps %d, ' +
            'main thread pulse still %d s) state: %s', [C.SwapStill, Swap, Frame, C.PulseStill, StateText]);
          if C.PulseStill >= HangStallSeconds then
            Line := Line + LineEnding + '  the main thread does not run its message loop; its stack:' + LineEnding +
              HangThreadStack(MainThread, 40);
          DiagSessionWrite(Line);
        end;
      hvResumed:
        DiagSessionWrite('HANG over: frames are shown again');
    end;
    Inc(Alive);
    if Alive >= HangAliveSeconds then
    begin
      if Fg then
        DiagSessionWrite(Format('ALIVE: %.1f frames shown/s, %.1f cadencer steps/s; state: %s',
          [(Swap - AliveSwap) / Alive, (Frame - AliveFrame) / Alive, StateText]));
      Alive := 0;
      AliveSwap := Swap;
      AliveFrame := Frame;
    end;
  end;
end;

procedure HangStart;
begin
  if Watchdog <> nil then Exit;
  DuplicateHandle(GetCurrentProcess, GetCurrentThread, GetCurrentProcess, @MainThread, 0, False,
    DUPLICATE_SAME_ACCESS);
  Watchdog := THangThread.Create(True);
  Watchdog.FreeOnTerminate := False;
  Watchdog.Start;
end;

procedure HangStop;
begin
  if Watchdog = nil then Exit;
  Watchdog.Terminate;
  Watchdog.WaitFor;
  FreeAndNil(Watchdog);
  if MainThread <> 0 then
  begin
    CloseHandle(MainThread);
    MainThread := 0;
  end;
end;

function HangRunning: Boolean;
begin
  Result := Watchdog <> nil;
end;

finalization
  HangStop;
end.
