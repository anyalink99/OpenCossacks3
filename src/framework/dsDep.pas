unit dsDep;

interface

uses Windows;

type
  TGetProcessDEPPolicy = function(Process: THandle; var Flags: Cardinal;
    var Permanent: LongBool): LongBool; stdcall;
  TSetProcessDEPPolicy = function(Flags: Cardinal): LongBool; stdcall;
  TGetSystemDEPPolicy = function: Integer; stdcall;

var
  ProcessDEPFlags: Cardinal = 0; // @addr $8F2FAC
  ProcessDEPEnableFlag: Cardinal = 1; // @addr $8F2FB0
  GetProcessDEPPolicy: TGetProcessDEPPolicy; // @addr $8FFC44
  SetProcessDEPPolicy: TSetProcessDEPPolicy; // @addr $8FFC48
  GetSystemDEPPolicy: TGetSystemDEPPolicy; // @addr $8FFC4C
  gSystemDEPPolicy: Integer; // @addr $8FFC50
  gProcessDEPEnabled: Boolean; // @addr $8FFC54
  gDEPExcepted: Boolean; // @addr $8FFC55

function CheckStackDEP: Boolean; // @addr $418174
function QueryProcessDEP: Boolean; // @addr $4181B8
procedure QuerySystemDEP; // @addr $418250
function ApplyProcessDEP: Boolean; // @addr $4182AC

implementation

type
  TStackProcedure = procedure; stdcall;

{ @routine $418174 CheckStackDEP }
function CheckStackDEP: Boolean;
{$IFDEF CPUX86_64}
begin
  Result := True;
end;
{$ELSE}
var
  Probe: array[0..1] of Byte;
begin
  Probe[0] := $90;
  Probe[1] := $C3;
  try
    TStackProcedure(@Probe)();
    Result := False;
  except
    Result := True;
  end;
end;
{$ENDIF}
{ @end $418174 }

{ @routine $4181B8 QueryProcessDEP }
function QueryProcessDEP: Boolean;
var
  Flags: Cardinal;
  Permanent: LongBool;
begin
  try
    if Assigned(GetProcessDEPPolicy) then
    begin
      if GetProcessDEPPolicy(GetCurrentProcess, Flags, Permanent) then
      begin
        if Flags and ProcessDEPEnableFlag = ProcessDEPEnableFlag then
          gProcessDEPEnabled := True
        else
          gProcessDEPEnabled := False;
        Result := True;
      end
      else
      begin
        gProcessDEPEnabled := False;
        Result := False;
      end;
    end
    else
    begin
      gProcessDEPEnabled := False;
      Result := False;
    end;
  except
    gProcessDEPEnabled := False;
    Result := False;
  end;
end;
{ @end $4181B8 }

{ @routine $418250 QuerySystemDEP }
procedure QuerySystemDEP;
begin
  try
    if Assigned(GetSystemDEPPolicy) then
      gSystemDEPPolicy := GetSystemDEPPolicy and $7F
    else
      gSystemDEPPolicy := -1;
  except
    gSystemDEPPolicy := -1;
  end;
end;
{ @end $418250 }

{ @routine $4182AC ApplyProcessDEP }
function ApplyProcessDEP: Boolean;
begin
  try
    if Assigned(SetProcessDEPPolicy) then
      Result := SetProcessDEPPolicy(ProcessDEPFlags)
    else
      Result := False;
  except
    Result := False;
  end;
  QuerySystemDEP;
  QueryProcessDEP;
  gDEPExcepted := CheckStackDEP;
end;
{ @end $4182AC }

// @unit-initialization $418340
// @unit-finalization $418310
initialization
  GetProcessDEPPolicy := GetProcAddress(GetModuleHandle('kernel32.dll'), 'GetProcessDEPPolicy');
  SetProcessDEPPolicy := GetProcAddress(GetModuleHandle('kernel32.dll'), 'SetProcessDEPPolicy');
  GetSystemDEPPolicy := GetProcAddress(GetModuleHandle('kernel32.dll'), 'GetSystemDEPPolicy');
end.
