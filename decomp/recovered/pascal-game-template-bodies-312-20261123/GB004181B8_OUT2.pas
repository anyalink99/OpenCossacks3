unit GB004181B8_OUT2;

interface

uses Windows;

type
  TGetProcessDEPPolicy = function(hProcess: THandle; var Flags: DWORD;
    var Permanent: BOOL): BOOL; stdcall;

var
  dep_008FFC44: TGetProcessDEPPolicy;   { kernel32.GetProcessDEPPolicy, nil before Vista SP1 }
  dep_008FFC54: Boolean;                { DEP is enabled for this process }
  dep_008F2FB0: DWORD;                  { PROCESS_DEP_ENABLE }

function dep_00408234: THandle; stdcall;  { Windows.GetCurrentProcess }
function QueryProcessDEP: Boolean;

implementation

function dep_00408234: THandle; stdcall;
begin
  Result := 0;
end;

{ FastCode system support (_Unit30): asks Windows whether DEP is enabled for
  the current process and records the answer; False when the API is missing
  or fails. }
function QueryProcessDEP: Boolean;
var
  Flags: DWORD;
  Permanent: BOOL;
begin
  try
    if Assigned(dep_008FFC44) then
    begin
      if dep_008FFC44(dep_00408234, Flags, Permanent) then
      begin
        if Flags and dep_008F2FB0 = dep_008F2FB0 then
          dep_008FFC54 := True
        else
          dep_008FFC54 := False;
        Result := True;
      end
      else
      begin
        dep_008FFC54 := False;
        Result := False;
      end;
    end
    else
    begin
      dep_008FFC54 := False;
      Result := False;
    end;
  except
    dep_008FFC54 := False;
    Result := False;
  end;
end;

end.
