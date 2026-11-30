unit GB006113A8_G1;
{@KEY 006113A8} {@SYM IsProcessesExist} {@SIZE 427} {@NOTE hand-written: script binding ' function IsProcessesExist(const processes, delimiter: string; usage: integer): boolean' (stdcall): Toolhelp32 walk per delimited name; size 427 = index row 408 B (two chunks) plus its 19-byte handler tail, which no index row owns}
interface
uses Windows;
type
  TProcessEntry32 = record
    dwSize: DWORD;
    cntUsage: DWORD;
    th32ProcessID: DWORD;
    th32DefaultHeapID: DWORD;
    th32ModuleID: DWORD;
    cntThreads: DWORD;
    th32ParentProcessID: DWORD;
    pcPriClassBase: Longint;
    dwFlags: DWORD;
    szExeFile: array[0..MAX_PATH - 1] of Char;
  end;
function dep_0060624C(dwFlags, th32ProcessID: DWORD): THandle; {TlHelp32.CreateToolhelp32Snapshot}
function dep_0060626C(hSnapshot: THandle; var lppe: TProcessEntry32): BOOL; {TlHelp32.Process32First}
function dep_0060628C(hSnapshot: THandle; var lppe: TProcessEntry32): BOOL; {TlHelp32.Process32Next}
function dep_00408104(hObject: THandle): BOOL; stdcall; {kernel32.CloseHandle}
function dep_0040BF2C(const S1, S2: string): Boolean; {SysUtils.AnsiSameText}
function dep_0089AFC0(const S: string; Delimiter, QuoteChar: Char): Integer; {word count}
function dep_0089B0B8(const S: string; Delimiter, QuoteChar: Char; Index: Integer): string; {word by index}
function IsProcessesExist(const processes, delimiter: string; usage: Integer): Boolean; stdcall;
implementation
const
  TH32CS_SNAPPROCESS = $00000002;
function dep_0060624C(dwFlags, th32ProcessID: DWORD): THandle; begin Result := 0; end;
function dep_0060626C(hSnapshot: THandle; var lppe: TProcessEntry32): BOOL; begin Result := False; end;
function dep_0060628C(hSnapshot: THandle; var lppe: TProcessEntry32): BOOL; begin Result := False; end;
function dep_00408104(hObject: THandle): BOOL; begin Result := False; end;
function dep_0040BF2C(const S1, S2: string): Boolean; begin Result := False; end;
function dep_0089AFC0(const S: string; Delimiter, QuoteChar: Char): Integer; begin Result := 0; end;
function dep_0089B0B8(const S: string; Delimiter, QuoteChar: Char; Index: Integer): string; begin Result := ''; end;
function IsProcessesExist(const processes, delimiter: string; usage: Integer): Boolean; stdcall;
var
  ProcessName: string;
  Snapshot: THandle;
  Count, I: Integer;
  ProcessEntry: TProcessEntry32;
begin
  Result := False;
  try
    Snapshot := dep_0060624C(TH32CS_SNAPPROCESS, 0);
    if Snapshot = 0 then
      Exit;
    try
      ProcessEntry.dwSize := SizeOf(ProcessEntry);
      if not dep_0060626C(Snapshot, ProcessEntry) then
        Exit;
      I := 0;
      Count := dep_0089AFC0(processes, delimiter[1], '"');
      if Count > 0 then
        ProcessName := dep_0089B0B8(processes, delimiter[1], '"', I)
      else
        ProcessName := processes;
      repeat
        repeat
          if dep_0040BF2C(string(ProcessEntry.szExeFile), ProcessName) or ((usage > 0) and (ProcessEntry.cntUsage > usage)) then
          begin
            Result := True;
            Break;
          end;
        until not dep_0060628C(Snapshot, ProcessEntry);
        Inc(I);
        ProcessName := dep_0089B0B8(processes, delimiter[1], '"', I);
      until I >= Count;
    finally
      dep_00408104(Snapshot);
    end;
  except
  end;
end;
end.
