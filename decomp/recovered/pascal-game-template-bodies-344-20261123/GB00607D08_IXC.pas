unit GB00607D08_IXC;
{@KEY 00607D08} {@SYM GetProcessDpiAwareness} {@NOTE hand-written: cached shcore.dll GetProcessDpiAwareness query for the current process (late-bound, try/except)}
interface
var
  {cached result, -1 until queried}
  dep_008FA2F4: Integer = -1;
  {shcore.dll module handle}
  dep_008FA2EC: HMODULE = 0;
  {shcore.GetProcessDpiAwareness}
  dep_008FA2FC: function(hProcess: THandle; var value: Integer): HRESULT; stdcall = nil;
function dep_00607C9C: Boolean;
function dep_0040836C(lpLibFileName: PChar): HMODULE; stdcall; {kernel32.LoadLibraryA}
function dep_004082BC(hModule: HMODULE; lpProcName: PChar): Pointer; stdcall; {kernel32.GetProcAddress}
function dep_0040823C: Cardinal; stdcall; {kernel32.GetCurrentProcessId}
function dep_004083A4(dwDesiredAccess: Cardinal; bInheritHandle: LongBool; dwProcessId: Cardinal): THandle; stdcall; {kernel32.OpenProcess}
function GetProcessDpiAwareness(ACheckVersion: Boolean): Integer;
implementation
const
  PROCESS_ALL_ACCESS = $1F0FFF;
  PROCESS_PER_MONITOR_DPI_AWARE = 3;
function dep_00607C9C: Boolean; begin Result := False; end;
function dep_0040836C(lpLibFileName: PChar): HMODULE; begin Result := 0; end;
function dep_004082BC(hModule: HMODULE; lpProcName: PChar): Pointer; begin Result := nil; end;
function dep_0040823C: Cardinal; begin Result := 0; end;
function dep_004083A4(dwDesiredAccess: Cardinal; bInheritHandle: LongBool; dwProcessId: Cardinal): THandle; begin Result := 0; end;
function GetProcessDpiAwareness(ACheckVersion: Boolean): Integer;
var
  Awareness: Integer;
  Process: THandle;
  Res: HRESULT;
begin
  try
    Result := dep_008FA2F4;
    if Result = -1 then
    begin
      Awareness := PROCESS_PER_MONITOR_DPI_AWARE;
      if dep_008FA2EC = 0 then
        try
          dep_008FA2EC := dep_0040836C('shcore.dll');
        except
          dep_008FA2EC := 0;
        end;
      if dep_008FA2EC <> 0 then
        if not ACheckVersion or dep_00607C9C then
        begin
          if @dep_008FA2FC = nil then
            @dep_008FA2FC := dep_004082BC(dep_008FA2EC, 'GetProcessDpiAwareness');
          if @dep_008FA2FC <> nil then
          begin
            Process := dep_004083A4(PROCESS_ALL_ACCESS, False, dep_0040823C);
            if Process > 0 then
            begin
              Res := dep_008FA2FC(Process, Awareness);
              if Res = 0 then
                Result := Awareness;
            end;
          end;
        end;
    end;
  except
    Result := -1;
  end;
end;
end.
