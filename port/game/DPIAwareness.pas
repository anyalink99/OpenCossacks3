unit DPIAwareness;
{$I oc3.inc}

{ Process DPI awareness and monitor DPI queries (native unit DPIAwareness, code 0x607C9C..0x608238): shcore.dll
  and user32.dll entry points are resolved at run time. Ported from this repository's decomp/ recovery and the
  disassembly of decomp/game-g/cossacks.exe. }

interface

uses
  Windows;

function Sub_00607C9C: Boolean;                          { SetProcessDpiAwareness with the requested level }
function Sub_00607D08(ACheckVersion: Boolean): Integer;  { GetProcessDpiAwareness (cached; -1 unknown) }
function Sub_00607E30(B: Boolean): Boolean;              { per-monitor aware? (2) }
function Sub_00607E5C(B: Boolean): Boolean;              { system aware? (1) }
function Sub_00607E84: Boolean;                          { Windows 8.1 or later (GetVersion >= $06030000) }
function Sub_00607EC4: Integer;                          { screen LOGPIXELSY }
function Sub_00607F10(H: HWND): Integer;                 { DPI of the window's monitor }
function Sub_00608080(P: TPoint): Integer;               { DPI of the monitor at a point }

var
  ShcoreLib: HMODULE = 0;              { 0x008FA2EC }
  RequestedAwareness: Integer = -1;    { 0x008FA2F0 }
  CurrentAwareness: Integer = -1;      { 0x008FA2F4 }

implementation

type
  TSetProcessDpiAwareness = function(Value: Integer): HRESULT; stdcall;
  TGetProcessDpiAwareness = function(Process: THandle; out Value: Integer): HRESULT; stdcall;
  TMonitorFromWindow = function(Wnd: HWND; Flags: DWORD): THandle; stdcall;
  TGetDpiForMonitor = function(Monitor: THandle; DpiType: Integer; out DpiX, DpiY: Cardinal): HRESULT; stdcall;
  TMonitorFromPoint = function(Pt: TPoint; Flags: DWORD): THandle; stdcall;

var
  pSetProcessDpiAwareness: TSetProcessDpiAwareness = nil;  { 0x008FA2F8 }
  pGetProcessDpiAwareness: TGetProcessDpiAwareness = nil;  { 0x008FA2FC }
  pMonitorFromWindow: TMonitorFromWindow = nil;            { 0x008FA300 }
  pGetDpiForMonitor: TGetDpiForMonitor = nil;              { 0x008FA304 }
  pMonitorFromPoint: TMonitorFromPoint = nil;              { 0x008FA308 }

function Sub_00607C9C: Boolean;
var
  R: HRESULT;
begin
  Result := False;
  if @pSetProcessDpiAwareness = nil then
    @pSetProcessDpiAwareness := GetProcAddress(ShcoreLib, 'SetProcessDpiAwareness');
  if (@pSetProcessDpiAwareness <> nil) and (RequestedAwareness >= 0) then
  begin
    R := pSetProcessDpiAwareness(RequestedAwareness);
    if (R <> 0) and (R <> HRESULT($80070005)) then
      Result := False
    else
      Result := True;
  end;
end;

function Sub_00607D08(ACheckVersion: Boolean): Integer;
var
  Awareness: Integer;
  Process: THandle;
  Res: HRESULT;
begin
  try
    Result := CurrentAwareness;
    if Result = -1 then
    begin
      Awareness := 3;
      if ShcoreLib = 0 then
        try
          ShcoreLib := LoadLibraryA('shcore.dll');
        except
          ShcoreLib := 0;
        end;
      if ShcoreLib <> 0 then
        if not ACheckVersion or Sub_00607C9C then
        begin
          if @pGetProcessDpiAwareness = nil then
            @pGetProcessDpiAwareness := GetProcAddress(ShcoreLib, 'GetProcessDpiAwareness');
          if @pGetProcessDpiAwareness <> nil then
          begin
            Process := OpenProcess($1F0FFF, False, GetCurrentProcessId);
            if Process > 0 then
            begin
              Res := pGetProcessDpiAwareness(Process, Awareness);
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

function Sub_00607E30(B: Boolean): Boolean;
begin
  if B then
  begin
    RequestedAwareness := 2;
    CurrentAwareness := -1;
  end;
  Result := Sub_00607D08(B) = 2;
end;

function Sub_00607E5C(B: Boolean): Boolean;
begin
  if B then
  begin
    RequestedAwareness := 2;
    CurrentAwareness := -1;
  end;
  Result := Sub_00607D08(B) = 1;
end;

function Sub_00607E84: Boolean;
begin
  try
    Result := GetVersion >= $6030000;
  except
    Result := False;
  end;
end;

function Sub_00607EC4: Integer;
var
  DC: HDC;
begin
  try
    DC := GetDC(0);
    Result := GetDeviceCaps(DC, 90);
    ReleaseDC(0, DC);
  except
    Result := 0;
  end;
end;

function Sub_00607F10(H: HWND): Integer;
var
  DpiX, DpiY: Cardinal;
  Mon: THandle;
begin
  try
    if not Sub_00607E84 then
      Result := Sub_00607EC4
    else
    begin
      if @pMonitorFromWindow = nil then
        @pMonitorFromWindow := GetProcAddress(GetModuleHandleA('user32.dll'), 'MonitorFromWindow');
      if @pMonitorFromWindow <> nil then Mon := pMonitorFromWindow(H, 0)
      else Mon := 0;
      if Mon <> 0 then
      begin
        if ShcoreLib = 0 then
          try
            ShcoreLib := LoadLibraryA('shcore.dll');
          except
            ShcoreLib := 0;
          end;
        if ShcoreLib <> 0 then
        begin
          if @pGetDpiForMonitor = nil then
            @pGetDpiForMonitor := GetProcAddress(ShcoreLib, 'GetDpiForMonitor');
          if (@pGetDpiForMonitor <> nil) and (pGetDpiForMonitor(Mon, 0, DpiX, DpiY) = 0) then Result := DpiY
          else Result := 0;
        end
        else
          Result := 0;
      end
      else
        Result := 0;
    end;
  except
    Result := 0;
  end;
end;

function Sub_00608080(P: TPoint): Integer;
var
  DpiX, DpiY: Cardinal;
  H: HRESULT;
  Mon: THandle;
begin
  try
    if @pMonitorFromPoint = nil then
      @pMonitorFromPoint := GetProcAddress(GetModuleHandleA('user32.dll'), 'MonitorFromPoint');
    if ShcoreLib = 0 then
      try
        ShcoreLib := LoadLibraryA('shcore.dll');
      except
        ShcoreLib := 0;
      end;
    if (@pMonitorFromPoint <> nil) and (ShcoreLib <> 0) then
    begin
      Mon := pMonitorFromPoint(P, 2);
      if @pGetDpiForMonitor = nil then
        @pGetDpiForMonitor := GetProcAddress(ShcoreLib, 'GetDpiForMonitor');
      if @pGetDpiForMonitor <> nil then
        H := pGetDpiForMonitor(Mon, 0, DpiX, DpiY)
      else
        H := -1;
      if H <> 0 then
        Result := 0
      else
        Result := DpiX;
    end
    else
      Result := 0;
  except
    Result := 0;
  end;
end;

initialization

finalization
  if ShcoreLib <> 0 then
  begin
    FreeLibrary(ShcoreLib);
    ShcoreLib := 0;
    @pSetProcessDpiAwareness := nil;
    @pGetProcessDpiAwareness := nil;
  end;
end.
