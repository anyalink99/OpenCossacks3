unit OC3DiagLCL;

{$I oc3.inc}

{ OpenCossacks3 port: connects OC3Diag to the LCL application (port-only code). Exceptions that reach the main
  loop (TApplication.HandleException) are reported by OC3Diag instead of the LCL message box; the player may go
  on (as before) or quit. }

interface

procedure DiagHookApplication;

implementation

uses
  Windows, SysUtils, Forms, OC3Diag, OC3DiagWindow;

type
  TDiagAppHandler = class
    procedure AppException(Sender: TObject; E: Exception);
  end;

var
  Handler: TDiagAppHandler;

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
    hundred and the game goes on }
  if not DiagShowDialog and DiagFirstNotice then
    Application.ShowException(E);
end;

procedure DiagHookApplication;
begin
  if Handler <> nil then Exit;
  Handler := TDiagAppHandler.Create;
  Application.AddOnExceptionHandler(Handler.AppException);
  DiagQuitProc := @QuitNow;
end;

end.
