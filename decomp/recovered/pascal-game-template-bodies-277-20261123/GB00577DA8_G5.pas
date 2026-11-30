//sym CreateUtilWindow
unit GB00577DA8_G5;
interface
uses Windows;
var
  dep_008FD668: LongWord;          { HInstance }
  dep_008F6FCC: TWndClass;         { the utility window class of this unit }
function dep_004089AC(hInstance: HINST; lpClassName: PChar; var lpWndClass: TWndClass): BOOL; stdcall;  { GetClassInfoA }
function dep_00408CCC(const lpWndClass: TWndClass): ATOM; stdcall;                                         { RegisterClassA }
function dep_0040901C(dwExStyle: DWORD; lpClassName: PChar; lpWindowName: PChar; dwStyle: DWORD;
  X, Y, nWidth, nHeight: Integer; hWndParent: HWND; hMenu: HMENU; hInstance: HINST; lpParam: Pointer): HWND;  { Windows.CreateWindowEx }
function CreateUtilWindow: HWND;
implementation
function dep_004089AC(hInstance: HINST; lpClassName: PChar; var lpWndClass: TWndClass): BOOL; stdcall; begin Result := False; end;
function dep_00408CCC(const lpWndClass: TWndClass): ATOM; stdcall; begin Result := 0; end;
function dep_0040901C(dwExStyle: DWORD; lpClassName: PChar; lpWindowName: PChar; dwStyle: DWORD;
  X, Y, nWidth, nHeight: Integer; hWndParent: HWND; hMenu: HMENU; hInstance: HINST; lpParam: Pointer): HWND; begin Result := 0; end;
{ A hidden tool window of the unit's own class (registered on first use), as Classes.AllocateHWnd does. }
function CreateUtilWindow: HWND;
var
  TempClass: TWndClass;
  ClassRegistered: Boolean;
begin
  dep_008F6FCC.hInstance := dep_008FD668;
  ClassRegistered := dep_004089AC(dep_008FD668, dep_008F6FCC.lpszClassName, TempClass);
  if not ClassRegistered then
    dep_00408CCC(dep_008F6FCC);
  Result := dep_0040901C(WS_EX_TOOLWINDOW, dep_008F6FCC.lpszClassName, '', WS_POPUP, 0, 0, 0, 0, 0, 0,
    dep_008FD668, nil);
end;
end.
