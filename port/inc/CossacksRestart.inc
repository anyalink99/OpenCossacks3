{ Restart request set by the game (XProject 0x008FA50C / 0x008FA510): relaunch with -restart. }
    if RestartRequested then
    begin
      ReleaseMutex(StartupMutex);
      CloseHandle(StartupMutex);
      if RestartArguments = '' then
        WinExec(PAnsiChar(AnsiString(RestartExeName + ' ' + '-restart')), SW_SHOW)
      else
        WinExec(PAnsiChar(AnsiString(RestartExeName + ' ' + '-restart' + ' ' + RestartArguments)), SW_SHOW);
    end;
