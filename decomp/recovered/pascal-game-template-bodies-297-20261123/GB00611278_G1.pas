unit GB00611278_G1;
{@KEY 00611278} {@SYM GetProcessID} {@SIZE 302} {@NOTE hand-written: script binding ' function GetProcessID(const processname: string; var processid: integer): boolean' (stdcall): Toolhelp32 process walk in try/finally inside try/except; size 302 = index row 283 B (two chunks) plus its 19-byte handler tail (jmp @HandleFinally, epilogue), which no index row owns}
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
function GetProcessID(const processname: string; var processid: Integer): Boolean; stdcall;
implementation
const
  TH32CS_SNAPPROCESS = $00000002;
function dep_0060624C(dwFlags, th32ProcessID: DWORD): THandle; begin Result := 0; end;
function dep_0060626C(hSnapshot: THandle; var lppe: TProcessEntry32): BOOL; begin Result := False; end;
function dep_0060628C(hSnapshot: THandle; var lppe: TProcessEntry32): BOOL; begin Result := False; end;
function dep_00408104(hObject: THandle): BOOL; begin Result := False; end;
function dep_0040BF2C(const S1, S2: string): Boolean; begin Result := False; end;
function GetProcessID(const processname: string; var processid: Integer): Boolean; stdcall;
var
  Snapshot: THandle;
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
      repeat
        if dep_0040BF2C(string(ProcessEntry.szExeFile), processname) then
        begin
          processid := ProcessEntry.th32ProcessID;
          Result := True;
          Break;
        end;
      until not dep_0060628C(Snapshot, ProcessEntry);
    finally
      dep_00408104(Snapshot);
    end;
  except
  end;
end;
end.
