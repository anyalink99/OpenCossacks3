unit SysDEP;
{$I oc3.inc}

{ Compat: the game's system support unit for Data Execution Prevention (unnamed native unit, init 0x00418340,
  routines 0x00418174..0x004182AC). Its initialization resolves three kernel32 routines by name; the program's
  main block calls DEPStartup (0x004182AC) first and refuses to run when the system DEP policy is AlwaysOn.

  64-bit note: SetProcessDEPPolicy only exists for 32-bit processes (a 64-bit process always runs with DEP);
  GetProcAddress then returns nil and the call is skipped, exactly as the original does on systems without it. }


interface

uses Windows;

type
  TGetProcessDEPPolicy = function(hProcess: THandle; var Flags: DWORD; var Permanent: BOOL): BOOL; stdcall;
  TSetProcessDEPPolicy = function(Flags: DWORD): BOOL; stdcall;
  TGetSystemDEPPolicy = function: Integer; stdcall;

var
  NXLayerSet: Boolean;                            { 0x008FA2E8: NX layer flag of the program (script IsAppInDEPExceptionList) }
  GetProcessDEPPolicyProc: TGetProcessDEPPolicy;  { 0x008FFC44 }
  SetProcessDEPPolicyProc: TSetProcessDEPPolicy;  { 0x008FFC48 }
  GetSystemDEPPolicyProc: TGetSystemDEPPolicy;    { 0x008FFC4C }
  SystemDEPPolicy: Integer;                       { 0x008FFC50: GetSystemDEPPolicy and $7F, -1 if unknown }
  ProcessDEPEnabled: Boolean;                     { 0x008FFC54 }
  StackExecutionFaults: Boolean;                  { 0x008FFC55 }

const
  DEPDisableFlags: DWORD = 0;                     { 0x008F2FAC: argument of SetProcessDEPPolicy }
  PROCESS_DEP_ENABLE: DWORD = 1;                  { 0x008F2FB0 }

  { System DEP policy values (GetSystemDEPPolicy). }
  DEPPolicyAlwaysOff = 0;
  DEPPolicyAlwaysOn = 1;
  DEPPolicyOptIn = 2;
  DEPPolicyOptOut = 3;

function TestStackExecution: Boolean;  { 0x00418174 }
function QueryProcessDEP: Boolean;     { 0x004181B8 }
procedure QuerySystemDEPPolicy;        { 0x00418250 }
function DEPStartup: Boolean;          { 0x004182AC }

implementation

type
  TCodeProc = procedure; stdcall;

{ Executes "nop; ret" placed on the stack: faults when DEP blocks stack execution. }
function TestStackExecution: Boolean;
var
  Code: array[0..1] of Byte;
begin
  Code[0] := $90;
  Code[1] := $C3;
  try
    TCodeProc(@Code)();
    Result := False;
  except
    Result := True;
  end;
end;

function QueryProcessDEP: Boolean;
var
  Flags: DWORD;
  Permanent: BOOL;
begin
  try
    if Assigned(GetProcessDEPPolicyProc) then
    begin
      if GetProcessDEPPolicyProc(GetCurrentProcess, Flags, Permanent) then
      begin
        ProcessDEPEnabled := Flags and PROCESS_DEP_ENABLE = PROCESS_DEP_ENABLE;
        Result := True;
      end
      else
      begin
        ProcessDEPEnabled := False;
        Result := False;
      end;
    end
    else
    begin
      ProcessDEPEnabled := False;
      Result := False;
    end;
  except
    ProcessDEPEnabled := False;
    Result := False;
  end;
end;

procedure QuerySystemDEPPolicy;
begin
  try
    if Assigned(GetSystemDEPPolicyProc) then
      SystemDEPPolicy := GetSystemDEPPolicyProc() and $7F
    else
      SystemDEPPolicy := -1;
  except
    SystemDEPPolicy := -1;
  end;
end;

function DEPStartup: Boolean;
begin
  try
    if Assigned(SetProcessDEPPolicyProc) then
      Result := SetProcessDEPPolicyProc(DEPDisableFlags)
    else
      Result := False;
  except
    Result := False;
  end;
  QuerySystemDEPPolicy;
  QueryProcessDEP;
  StackExecutionFaults := TestStackExecution;
end;

initialization
  GetProcessDEPPolicyProc := TGetProcessDEPPolicy(GetProcAddress(GetModuleHandle('kernel32.dll'), 'GetProcessDEPPolicy'));
  SetProcessDEPPolicyProc := TSetProcessDEPPolicy(GetProcAddress(GetModuleHandle('kernel32.dll'), 'SetProcessDEPPolicy'));
  GetSystemDEPPolicyProc := TGetSystemDEPPolicy(GetProcAddress(GetModuleHandle('kernel32.dll'), 'GetSystemDEPPolicy'));
end.
