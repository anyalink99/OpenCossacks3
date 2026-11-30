unit GB00611554_I4;
{ _Unit315 script binding: procedure ProcessesToParserStruct(const parser: integer) - one '*' struct per running
  process, its value Format('%s %d', [exe name, usage count]) }
interface
uses Windows;
type
  { _Unit93.TOSWParserStruct (Create 0x8958C4, Destroy 0x895944) }
  TOSWParserStruct = class(TObject)
  private
    FParent: TOSWParserStruct;     // 04
    FParser: TObject;              // 08 the parser owning a root struct
    FChildren: TObject;            // 0C
    FValue: string;                // 10
    FName: string;                 // 14
  public
    function dep_00895430(const Name: string): TOSWParserStruct;  { AddStruct }
  end;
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
function dep_0040DDF8(const Format: string; const Args: array of const): string; {SysUtils.Format}
procedure ProcessesToParserStruct(const parser: Integer); stdcall;
implementation
const
  TH32CS_SNAPPROCESS = $00000002;
function dep_0060624C(dwFlags, th32ProcessID: DWORD): THandle; begin Result := 0; end;
function dep_0060626C(hSnapshot: THandle; var lppe: TProcessEntry32): BOOL; begin Result := False; end;
function dep_0060628C(hSnapshot: THandle; var lppe: TProcessEntry32): BOOL; begin Result := False; end;
function dep_00408104(hObject: THandle): BOOL; begin Result := False; end;
function TOSWParserStruct.dep_00895430(const Name: string): TOSWParserStruct; begin Result := nil; end;
function dep_0040DDF8(const Format: string; const Args: array of const): string; begin Result := ''; end;
procedure ProcessesToParserStruct(const parser: Integer); stdcall;
var
  Snapshot: THandle;
  ProcessEntry: TProcessEntry32;
  Struct: TOSWParserStruct;
begin
  try
    Snapshot := dep_0060624C(TH32CS_SNAPPROCESS, 0);
    if Snapshot = 0 then
      Exit;
    try
      ProcessEntry.dwSize := SizeOf(ProcessEntry);
      if not dep_0060626C(Snapshot, ProcessEntry) then
        Exit;
      repeat
        Struct := TOSWParserStruct(parser).dep_00895430('*');
        Struct.FValue := dep_0040DDF8('%s %d', [ProcessEntry.szExeFile, ProcessEntry.cntUsage]);
      until not dep_0060628C(Snapshot, ProcessEntry);
    finally
      dep_00408104(Snapshot);
    end;
  except
  end;
end;
end.
