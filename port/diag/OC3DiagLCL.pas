unit OC3DiagLCL;

{$I oc3.inc}

{ OpenCossacks3 port: connects OC3Diag to the LCL application (port-only code). Exceptions that reach the main
  loop (TApplication.HandleException) are reported by OC3Diag instead of the LCL message box; the player may go
  on (as before) or quit. }

interface

procedure DiagHookApplication;
procedure DiagUnhookApplication;       { tests }

type
  TDiagNotice = procedure(const Msg: string);

var
  DiagNotice: TDiagNotice = nil;       { shows the message of the first error; nil: the message box of the LCL (tests) }

implementation

uses
  Windows, SysUtils, Forms, OC3Diag, OC3DiagWindow;

type
  TDiagAppHandler = class
    procedure AppException(Sender: TObject; E: Exception);
    procedure AppSecondException(Sender: TObject; E: Exception);
    procedure ShowNotice(Data: PtrInt);
  end;

var
  Handler: TDiagAppHandler;
  NoticeText: string;

procedure QuitNow;
begin
  if Assigned(DiagFlushGameLog) then
    try
      DiagFlushGameLog();
    except
    end;
  { the game state is broken: no finalization, no more frames }
  TerminateProcess(GetCurrentProcess, 3);
end;

procedure TDiagAppHandler.AppException(Sender: TObject; E: Exception);
begin
  if not DiagEnabled then
  begin
    Application.ShowException(E);
    Exit;
  end;
  if DiagReportCurrent('main loop of the game (the game may go on)', dkError) = daQuit then
    QuitNow;
  { without the error window (Diagnostics.ErrorDialog = false): the report files are written, and the player
    gets the message the game shows without the diagnostics, for the first error only: errors may come by the
    hundred and the game goes on. The box runs a message loop, so the timers of the game go on under it, and the
    LCL ends the program (Halt, without a word) at an exception that comes while HandleException still handles
    another one: the box is opened by the message loop, after HandleException has returned }
  if not DiagShowDialog and DiagFirstNotice then
  begin
    NoticeText := E.Message;
    Application.QueueAsyncCall(ShowNotice, 0);
  end;
end;

procedure TDiagAppHandler.ShowNotice(Data: PtrInt);
var
  E: Exception;
begin
  if Assigned(DiagNotice) then
  begin
    DiagNotice(NoticeText);
    Exit;
  end;
  E := Exception.Create(NoticeText);
  try
    Application.ShowException(E);
  finally
    E.Free;
  end;
end;

{ an exception while HandleException handles another one: the LCL calls Halt after this; the report says why }
procedure TDiagAppHandler.AppSecondException(Sender: TObject; E: Exception);
begin
  if not DiagEnabled then Exit;
  DiagReportCurrent('main loop of the game, while another error was handled (the program stops)', dkFatal);
  QuitNow;
end;

procedure DiagHookApplication;
begin
  if Handler <> nil then Exit;
  Handler := TDiagAppHandler.Create;
  Application.AddOnExceptionHandler(Handler.AppException);
  Application.OnCircularException := Handler.AppSecondException;
  DiagQuitProc := @QuitNow;
end;

procedure DiagUnhookApplication;
begin
  if Handler = nil then Exit;
  Application.RemoveAsyncCalls(Handler);
  Application.RemoveOnExceptionHandler(Handler.AppException);
  Application.OnCircularException := nil;
  DiagQuitProc := nil;
  FreeAndNil(Handler);
end;

end.
