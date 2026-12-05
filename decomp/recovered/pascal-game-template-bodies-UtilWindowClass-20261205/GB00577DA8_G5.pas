//sym CreateUtilWindow
unit GB00577DA8_G5;
interface
uses Windows;
var
  dep_008FD668: LongWord;          { HInstance }
  { the utility window class of this unit, initialized as Classes.UtilWindowClass is (identifier not evidenced; value,
    type and placement proved by the compile, owner decision Q-DATA9-1; native class name 'OSWUtilWindow'). }
  UtilWindowClass: TWndClass = (
    style: 0;
    lpfnWndProc: @DefWindowProc;
    cbClsExtra: 0;
    cbWndExtra: 0;
    hInstance: 0;
    hIcon: 0;
    hCursor: 0;
    hbrBackground: 0;
    lpszMenuName: nil;
    lpszClassName: 'OSWUtilWindow');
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
  UtilWindowClass.hInstance := dep_008FD668;
  ClassRegistered := dep_004089AC(dep_008FD668, UtilWindowClass.lpszClassName, TempClass);
  if not ClassRegistered then
    dep_00408CCC(UtilWindowClass);
  Result := dep_0040901C(WS_EX_TOOLWINDOW, UtilWindowClass.lpszClassName, '', WS_POPUP, 0, 0, 0, 0, 0, 0,
    dep_008FD668, nil);
end;
end.
