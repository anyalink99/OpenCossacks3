unit XMonitorApi;

interface

uses Windows, Types;

type
  TMonitorFromWindow = function(Window: HWND; Flags: Cardinal): THandle; stdcall;
  TMonitorFromPoint = function(Point: TPoint; Flags: Cardinal): THandle; stdcall;
  TGetDpiForMonitor = function(Monitor: THandle; DpiType: Integer; var DpiX, DpiY: Cardinal): Longint; stdcall;
  TSetProcessDpiAwareness = function(Value: Integer): Longint; stdcall;
  TGetProcessDpiAwareness = function(Process: THandle; var Value: Integer): Longint; stdcall;

function IsWindows81OrLater: Boolean; // @addr $607E84
function PrimaryMonitorDpi: Integer; // @addr $607EC4
function WindowMonitorDpi(Window: HWND): Integer; // @addr $607F10
function MonitorDpiAtPoint(Point: TPoint): Integer; // @addr $608080

function QueryProcessDpiAwareness(Apply: Boolean): Integer; // @addr $607D08

function IsPerMonitorDpiAware(Apply: Boolean): Boolean; // @addr $607E30

function IsSystemDpiAware(Apply: Boolean): Boolean; // @addr $607E5C

implementation

var
  ShcoreModule: HMODULE = 0; // @addr $8FA2EC
  RequestedDpiAwareness: Integer = -1; // @addr $8FA2F0
  CachedDpiAwareness: Integer = -1; // @addr $8FA2F4
  SetProcessDpiAwareness: TSetProcessDpiAwareness = nil; // @addr $8FA2F8
  GetProcessDpiAwareness: TGetProcessDpiAwareness = nil; // @addr $8FA2FC
  ResolveWindowMonitor: TMonitorFromWindow = nil; // @addr $8FA300
  ReadMonitorDpi: TGetDpiForMonitor = nil; // @addr $8FA304
  ResolvePointMonitor: TMonitorFromPoint = nil; // @addr $8FA308

{ @routine $607D08 QueryProcessDpiAwareness }
function QueryProcessDpiAwareness(Apply: Boolean): Integer;
var
  Process: THandle;
  Status: DWORD;
  Awareness: Integer;
  ProcessId: DWORD;

  // @nested $607C9C ManifestOverride
  function ManifestOverride: Boolean; // @addr $607C9C
  var
    Status: Longint;
  begin
    Result := False;
    if not Assigned(SetProcessDpiAwareness) then
      SetProcessDpiAwareness := GetProcAddress(ShcoreModule, 'SetProcessDpiAwareness');
    if Assigned(SetProcessDpiAwareness) and (RequestedDpiAwareness >= 0) then
    begin
      Status := SetProcessDpiAwareness(RequestedDpiAwareness);
      if (Status <> 0) and (Status <> Longint($80070005)) then
        Result := False
      else
        Result := True;
    end;
  end;

begin
  try
    Result := CachedDpiAwareness;
    if Result = -1 then
    begin
      Awareness := 3;
      if ShcoreModule = 0 then
        try
          ShcoreModule := LoadLibrary('shcore.dll');
        except
          ShcoreModule := 0;
        end;
      if (ShcoreModule <> 0) and (not Apply or ManifestOverride) then
      begin
        if not Assigned(GetProcessDpiAwareness) then
          GetProcessDpiAwareness := GetProcAddress(ShcoreModule, 'GetProcessDpiAwareness');
        if Assigned(GetProcessDpiAwareness) then
        begin
          ProcessId := GetCurrentProcessId;
          Process := OpenProcess(PROCESS_ALL_ACCESS, False, ProcessId);
          if Process > 0 then
          begin
            Status := GetProcessDpiAwareness(Process, Awareness);
            if Status = 0 then Result := Awareness;
          end;
        end;
      end;
    end;
  except
    Result := -1;
  end;
end;
{ @end $607D08 }

{ @routine $607E30 IsPerMonitorDpiAware }
function IsPerMonitorDpiAware(Apply: Boolean): Boolean;
begin
  if Apply then
  begin
    RequestedDpiAwareness := 2;
    CachedDpiAwareness := -1;
  end;
  Result := QueryProcessDpiAwareness(Apply) = 2;
end;
{ @end $607E30 }

{ @routine $607E5C IsSystemDpiAware }
function IsSystemDpiAware(Apply: Boolean): Boolean;
begin
  if Apply then
  begin
    RequestedDpiAwareness := 2;
    CachedDpiAwareness := -1;
  end;
  Result := QueryProcessDpiAwareness(Apply) = 1;
end;
{ @end $607E5C }

{ @routine $607E84 IsWindows81OrLater }
function IsWindows81OrLater: Boolean;
begin
  try
    Result := Windows.GetVersion >= $06030000;
  except
    Result := False;
  end;
end;
{ @end $607E84 }

{ @routine $607EC4 PrimaryMonitorDpi }
function PrimaryMonitorDpi: Integer;
var
  DC: Windows.HDC;
begin
  try
    DC := Windows.GetDC(0);
    Result := Windows.GetDeviceCaps(DC, LOGPIXELSY);
    Windows.ReleaseDC(0, DC);
  except
    Result := 0;
  end;
end;
{ @end $607EC4 }

{ @routine $607F10 WindowMonitorDpi }
function WindowMonitorDpi(Window: HWND): Integer;
var
  DpiX, DpiY: Cardinal;
  Monitor: THandle;
begin
  try
    if not IsWindows81OrLater then Result := PrimaryMonitorDpi
    else
    begin
      if not Assigned(ResolveWindowMonitor) then
        ResolveWindowMonitor := GetProcAddress(GetModuleHandle('user32.dll'), 'MonitorFromWindow');
      if Assigned(ResolveWindowMonitor) then Monitor := ResolveWindowMonitor(Window, 0)
      else Monitor := 0;
      if Monitor <> 0 then
      begin
        if ShcoreModule = 0 then
          try
            ShcoreModule := LoadLibrary('shcore.dll');
          except
            ShcoreModule := 0;
          end;
        if ShcoreModule <> 0 then
        begin
          if not Assigned(ReadMonitorDpi) then
            ReadMonitorDpi := GetProcAddress(ShcoreModule, 'GetDpiForMonitor');
          if Assigned(ReadMonitorDpi) and (ReadMonitorDpi(Monitor, 0, DpiX, DpiY) = 0) then Result := DpiY
          else Result := 0;
        end
        else Result := 0;
      end
      else Result := 0;
    end;
  except
    Result := 0;
  end;
end;
{ @end $607F10 }

{ @routine $608080 MonitorDpiAtPoint }
function MonitorDpiAtPoint(Point: TPoint): Integer;
var
  Monitor: THandle;
  DpiX, DpiY: Cardinal;
  Flags: Cardinal;
  Status: Longint;
begin
  try
    if not Assigned(ResolvePointMonitor) then
      ResolvePointMonitor := GetProcAddress(GetModuleHandle('user32.dll'), 'MonitorFromPoint');
    if ShcoreModule = 0 then
      try
        ShcoreModule := LoadLibrary('shcore.dll');
      except
        ShcoreModule := 0;
      end;
    if Assigned(ResolvePointMonitor) and (ShcoreModule <> 0) then
    begin
      Flags := 2;
      Monitor := ResolvePointMonitor(Point, Flags);
      if not Assigned(ReadMonitorDpi) then
        ReadMonitorDpi := GetProcAddress(ShcoreModule, 'GetDpiForMonitor');
      if Assigned(ReadMonitorDpi) then Status := ReadMonitorDpi(Monitor, 0, DpiX, DpiY)
      else Status := -1;
      if Status <> 0 then Result := 0 else Result := DpiX;
    end
    else Result := 0;
  except
    Result := 0;
  end;
end;
{ @end $608080 }

// @unit-initialization $608230
// @unit-finalization $6081D4
initialization
finalization
  if ShcoreModule <> 0 then
  begin
    FreeLibrary(ShcoreModule);
    ShcoreModule := 0;
    SetProcessDpiAwareness := nil;
    GetProcessDpiAwareness := nil;
  end;
end.
