unit D7IniChange;
{ What the VCL's TApplication does with WM_WININICHANGE (Forms 0x47B934, called by TApplication.WndProc 0x47BA80):
  with UpdateFormatSettings (on by default) it sets the thread locale to the user's default locale
  (SetThreadLocale(LOCALE_USER_DEFAULT)) and reads the format settings again (SysUtils.GetFormatSettings
  0x41208C). So in the original a change of the regional settings of Windows while the game runs replaces the
  game's own DecimalSeparator (',', OSWApplicationFileIO) with the user's. The LCL does not do this; the port
  subclasses the window of the application (the one the VCL's handler belongs to) and does the same. }
{$I oc3.inc}
interface

uses
  Windows;

var
  { TApplication.UpdateFormatSettings (+$59) }
  UpdateFormatSettings: Boolean = True;

{ the VCL's handling of WM_WININICHANGE: the user's locale and its format settings }
procedure IniChanged;
{ Wnd (the window of the application) handles WM_WININICHANGE as the VCL's; once per window }
procedure HookIniChange(Wnd: HWND);
procedure UnhookIniChange;

implementation

uses
  SysUtils;

var
  HookedWnd: HWND = 0;
  OldProc: LONG_PTR = 0;

procedure IniChanged;
begin
  if UpdateFormatSettings then
  begin
    SetThreadLocale(LOCALE_USER_DEFAULT);
    GetFormatSettings;
  end;
end;

function IniChangeWndProc(Wnd: HWND; Msg: UINT; WP: WPARAM; LP: LPARAM): LRESULT; stdcall;
begin
  if Msg = WM_WININICHANGE then
    IniChanged;
  Result := CallWindowProc(WNDPROC(OldProc), Wnd, Msg, WP, LP);
end;

procedure HookIniChange(Wnd: HWND);
begin
  if (Wnd = 0) or (HookedWnd <> 0) then
    Exit;
  OldProc := SetWindowLongPtr(Wnd, GWL_WNDPROC, LONG_PTR(@IniChangeWndProc));
  if OldProc <> 0 then
    HookedWnd := Wnd;
end;

procedure UnhookIniChange;
begin
  if HookedWnd = 0 then
    Exit;
  if IsWindow(HookedWnd) then
    SetWindowLongPtr(HookedWnd, GWL_WNDPROC, OldProc);
  HookedWnd := 0;
  OldProc := 0;
end;

end.
