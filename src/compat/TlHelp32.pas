unit TlHelp32;

{$IFDEF FPC}
{$MODE DELPHI}
{$ENDIF}

interface

uses
  Windows, JwaTlHelp32;

const
  MAX_MODULE_NAME32 = JwaTlHelp32.MAX_MODULE_NAME32;

  TH32CS_SNAPHEAPLIST = JwaTlHelp32.TH32CS_SNAPHEAPLIST;
  TH32CS_SNAPPROCESS  = JwaTlHelp32.TH32CS_SNAPPROCESS;
  TH32CS_SNAPTHREAD   = JwaTlHelp32.TH32CS_SNAPTHREAD;
  TH32CS_SNAPMODULE   = JwaTlHelp32.TH32CS_SNAPMODULE;
  TH32CS_SNAPMODULE32 = JwaTlHelp32.TH32CS_SNAPMODULE32;
  TH32CS_SNAPALL      = JwaTlHelp32.TH32CS_SNAPALL;
  TH32CS_INHERIT      = JwaTlHelp32.TH32CS_INHERIT;

  HF32_DEFAULT = JwaTlHelp32.HF32_DEFAULT;
  HF32_SHARED  = JwaTlHelp32.HF32_SHARED;

  LF32_FIXED    = JwaTlHelp32.LF32_FIXED;
  LF32_FREE     = JwaTlHelp32.LF32_FREE;
  LF32_MOVEABLE = JwaTlHelp32.LF32_MOVEABLE;

type
  tagHEAPLIST32 = JwaTlHelp32.tagHEAPLIST32;
  HEAPLIST32 = JwaTlHelp32.HEAPLIST32;
  PHEAPLIST32 = JwaTlHelp32.PHEAPLIST32;
  LPHEAPLIST32 = JwaTlHelp32.LPHEAPLIST32;
  THeapList32 = JwaTlHelp32.THeapList32;

  tagHEAPENTRY32 = JwaTlHelp32.tagHEAPENTRY32;
  HEAPENTRY32 = JwaTlHelp32.HEAPENTRY32;
  PHEAPENTRY32 = JwaTlHelp32.PHEAPENTRY32;
  LPHEAPENTRY32 = JwaTlHelp32.LPHEAPENTRY32;
  THeapEntry32 = JwaTlHelp32.THeapEntry32;

  tagPROCESSENTRY32W = JwaTlHelp32.tagPROCESSENTRY32W;
  PROCESSENTRY32W = JwaTlHelp32.PROCESSENTRY32W;
  PPROCESSENTRY32W = JwaTlHelp32.PPROCESSENTRY32W;
  LPPROCESSENTRY32W = JwaTlHelp32.LPPROCESSENTRY32W;
  TProcessEntry32W = JwaTlHelp32.TProcessEntry32W;

  tagPROCESSENTRY32 = JwaTlHelp32.tagPROCESSENTRY32;
  PROCESSENTRY32 = JwaTlHelp32.PROCESSENTRY32;
  PPROCESSENTRY32 = JwaTlHelp32.PPROCESSENTRY32;
  LPPROCESSENTRY32 = JwaTlHelp32.LPPROCESSENTRY32;
  TProcessEntry32 = JwaTlHelp32.TProcessEntry32;

  tagTHREADENTRY32 = JwaTlHelp32.tagTHREADENTRY32;
  THREADENTRY32 = JwaTlHelp32.THREADENTRY32;
  PTHREADENTRY32 = JwaTlHelp32.PTHREADENTRY32;
  LPTHREADENTRY32 = JwaTlHelp32.LPTHREADENTRY32;
  TThreadEntry32 = JwaTlHelp32.TThreadEntry32;

  tagMODULEENTRY32W = JwaTlHelp32.tagMODULEENTRY32W;
  MODULEENTRY32W = JwaTlHelp32.MODULEENTRY32W;
  PMODULEENTRY32W = JwaTlHelp32.PMODULEENTRY32W;
  LPMODULEENTRY32W = JwaTlHelp32.LPMODULEENTRY32W;
  TModuleEntry32W = JwaTlHelp32.TModuleEntry32W;

  tagMODULEENTRY32 = JwaTlHelp32.tagMODULEENTRY32;
  MODULEENTRY32 = JwaTlHelp32.MODULEENTRY32;
  PMODULEENTRY32 = JwaTlHelp32.PMODULEENTRY32;
  LPMODULEENTRY32 = JwaTlHelp32.LPMODULEENTRY32;
  TModuleEntry32 = JwaTlHelp32.TModuleEntry32;

  TCreateToolhelp32Snapshot = function(dwFlags, th32ProcessID: DWORD): THandle; stdcall;
  THeap32ListFirst = function(hSnapshot: THandle; var lphl: THeapList32): BOOL; stdcall;
  THeap32ListNext = function(hSnapshot: THandle; var lphl: THeapList32): BOOL; stdcall;
  THeap32First = function(var lphe: THeapEntry32; th32ProcessID: DWORD;
    th32HeapID: ULONG_PTR): BOOL; stdcall;
  THeap32Next = function(var lphe: THeapEntry32): BOOL; stdcall;
  TToolhelp32ReadProcessMemory = function(th32ProcessID: DWORD;
    lpBaseAddress: Pointer; var lpBuffer; cbRead: SIZE_T;
    var lpNumberOfBytesRead: SIZE_T): BOOL; stdcall;
  TProcess32FirstW = function(hSnapshot: THandle; var lppe: TProcessEntry32W): BOOL; stdcall;
  TProcess32NextW = function(hSnapshot: THandle; var lppe: TProcessEntry32W): BOOL; stdcall;
  TProcess32First = function(hSnapshot: THandle; var lppe: TProcessEntry32): BOOL; stdcall;
  TProcess32Next = function(hSnapshot: THandle; var lppe: TProcessEntry32): BOOL; stdcall;
  TThread32First = function(hSnapshot: THandle; var lpte: TThreadEntry32): BOOL; stdcall;
  TThread32Next = function(hSnapshot: THandle; var lpte: TThreadEntry32): BOOL; stdcall;
  TModule32FirstW = function(hSnapshot: THandle; var lpme: TModuleEntry32W): BOOL; stdcall;
  TModule32NextW = function(hSnapshot: THandle; var lpme: TModuleEntry32W): BOOL; stdcall;
  TModule32First = function(hSnapshot: THandle; var lpme: TModuleEntry32): BOOL; stdcall;
  TModule32Next = function(hSnapshot: THandle; var lpme: TModuleEntry32): BOOL; stdcall;

function CreateToolhelp32Snapshot(dwFlags, th32ProcessID: DWORD): THandle; stdcall;
function Heap32ListFirst(hSnapshot: THandle; var lphl: THeapList32): BOOL; stdcall;
function Heap32ListNext(hSnapshot: THandle; var lphl: THeapList32): BOOL; stdcall;
function Heap32First(var lphe: THeapEntry32; th32ProcessID: DWORD;
  th32HeapID: ULONG_PTR): BOOL; stdcall;
function Heap32Next(var lphe: THeapEntry32): BOOL; stdcall;
function Toolhelp32ReadProcessMemory(th32ProcessID: DWORD; lpBaseAddress: Pointer;
  var lpBuffer; cbRead: DWORD; var lpNumberOfBytesRead: DWORD): BOOL; stdcall;
function Process32FirstW(hSnapshot: THandle; var lppe: TProcessEntry32W): BOOL; stdcall;
function Process32NextW(hSnapshot: THandle; var lppe: TProcessEntry32W): BOOL; stdcall;
function Process32First(hSnapshot: THandle; var lppe: TProcessEntry32): BOOL; stdcall;
function Process32Next(hSnapshot: THandle; var lppe: TProcessEntry32): BOOL; stdcall;
function Thread32First(hSnapshot: THandle; var lpte: TThreadEntry32): BOOL; stdcall;
function Thread32Next(hSnapshot: THandle; var lpte: TThreadEntry32): BOOL; stdcall;
function Module32FirstW(hSnapshot: THandle; var lpme: TModuleEntry32W): BOOL; stdcall;
function Module32NextW(hSnapshot: THandle; var lpme: TModuleEntry32W): BOOL; stdcall;
function Module32First(hSnapshot: THandle; var lpme: TModuleEntry32): BOOL; stdcall;
function Module32Next(hSnapshot: THandle; var lpme: TModuleEntry32): BOOL; stdcall;

implementation

function CreateToolhelp32Snapshot(dwFlags, th32ProcessID: DWORD): THandle; stdcall;
begin
  Result := JwaTlHelp32.CreateToolhelp32Snapshot(dwFlags, th32ProcessID);
end;

function Heap32ListFirst(hSnapshot: THandle; var lphl: THeapList32): BOOL; stdcall;
begin
  Result := JwaTlHelp32.Heap32ListFirst(hSnapshot, lphl);
end;

function Heap32ListNext(hSnapshot: THandle; var lphl: THeapList32): BOOL; stdcall;
begin
  Result := JwaTlHelp32.Heap32ListNext(hSnapshot, lphl);
end;

function Heap32First(var lphe: THeapEntry32; th32ProcessID: DWORD;
  th32HeapID: ULONG_PTR): BOOL; stdcall;
begin
  Result := JwaTlHelp32.Heap32First(lphe, th32ProcessID, th32HeapID);
end;

function Heap32Next(var lphe: THeapEntry32): BOOL; stdcall;
begin
  Result := JwaTlHelp32.Heap32Next(lphe);
end;

function Toolhelp32ReadProcessMemory(th32ProcessID: DWORD; lpBaseAddress: Pointer;
  var lpBuffer; cbRead: DWORD; var lpNumberOfBytesRead: DWORD): BOOL; stdcall;
begin
  Result := JwaTlHelp32.Toolhelp32ReadProcessMemory(
    th32ProcessID, lpBaseAddress, @lpBuffer, cbRead, @lpNumberOfBytesRead);
end;

function Process32FirstW(hSnapshot: THandle; var lppe: TProcessEntry32W): BOOL; stdcall;
begin
  Result := JwaTlHelp32.Process32FirstW(hSnapshot, lppe);
end;

function Process32NextW(hSnapshot: THandle; var lppe: TProcessEntry32W): BOOL; stdcall;
begin
  Result := JwaTlHelp32.Process32NextW(hSnapshot, lppe);
end;

function Process32First(hSnapshot: THandle; var lppe: TProcessEntry32): BOOL; stdcall;
begin
  Result := JwaTlHelp32.Process32First(hSnapshot, lppe);
end;

function Process32Next(hSnapshot: THandle; var lppe: TProcessEntry32): BOOL; stdcall;
begin
  Result := JwaTlHelp32.Process32Next(hSnapshot, lppe);
end;

function Thread32First(hSnapshot: THandle; var lpte: TThreadEntry32): BOOL; stdcall;
begin
  Result := JwaTlHelp32.Thread32First(hSnapshot, lpte);
end;

function Thread32Next(hSnapshot: THandle; var lpte: TThreadEntry32): BOOL; stdcall;
begin
  Result := JwaTlHelp32.Thread32Next(hSnapshot, lpte);
end;

function Module32FirstW(hSnapshot: THandle; var lpme: TModuleEntry32W): BOOL; stdcall;
begin
  Result := JwaTlHelp32.Module32FirstW(hSnapshot, lpme);
end;

function Module32NextW(hSnapshot: THandle; var lpme: TModuleEntry32W): BOOL; stdcall;
begin
  Result := JwaTlHelp32.Module32NextW(hSnapshot, lpme);
end;

function Module32First(hSnapshot: THandle; var lpme: TModuleEntry32): BOOL; stdcall;
begin
  Result := JwaTlHelp32.Module32First(hSnapshot, lpme);
end;

function Module32Next(hSnapshot: THandle; var lpme: TModuleEntry32): BOOL; stdcall;
begin
  Result := JwaTlHelp32.Module32Next(hSnapshot, lpme);
end;

end.
