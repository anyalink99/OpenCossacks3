program editor;

{ The recovered main program. The real project lists every unit of the editor here. }

{$E dll}  { output name that the proof tool reads; remove for a build of the editor }

uses
  Windows,
  SysUtils,
  Forms,
  dsDep,
  XRegDep,
  OSWApplicationFileIO,
  debug,
  XProject,
  WinMain;

begin
  DEPStartup;
  if not IsNXLayerSet('') then
    NXLayerSet := SetNXLayer('')
  else
    NXLayerSet := True;
  StartupMutex := CreateMutex(nil, False, 'UnicornStartup');
  if SystemDEPPolicy = 1 then
    MessageBox(0, 'Your system DEP setting is set to AlwaysOn. This won''t allow game to function properly and run smoothly. ' +
      'In order to run game, you have to change DEP setting. You can find more info by searching "DEP turn off"',
      'Warning', MB_OK)
  else if (GetLastError = ERROR_ALREADY_EXISTS) and ((ParamCount < 1) or (ParamStr(1) <> '-restart')) then
    MessageBox(0, 'Can not be run twice', 'Warning', MB_OK)
  else
  begin
    SetCurrentDir(ExtractFilePath(Application.ExeName));
    with TOSWApplicationFileIO.Create(nil) do
    begin
      LoadPackegesFromRoot(ExtractFilePath(Application.ExeName), False);
      Application.Initialize;
      ExeFileName := Application.ExeName;
      InitLogWnd(nil);
      Application.CreateForm(TMainForm, MainForm);
      if MainForm.Project <> nil then
        Application.Run;
      Free;
    end;
    if RestartRequested then
    begin
      ReleaseMutex(StartupMutex);
      CloseHandle(StartupMutex);
      if RestartArguments = '' then
        WinExec(PChar(RestartArguments + ' ' + '-restart'), SW_SHOW)
      else
        WinExec(PChar(ExeFileName + ' ' + '-restart' + ' ' + RestartArguments), SW_SHOW);
    end;
  end;
end.
