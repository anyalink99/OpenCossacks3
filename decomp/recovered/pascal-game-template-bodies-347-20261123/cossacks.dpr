program cossacks;

uses
  Windows,
  SysUtils,
  GC008F1A08;

begin
  dep_004182AC;
  if not dep_006075D4('') then
    dep_008FA2E8 := dep_00607758('')
  else
    dep_008FA2E8 := True;
  dep_0090513C := CreateMutex(nil, False, 'UnicornStartup');
  if dep_008FFC50 = 1 then
    MessageBox(0, 'Your system DEP setting is set to AlwaysOn. This won''t allow game to function properly and run smoothly. ' +
      'In order to run game, you have to change DEP setting. You can find more info by searching "DEP turn off"',
      'Warning', MB_OK)
  else if (GetLastError = ERROR_ALREADY_EXISTS) and ((ParamCount < 1) or (ParamStr(1) <> '-restart')) then
    MessageBox(0, 'Can not be run twice', 'Warning', MB_OK)
  else
  begin
    SetCurrentDir(ExtractFilePath(dep_00900034.ExeName));
    with TC004C2EC0.dep_004C37DC(nil) do
    begin
      dep_004C3C90(ExtractFilePath(dep_00900034.ExeName), False);
      dep_00900034.dep_0047C7EC;
      dep_00905140 := dep_00900034.ExeName;
      dep_008F0AD4(dep_00900034, 'Cossacks III');
      dep_00900034.dep_0047C804(TC008EE094, dep_00906068);
      if dep_00906068.Game <> nil then
        dep_00900034.dep_0047C884;
      Free;
    end;
    if dep_008FA50C then
    begin
      ReleaseMutex(dep_0090513C);
      CloseHandle(dep_0090513C);
      if dep_008FA510 = '' then
        WinExec(PChar(dep_00905140 + ' ' + '-restart'), SW_SHOW)
      else
        WinExec(PChar(dep_00905140 + ' ' + '-restart' + ' ' + dep_008FA510), SW_SHOW);
    end;
  end;
end.
