unit TestHang;

{ The hang watchdog (OC3Hang): a HANG line once no frame was shown for HangStallSeconds while the game holds the
  foreground, repeated every HangRepeatSeconds, its end written; nothing while another program holds the
  foreground (the game pauses then). The stack of a blocked thread names the waiting routine (its file and line). }

{$I oc3.inc}

interface

uses
  Windows, Classes, SysUtils, fpcunit, testregistry, OC3Hang;

type
  TTestHang = class(TTestCase)
  published
    procedure TestStallResumed;
    procedure TestNotWatchedInBackground;
    procedure TestStackOfABlockedThread;
  end;

implementation

procedure TTestHang.TestStallResumed;
var
  C: THangCheck;
  I, Swap: Integer;
  V: THangVerdict;
begin
  FillChar(C, SizeOf(C), 0);
  Swap := 0;
  for I := 1 to 5 do
  begin
    Inc(Swap);
    AssertTrue('frames shown: nothing', HangStep(C, True, Swap, I) = hvNone);
  end;
  for I := 1 to HangStallSeconds - 1 do
    AssertTrue('short stall: nothing', HangStep(C, True, Swap, 100 + I) = hvNone);
  AssertTrue('stall', HangStep(C, True, Swap, 200) = hvStall);
  for I := 1 to HangRepeatSeconds - 1 do
    AssertTrue('stall goes on', HangStep(C, True, Swap, 200) = hvNone);
  AssertEquals('main thread still', HangRepeatSeconds - 1, C.PulseStill);
  AssertTrue('repeated', HangStep(C, True, Swap, 200) = hvStallRepeat);
  V := HangStep(C, True, Swap + 1, 201);
  AssertTrue('over', V = hvResumed);
  AssertTrue('then nothing', HangStep(C, True, Swap + 2, 202) = hvNone);
end;

procedure TTestHang.TestNotWatchedInBackground;
var
  C: THangCheck;
  I: Integer;
begin
  FillChar(C, SizeOf(C), 0);
  for I := 1 to 30 do
    AssertTrue('another program in front', HangStep(C, False, 7, 7) = hvNone);
end;

function Blocked(P: Pointer): PtrInt;
begin
  WaitForSingleObject(THandle(P), INFINITE);
  Result := 0;
end;

procedure TTestHang.TestStackOfABlockedThread;
var
  Ev, T: THandle;
  Id: TThreadID;
  S: string;
begin
  Ev := CreateEvent(nil, True, False, nil);
  T := BeginThread(@Blocked, Pointer(Ev), Id);
  try
    Sleep(200);
    S := HangThreadStack(T, 40);
    AssertTrue('frames: ' + S, Pos('$', S) > 0);
    AssertTrue('the waiting routine is named: ' + S, Pos('TestHang.pas:', S) > 0);
  finally
    SetEvent(Ev);
    WaitForSingleObject(T, 5000);
    CloseHandle(T);
    CloseHandle(Ev);
  end;
end;

initialization
  RegisterTest(TTestHang);
end.
