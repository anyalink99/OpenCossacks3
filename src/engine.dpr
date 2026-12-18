program engine;

{$IFDEF FPC}
  {$MODE DELPHI}
{$ENDIF}

// @unit-finalization $8F0B20

{$IFNDEF LINUX}
{$APPTYPE GUI}
{$IFNDEF FPC}
{$IMAGEBASE $00400000}
{$M $F00000,$1000000}
{$IMPLICITBUILD OFF}
{$ELSE}
{$MAXSTACKSIZE $1000000}
{$ENDIF}
{$SetPEFlags $20}
{$ENDIF}
{$R engine.res}

uses
  {$IFDEF LINUX}cthreads, Interfaces,{$ELSE}{$IFDEF FPC}Interfaces, {$ENDIF}{$IFNDEF CPUX86_64}FastMM4, FastMove, Fastcode, dsDep, {$ENDIF}Windows,{$ENDIF}
  debug, Forms, OSWGPUExport, OSWApplicationFileIO, SysUtils,
  {$IFDEF FPC}Math, XLCLFormCompat, {$IFNDEF LINUX}XCrashGuard, XErrorReport, XDisplayModern, OSWSMOpenAL, XDiagnostics, XAutoUpdater, {$ENDIF}{$ENDIF}
  {$IFNDEF LINUX}ShellAPI, {$IFNDEF CPUX86_64}XRegDep, {$ENDIF}{$ENDIF}OSWProduct, XProject, WinMain;

var
  FileIO: TOSWApplicationFileIO; // @unbound
{$IFDEF FPC}
{$IFNDEF LINUX}
  CrashCfg: TCrashGuardConfig;
{$ENDIF}
{$ENDIF}

{$IFDEF FPC}
{$IFNDEF LINUX}
function HasCliSwitch(const SwitchName: AnsiString): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 1 to ParamCount do
    if SameText(ParamStr(I), SwitchName) then
    begin
      Result := True;
      Exit;
    end;
end;
{$ENDIF}
{$ENDIF}

{ @routine $8F0AD4 SetTitle }
procedure SetTitle(App: TApplication; Title: AnsiString); // @addr $8F0AD4
begin
  App.Title := Title;
end;
{ @end $8F0AD4 }

{$IFNDEF LINUX}
exports
  AmdPowerXpressRequestHighPerformance index 2,
  NvOptimusEnablement index 3;
{$ENDIF}

{ @routine $8F1A08 start }
begin
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  SetExceptionMask([exInvalidOp, exDenormalized, exZeroDivide, exOverflow, exUnderflow, exPrecision]);
  if not HasCliSwitch('-nodpi') then
    EnableModernDpiAwareness;
  CrashCfg := DefaultCrashGuardConfig;
  CrashCfg.LogDirectory := 'logs';
  CrashCfg.EnableVectoredHandler := False;
  CrashCfg.CatchFirstChanceFatal := False;
  CrashCfg.WriteMiniDump := True;
  InstallCrashGuard(CrashCfg);
  ErrCheckPreviousCrash;
  DiagRunStartupAudit;
  {$ENDIF}
  {$ENDIF}
  {$IFNDEF LINUX}
  {$IFNDEF CPUX86_64}
  ApplyProcessDEP;
  if not HasDEPCompatibility('') then
    gIsAppInDEPExceptionList := SetDEPCompatibility('')
  else
    gIsAppInDEPExceptionList := True;
  {$ENDIF}
  gAppMutex := CreateMutex(nil, False, 'UnicornStartup');
  {$IFNDEF CPUX86_64}
  if gSystemDEPPolicy = 1 then
    MessageBox(0,
      'Your system DEP setting is set to AlwaysOn. This won''t allow game to function properly and run smoothly. In order to run game, you have to change DEP setting. You can find more info by searching "DEP turn off"',
      'Warning', 0)
  else
  {$ENDIF}
  if (GetLastError = ERROR_ALREADY_EXISTS) and
    ((ParamCount < 1) or (ParamStr(1) <> '-restart')) then
    MessageBox(0, 'Can not be run twice', 'Warning', 0)
  else
  {$ENDIF}
  begin
    SetCurrentDir(ExtractFilePath(Application.ExeName));
    FileIO := TOSWApplicationFileIO.Create(nil);
    FileIO.LoadPackegesFromRoot(ExtractFilePath(Application.ExeName), False);
    Application.Initialize;
    {$IFDEF FPC}
    {$IFNDEF LINUX}
    Application.MainFormOnTaskBar := True;
    Application.TaskBarBehavior := tbSingleButton;
    {$ENDIF}
    InstallLCLFormCompat;
    {$ENDIF}
    gAppExeName := Application.ExeName;
    SetTitle(Application, 'Cossacks III');
    {$IFDEF FPC}
    try
      Application.CreateForm(TMainForm, MainForm);
      if (MainForm <> nil) and (MainForm.Project <> nil) then Application.Run;
    except
      on E: Exception do
        eLog('OnException: engine.dpr: %s: %s', [E.ClassName, E.Message]);
    end;
    try
      FreeAndNil(FileIO);
    except
    end;
    {$ELSE}
    Application.CreateForm(TMainForm, MainForm);
    if MainForm.Project <> nil then Application.Run;
    FileIO.Free;
    {$ENDIF}
    if gNeedRestart then
    {$IFDEF LINUX}
      DoProjectRestart(gAppExeName);
    {$ELSE}
    begin
      if gAppMutex <> 0 then
      begin
        ReleaseMutex(gAppMutex);
        CloseHandle(gAppMutex);
        gAppMutex := 0;
      end;
      if gNeedRestartParam = '' then
        WinExec(PChar(gAppExeName + ' ' + '-restart'), SW_SHOW)
      else
        WinExec(PChar(gAppExeName + ' ' + '-restart' + ' ' + gNeedRestartParam), SW_SHOW);
    end;
    {$ENDIF}
    {$IFDEF FPC}
    {$IFNDEF LINUX}
    if gAppMutex <> 0 then
    begin
      try
        ReleaseMutex(gAppMutex);
        CloseHandle(gAppMutex);
      except
      end;
      gAppMutex := 0;
    end;
    try
      DiagFlushLog;
    except
    end;
    OpenALShutdownForExit;
    try
      LogFileClose;
    except
    end;
    // Terminate cleanly with exit code 0 so lingering OpenAL/NVIDIA/LCL worker
    // threads or unit finalization teardown exceptions can never hang the
    // process as a zombie or exit with FPC Runtime Error 217 (0xD9).
    Windows.ExitProcess(0);
    {$ENDIF}
    {$ENDIF}
  end;
end.
{ @end $8F1A08 }
