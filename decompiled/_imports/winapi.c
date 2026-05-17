// =============================================================== //
// Bucket: _imports/winapi
// Functions: 752
// =============================================================== //
//
// Table of contents:
//   ActivateKeyboardLayout                                       @ 0040879c  body=6, callers=2
//   AddFontResourceA                                             @ 004084ac  body=6, callers=1
//   AdjustWindowRectEx                                           @ 004087a4  body=6, callers=0
//   BeginPaint                                                   @ 004087b4  body=6, callers=3
//   BitBlt                                                       @ 004084b4  body=6, callers=5
//   BringWindowToTop                                             @ 004087bc  body=6, callers=0
//   CLSIDFromProgID                                              @ 00421ba0  body=6, callers=1
//   CallNextHookEx                                               @ 004087c4  body=6, callers=4
//   CallNtPowerInformation                                       @ 006079b8  body=6, callers=1
//   CallWindowProcA                                              @ 004087cc  body=6, callers=7
//   CallWindowProcA                                              @ 004087cc  body=6, callers=7
//   CallWindowProcW                                              @ 004087dc  body=6, callers=1
//   ChangeDisplaySettingsA                                       @ 004087e4  body=6, callers=3
//   CharLowerA                                                   @ 004087ac  body=6, callers=1
//   CharLowerA                                                   @ 004087ac  body=6, callers=1
//   CharLowerBuffA                                               @ 004087f4  body=6, callers=2
//   CharNextA                                                    @ 00401348  body=6, callers=2
//   CharNextA                                                    @ 00401348  body=6, callers=2
//   CharToOemA                                                   @ 00408804  body=6, callers=1
//   CharUpperA                                                   @ 0040880c  body=6, callers=0
//   CharUpperBuffA                                               @ 00408814  body=6, callers=1
//   CharUpperBuffA                                               @ 00408814  body=6, callers=1
//   CharUpperBuffW                                               @ 00408824  body=6, callers=1
//   CheckMenuItem                                                @ 0040882c  body=6, callers=1
//   ChoosePixelFormat                                            @ 004084bc  body=6, callers=0
//   ClientToScreen                                               @ 0040883c  body=6, callers=2
//   ClipCursor                                                   @ 00408844  body=6, callers=1
//   CloseClipboard                                               @ 0040884c  body=6, callers=1
//   CloseHandle                                                  @ 004012e8  body=6, callers=2
//   CloseHandle                                                  @ 004012e8  body=6, callers=2
//   CoCreateInstance                                             @ 00421b88  body=6, callers=3
//   CoInitialize                                                 @ 00421b78  body=6, callers=2
//   CoTaskMemAlloc                                               @ 00421ba8  body=6, callers=0
//   CoTaskMemFree                                                @ 00421bb0  body=6, callers=2
//   CoUninitialize                                               @ 00421b80  body=6, callers=3
//   CombineRgn                                                   @ 004084c4  body=6, callers=2
//   CompareStringA                                               @ 0040810c  body=6, callers=4
//   CompareStringA                                               @ 0040810c  body=6, callers=4
//   CompareStringW                                               @ 0040811c  body=6, callers=2
//   CopyEnhMetaFileA                                             @ 004084cc  body=6, callers=3
//   CreateBrushIndirect                                          @ 004084dc  body=6, callers=1
//   CreateCaret                                                  @ 00408854  body=6, callers=1
//   CreateCompatibleBitmap                                       @ 004084e4  body=6, callers=6
//   CreateCompatibleDC                                           @ 004084ec  body=6, callers=14
//   CreateDIBSection                                             @ 004084f4  body=6, callers=2
//   CreateDIBitmap                                               @ 004084fc  body=6, callers=2
//   CreateDirectoryA                                             @ 00408124  body=6, callers=1
//   CreateEventA                                                 @ 0040812c  body=6, callers=5
//   CreateFileA                                                  @ 004012f0  body=6, callers=1
//   CreateFileA                                                  @ 004012f0  body=6, callers=1
//   CreateFileA                                                  @ 004012f0  body=6, callers=1
//   CreateFileW                                                  @ 00408144  body=6, callers=1
//   CreateFontIndirectA                                          @ 00408504  body=6, callers=3
//   CreateHalftonePalette                                        @ 0040850c  body=6, callers=2
//   CreateIcon                                                   @ 0040885c  body=6, callers=0
//   CreateIconIndirect                                           @ 00408864  body=6, callers=1
//   CreateMenu                                                   @ 0040886c  body=6, callers=1
//   CreatePalette                                                @ 00408514  body=6, callers=4
//   CreatePenIndirect                                            @ 0040851c  body=6, callers=1
//   CreatePopupMenu                                              @ 00408874  body=6, callers=1
//   CreateRectRgn                                                @ 00408524  body=6, callers=2
//   CreateSolidBrush                                             @ 0040852c  body=6, callers=1
//   CreateThread                                                 @ 00401350  body=6, callers=1
//   CreateThread                                                 @ 00401350  body=6, callers=1
//   CreateWindowExA                                              @ 0040900c  body=6, callers=2
//   CreateWindowExW                                              @ 00409014  body=6, callers=1
//   DefFrameProcA                                                @ 0040887c  body=6, callers=0
//   DefWindowProcA                                               @ 0040888c  body=6, callers=6
//   DefWindowProcW                                               @ 00408894  body=6, callers=1
//   DeleteCriticalSection                                        @ 004014bc  body=6, callers=1
//   DeleteCriticalSection                                        @ 004014bc  body=6, callers=1
//   DeleteDC                                                     @ 00408534  body=6, callers=13
//   DeleteEnhMetaFile                                            @ 0040853c  body=6, callers=1
//   DeleteFileA                                                  @ 00408184  body=6, callers=1
//   DeleteMenu                                                   @ 0040889c  body=6, callers=3
//   DeleteObject                                                 @ 00408544  body=6, callers=16
//   DescribePixelFormat                                          @ 0040854c  body=6, callers=1
//   DestroyCaret                                                 @ 004088a4  body=6, callers=1
//   DestroyCursor                                                @ 004088ac  body=6, callers=3
//   DestroyMenu                                                  @ 004088bc  body=6, callers=1
//   DestroyWindow                                                @ 004088c4  body=6, callers=2
//   Direct3DCreate9                                              @ 008d1564  body=6, callers=1
//   DispatchMessageA                                             @ 004088cc  body=6, callers=2
//   DispatchMessageW                                             @ 004088d4  body=6, callers=1
//   DragAcceptFiles                                              @ 0043dc14  body=6, callers=1
//   DragFinish                                                   @ 0043dc1c  body=6, callers=0
//   DragQueryFileA                                               @ 0043dc24  body=6, callers=0
//   DragQueryPoint                                               @ 0043dc2c  body=6, callers=0
//   DrawEdge                                                     @ 004088dc  body=6, callers=9
//   DrawFocusRect                                                @ 004088e4  body=6, callers=4
//   DrawFrameControl                                             @ 004088ec  body=6, callers=2
//   DrawIcon                                                     @ 004088f4  body=6, callers=1
//   DrawIconEx                                                   @ 004088fc  body=6, callers=0
//   DrawMenuBar                                                  @ 00408904  body=6, callers=5
//   DrawTextA                                                    @ 0040890c  body=6, callers=8
//   DrawTextA                                                    @ 0040890c  body=6, callers=8
//   DrawTextW                                                    @ 0040891c  body=6, callers=1
//   EmptyClipboard                                               @ 00408924  body=6, callers=2
//   EnableMenuItem                                               @ 0040892c  body=6, callers=2
//   EnableScrollBar                                              @ 00408934  body=6, callers=1
//   EnableWindow                                                 @ 0040893c  body=6, callers=2
//   EndPaint                                                     @ 00408944  body=6, callers=3
//   EnterCriticalSection                                         @ 004014ac  body=6, callers=6
//   EnterCriticalSection                                         @ 004014ac  body=6, callers=6
//   EnumCalendarInfoA                                            @ 00408194  body=6, callers=1
//   EnumClipboardFormats                                         @ 0040894c  body=6, callers=1
//   EnumThreadWindows                                            @ 0040895c  body=6, callers=5
//   EnumWindows                                                  @ 00408964  body=6, callers=2
//   EqualRect                                                    @ 0040896c  body=6, callers=1
//   ExcludeClipRect                                              @ 00408554  body=6, callers=6
//   ExitProcess                                                  @ 00401360  body=6, callers=1
//   ExitThread                                                   @ 00401358  body=6, callers=1
//   ExtCreatePen                                                 @ 0040855c  body=6, callers=1
//   ExtFloodFill                                                 @ 00408564  body=6, callers=1
//   ExtTextOutA                                                  @ 0040856c  body=6, callers=2
//   ExtTextOutW                                                  @ 00408574  body=6, callers=1
//   FileTimeToDosDateTime                                        @ 0040819c  body=6, callers=2
//   FileTimeToLocalFileTime                                      @ 004081a4  body=6, callers=2
//   FillRect                                                     @ 00408974  body=6, callers=6
//   FindClose                                                    @ 00401370  body=6, callers=1
//   FindClose                                                    @ 00401370  body=6, callers=1
//   FindFirstFileA                                               @ 00401378  body=6, callers=1
//   FindFirstFileA                                               @ 00401378  body=6, callers=1
//   FindNextFileA                                                @ 004081bc  body=6, callers=2
//   FindResourceA                                                @ 004081c4  body=6, callers=3
//   FindWindowA                                                  @ 0040897c  body=6, callers=2
//   FlushInstructionCache                                        @ 004081cc  body=6, callers=5
//   FormatMessageA                                               @ 004081d4  body=6, callers=2
//   FormatMessageA                                               @ 004081d4  body=6, callers=2
//   FormatMessageW                                               @ 004081e4  body=6, callers=1
//   FrameRect                                                    @ 00408984  body=6, callers=2
//   FreeResource                                                 @ 0040820c  body=6, callers=0
//   GdiFlush                                                     @ 0040857c  body=6, callers=1
//   GetACP                                                       @ 00408214  body=6, callers=3
//   GetActiveObject                                              @ 00421bc0  body=6, callers=0
//   GetActiveWindow                                              @ 0040898c  body=6, callers=3
//   GetAsyncKeyState                                             @ 00408994  body=6, callers=0
//   GetBitmapBits                                                @ 00408584  body=6, callers=0
//   GetBrushOrgEx                                                @ 0040858c  body=6, callers=0
//   GetCPInfo                                                    @ 0040821c  body=6, callers=1
//   GetCapture                                                   @ 0040899c  body=6, callers=11
//   GetCharABCWidthsA                                            @ 00408594  body=6, callers=1
//   GetCharWidthA                                                @ 0040859c  body=6, callers=1
//   GetClassInfoA                                                @ 004089ac  body=6, callers=5
//   GetClassInfoW                                                @ 004089b4  body=6, callers=2
//   GetClassNameA                                                @ 004089bc  body=6, callers=0
//   GetClassNameW                                                @ 004089c4  body=6, callers=1
//   GetClientRect                                                @ 004089cc  body=6, callers=5
//   GetClipBox                                                   @ 004085a4  body=6, callers=1
//   GetClipboardData                                             @ 004089d4  body=6, callers=4
//   GetCommandLineA                                              @ 00401388  body=6, callers=2
//   GetComputerNameA                                             @ 00408224  body=6, callers=1
//   GetConsoleScreenBufferInfo                                   @ 0040822c  body=6, callers=1
//   GetCurrentPositionEx                                         @ 004085ac  body=6, callers=1
//   GetCurrentProcess                                            @ 00408234  body=6, callers=6
//   GetCurrentProcessId                                          @ 0040823c  body=6, callers=6
//   GetCurrentThreadId                                           @ 00401440  body=6, callers=0
//   GetCurrentThreadId                                           @ 00401440  body=6, callers=0
//   GetCursor                                                    @ 004089dc  body=6, callers=2
//   GetCursorPos                                                 @ 004089e4  body=6, callers=15
//   GetDC                                                        @ 004089ec  body=6, callers=28
//   GetDCEx                                                      @ 004089f4  body=6, callers=2
//   GetDCOrgEx                                                   @ 004085b4  body=6, callers=0
//   GetDIBColorTable                                             @ 004085bc  body=6, callers=3
//   GetDIBits                                                    @ 004085c4  body=6, callers=2
//   GetDateFormatA                                               @ 0040824c  body=6, callers=2
//   GetDesktopWindow                                             @ 004089fc  body=6, callers=3
//   GetDeviceCaps                                                @ 004085cc  body=6, callers=11
//   GetDiskFreeSpaceA                                            @ 00408254  body=6, callers=0
//   GetDlgItem                                                   @ 00408a04  body=6, callers=1
//   GetDoubleClickTime                                           @ 00408a0c  body=6, callers=0
//   GetEnhMetaFileBits                                           @ 004085d4  body=6, callers=1
//   GetEnhMetaFileHeader                                         @ 004085dc  body=6, callers=2
//   GetEnhMetaFilePaletteEntries                                 @ 004085e4  body=6, callers=0
//   GetExitCodeThread                                            @ 0040825c  body=6, callers=1
//   GetFileAttributesA                                           @ 00408264  body=6, callers=2
//   GetFileSize                                                  @ 00401300  body=6, callers=1
//   GetFileSize                                                  @ 00401300  body=6, callers=1
//   GetFileType                                                  @ 004012f8  body=6, callers=1
//   GetFileVersionInfoA                                          @ 00408494  body=6, callers=2
//   GetFileVersionInfoSizeA                                      @ 0040849c  body=6, callers=2
//   GetFocus                                                     @ 00408a14  body=6, callers=6
//   GetFontLanguageInfo                                          @ 004085ec  body=6, callers=1
//   GetForegroundWindow                                          @ 00408a1c  body=6, callers=1
//   GetFullPathNameA                                             @ 00408274  body=6, callers=1
//   GetFullPathNameA                                             @ 00408274  body=6, callers=1
//   GetFullPathNameW                                             @ 00408284  body=6, callers=1
//   GetGlyphOutlineA                                             @ 004085f4  body=6, callers=1
//   GetGlyphOutlineW                                             @ 004085fc  body=6, callers=2
//   GetIconInfo                                                  @ 00408a24  body=6, callers=2
//   GetKeyNameTextA                                              @ 00408a2c  body=6, callers=1
//   GetKeyNameTextW                                              @ 00408a34  body=6, callers=1
//   GetKeyState                                                  @ 00408a3c  body=6, callers=7
//   GetKeyboardLayout                                            @ 00408a44  body=6, callers=4
//   GetKeyboardLayoutList                                        @ 00408a4c  body=6, callers=1
//   GetKeyboardState                                             @ 00408a54  body=6, callers=3
//   GetKeyboardType                                              @ 004043a8  body=6, callers=1
//   GetLastActivePopup                                           @ 00408a5c  body=6, callers=2
//   GetLastError                                                 @ 00401390  body=6, callers=2
//   GetLastError                                                 @ 00401390  body=6, callers=2
//   GetLocalTime                                                 @ 00408294  body=6, callers=4
//   GetLocaleInfoA                                               @ 00401398  body=6, callers=2
//   GetLocaleInfoA                                               @ 00401398  body=6, callers=2
//   GetMenu                                                      @ 00408a64  body=6, callers=2
//   GetMenuItemCount                                             @ 00408a6c  body=6, callers=3
//   GetMenuItemID                                                @ 00408a74  body=6, callers=2
//   GetMenuItemInfoA                                             @ 00408a7c  body=6, callers=1
//   GetMenuItemInfoW                                             @ 00408a84  body=6, callers=2
//   GetMenuState                                                 @ 00408a8c  body=6, callers=4
//   GetMenuStringA                                               @ 00408a94  body=6, callers=1
//   GetMenuStringW                                               @ 00408a9c  body=6, callers=1
//   GetMessageTime                                               @ 00408aac  body=6, callers=0
//   GetModuleFileNameA                                           @ 004013a0  body=6, callers=3
//   GetModuleFileNameA                                           @ 004013a0  body=6, callers=3
//   GetModuleFileNameA                                           @ 004013a0  body=6, callers=3
//   GetModuleHandleA                                             @ 004013a8  body=6, callers=1
//   GetModuleHandleA                                             @ 004013a8  body=6, callers=1
//   GetModuleHandleA                                             @ 004013a8  body=6, callers=1
//   GetObjectA                                                   @ 00408604  body=6, callers=13
//   GetObjectType                                                @ 0040860c  body=6, callers=0
//   GetPaletteEntries                                            @ 00408614  body=6, callers=4
//   GetParent                                                    @ 00408abc  body=6, callers=7
//   GetPixel                                                     @ 0040861c  body=6, callers=1
//   GetPixelFormat                                               @ 00408624  body=6, callers=1
//   GetPropA                                                     @ 00408ac4  body=6, callers=3
//   GetRgnBox                                                    @ 0040862c  body=6, callers=1
//   GetScrollInfo                                                @ 00408acc  body=6, callers=0
//   GetScrollPos                                                 @ 00408ad4  body=6, callers=2
//   GetScrollRange                                               @ 00408adc  body=6, callers=1
//   GetStartupInfoA                                              @ 004013b8  body=6, callers=1
//   GetStdHandle                                                 @ 00401308  body=6, callers=2
//   GetStdHandle                                                 @ 00401308  body=6, callers=2
//   GetStockObject                                               @ 00408634  body=6, callers=2
//   GetStringTypeExA                                             @ 004082cc  body=6, callers=2
//   GetSubMenu                                                   @ 00408ae4  body=6, callers=5
//   GetSysColor                                                  @ 00408aec  body=6, callers=2
//   GetSysColorBrush                                             @ 00408af4  body=6, callers=1
//   GetSystemInfo                                                @ 004082d4  body=6, callers=1
//   GetSystemMenu                                                @ 00408afc  body=6, callers=3
//   GetSystemMetrics                                             @ 00408b04  body=6, callers=9
//   GetSystemPaletteEntries                                      @ 0040863c  body=6, callers=1
//   GetTempPathA                                                 @ 004082dc  body=6, callers=1
//   GetTextExtentPoint32A                                        @ 00408644  body=6, callers=3
//   GetTextExtentPoint32W                                        @ 0040864c  body=6, callers=1
//   GetTextExtentPointA                                          @ 00408654  body=6, callers=1
//   GetTextMetricsA                                              @ 0040865c  body=6, callers=2
//   GetThreadLocale                                              @ 004013c0  body=6, callers=1
//   GetThreadLocale                                              @ 004013c0  body=6, callers=1
//   GetThreadPriority                                            @ 004082ec  body=6, callers=1
//   GetTickCount                                                 @ 00401458  body=6, callers=1
//   GetTickCount                                                 @ 00401458  body=6, callers=1
//   GetTopWindow                                                 @ 00408b0c  body=6, callers=1
//   GetVersion                                                   @ 00401448  body=6, callers=0
//   GetVersion                                                   @ 00401448  body=6, callers=0
//   GetVersionExA                                                @ 00408304  body=6, callers=1
//   GetWinMetaFileBits                                           @ 00408664  body=6, callers=1
//   GetWindow                                                    @ 00408ab4  body=6, callers=1
//   GetWindow                                                    @ 00408ab4  body=6, callers=1
//   GetWindowDC                                                  @ 00408b1c  body=6, callers=4
//   GetWindowLongA                                               @ 00408b24  body=6, callers=31
//   GetWindowLongW                                               @ 00408b2c  body=6, callers=2
//   GetWindowOrgEx                                               @ 0040866c  body=6, callers=3
//   GetWindowPlacement                                           @ 00408b34  body=6, callers=2
//   GetWindowRect                                                @ 00408b3c  body=6, callers=14
//   GetWindowTextA                                               @ 00408b44  body=6, callers=1
//   GetWindowTextLengthW                                         @ 00408b54  body=6, callers=1
//   GetWindowTextW                                               @ 00408b4c  body=6, callers=1
//   GetWindowThreadProcessId                                     @ 00408b5c  body=6, callers=2
//   GetWindowThreadProcessId                                     @ 00408b5c  body=6, callers=2
//   GlobalAddAtomA                                               @ 0040830c  body=6, callers=3
//   GlobalAlloc                                                  @ 00408314  body=6, callers=4
//   GlobalDeleteAtom                                             @ 0040831c  body=6, callers=1
//   GlobalFindAtomA                                              @ 00408324  body=6, callers=2
//   GlobalFree                                                   @ 0040832c  body=6, callers=1
//   GlobalHandle                                                 @ 0040833c  body=6, callers=2
//   GlobalLock                                                   @ 00408334  body=6, callers=7
//   GlobalMemoryStatus                                           @ 00408344  body=6, callers=1
//   GlobalReAlloc                                                @ 0040834c  body=6, callers=1
//   GlobalUnlock                                                 @ 00408354  body=6, callers=7
//   HideCaret                                                    @ 00408b6c  body=6, callers=1
//   HttpQueryInfoA                                               @ 0043dcb4  body=6, callers=1
//   ImageList_Add                                                @ 0043aa74  body=6, callers=2
//   ImageList_BeginDrag                                          @ 0043aac4  body=6, callers=1
//   ImageList_Create                                             @ 0043aa5c  body=6, callers=2
//   ImageList_Destroy                                            @ 0043aa64  body=6, callers=2
//   ImageList_DragEnter                                          @ 0043aad4  body=6, callers=1
//   ImageList_DragLeave                                          @ 0043aadc  body=6, callers=1
//   ImageList_DragMove                                           @ 0043aae4  body=6, callers=1
//   ImageList_DragShowNolock                                     @ 0043aaf4  body=6, callers=2
//   ImageList_Draw                                               @ 0043aaa4  body=6, callers=3
//   ImageList_DrawEx                                             @ 0043aab4  body=6, callers=3
//   ImageList_EndDrag                                            @ 0043aacc  body=6, callers=1
//   ImageList_GetBkColor                                         @ 0043aa8c  body=6, callers=1
//   ImageList_GetDragImage                                       @ 0043aafc  body=6, callers=1
//   ImageList_GetIconSize                                        @ 0043ab14  body=6, callers=1
//   ImageList_GetImageCount                                      @ 0043aa6c  body=6, callers=2
//   ImageList_Read                                               @ 0043ab04  body=6, callers=1
//   ImageList_Remove                                             @ 0043aabc  body=6, callers=1
//   ImageList_Replace                                            @ 0043aaac  body=6, callers=1
//   ImageList_ReplaceIcon                                        @ 0043aa7c  body=6, callers=1
//   ImageList_SetBkColor                                         @ 0043aa84  body=6, callers=1
//   ImageList_SetDragCursorImage                                 @ 0043aaec  body=6, callers=1
//   ImageList_SetIconSize                                        @ 0043ab1c  body=6, callers=0
//   ImageList_Write                                              @ 0043ab0c  body=6, callers=0
//   ImmGetCompositionStringA                                     @ 0043af78  body=6, callers=1
//   ImmGetContext                                                @ 0043af68  body=6, callers=3
//   ImmReleaseContext                                            @ 0043af70  body=6, callers=1
//   ImmSetCompositionFontA                                       @ 0043af80  body=6, callers=1
//   ImmSetCompositionWindow                                      @ 0043af88  body=6, callers=1
//   InflateRect                                                  @ 00408b74  body=6, callers=8
//   InitCommonControls                                           @ 0043a9c0  body=6, callers=1
//   InitializeCriticalSection                                    @ 004014a4  body=6, callers=1
//   InitializeCriticalSection                                    @ 004014a4  body=6, callers=1
//   InsertMenuA                                                  @ 00408b7c  body=6, callers=1
//   InsertMenuItemA                                              @ 00408b84  body=6, callers=1
//   InterlockedDecrement                                         @ 00401438  body=6, callers=1
//   InterlockedDecrement                                         @ 00401438  body=6, callers=1
//   InterlockedExchange                                          @ 004081fc  body=6, callers=2
//   InterlockedIncrement                                         @ 00401430  body=6, callers=0
//   InterlockedIncrement                                         @ 00401430  body=6, callers=0
//   InternetCloseHandle                                          @ 0043dcbc  body=6, callers=1
//   InternetOpenA                                                @ 0043dcc4  body=6, callers=1
//   InternetOpenUrlA                                             @ 0043dccc  body=6, callers=1
//   InternetReadFile                                             @ 0043dcd4  body=6, callers=1
//   InternetSetOptionA                                           @ 0043dcdc  body=6, callers=1
//   IntersectClipRect                                            @ 00408674  body=6, callers=5
//   IntersectRect                                                @ 00408b8c  body=6, callers=4
//   InvalidateRect                                               @ 00408b94  body=6, callers=10
//   IsCharAlphaA                                                 @ 00408b9c  body=6, callers=1
//   IsCharAlphaNumericA                                          @ 00408ba4  body=6, callers=2
//   IsChild                                                      @ 00408bac  body=6, callers=3
//   IsClipboardFormatAvailable                                   @ 00408bb4  body=6, callers=1
//   IsDialogMessageA                                             @ 00408bbc  body=6, callers=1
//   IsDialogMessageA                                             @ 00408bbc  body=6, callers=1
//   IsDialogMessageW                                             @ 00408bcc  body=6, callers=1
//   IsIconic                                                     @ 00408bd4  body=6, callers=7
//   IsRectEmpty                                                  @ 00408bdc  body=6, callers=2
//   IsWindow                                                     @ 00408be4  body=6, callers=4
//   IsWindowEnabled                                              @ 00408bec  body=6, callers=7
//   IsWindowUnicode                                              @ 00408bf4  body=6, callers=12
//   IsWindowVisible                                              @ 00408bfc  body=6, callers=12
//   KillTimer                                                    @ 00408c0c  body=6, callers=4
//   LeaveCriticalSection                                         @ 004014b4  body=6, callers=6
//   LeaveCriticalSection                                         @ 004014b4  body=6, callers=6
//   LineTo                                                       @ 0040867c  body=6, callers=1
//   LoadBitmapA                                                  @ 00408c14  body=6, callers=2
//   LoadCursorA                                                  @ 00408c1c  body=6, callers=4
//   LoadCursorFromFileA                                          @ 00408c24  body=6, callers=1
//   LoadIconA                                                    @ 00408c2c  body=6, callers=3
//   LoadKeyboardLayoutA                                          @ 00408c34  body=6, callers=1
//   LoadLibraryA                                                 @ 0040836c  body=6, callers=19
//   LoadLibraryExA                                               @ 004013c8  body=6, callers=1
//   LoadResource                                                 @ 00408374  body=6, callers=2
//   LoadStringA                                                  @ 004013d0  body=6, callers=1
//   LoadStringA                                                  @ 004013d0  body=6, callers=1
//   LoadStringW                                                  @ 00408c44  body=6, callers=1
//   LocalAlloc                                                   @ 00401484  body=6, callers=2
//   LocalAlloc                                                   @ 00401484  body=6, callers=2
//   LocalFree                                                    @ 0040148c  body=6, callers=1
//   LockResource                                                 @ 0040837c  body=6, callers=2
//   MapVirtualKeyA                                               @ 00408c4c  body=6, callers=5
//   MapVirtualKeyW                                               @ 00408c54  body=6, callers=2
//   MapWindowPoints                                              @ 00408c5c  body=6, callers=7
//   MaskBlt                                                      @ 00408684  body=6, callers=1
//   MessageBeep                                                  @ 00408c64  body=6, callers=1
//   MessageBoxA                                                  @ 00401368  body=6, callers=1
//   MessageBoxA                                                  @ 00401368  body=6, callers=1
//   MessageBoxA                                                  @ 00401368  body=6, callers=1
//   MoveFileA                                                    @ 00408384  body=6, callers=1
//   MoveFileExA                                                  @ 0040838c  body=6, callers=1
//   MoveToEx                                                     @ 0040868c  body=6, callers=1
//   MsgWaitForMultipleObjects                                    @ 00408c7c  body=6, callers=1
//   MulDiv                                                       @ 00408394  body=6, callers=14
//   MulDiv                                                       @ 00408394  body=6, callers=14
//   MultiByteToWideChar                                          @ 004013e8  body=6, callers=1
//   MultiByteToWideChar                                          @ 004013e8  body=6, callers=1
//   OemToCharA                                                   @ 00408c84  body=6, callers=1
//   OffsetRect                                                   @ 00408c8c  body=6, callers=16
//   OpenClipboard                                                @ 00408c94  body=6, callers=2
//   OpenProcess                                                  @ 004083a4  body=6, callers=1
//   PatBlt                                                       @ 00408694  body=6, callers=4
//   PeekMessageA                                                 @ 00408c9c  body=6, callers=5
//   PlayEnhMetaFile                                              @ 0040869c  body=6, callers=1
//   PlaySoundA                                                   @ 00512968  body=6, callers=0
//   PolyPolyline                                                 @ 004086a4  body=6, callers=1
//   Polyline                                                     @ 004086ac  body=6, callers=1
//   PostMessageA                                                 @ 00408ca4  body=6, callers=12
//   PostMessageW                                                 @ 00408cac  body=6, callers=0
//   PostQuitMessage                                              @ 00408cb4  body=6, callers=2
//   ProgIDFromCLSID                                              @ 00421b98  body=6, callers=1
//   PtInRect                                                     @ 00408cbc  body=6, callers=7
//   QueryPerformanceCounter                                      @ 00401450  body=6, callers=1
//   QueryPerformanceCounter                                      @ 00401450  body=6, callers=1
//   QueryPerformanceFrequency                                    @ 004083b4  body=6, callers=1
//   ReadFile                                                     @ 00401318  body=6, callers=1
//   ReadFile                                                     @ 00401318  body=6, callers=1
//   RealizePalette                                               @ 004086b4  body=6, callers=9
//   RectVisible                                                  @ 004086bc  body=6, callers=2
//   Rectangle                                                    @ 004086c4  body=6, callers=1
//   RedrawWindow                                                 @ 00408cc4  body=6, callers=3
//   RegCloseKey                                                  @ 004013f0  body=6, callers=2
//   RegCloseKey                                                  @ 004013f0  body=6, callers=2
//   RegCreateKeyExA                                              @ 004080cc  body=6, callers=1
//   RegEnumKeyExA                                                @ 004080d4  body=6, callers=1
//   RegFlushKey                                                  @ 004080dc  body=6, callers=1
//   RegOpenKeyExA                                                @ 004013f8  body=6, callers=2
//   RegOpenKeyExA                                                @ 004013f8  body=6, callers=2
//   RegQueryInfoKeyA                                             @ 004080ec  body=6, callers=1
//   RegQueryValueExA                                             @ 00401400  body=6, callers=2
//   RegQueryValueExA                                             @ 00401400  body=6, callers=2
//   RegSetValueExA                                               @ 004080fc  body=6, callers=1
//   RegisterClassA                                               @ 00408ccc  body=6, callers=4
//   RegisterClassW                                               @ 00408cd4  body=6, callers=1
//   RegisterClipboardFormatA                                     @ 00408cdc  body=6, callers=0
//   RegisterHotKey                                               @ 00408ce4  body=6, callers=1
//   RegisterWindowMessageA                                       @ 00408cec  body=6, callers=4
//   ReleaseCapture                                               @ 00408cf4  body=6, callers=4
//   ReleaseDC                                                    @ 00408cfc  body=6, callers=30
//   RemoveMenu                                                   @ 00408d04  body=6, callers=1
//   RemovePropA                                                  @ 00408d0c  body=6, callers=2
//   ResetEvent                                                   @ 004083cc  body=6, callers=3
//   RestoreDC                                                    @ 004086cc  body=6, callers=6
//   ResumeThread                                                 @ 004083d4  body=6, callers=1
//   SFEncodeDT                                                   @ 00873690  body=526, callers=1
//   SHFileOperationA                                             @ 0043dc34  body=6, callers=1
//   SHGetSpecialFolderPathA                                      @ 0043ddbc  body=6, callers=1
//   SafeArrayCreate                                              @ 00418888  body=6, callers=1
//   SafeArrayGetLBound                                           @ 00418890  body=6, callers=2
//   SafeArrayGetUBound                                           @ 00418898  body=6, callers=2
//   SafeArrayPtrOfIndex                                          @ 004188a0  body=6, callers=2
//   SaveDC                                                       @ 004086d4  body=6, callers=5
//   ScreenToClient                                               @ 00408d14  body=6, callers=1
//   ScrollWindow                                                 @ 00408d1c  body=6, callers=3
//   ScrollWindowEx                                               @ 00408d24  body=6, callers=1
//   SelectClipRgn                                                @ 004086dc  body=6, callers=1
//   SelectObject                                                 @ 004086e4  body=6, callers=26
//   SelectPalette                                                @ 004086ec  body=6, callers=10
//   SendMessageA                                                 @ 00408d2c  body=6, callers=139
//   SendMessageA                                                 @ 00408d2c  body=6, callers=139
//   SendMessageW                                                 @ 00408d3c  body=6, callers=8
//   SetActiveWindow                                              @ 00408d44  body=6, callers=3
//   SetBkColor                                                   @ 004086f4  body=6, callers=11
//   SetBkMode                                                    @ 004086fc  body=6, callers=2
//   SetBrushOrgEx                                                @ 00408704  body=6, callers=0
//   SetCapture                                                   @ 00408d4c  body=6, callers=3
//   SetCaretPos                                                  @ 00408d54  body=6, callers=1
//   SetClassLongA                                                @ 00408d5c  body=6, callers=1
//   SetClipboardData                                             @ 00408d64  body=6, callers=4
//   SetConsoleCursorPosition                                     @ 004083dc  body=6, callers=1
//   SetCursor                                                    @ 00408d6c  body=6, callers=5
//   SetCursorPos                                                 @ 00408d74  body=6, callers=1
//   SetDIBColorTable                                             @ 0040870c  body=6, callers=2
//   SetEndOfFile                                                 @ 00401328  body=6, callers=1
//   SetEndOfFile                                                 @ 00401328  body=6, callers=1
//   SetEnhMetaFileBits                                           @ 00408714  body=6, callers=1
//   SetErrorMode                                                 @ 004083f4  body=6, callers=2
//   SetEvent                                                     @ 004083fc  body=6, callers=5
//   SetFilePointer                                               @ 00401330  body=6, callers=1
//   SetFilePointer                                               @ 00401330  body=6, callers=1
//   SetFocus                                                     @ 00408d7c  body=6, callers=8
//   SetForegroundWindow                                          @ 00408d84  body=6, callers=1
//   SetKeyboardState                                             @ 00408d8c  body=6, callers=2
//   SetLastError                                                 @ 0040840c  body=6, callers=2
//   SetMapMode                                                   @ 0040871c  body=6, callers=1
//   SetMenu                                                      @ 00408d94  body=6, callers=1
//   SetMenuItemInfoA                                             @ 00408d9c  body=6, callers=1
//   SetMenuItemInfoW                                             @ 00408da4  body=6, callers=1
//   SetParent                                                    @ 00408dac  body=6, callers=1
//   SetPixel                                                     @ 00408724  body=6, callers=1
//   SetPixelFormat                                               @ 0040872c  body=6, callers=0
//   SetPropA                                                     @ 00408db4  body=6, callers=2
//   SetROP2                                                      @ 00408734  body=6, callers=1
//   SetRect                                                      @ 00408dbc  body=6, callers=2
//   SetScrollInfo                                                @ 00408dc4  body=6, callers=1
//   SetScrollPos                                                 @ 00408dcc  body=6, callers=1
//   SetScrollRange                                               @ 00408dd4  body=6, callers=2
//   SetStretchBltMode                                            @ 0040873c  body=6, callers=0
//   SetTextCharacterExtra                                        @ 0040874c  body=6, callers=0
//   SetTextColor                                                 @ 00408744  body=6, callers=9
//   SetThreadLocale                                              @ 00408414  body=6, callers=1
//   SetThreadPriority                                            @ 0040841c  body=6, callers=1
//   SetTimer                                                     @ 00408ddc  body=6, callers=3
//   SetViewportExtEx                                             @ 00408754  body=6, callers=1
//   SetViewportOrgEx                                             @ 0040875c  body=6, callers=1
//   SetWinMetaFileBits                                           @ 00408764  body=6, callers=1
//   SetWindowExtEx                                               @ 0040876c  body=6, callers=1
//   SetWindowLongA                                               @ 00408de4  body=6, callers=17
//   SetWindowLongA                                               @ 00408de4  body=6, callers=17
//   SetWindowLongW                                               @ 00408df4  body=6, callers=4
//   SetWindowOrgEx                                               @ 00408774  body=6, callers=4
//   SetWindowPlacement                                           @ 00408dfc  body=6, callers=1
//   SetWindowPos                                                 @ 00408e04  body=6, callers=21
//   SetWindowRgn                                                 @ 00408e34  body=6, callers=1
//   SetWindowTextA                                               @ 00408e0c  body=6, callers=2
//   SetWindowTextA                                               @ 00408e0c  body=6, callers=2
//   SetWindowTextW                                               @ 00408e1c  body=6, callers=1
//   SetWindowsHookExA                                            @ 00408e24  body=6, callers=4
//   SetWindowsHookExW                                            @ 00408e2c  body=6, callers=1
//   ShellExecuteA                                                @ 0043dc3c  body=6, callers=2
//   ShowCaret                                                    @ 00408e3c  body=6, callers=1
//   ShowCursor                                                   @ 00408e44  body=6, callers=3
//   ShowOwnedPopups                                              @ 00408e4c  body=6, callers=1
//   ShowScrollBar                                                @ 00408e54  body=6, callers=1
//   ShowWindow                                                   @ 00408e5c  body=6, callers=7
//   SizeofResource                                               @ 00408424  body=6, callers=1
//   StretchBlt                                                   @ 0040877c  body=6, callers=4
//   StringFromCLSID                                              @ 00421b90  body=6, callers=1
//   SuspendThread                                                @ 00408434  body=6, callers=1
//   SwapBuffers                                                  @ 00408784  body=6, callers=0
//   SysAllocStringLen                                            @ 00401418  body=6, callers=3
//   SysFreeString                                                @ 00401428  body=6, callers=4
//   SysFreeString                                                @ 00401428  body=6, callers=4
//   SysReAllocStringLen                                          @ 00401420  body=6, callers=1
//   SystemParametersInfoA                                        @ 00408e64  body=6, callers=8
//   TextOutA                                                     @ 0040878c  body=6, callers=1
//   TlsGetValue                                                  @ 00407ce4  body=6, callers=1
//   TlsSetValue                                                  @ 00407cec  body=6, callers=1
//   ToAscii                                                      @ 00408e6c  body=6, callers=1
//   TrackPopupMenu                                               @ 00408e74  body=6, callers=0
//   TranslateMDISysAccel                                         @ 00408e7c  body=6, callers=1
//   TranslateMessage                                             @ 00408e84  body=6, callers=2
//   UnhandledExceptionFilter                                     @ 00401338  body=6, callers=2
//   UnhookWindowsHookEx                                          @ 00408e8c  body=6, callers=5
//   UnionRect                                                    @ 00408e94  body=6, callers=4
//   UnrealizeObject                                              @ 00408794  body=6, callers=1
//   UnregisterClassA                                             @ 00408e9c  body=6, callers=2
//   UnregisterClassW                                             @ 00408ea4  body=6, callers=1
//   UnregisterHotKey                                             @ 00408eac  body=6, callers=1
//   UpdateWindow                                                 @ 00408eb4  body=6, callers=1
//   ValidateRect                                                 @ 00408ebc  body=6, callers=1
//   VariantChangeType                                            @ 0041843c  body=6, callers=0
//   VariantClear                                                 @ 00418424  body=6, callers=2
//   VariantCopy                                                  @ 0041842c  body=6, callers=2
//   VariantCopyInd                                               @ 00418434  body=6, callers=1
//   VariantInit                                                  @ 0041841c  body=6, callers=34
//   VerQueryValueA                                               @ 004084a4  body=6, callers=2
//   VirtualAlloc                                                 @ 00401494  body=6, callers=3
//   VirtualAlloc                                                 @ 00401494  body=6, callers=3
//   VirtualFree                                                  @ 0040149c  body=6, callers=5
//   VirtualFree                                                  @ 0040149c  body=6, callers=5
//   VirtualProtect                                               @ 0040844c  body=6, callers=3
//   VirtualProtect                                               @ 0040844c  body=6, callers=3
//   VirtualQuery                                                 @ 00401410  body=6, callers=1
//   VirtualQuery                                                 @ 00401410  body=6, callers=1
//   VkKeyScanA                                                   @ 00408ec4  body=6, callers=1
//   VkKeyScanW                                                   @ 00408ecc  body=6, callers=1
//   WSAAsyncGetHostByName                                        @ 005a2ff8  body=6, callers=1
//   WSAAsyncGetServByName                                        @ 005a3000  body=6, callers=1
//   WSAAsyncSelect                                               @ 005a2ff0  body=6, callers=1
//   WSACancelAsyncRequest                                        @ 005a3008  body=6, callers=1
//   WSACleanup                                                   @ 005a3020  body=6, callers=1
//   WSAGetLastError                                              @ 005a3010  body=6, callers=4
//   WSAStartup                                                   @ 005a3018  body=6, callers=1
//   WaitForSingleObject                                          @ 00408464  body=6, callers=7
//   WaitMessage                                                  @ 00408ed4  body=6, callers=1
//   WideCharToMultiByte                                          @ 00401408  body=6, callers=1
//   WideCharToMultiByte                                          @ 00401408  body=6, callers=1
//   WinHelpA                                                     @ 00408edc  body=6, callers=5
//   WindowFromDC                                                 @ 00408ee4  body=6, callers=0
//   WindowFromPoint                                              @ 00408eec  body=6, callers=3
//   WriteFile                                                    @ 00401340  body=6, callers=1
//   WriteFile                                                    @ 00401340  body=6, callers=1
//   accept                                                       @ 005a2f48  body=6, callers=1
//   bind                                                         @ 005a2f50  body=6, callers=1
//   closesocket                                                  @ 005a2f58  body=6, callers=1
//   connect                                                      @ 005a2f60  body=6, callers=1
//   entry                                                        @ 0096c310  body=5, callers=0
//   gethostbyname                                                @ 005a2fd8  body=6, callers=1
//   gethostname                                                  @ 005a2fe8  body=6, callers=0
//   getpeername                                                  @ 005a2f68  body=6, callers=1
//   getservbyname                                                @ 005a2fe0  body=6, callers=1
//   getsockname                                                  @ 005a2f70  body=6, callers=1
//   getsockopt                                                   @ 005a2f78  body=6, callers=1
//   glAlphaFunc                                                  @ 004afc64  body=6, callers=1
//   glBegin                                                      @ 004afc6c  body=6, callers=72
//   glBindTexture                                                @ 004afb0c  body=6, callers=8
//   glBitmap                                                     @ 004afc74  body=6, callers=1
//   glBlendFunc                                                  @ 004afb14  body=6, callers=1
//   glCallList                                                   @ 004afc7c  body=6, callers=24
//   glClear                                                      @ 004afb1c  body=6, callers=6
//   glClearColor                                                 @ 004afb24  body=6, callers=4
//   glClipPlane                                                  @ 004afc84  body=6, callers=1
//   glColor3f                                                    @ 004afc8c  body=6, callers=2
//   glColor3fv                                                   @ 004afc94  body=6, callers=3
//   glColor4f                                                    @ 004afc9c  body=6, callers=11
//   glColor4fv                                                   @ 004afca4  body=6, callers=52
//   glColorMask                                                  @ 004afb34  body=6, callers=6
//   glColorMaterial                                              @ 004afcac  body=6, callers=1
//   glColorPointer                                               @ 004afcb4  body=6, callers=2
//   glCopyTexImage2D                                             @ 004afb3c  body=6, callers=1
//   glCopyTexSubImage2D                                          @ 004afb44  body=6, callers=3
//   glCullFace                                                   @ 004afb4c  body=6, callers=1
//   glDeleteLists                                                @ 004afcbc  body=6, callers=2
//   glDeleteTextures                                             @ 004afb54  body=6, callers=0
//   glDepthFunc                                                  @ 004afb5c  body=6, callers=1
//   glDepthMask                                                  @ 004afb64  body=6, callers=1
//   glDisable                                                    @ 004afb6c  body=6, callers=20
//   glDisableClientState                                         @ 004afcc4  body=6, callers=22
//   glDrawArrays                                                 @ 004afb74  body=6, callers=16
//   glDrawBuffer                                                 @ 004afb7c  body=6, callers=1
//   glDrawElements                                               @ 004afb84  body=6, callers=13
//   glEnable                                                     @ 004afb8c  body=6, callers=19
//   glEnableClientState                                          @ 004afccc  body=6, callers=19
//   glEnd                                                        @ 004afcd4  body=6, callers=72
//   glEndList                                                    @ 004afcdc  body=6, callers=19
//   glEvalCoord1f                                                @ 004afce4  body=6, callers=0
//   glFinish                                                     @ 004afb94  body=6, callers=1
//   glFogf                                                       @ 004afcec  body=6, callers=3
//   glFogfv                                                      @ 004afcf4  body=6, callers=2
//   glFogi                                                       @ 004afcfc  body=6, callers=2
//   glFrontFace                                                  @ 004afb9c  body=6, callers=4
//   glFrustum                                                    @ 004afd04  body=6, callers=4
//   glGenLists                                                   @ 004afd0c  body=6, callers=2
//   glGenTextures                                                @ 004afba4  body=6, callers=0
//   glGetBooleanv                                                @ 004afbac  body=6, callers=2
//   glGetClipPlane                                               @ 004afd14  body=6, callers=1
//   glGetError                                                   @ 004afbb4  body=6, callers=7
//   glGetFloatv                                                  @ 004afbbc  body=6, callers=31
//   glGetIntegerv                                                @ 004afbc4  body=6, callers=13
//   glGetString                                                  @ 004afbcc  body=6, callers=6
//   glGetTexLevelParameteriv                                     @ 004afbd4  body=6, callers=1
//   glHint                                                       @ 004afbdc  body=6, callers=6
//   glInterleavedArrays                                          @ 004afd1c  body=6, callers=0
//   glIsEnabled                                                  @ 004afbe4  body=6, callers=1
//   glLightModelfv                                               @ 004afd24  body=6, callers=2
//   glLightModeli                                                @ 004afd2c  body=6, callers=1
//   glLightf                                                     @ 004afd34  body=6, callers=1
//   glLightfv                                                    @ 004afd3c  body=6, callers=1
//   glLineStipple                                                @ 004afd44  body=6, callers=2
//   glLineWidth                                                  @ 004afbec  body=6, callers=1
//   glLoadIdentity                                               @ 004afd4c  body=6, callers=23
//   glLoadMatrixf                                                @ 004afd54  body=6, callers=24
//   glLogicOp                                                    @ 004afbf4  body=6, callers=1
//   glMap1f                                                      @ 004afd5c  body=6, callers=0
//   glMaterialfv                                                 @ 004afd64  body=6, callers=8
//   glMateriali                                                  @ 004afd6c  body=6, callers=4
//   glMatrixMode                                                 @ 004afd74  body=6, callers=43
//   glMultMatrixf                                                @ 004afd7c  body=6, callers=28
//   glNewList                                                    @ 004afd84  body=6, callers=19
//   glNormal3f                                                   @ 004afd8c  body=6, callers=1
//   glNormal3fv                                                  @ 004afd94  body=6, callers=33
//   glNormalPointer                                              @ 004afd9c  body=6, callers=15
//   glOrtho                                                      @ 004afda4  body=6, callers=6
//   glPixelStorei                                                @ 004afbfc  body=6, callers=1
//   glPixelTransferf                                             @ 004afdac  body=6, callers=1
//   glPointSize                                                  @ 004afc04  body=6, callers=1
//   glPolygonMode                                                @ 004afc0c  body=6, callers=2
//   glPolygonOffset                                              @ 004afc14  body=6, callers=1
//   glPopAttrib                                                  @ 004afdb4  body=6, callers=1
//   glPopMatrix                                                  @ 004afdbc  body=6, callers=43
//   glPushAttrib                                                 @ 004afdc4  body=6, callers=1
//   glPushMatrix                                                 @ 004afdcc  body=6, callers=46
//   glRasterPos2f                                                @ 004afdd4  body=6, callers=1
//   glReadBuffer                                                 @ 004afc1c  body=6, callers=1
//   glReadPixels                                                 @ 004afc24  body=6, callers=5
//   glRotated                                                    @ 004afddc  body=6, callers=0
//   glRotatef                                                    @ 004afde4  body=6, callers=2
//   glScalef                                                     @ 004afdec  body=6, callers=13
//   glScissor                                                    @ 004afc2c  body=6, callers=1
//   glShadeModel                                                 @ 004afdf4  body=6, callers=1
//   glTexCoord2f                                                 @ 004afdfc  body=6, callers=14
//   glTexCoord2fv                                                @ 004afe04  body=6, callers=5
//   glTexCoord3f                                                 @ 004afe0c  body=6, callers=0
//   glTexCoord3fv                                                @ 004afe14  body=6, callers=1
//   glTexCoord4f                                                 @ 004afe1c  body=6, callers=0
//   glTexCoord4fv                                                @ 004afe24  body=6, callers=0
//   glTexCoordPointer                                            @ 004afe2c  body=6, callers=13
//   glTexEnvf                                                    @ 004afe34  body=6, callers=1
//   glTexEnvfv                                                   @ 004afe3c  body=6, callers=2
//   glTexEnvi                                                    @ 004afe44  body=6, callers=6
//   glTexGenf                                                    @ 004afe4c  body=6, callers=1
//   glTexGenfv                                                   @ 004afe54  body=6, callers=3
//   glTexGeni                                                    @ 004afe5c  body=6, callers=5
//   glTexGeniv                                                   @ 004afe64  body=6, callers=2
//   glTexImage2D                                                 @ 004afc34  body=6, callers=18
//   glTexParameterf                                              @ 004afc3c  body=6, callers=4
//   glTexParameterfv                                             @ 004afc44  body=6, callers=1
//   glTexParameteri                                              @ 004afc4c  body=6, callers=14
//   glTexSubImage2D                                              @ 004afc54  body=6, callers=1
//   glTranslated                                                 @ 004afe6c  body=6, callers=0
//   glTranslatef                                                 @ 004afe74  body=6, callers=18
//   glVertex2f                                                   @ 004afe7c  body=6, callers=18
//   glVertex2fv                                                  @ 004afe84  body=6, callers=1
//   glVertex3f                                                   @ 004afe94  body=6, callers=22
//   glVertex3fv                                                  @ 004afe9c  body=6, callers=35
//   glVertex4f                                                   @ 004afea4  body=6, callers=5
//   glVertex4fv                                                  @ 004afeac  body=6, callers=4
//   glVertexPointer                                              @ 004afeb4  body=6, callers=17
//   glViewport                                                   @ 004afc5c  body=6, callers=13
//   gluBeginCurve                                                @ 004aff1c  body=6, callers=0
//   gluBuild2DMipmaps                                            @ 004aff04  body=6, callers=3
//   gluDeleteNurbsRenderer                                       @ 004aff14  body=6, callers=0
//   gluEndCurve                                                  @ 004aff24  body=6, callers=0
//   gluErrorString                                               @ 004afebc  body=6, callers=1
//   gluGetString                                                 @ 004afec4  body=6, callers=1
//   gluLookAt                                                    @ 004afee4  body=6, callers=3
//   gluNewNurbsRenderer                                          @ 004aff0c  body=6, callers=0
//   gluNurbsCurve                                                @ 004aff2c  body=6, callers=0
//   gluNurbsProperty                                             @ 004aff34  body=6, callers=0
//   gluOrtho2D                                                   @ 004afecc  body=6, callers=5
//   gluPickMatrix                                                @ 004afedc  body=6, callers=1
//   gluProject                                                   @ 004afeec  body=6, callers=3
//   gluScaleImage                                                @ 004afefc  body=6, callers=1
//   gluUnProject                                                 @ 004afef4  body=6, callers=1
//   htons                                                        @ 005a2f80  body=6, callers=2
//   inet_addr                                                    @ 005a2f88  body=6, callers=3
//   inet_ntoa                                                    @ 005a2f90  body=6, callers=2
//   ioctlsocket                                                  @ 005a2f98  body=6, callers=2
//   keybd_event                                                  @ 00408ef4  body=6, callers=2
//   listen                                                       @ 005a2fa0  body=6, callers=1
//   lstrcmpA                                                     @ 00408484  body=6, callers=0
//   lstrcpyA                                                     @ 0040848c  body=6, callers=0
//   lstrcpynA                                                    @ 004013d8  body=6, callers=2
//   lstrlenA                                                     @ 004013e0  body=6, callers=2
//   mmioStringToFOURCCA                                          @ 00512960  body=6, callers=0
//   mouse_event                                                  @ 00408efc  body=6, callers=3
//   ntohs                                                        @ 005a2fa8  body=6, callers=1
//   recv                                                         @ 005a2fb0  body=6, callers=1
//   select                                                       @ 005a2fb8  body=6, callers=0
//   send                                                         @ 005a2fc0  body=6, callers=2
//   setsockopt                                                   @ 005a2fc8  body=6, callers=2
//   socket                                                       @ 005a2fd0  body=6, callers=2
//   thunk_FUN_00403064                                           @ 004044b0  body=7, callers=6
//   thunk_FUN_00403490                                           @ 00422b84  body=5, callers=0
//   thunk_FUN_00403490                                           @ 00422b84  body=5, callers=0
//   thunk_FUN_004040c4                                           @ 004040bc  body=5, callers=2
//   thunk_FUN_004047b0                                           @ 004047ac  body=2, callers=33
//   thunk_FUN_004058cc                                           @ 00405910  body=5, callers=3
//   thunk_FUN_004058cc                                           @ 00405910  body=5, callers=3
//   thunk_FUN_00405b84                                           @ 00405ba8  body=5, callers=4
//   thunk_FUN_00406270                                           @ 00406b94  body=5, callers=1
//   thunk_FUN_0047af3d                                           @ 0047af38  body=2, callers=2
//   thunk_FUN_004839c0                                           @ 004839bc  body=2, callers=11
//   thunk_FUN_00484a1e                                           @ 00484a18  body=2, callers=1
//   thunk_FUN_0048ee05                                           @ 0048ee00  body=2, callers=2
//   thunk_FUN_0052f280                                           @ 0052f26c  body=2, callers=1
//   thunk_FUN_008d3f0d                                           @ 008d3f08  body=2, callers=1
//   thunk_FUN_008d3f59                                           @ 008d3f4c  body=2, callers=1
//   waveOutClose                                                 @ 00512970  body=6, callers=0
//   waveOutOpen                                                  @ 00512978  body=6, callers=1
//   waveOutPrepareHeader                                         @ 00512980  body=6, callers=1
//   waveOutWrite                                                 @ 00512988  body=6, callers=1
//   wglCreateContext                                             @ 004aff44  body=6, callers=2
//   wglDeleteContext                                             @ 004aff4c  body=6, callers=0
//   wglGetCurrentDC                                              @ 004aff54  body=6, callers=1
//   wglGetProcAddress                                            @ 004aff3c  body=6, callers=1
//   wglMakeCurrent                                               @ 004aff5c  body=6, callers=1
//   wglShareLists                                                @ 004aff64  body=6, callers=1
//   wglUseFontBitmapsA                                           @ 004aff7c  body=6, callers=1
//   wglUseFontBitmapsW                                           @ 004aff6c  body=6, callers=1
//   wglUseFontOutlinesA                                          @ 004aff84  body=6, callers=1
//   wglUseFontOutlinesW                                          @ 004aff74  body=6, callers=1
//
// =============================================================== //

// ====================================================================== //
// addr:      0040879c
// name:      ActivateKeyboardLayout
// signature: (none)
// body_size: 6
// callers (2): FUN_00490aa8, FUN_00490b94
// callees (0): (none)
// ====================================================================== //


HKL __stdcall ActivateKeyboardLayout(HKL hkl,UINT Flags)

{
  HKL pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040879c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = ActivateKeyboardLayout(hkl,Flags);
  return pHVar1;
}


// ====================================================================== //
// addr:      004084ac
// name:      AddFontResourceA
// signature: (none)
// body_size: 6
// callers (1): FUN_005a5788
// callees (0): (none)
// ====================================================================== //


int __stdcall AddFontResourceA(LPCSTR param_1)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = AddFontResourceA(param_1);
  return iVar1;
}


// ====================================================================== //
// addr:      004087a4
// name:      AdjustWindowRectEx
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall AdjustWindowRectEx(LPRECT lpRect,DWORD dwStyle,BOOL bMenu,DWORD dwExStyle)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087a4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = AdjustWindowRectEx(lpRect,dwStyle,bMenu,dwExStyle);
  return BVar1;
}


// ====================================================================== //
// addr:      004087b4
// name:      BeginPaint
// signature: (none)
// body_size: 6
// callers (3): FUN_0047ba34, FUN_0048ffd8, FUN_004904b4
// callees (0): (none)
// ====================================================================== //


HDC __stdcall BeginPaint(HWND hWnd,LPPAINTSTRUCT lpPaint)

{
  HDC pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087b4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = BeginPaint(hWnd,lpPaint);
  return pHVar1;
}


// ====================================================================== //
// addr:      004084b4
// name:      BitBlt
// signature: (none)
// body_size: 6
// callers (5): FUN_0043675c, FUN_00436e24, FUN_00447568, FUN_0047eadc, FUN_004904b4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall BitBlt(HDC hdc,int x,int y,int cx,int cy,HDC hdcSrc,int x1,int y1,DWORD rop)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084b4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = BitBlt(hdc,x,y,cx,cy,hdcSrc,x1,y1,rop);
  return BVar1;
}


// ====================================================================== //
// addr:      004087bc
// name:      BringWindowToTop
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall BringWindowToTop(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087bc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = BringWindowToTop(hWnd);
  return BVar1;
}


// ====================================================================== //
// addr:      00421ba0
// name:      CLSIDFromProgID
// signature: (none)
// body_size: 6
// callers (1): FUN_006066c8
// callees (0): (none)
// ====================================================================== //


HRESULT __stdcall CLSIDFromProgID(LPCOLESTR lpszProgID,LPCLSID lpclsid)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00421ba0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = CLSIDFromProgID(lpszProgID,lpclsid);
  return HVar1;
}


// ====================================================================== //
// addr:      004087c4
// name:      CallNextHookEx
// signature: (none)
// body_size: 6
// callers (4): FUN_0045e434, FUN_0045e77c, FUN_0047b008, FUN_008e0a88
// callees (0): (none)
// ====================================================================== //


LRESULT __stdcall CallNextHookEx(HHOOK hhk,int nCode,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = CallNextHookEx(hhk,nCode,wParam,lParam);
  return LVar1;
}


// ====================================================================== //
// addr:      006079b8
// name:      CallNtPowerInformation
// signature: (none)
// body_size: 6
// callers (1): FUN_00607a04
// callees (0): (none)
// ====================================================================== //


void CallNtPowerInformation(void)

{
                    /* WARNING: Could not recover jumptable at 0x006079b8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  CallNtPowerInformation();
  return;
}


// ====================================================================== //
// addr:      004087cc
// name:      CallWindowProcA
// signature: (none)
// body_size: 6
// callers (7): FUN_0043ea14, FUN_0043eb20, FUN_0043ecec, FUN_0043f888, FUN_00469ffc, FUN_004761b4, FUN_0048fe9c
// callees (0): (none)
// ====================================================================== //


LRESULT __stdcall
CallWindowProcA(WNDPROC lpPrevWndFunc,HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = CallWindowProcA(lpPrevWndFunc,hWnd,Msg,wParam,lParam);
  return LVar1;
}


// ====================================================================== //
// addr:      004087cc
// name:      CallWindowProcA
// signature: (none)
// body_size: 6
// callers (7): FUN_0043ea14, FUN_0043eb20, FUN_0043ecec, FUN_0043f888, FUN_00469ffc, FUN_004761b4, FUN_0048fe9c
// callees (0): (none)
// ====================================================================== //


LRESULT __stdcall
CallWindowProcA(WNDPROC lpPrevWndFunc,HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = CallWindowProcA(lpPrevWndFunc,hWnd,Msg,wParam,lParam);
  return LVar1;
}


// ====================================================================== //
// addr:      004087dc
// name:      CallWindowProcW
// signature: (none)
// body_size: 6
// callers (1): FUN_008dd670
// callees (0): (none)
// ====================================================================== //


LRESULT __stdcall
CallWindowProcW(WNDPROC lpPrevWndFunc,HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087dc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = CallWindowProcW(lpPrevWndFunc,hWnd,Msg,wParam,lParam);
  return LVar1;
}


// ====================================================================== //
// addr:      004087e4
// name:      ChangeDisplaySettingsA
// signature: (none)
// body_size: 6
// callers (3): FUN_0057a5a4, FUN_0057a890, FUN_0057a958
// callees (0): (none)
// ====================================================================== //


LONG __stdcall ChangeDisplaySettingsA(DEVMODEA *lpDevMode,DWORD dwFlags)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087e4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = ChangeDisplaySettingsA(lpDevMode,dwFlags);
  return LVar1;
}


// ====================================================================== //
// addr:      004087ac
// name:      CharLowerA
// signature: (none)
// body_size: 6
// callers (1): FUN_0047b1e4
// callees (0): (none)
// ====================================================================== //


LPSTR __stdcall CharLowerA(LPSTR lpsz)

{
  LPSTR pCVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pCVar1 = CharLowerA(lpsz);
  return pCVar1;
}


// ====================================================================== //
// addr:      004087ac
// name:      CharLowerA
// signature: (none)
// body_size: 6
// callers (1): FUN_0047b1e4
// callees (0): (none)
// ====================================================================== //


LPSTR __stdcall CharLowerA(LPSTR lpsz)

{
  LPSTR pCVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pCVar1 = CharLowerA(lpsz);
  return pCVar1;
}


// ====================================================================== //
// addr:      004087f4
// name:      CharLowerBuffA
// signature: (none)
// body_size: 6
// callers (2): FUN_0040be88, FUN_008c0698
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall CharLowerBuffA(LPSTR lpsz,DWORD cchLength)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087f4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = CharLowerBuffA(lpsz,cchLength);
  return DVar1;
}


// ====================================================================== //
// addr:      00401348
// name:      CharNextA
// signature: (none)
// body_size: 6
// callers (2): FUN_00403144, FUN_00406fac
// callees (0): (none)
// ====================================================================== //


LPSTR __stdcall CharNextA(LPCSTR lpsz)

{
  LPSTR pCVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401348. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pCVar1 = CharNextA(lpsz);
  return pCVar1;
}


// ====================================================================== //
// addr:      00401348
// name:      CharNextA
// signature: (none)
// body_size: 6
// callers (2): FUN_00403144, FUN_00406fac
// callees (0): (none)
// ====================================================================== //


LPSTR __stdcall CharNextA(LPCSTR lpsz)

{
  LPSTR pCVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401348. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pCVar1 = CharNextA(lpsz);
  return pCVar1;
}


// ====================================================================== //
// addr:      00408804
// name:      CharToOemA
// signature: (none)
// body_size: 6
// callers (1): FUN_00410ce8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall CharToOemA(LPCSTR pSrc,LPSTR pDst)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408804. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = CharToOemA(pSrc,pDst);
  return BVar1;
}


// ====================================================================== //
// addr:      0040880c
// name:      CharUpperA
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


LPSTR __stdcall CharUpperA(LPSTR lpsz)

{
  LPSTR pCVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040880c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pCVar1 = CharUpperA(lpsz);
  return pCVar1;
}


// ====================================================================== //
// addr:      00408814
// name:      CharUpperBuffA
// signature: (none)
// body_size: 6
// callers (1): FUN_0040be54
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall CharUpperBuffA(LPSTR lpsz,DWORD cchLength)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408814. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = CharUpperBuffA(lpsz,cchLength);
  return DVar1;
}


// ====================================================================== //
// addr:      00408814
// name:      CharUpperBuffA
// signature: (none)
// body_size: 6
// callers (1): FUN_0040be54
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall CharUpperBuffA(LPSTR lpsz,DWORD cchLength)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408814. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = CharUpperBuffA(lpsz,cchLength);
  return DVar1;
}


// ====================================================================== //
// addr:      00408824
// name:      CharUpperBuffW
// signature: (none)
// body_size: 6
// callers (1): FUN_0040bf64
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall CharUpperBuffW(LPWSTR lpsz,DWORD cchLength)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408824. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = CharUpperBuffW(lpsz,cchLength);
  return DVar1;
}


// ====================================================================== //
// addr:      0040882c
// name:      CheckMenuItem
// signature: (none)
// body_size: 6
// callers (1): FUN_004832d8
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall CheckMenuItem(HMENU hMenu,UINT uIDCheckItem,UINT uCheck)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040882c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = CheckMenuItem(hMenu,uIDCheckItem,uCheck);
  return DVar1;
}


// ====================================================================== //
// addr:      004084bc
// name:      ChoosePixelFormat
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


int __stdcall ChoosePixelFormat(HDC hdc,PIXELFORMATDESCRIPTOR *ppfd)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084bc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = ChoosePixelFormat(hdc,ppfd);
  return iVar1;
}


// ====================================================================== //
// addr:      0040883c
// name:      ClientToScreen
// signature: (none)
// body_size: 6
// callers (2): FUN_0047d894, FUN_00493c98
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ClientToScreen(HWND hWnd,LPPOINT lpPoint)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040883c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ClientToScreen(hWnd,lpPoint);
  return BVar1;
}


// ====================================================================== //
// addr:      00408844
// name:      ClipCursor
// signature: (none)
// body_size: 6
// callers (1): FUN_007179a4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ClipCursor(RECT *lpRect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408844. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ClipCursor(lpRect);
  return BVar1;
}


// ====================================================================== //
// addr:      0040884c
// name:      CloseClipboard
// signature: (none)
// body_size: 6
// callers (1): FUN_0044615c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall CloseClipboard(void)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040884c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = CloseClipboard();
  return BVar1;
}


// ====================================================================== //
// addr:      004012e8
// name:      CloseHandle
// signature: (none)
// body_size: 6
// callers (2): FUN_004035a4, FUN_004035d4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall CloseHandle(HANDLE hObject)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004012e8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = CloseHandle(hObject);
  return BVar1;
}


// ====================================================================== //
// addr:      004012e8
// name:      CloseHandle
// signature: (none)
// body_size: 6
// callers (2): FUN_004035a4, FUN_004035d4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall CloseHandle(HANDLE hObject)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004012e8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = CloseHandle(hObject);
  return BVar1;
}


// ====================================================================== //
// addr:      00421b88
// name:      CoCreateInstance
// signature: (none)
// body_size: 6
// callers (3): FUN_00606750, FUN_006068ec, FUN_008d1f24
// callees (0): (none)
// ====================================================================== //


HRESULT __stdcall
CoCreateInstance(IID *rclsid,LPUNKNOWN pUnkOuter,DWORD dwClsContext,IID *riid,LPVOID *ppv)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00421b88. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = CoCreateInstance(rclsid,pUnkOuter,dwClsContext,riid,ppv);
  return HVar1;
}


// ====================================================================== //
// addr:      00421b78
// name:      CoInitialize
// signature: (none)
// body_size: 6
// callers (2): FUN_008d1f24, GetWin32VideoControllerInfo
// callees (0): (none)
// ====================================================================== //


HRESULT __stdcall CoInitialize(LPVOID pvReserved)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00421b78. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = CoInitialize(pvReserved);
  return HVar1;
}


// ====================================================================== //
// addr:      00421ba8
// name:      CoTaskMemAlloc
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


LPVOID __stdcall CoTaskMemAlloc(SIZE_T cb)

{
  LPVOID pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00421ba8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = CoTaskMemAlloc(cb);
  return pvVar1;
}


// ====================================================================== //
// addr:      00421bb0
// name:      CoTaskMemFree
// signature: (none)
// body_size: 6
// callers (2): FUN_0060669c, FUN_00606724
// callees (0): (none)
// ====================================================================== //


void __stdcall CoTaskMemFree(LPVOID pv)

{
                    /* WARNING: Could not recover jumptable at 0x00421bb0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  CoTaskMemFree(pv);
  return;
}


// ====================================================================== //
// addr:      00421b80
// name:      CoUninitialize
// signature: (none)
// body_size: 6
// callers (3): FUN_008d1f1c, FUN_008d1f24, GetWin32VideoControllerInfo
// callees (0): (none)
// ====================================================================== //


void __stdcall CoUninitialize(void)

{
                    /* WARNING: Could not recover jumptable at 0x00421b80. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  CoUninitialize();
  return;
}


// ====================================================================== //
// addr:      004084c4
// name:      CombineRgn
// signature: (none)
// body_size: 6
// callers (2): FUN_0045c998, FUN_008d3700
// callees (0): (none)
// ====================================================================== //


int __stdcall CombineRgn(HRGN hrgnDst,HRGN hrgnSrc1,HRGN hrgnSrc2,int iMode)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = CombineRgn(hrgnDst,hrgnSrc1,hrgnSrc2,iMode);
  return iVar1;
}


// ====================================================================== //
// addr:      0040810c
// name:      CompareStringA
// signature: (none)
// body_size: 6
// callers (4): FUN_0040bebc, FUN_0040bef4, FUN_0040bf44, FUN_00411cd8
// callees (0): (none)
// ====================================================================== //


int __stdcall
CompareStringA(LCID Locale,DWORD dwCmpFlags,PCNZCH lpString1,int cchCount1,PCNZCH lpString2,
              int cchCount2)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040810c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = CompareStringA(Locale,dwCmpFlags,lpString1,cchCount1,lpString2,cchCount2);
  return iVar1;
}


// ====================================================================== //
// addr:      0040810c
// name:      CompareStringA
// signature: (none)
// body_size: 6
// callers (4): FUN_0040bebc, FUN_0040bef4, FUN_0040bf44, FUN_00411cd8
// callees (0): (none)
// ====================================================================== //


int __stdcall
CompareStringA(LCID Locale,DWORD dwCmpFlags,PCNZCH lpString1,int cchCount1,PCNZCH lpString2,
              int cchCount2)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040810c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = CompareStringA(Locale,dwCmpFlags,lpString1,cchCount1,lpString2,cchCount2);
  return iVar1;
}


// ====================================================================== //
// addr:      0040811c
// name:      CompareStringW
// signature: (none)
// body_size: 6
// callers (2): FUN_0040c02c, FUN_0040c0b0
// callees (0): (none)
// ====================================================================== //


int __stdcall
CompareStringW(LCID Locale,DWORD dwCmpFlags,PCNZWCH lpString1,int cchCount1,PCNZWCH lpString2,
              int cchCount2)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040811c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = CompareStringW(Locale,dwCmpFlags,lpString1,cchCount1,lpString2,cchCount2);
  return iVar1;
}


// ====================================================================== //
// addr:      004084cc
// name:      CopyEnhMetaFileA
// signature: (none)
// body_size: 6
// callers (3): FUN_00435e40, FUN_00436118, FUN_0043619c
// callees (0): (none)
// ====================================================================== //


HENHMETAFILE __stdcall CopyEnhMetaFileA(HENHMETAFILE hEnh,LPCSTR lpFileName)

{
  HENHMETAFILE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CopyEnhMetaFileA(hEnh,lpFileName);
  return pHVar1;
}


// ====================================================================== //
// addr:      004084dc
// name:      CreateBrushIndirect
// signature: (none)
// body_size: 6
// callers (1): FUN_0043206c
// callees (0): (none)
// ====================================================================== //


HBRUSH __stdcall CreateBrushIndirect(LOGBRUSH *plbrush)

{
  HBRUSH pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084dc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateBrushIndirect(plbrush);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408854
// name:      CreateCaret
// signature: (none)
// body_size: 6
// callers (1): FUN_008b53d8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall CreateCaret(HWND hWnd,HBITMAP hBitmap,int nWidth,int nHeight)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408854. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = CreateCaret(hWnd,hBitmap,nWidth,nHeight);
  return BVar1;
}


// ====================================================================== //
// addr:      004084e4
// name:      CreateCompatibleBitmap
// signature: (none)
// body_size: 6
// callers (6): FUN_0043305c, FUN_004331f0, FUN_0043675c, FUN_00437d74, FUN_0047e2b4, FUN_004904b4
// callees (0): (none)
// ====================================================================== //


HBITMAP __stdcall CreateCompatibleBitmap(HDC hdc,int cx,int cy)

{
  HBITMAP pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084e4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateCompatibleBitmap(hdc,cx,cy);
  return pHVar1;
}


// ====================================================================== //
// addr:      004084ec
// name:      CreateCompatibleDC
// signature: (none)
// body_size: 6
// callers (14): FUN_004322a8, FUN_0043305c, FUN_004331f0, FUN_0043373c, FUN_00433efc, FUN_0043649c, FUN_00436654, FUN_0043675c, ... +6 more
// callees (0): (none)
// ====================================================================== //


HDC __stdcall CreateCompatibleDC(HDC hdc)

{
  HDC pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084ec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateCompatibleDC(hdc);
  return pHVar1;
}


// ====================================================================== //
// addr:      004084f4
// name:      CreateDIBSection
// signature: (none)
// body_size: 6
// callers (2): FUN_0043675c, FUN_00437d74
// callees (0): (none)
// ====================================================================== //


HBITMAP __stdcall
CreateDIBSection(HDC hdc,BITMAPINFO *lpbmi,UINT usage,void **ppvBits,HANDLE hSection,DWORD offset)

{
  HBITMAP pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084f4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateDIBSection(hdc,lpbmi,usage,ppvBits,hSection,offset);
  return pHVar1;
}


// ====================================================================== //
// addr:      004084fc
// name:      CreateDIBitmap
// signature: (none)
// body_size: 6
// callers (2): FUN_00433834, FUN_00437d74
// callees (0): (none)
// ====================================================================== //


HBITMAP __stdcall
CreateDIBitmap(HDC hdc,BITMAPINFOHEADER *pbmih,DWORD flInit,void *pjBits,BITMAPINFO *pbmi,
              UINT iUsage)

{
  HBITMAP pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084fc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateDIBitmap(hdc,pbmih,flInit,pjBits,pbmi,iUsage);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408124
// name:      CreateDirectoryA
// signature: (none)
// body_size: 6
// callers (1): FUN_0040d674
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall CreateDirectoryA(LPCSTR lpPathName,LPSECURITY_ATTRIBUTES lpSecurityAttributes)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408124. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = CreateDirectoryA(lpPathName,lpSecurityAttributes);
  return BVar1;
}


// ====================================================================== //
// addr:      0040812c
// name:      CreateEventA
// signature: (none)
// body_size: 6
// callers (5): FUN_00412844, FUN_0042dbb8, FUN_0042e100, FUN_0043c584, FUN_0047b04c
// callees (0): (none)
// ====================================================================== //


HANDLE __stdcall
CreateEventA(LPSECURITY_ATTRIBUTES lpEventAttributes,BOOL bManualReset,BOOL bInitialState,
            LPCSTR lpName)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040812c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = CreateEventA(lpEventAttributes,bManualReset,bInitialState,lpName);
  return pvVar1;
}


// ====================================================================== //
// addr:      004012f0
// name:      CreateFileA
// signature: (none)
// body_size: 6
// callers (1): FUN_004035d4
// callees (0): (none)
// ====================================================================== //


HANDLE __stdcall
CreateFileA(LPCSTR lpFileName,DWORD dwDesiredAccess,DWORD dwShareMode,
           LPSECURITY_ATTRIBUTES lpSecurityAttributes,DWORD dwCreationDisposition,
           DWORD dwFlagsAndAttributes,HANDLE hTemplateFile)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004012f0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = CreateFileA(lpFileName,dwDesiredAccess,dwShareMode,lpSecurityAttributes,
                       dwCreationDisposition,dwFlagsAndAttributes,hTemplateFile);
  return pvVar1;
}


// ====================================================================== //
// addr:      004012f0
// name:      CreateFileA
// signature: (none)
// body_size: 6
// callers (1): FUN_004035d4
// callees (0): (none)
// ====================================================================== //


HANDLE __stdcall
CreateFileA(LPCSTR lpFileName,DWORD dwDesiredAccess,DWORD dwShareMode,
           LPSECURITY_ATTRIBUTES lpSecurityAttributes,DWORD dwCreationDisposition,
           DWORD dwFlagsAndAttributes,HANDLE hTemplateFile)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004012f0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = CreateFileA(lpFileName,dwDesiredAccess,dwShareMode,lpSecurityAttributes,
                       dwCreationDisposition,dwFlagsAndAttributes,hTemplateFile);
  return pvVar1;
}


// ====================================================================== //
// addr:      004012f0
// name:      CreateFileA
// signature: (none)
// body_size: 6
// callers (1): FUN_004035d4
// callees (0): (none)
// ====================================================================== //


HANDLE __stdcall
CreateFileA(LPCSTR lpFileName,DWORD dwDesiredAccess,DWORD dwShareMode,
           LPSECURITY_ATTRIBUTES lpSecurityAttributes,DWORD dwCreationDisposition,
           DWORD dwFlagsAndAttributes,HANDLE hTemplateFile)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004012f0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = CreateFileA(lpFileName,dwDesiredAccess,dwShareMode,lpSecurityAttributes,
                       dwCreationDisposition,dwFlagsAndAttributes,hTemplateFile);
  return pvVar1;
}


// ====================================================================== //
// addr:      00408144
// name:      CreateFileW
// signature: (none)
// body_size: 6
// callers (1): FUN_008d3bf0
// callees (0): (none)
// ====================================================================== //


HANDLE __stdcall
CreateFileW(LPCWSTR lpFileName,DWORD dwDesiredAccess,DWORD dwShareMode,
           LPSECURITY_ATTRIBUTES lpSecurityAttributes,DWORD dwCreationDisposition,
           DWORD dwFlagsAndAttributes,HANDLE hTemplateFile)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408144. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = CreateFileW(lpFileName,dwDesiredAccess,dwShareMode,lpSecurityAttributes,
                       dwCreationDisposition,dwFlagsAndAttributes,hTemplateFile);
  return pvVar1;
}


// ====================================================================== //
// addr:      00408504
// name:      CreateFontIndirectA
// signature: (none)
// body_size: 6
// callers (3): FUN_00431860, FUN_0044001c, FUN_0047a8ac
// callees (0): (none)
// ====================================================================== //


HFONT __stdcall CreateFontIndirectA(LOGFONTA *lplf)

{
  HFONT pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408504. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateFontIndirectA(lplf);
  return pHVar1;
}


// ====================================================================== //
// addr:      0040850c
// name:      CreateHalftonePalette
// signature: (none)
// body_size: 6
// callers (2): FUN_00437a8c, FUN_004386f4
// callees (0): (none)
// ====================================================================== //


HPALETTE __stdcall CreateHalftonePalette(HDC hdc)

{
  HPALETTE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040850c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateHalftonePalette(hdc);
  return pHVar1;
}


// ====================================================================== //
// addr:      0040885c
// name:      CreateIcon
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


HICON __stdcall
CreateIcon(HINSTANCE hInstance,int nWidth,int nHeight,BYTE cPlanes,BYTE cBitsPixel,BYTE *lpbANDbits,
          BYTE *lpbXORbits)

{
  HICON pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040885c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateIcon(hInstance,nWidth,nHeight,cPlanes,cBitsPixel,lpbANDbits,lpbXORbits);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408864
// name:      CreateIconIndirect
// signature: (none)
// body_size: 6
// callers (1): FUN_005a62f0
// callees (0): (none)
// ====================================================================== //


HICON __stdcall CreateIconIndirect(PICONINFO piconinfo)

{
  HICON pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408864. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateIconIndirect(piconinfo);
  return pHVar1;
}


// ====================================================================== //
// addr:      0040886c
// name:      CreateMenu
// signature: (none)
// body_size: 6
// callers (1): FUN_00481954
// callees (0): (none)
// ====================================================================== //


HMENU __stdcall CreateMenu(void)

{
  HMENU pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040886c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateMenu();
  return pHVar1;
}


// ====================================================================== //
// addr:      00408514
// name:      CreatePalette
// signature: (none)
// body_size: 6
// callers (4): FUN_0043373c, FUN_00436dc0, FUN_004d3a14, FUN_00577f24
// callees (0): (none)
// ====================================================================== //


HPALETTE __stdcall CreatePalette(LOGPALETTE *plpal)

{
  HPALETTE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408514. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreatePalette(plpal);
  return pHVar1;
}


// ====================================================================== //
// addr:      0040851c
// name:      CreatePenIndirect
// signature: (none)
// body_size: 6
// callers (1): FUN_00431d60
// callees (0): (none)
// ====================================================================== //


HPEN __stdcall CreatePenIndirect(LOGPEN *plpen)

{
  HPEN pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040851c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreatePenIndirect(plpen);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408874
// name:      CreatePopupMenu
// signature: (none)
// body_size: 6
// callers (1): FUN_00481954
// callees (0): (none)
// ====================================================================== //


HMENU __stdcall CreatePopupMenu(void)

{
  HMENU pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408874. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreatePopupMenu();
  return pHVar1;
}


// ====================================================================== //
// addr:      00408524
// name:      CreateRectRgn
// signature: (none)
// body_size: 6
// callers (2): FUN_0045c998, FUN_008d3700
// callees (0): (none)
// ====================================================================== //


HRGN __stdcall CreateRectRgn(int x1,int y1,int x2,int y2)

{
  HRGN pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408524. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateRectRgn(x1,y1,x2,y2);
  return pHVar1;
}


// ====================================================================== //
// addr:      0040852c
// name:      CreateSolidBrush
// signature: (none)
// body_size: 6
// callers (1): FUN_00490130
// callees (0): (none)
// ====================================================================== //


HBRUSH __stdcall CreateSolidBrush(COLORREF color)

{
  HBRUSH pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040852c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateSolidBrush(color);
  return pHVar1;
}


// ====================================================================== //
// addr:      00401350
// name:      CreateThread
// signature: (none)
// body_size: 6
// callers (1): FUN_004053b4
// callees (0): (none)
// ====================================================================== //


HANDLE __stdcall
CreateThread(LPSECURITY_ATTRIBUTES lpThreadAttributes,SIZE_T dwStackSize,
            LPTHREAD_START_ROUTINE lpStartAddress,LPVOID lpParameter,DWORD dwCreationFlags,
            LPDWORD lpThreadId)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401350. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = CreateThread(lpThreadAttributes,dwStackSize,lpStartAddress,lpParameter,dwCreationFlags,
                        lpThreadId);
  return pvVar1;
}


// ====================================================================== //
// addr:      00401350
// name:      CreateThread
// signature: (none)
// body_size: 6
// callers (1): FUN_004053b4
// callees (0): (none)
// ====================================================================== //


HANDLE __stdcall
CreateThread(LPSECURITY_ATTRIBUTES lpThreadAttributes,SIZE_T dwStackSize,
            LPTHREAD_START_ROUTINE lpStartAddress,LPVOID lpParameter,DWORD dwCreationFlags,
            LPDWORD lpThreadId)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401350. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = CreateThread(lpThreadAttributes,dwStackSize,lpStartAddress,lpParameter,dwCreationFlags,
                        lpThreadId);
  return pvVar1;
}


// ====================================================================== //
// addr:      0040900c
// name:      CreateWindowExA
// signature: (none)
// body_size: 6
// callers (2): FUN_0040901c, FUN_004090cc
// callees (0): (none)
// ====================================================================== //


HWND __stdcall
CreateWindowExA(DWORD dwExStyle,LPCSTR lpClassName,LPCSTR lpWindowName,DWORD dwStyle,int X,int Y,
               int nWidth,int nHeight,HWND hWndParent,HMENU hMenu,HINSTANCE hInstance,LPVOID lpParam
               )

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040900c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateWindowExA(dwExStyle,lpClassName,lpWindowName,dwStyle,X,Y,nWidth,nHeight,hWndParent,
                           hMenu,hInstance,lpParam);
  return pHVar1;
}


// ====================================================================== //
// addr:      00409014
// name:      CreateWindowExW
// signature: (none)
// body_size: 6
// callers (1): FUN_00409074
// callees (0): (none)
// ====================================================================== //


HWND __stdcall
CreateWindowExW(DWORD dwExStyle,LPCWSTR lpClassName,LPCWSTR lpWindowName,DWORD dwStyle,int X,int Y,
               int nWidth,int nHeight,HWND hWndParent,HMENU hMenu,HINSTANCE hInstance,LPVOID lpParam
               )

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00409014. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateWindowExW(dwExStyle,lpClassName,lpWindowName,dwStyle,X,Y,nWidth,nHeight,hWndParent,
                           hMenu,hInstance,lpParam);
  return pHVar1;
}


// ====================================================================== //
// addr:      0040887c
// name:      DefFrameProcA
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


LRESULT __stdcall DefFrameProcA(HWND hWnd,HWND hWndMDIClient,UINT uMsg,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040887c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = DefFrameProcA(hWnd,hWndMDIClient,uMsg,wParam,lParam);
  return LVar1;
}


// ====================================================================== //
// addr:      0040888c
// name:      DefWindowProcA
// signature: (none)
// body_size: 6
// callers (6): FUN_004445a4, FUN_0047b9f8, FUN_0047c19c, FUN_0047c24c, FUN_004855c0, FUN_0048fd38
// callees (0): (none)
// ====================================================================== //


LRESULT __stdcall DefWindowProcA(HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040888c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = DefWindowProcA(hWnd,Msg,wParam,lParam);
  return LVar1;
}


// ====================================================================== //
// addr:      00408894
// name:      DefWindowProcW
// signature: (none)
// body_size: 6
// callers (1): FUN_008e0368
// callees (0): (none)
// ====================================================================== //


LRESULT __stdcall DefWindowProcW(HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408894. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = DefWindowProcW(hWnd,Msg,wParam,lParam);
  return LVar1;
}


// ====================================================================== //
// addr:      004014bc
// name:      DeleteCriticalSection
// signature: (none)
// body_size: 6
// callers (1): FUN_00401da4
// callees (0): (none)
// ====================================================================== //


void __stdcall DeleteCriticalSection(LPCRITICAL_SECTION lpCriticalSection)

{
                    /* WARNING: Could not recover jumptable at 0x004014bc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DeleteCriticalSection(lpCriticalSection);
  return;
}


// ====================================================================== //
// addr:      004014bc
// name:      DeleteCriticalSection
// signature: (none)
// body_size: 6
// callers (1): FUN_00401da4
// callees (0): (none)
// ====================================================================== //


void __stdcall DeleteCriticalSection(LPCRITICAL_SECTION lpCriticalSection)

{
                    /* WARNING: Could not recover jumptable at 0x004014bc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DeleteCriticalSection(lpCriticalSection);
  return;
}


// ====================================================================== //
// addr:      00408534
// name:      DeleteDC
// signature: (none)
// body_size: 6
// callers (13): FUN_004322a8, FUN_0043305c, FUN_004331f0, FUN_0043373c, FUN_00433efc, FUN_004363fc, FUN_00436654, FUN_0043675c, ... +5 more
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall DeleteDC(HDC hdc)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408534. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DeleteDC(hdc);
  return BVar1;
}


// ====================================================================== //
// addr:      0040853c
// name:      DeleteEnhMetaFile
// signature: (none)
// body_size: 6
// callers (1): FUN_00435a1c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall DeleteEnhMetaFile(HENHMETAFILE hmf)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040853c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DeleteEnhMetaFile(hmf);
  return BVar1;
}


// ====================================================================== //
// addr:      00408184
// name:      DeleteFileA
// signature: (none)
// body_size: 6
// callers (1): FUN_0040cfe0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall DeleteFileA(LPCSTR lpFileName)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408184. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DeleteFileA(lpFileName);
  return BVar1;
}


// ====================================================================== //
// addr:      0040889c
// name:      DeleteMenu
// signature: (none)
// body_size: 6
// callers (3): FUN_0043d998, FUN_00477f00, FUN_0047b500
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall DeleteMenu(HMENU hMenu,UINT uPosition,UINT uFlags)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040889c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DeleteMenu(hMenu,uPosition,uFlags);
  return BVar1;
}


// ====================================================================== //
// addr:      00408544
// name:      DeleteObject
// signature: (none)
// body_size: 6
// callers (16): FUN_00430a98, FUN_00430e10, FUN_004331f0, FUN_00433834, FUN_00436e24, FUN_00437580, FUN_00437a2c, FUN_00437d74, ... +8 more
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall DeleteObject(HGDIOBJ ho)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408544. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DeleteObject(ho);
  return BVar1;
}


// ====================================================================== //
// addr:      0040854c
// name:      DescribePixelFormat
// signature: (none)
// body_size: 6
// callers (1): FUN_005786c0
// callees (0): (none)
// ====================================================================== //


int __stdcall DescribePixelFormat(HDC hdc,int iPixelFormat,UINT nBytes,LPPIXELFORMATDESCRIPTOR ppfd)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040854c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = DescribePixelFormat(hdc,iPixelFormat,nBytes,ppfd);
  return iVar1;
}


// ====================================================================== //
// addr:      004088a4
// name:      DestroyCaret
// signature: (none)
// body_size: 6
// callers (1): FUN_008b2850
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall DestroyCaret(void)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088a4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DestroyCaret();
  return BVar1;
}


// ====================================================================== //
// addr:      004088ac
// name:      DestroyCursor
// signature: (none)
// body_size: 6
// callers (3): FUN_0047a3bc, FUN_0047a434, FUN_005a62f0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall DestroyCursor(HCURSOR hCursor)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DestroyCursor(hCursor);
  return BVar1;
}


// ====================================================================== //
// addr:      004088bc
// name:      DestroyMenu
// signature: (none)
// body_size: 6
// callers (1): FUN_00481824
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall DestroyMenu(HMENU hMenu)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088bc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DestroyMenu(hMenu);
  return BVar1;
}


// ====================================================================== //
// addr:      004088c4
// name:      DestroyWindow
// signature: (none)
// body_size: 6
// callers (2): FUN_0042f5d4, FUN_0048f718
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall DestroyWindow(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DestroyWindow(hWnd);
  return BVar1;
}


// ====================================================================== //
// addr:      008d1564
// name:      Direct3DCreate9
// signature: (none)
// body_size: 6
// callers (1): FUN_008d156c
// callees (0): (none)
// ====================================================================== //


void Direct3DCreate9(void)

{
                    /* WARNING: Could not recover jumptable at 0x008d1564. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  Direct3DCreate9();
  return;
}


// ====================================================================== //
// addr:      004088cc
// name:      DispatchMessageA
// signature: (none)
// body_size: 6
// callers (2): FUN_0047c630, FUN_005f9b94
// callees (0): (none)
// ====================================================================== //


LRESULT __stdcall DispatchMessageA(MSG *lpMsg)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = DispatchMessageA(lpMsg);
  return LVar1;
}


// ====================================================================== //
// addr:      004088d4
// name:      DispatchMessageW
// signature: (none)
// body_size: 6
// callers (1): FUN_008e0850
// callees (0): (none)
// ====================================================================== //


LRESULT __stdcall DispatchMessageW(MSG *lpMsg)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088d4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = DispatchMessageW(lpMsg);
  return LVar1;
}


// ====================================================================== //
// addr:      0043dc14
// name:      DragAcceptFiles
// signature: (none)
// body_size: 6
// callers (1): FUN_008b921c
// callees (0): (none)
// ====================================================================== //


void __stdcall DragAcceptFiles(HWND hWnd,BOOL fAccept)

{
                    /* WARNING: Could not recover jumptable at 0x0043dc14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DragAcceptFiles(hWnd,fAccept);
  return;
}


// ====================================================================== //
// addr:      0043dc1c
// name:      DragFinish
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


void __stdcall DragFinish(HDROP hDrop)

{
                    /* WARNING: Could not recover jumptable at 0x0043dc1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DragFinish(hDrop);
  return;
}


// ====================================================================== //
// addr:      0043dc24
// name:      DragQueryFileA
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


UINT __stdcall DragQueryFileA(HDROP hDrop,UINT iFile,LPSTR lpszFile,UINT cch)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043dc24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = DragQueryFileA(hDrop,iFile,lpszFile,cch);
  return UVar1;
}


// ====================================================================== //
// addr:      0043dc2c
// name:      DragQueryPoint
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall DragQueryPoint(HDROP hDrop,LPPOINT lppt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043dc2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DragQueryPoint(hDrop,lppt);
  return BVar1;
}


// ====================================================================== //
// addr:      004088dc
// name:      DrawEdge
// signature: (none)
// body_size: 6
// callers (9): FUN_0043d584, FUN_004482f8, FUN_0045a120, FUN_004819e4, FUN_00481c34, FUN_0048255c, FUN_00490360, FUN_0049317c, ... +1 more
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall DrawEdge(HDC hdc,LPRECT qrc,UINT edge,UINT grfFlags)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088dc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DrawEdge(hdc,qrc,edge,grfFlags);
  return BVar1;
}


// ====================================================================== //
// addr:      004088e4
// name:      DrawFocusRect
// signature: (none)
// body_size: 6
// callers (4): FUN_0043269c, FUN_0046b3dc, FUN_0046d84c, FUN_005ea914
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall DrawFocusRect(HDC hDC,RECT *lprc)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088e4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DrawFocusRect(hDC,lprc);
  return BVar1;
}


// ====================================================================== //
// addr:      004088ec
// name:      DrawFrameControl
// signature: (none)
// body_size: 6
// callers (2): FUN_004482f8, FUN_004954ec
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall DrawFrameControl(HDC param_1,LPRECT param_2,UINT param_3,UINT param_4)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088ec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DrawFrameControl(param_1,param_2,param_3,param_4);
  return BVar1;
}


// ====================================================================== //
// addr:      004088f4
// name:      DrawIcon
// signature: (none)
// body_size: 6
// callers (1): FUN_0047ba34
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall DrawIcon(HDC hDC,int X,int Y,HICON hIcon)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088f4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DrawIcon(hDC,X,Y,hIcon);
  return BVar1;
}


// ====================================================================== //
// addr:      004088fc
// name:      DrawIconEx
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
DrawIconEx(HDC hdc,int xLeft,int yTop,HICON hIcon,int cxWidth,int cyWidth,UINT istepIfAniCur,
          HBRUSH hbrFlickerFreeDraw,UINT diFlags)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088fc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DrawIconEx(hdc,xLeft,yTop,hIcon,cxWidth,cyWidth,istepIfAniCur,hbrFlickerFreeDraw,diFlags);
  return BVar1;
}


// ====================================================================== //
// addr:      00408904
// name:      DrawMenuBar
// signature: (none)
// body_size: 6
// callers (5): FUN_00476954, FUN_0048493c, FUN_00484ca0, FUN_004854a8, FUN_008e1874
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall DrawMenuBar(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408904. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DrawMenuBar(hWnd);
  return BVar1;
}


// ====================================================================== //
// addr:      0040890c
// name:      DrawTextA
// signature: (none)
// body_size: 6
// callers (8): FUN_004404f4, FUN_00447ca4, FUN_00447d84, FUN_00467ba0, FUN_004680cc, FUN_004819e4, FUN_004937f0, FUN_00493bac
// callees (0): (none)
// ====================================================================== //


int __stdcall DrawTextA(HDC hdc,LPCSTR lpchText,int cchText,LPRECT lprc,UINT format)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040890c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = DrawTextA(hdc,lpchText,cchText,lprc,format);
  return iVar1;
}


// ====================================================================== //
// addr:      0040890c
// name:      DrawTextA
// signature: (none)
// body_size: 6
// callers (8): FUN_004404f4, FUN_00447ca4, FUN_00447d84, FUN_00467ba0, FUN_004680cc, FUN_004819e4, FUN_004937f0, FUN_00493bac
// callees (0): (none)
// ====================================================================== //


int __stdcall DrawTextA(HDC hdc,LPCSTR lpchText,int cchText,LPRECT lprc,UINT format)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040890c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = DrawTextA(hdc,lpchText,cchText,lprc,format);
  return iVar1;
}


// ====================================================================== //
// addr:      0040891c
// name:      DrawTextW
// signature: (none)
// body_size: 6
// callers (1): FUN_008d3c88
// callees (0): (none)
// ====================================================================== //


int __stdcall DrawTextW(HDC hdc,LPCWSTR lpchText,int cchText,LPRECT lprc,UINT format)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040891c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = DrawTextW(hdc,lpchText,cchText,lprc,format);
  return iVar1;
}


// ====================================================================== //
// addr:      00408924
// name:      EmptyClipboard
// signature: (none)
// body_size: 6
// callers (2): FUN_00440118, FUN_008ab6d8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall EmptyClipboard(void)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408924. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = EmptyClipboard();
  return BVar1;
}


// ====================================================================== //
// addr:      0040892c
// name:      EnableMenuItem
// signature: (none)
// body_size: 6
// callers (2): FUN_00477f00, FUN_0048332c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall EnableMenuItem(HMENU hMenu,UINT uIDEnableItem,UINT uEnable)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040892c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = EnableMenuItem(hMenu,uIDEnableItem,uEnable);
  return BVar1;
}


// ====================================================================== //
// addr:      00408934
// name:      EnableScrollBar
// signature: (none)
// body_size: 6
// callers (1): FUN_008b2024
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall EnableScrollBar(HWND hWnd,UINT wSBflags,UINT wArrows)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408934. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = EnableScrollBar(hWnd,wSBflags,wArrows);
  return BVar1;
}


// ====================================================================== //
// addr:      0040893c
// name:      EnableWindow
// signature: (none)
// body_size: 6
// callers (2): FUN_0047353c, FUN_00491810
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall EnableWindow(HWND hWnd,BOOL bEnable)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040893c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = EnableWindow(hWnd,bEnable);
  return BVar1;
}


// ====================================================================== //
// addr:      00408944
// name:      EndPaint
// signature: (none)
// body_size: 6
// callers (3): FUN_0047ba34, FUN_0048ffd8, FUN_004904b4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall EndPaint(HWND hWnd,PAINTSTRUCT *lpPaint)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408944. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = EndPaint(hWnd,lpPaint);
  return BVar1;
}


// ====================================================================== //
// addr:      004014ac
// name:      EnterCriticalSection
// signature: (none)
// body_size: 6
// callers (6): FUN_00401ccc, FUN_00401da4, FUN_00402528, FUN_004026d4, FUN_00402ab0, FUN_00402ba0
// callees (0): (none)
// ====================================================================== //


void __stdcall EnterCriticalSection(LPCRITICAL_SECTION lpCriticalSection)

{
                    /* WARNING: Could not recover jumptable at 0x004014ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  EnterCriticalSection(lpCriticalSection);
  return;
}


// ====================================================================== //
// addr:      004014ac
// name:      EnterCriticalSection
// signature: (none)
// body_size: 6
// callers (6): FUN_00401ccc, FUN_00401da4, FUN_00402528, FUN_004026d4, FUN_00402ab0, FUN_00402ba0
// callees (0): (none)
// ====================================================================== //


void __stdcall EnterCriticalSection(LPCRITICAL_SECTION lpCriticalSection)

{
                    /* WARNING: Could not recover jumptable at 0x004014ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  EnterCriticalSection(lpCriticalSection);
  return;
}


// ====================================================================== //
// addr:      00408194
// name:      EnumCalendarInfoA
// signature: (none)
// body_size: 6
// callers (1): FUN_0041086c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
EnumCalendarInfoA(CALINFO_ENUMPROCA lpCalInfoEnumProc,LCID Locale,CALID Calendar,CALTYPE CalType)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408194. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = EnumCalendarInfoA(lpCalInfoEnumProc,Locale,Calendar,CalType);
  return BVar1;
}


// ====================================================================== //
// addr:      0040894c
// name:      EnumClipboardFormats
// signature: (none)
// body_size: 6
// callers (1): FUN_0044671c
// callees (0): (none)
// ====================================================================== //


UINT __stdcall EnumClipboardFormats(UINT format)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040894c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = EnumClipboardFormats(format);
  return UVar1;
}


// ====================================================================== //
// addr:      0040895c
// name:      EnumThreadWindows
// signature: (none)
// body_size: 6
// callers (5): FUN_0046ee78, FUN_00473488, FUN_004735f0, FUN_0047366c, FUN_00489480
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall EnumThreadWindows(DWORD dwThreadId,WNDENUMPROC lpfn,LPARAM lParam)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040895c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = EnumThreadWindows(dwThreadId,lpfn,lParam);
  return BVar1;
}


// ====================================================================== //
// addr:      00408964
// name:      EnumWindows
// signature: (none)
// body_size: 6
// callers (2): FUN_0046edb4, FUN_0047b780
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall EnumWindows(WNDENUMPROC lpEnumFunc,LPARAM lParam)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408964. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = EnumWindows(lpEnumFunc,lParam);
  return BVar1;
}


// ====================================================================== //
// addr:      0040896c
// name:      EqualRect
// signature: (none)
// body_size: 6
// callers (1): FUN_0048bef0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall EqualRect(RECT *lprc1,RECT *lprc2)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040896c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = EqualRect(lprc1,lprc2);
  return BVar1;
}


// ====================================================================== //
// addr:      00408554
// name:      ExcludeClipRect
// signature: (none)
// body_size: 6
// callers (6): FUN_0043d584, FUN_004525e8, FUN_004615f0, FUN_00467ba0, FUN_0048ffd8, FUN_0049317c
// callees (0): (none)
// ====================================================================== //


int __stdcall ExcludeClipRect(HDC hdc,int left,int top,int right,int bottom)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408554. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = ExcludeClipRect(hdc,left,top,right,bottom);
  return iVar1;
}


// ====================================================================== //
// addr:      00401360
// name:      ExitProcess
// signature: (none)
// body_size: 6
// callers (1): FUN_00405264
// callees (0): (none)
// ====================================================================== //


void __stdcall ExitProcess(UINT uExitCode)

{
                    /* WARNING: Could not recover jumptable at 0x00401360. Too many branches */
                    /* WARNING: Subroutine does not return */
                    /* WARNING: Treating indirect jump as call */
  ExitProcess(uExitCode);
  return;
}


// ====================================================================== //
// addr:      00401358
// name:      ExitThread
// signature: (none)
// body_size: 6
// callers (1): FUN_004053f8
// callees (0): (none)
// ====================================================================== //


void __stdcall ExitThread(DWORD dwExitCode)

{
                    /* WARNING: Could not recover jumptable at 0x00401358. Too many branches */
                    /* WARNING: Subroutine does not return */
                    /* WARNING: Treating indirect jump as call */
  ExitThread(dwExitCode);
  return;
}


// ====================================================================== //
// addr:      0040855c
// name:      ExtCreatePen
// signature: (none)
// body_size: 6
// callers (1): FUN_005ea69c
// callees (0): (none)
// ====================================================================== //


HPEN __stdcall
ExtCreatePen(DWORD iPenStyle,DWORD cWidth,LOGBRUSH *plbrush,DWORD cStyle,DWORD *pstyle)

{
  HPEN pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040855c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = ExtCreatePen(iPenStyle,cWidth,plbrush,cStyle,pstyle);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408564
// name:      ExtFloodFill
// signature: (none)
// body_size: 6
// callers (1): FUN_0043270c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ExtFloodFill(HDC hdc,int x,int y,COLORREF color,UINT type)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408564. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ExtFloodFill(hdc,x,y,color,type);
  return BVar1;
}


// ====================================================================== //
// addr:      0040856c
// name:      ExtTextOutA
// signature: (none)
// body_size: 6
// callers (2): FUN_00432920, FUN_004329ac
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
ExtTextOutA(HDC hdc,int x,int y,UINT options,RECT *lprect,LPCSTR lpString,UINT c,INT *lpDx)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040856c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ExtTextOutA(hdc,x,y,options,lprect,lpString,c,lpDx);
  return BVar1;
}


// ====================================================================== //
// addr:      00408574
// name:      ExtTextOutW
// signature: (none)
// body_size: 6
// callers (1): FUN_008d3f9c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
ExtTextOutW(HDC hdc,int x,int y,UINT options,RECT *lprect,LPCWSTR lpString,UINT c,INT *lpDx)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408574. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ExtTextOutW(hdc,x,y,options,lprect,lpString,c,lpDx);
  return BVar1;
}


// ====================================================================== //
// addr:      0040819c
// name:      FileTimeToDosDateTime
// signature: (none)
// body_size: 6
// callers (2): FUN_0040ce48, FUN_0040cee4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall FileTimeToDosDateTime(FILETIME *lpFileTime,LPWORD lpFatDate,LPWORD lpFatTime)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040819c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = FileTimeToDosDateTime(lpFileTime,lpFatDate,lpFatTime);
  return BVar1;
}


// ====================================================================== //
// addr:      004081a4
// name:      FileTimeToLocalFileTime
// signature: (none)
// body_size: 6
// callers (2): FUN_0040ce48, FUN_0040cee4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall FileTimeToLocalFileTime(FILETIME *lpFileTime,LPFILETIME lpLocalFileTime)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004081a4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = FileTimeToLocalFileTime(lpFileTime,lpLocalFileTime);
  return BVar1;
}


// ====================================================================== //
// addr:      00408974
// name:      FillRect
// signature: (none)
// body_size: 6
// callers (6): FUN_004326d0, FUN_0043675c, FUN_0043d584, FUN_004615f0, FUN_00490778, FUN_0049317c
// callees (0): (none)
// ====================================================================== //


int __stdcall FillRect(HDC hDC,RECT *lprc,HBRUSH hbr)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408974. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = FillRect(hDC,lprc,hbr);
  return iVar1;
}


// ====================================================================== //
// addr:      00401370
// name:      FindClose
// signature: (none)
// body_size: 6
// callers (1): FUN_00406fd8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall FindClose(HANDLE hFindFile)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401370. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = FindClose(hFindFile);
  return BVar1;
}


// ====================================================================== //
// addr:      00401370
// name:      FindClose
// signature: (none)
// body_size: 6
// callers (1): FUN_00406fd8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall FindClose(HANDLE hFindFile)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401370. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = FindClose(hFindFile);
  return BVar1;
}


// ====================================================================== //
// addr:      00401378
// name:      FindFirstFileA
// signature: (none)
// body_size: 6
// callers (1): FUN_00406fd8
// callees (0): (none)
// ====================================================================== //


HANDLE __stdcall FindFirstFileA(LPCSTR lpFileName,LPWIN32_FIND_DATAA lpFindFileData)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401378. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = FindFirstFileA(lpFileName,lpFindFileData);
  return pvVar1;
}


// ====================================================================== //
// addr:      00401378
// name:      FindFirstFileA
// signature: (none)
// body_size: 6
// callers (1): FUN_00406fd8
// callees (0): (none)
// ====================================================================== //


HANDLE __stdcall FindFirstFileA(LPCSTR lpFileName,LPWIN32_FIND_DATAA lpFindFileData)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401378. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = FindFirstFileA(lpFileName,lpFindFileData);
  return pvVar1;
}


// ====================================================================== //
// addr:      004081bc
// name:      FindNextFileA
// signature: (none)
// body_size: 6
// callers (2): FUN_0040cee4, FUN_0040cfa0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall FindNextFileA(HANDLE hFindFile,LPWIN32_FIND_DATAA lpFindFileData)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004081bc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = FindNextFileA(hFindFile,lpFindFileData);
  return BVar1;
}


// ====================================================================== //
// addr:      004081c4
// name:      FindResourceA
// signature: (none)
// body_size: 6
// callers (3): FUN_00424724, FUN_00428838, FUN_008d3d28
// callees (0): (none)
// ====================================================================== //


HRSRC __stdcall FindResourceA(HMODULE hModule,LPCSTR lpName,LPCSTR lpType)

{
  HRSRC pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004081c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = FindResourceA(hModule,lpName,lpType);
  return pHVar1;
}


// ====================================================================== //
// addr:      0040897c
// name:      FindWindowA
// signature: (none)
// body_size: 6
// callers (2): FUN_00409124, FUN_0057b550
// callees (0): (none)
// ====================================================================== //


HWND __stdcall FindWindowA(LPCSTR lpClassName,LPCSTR lpWindowName)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040897c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = FindWindowA(lpClassName,lpWindowName);
  return pHVar1;
}


// ====================================================================== //
// addr:      004081cc
// name:      FlushInstructionCache
// signature: (none)
// body_size: 6
// callers (5): FUN_0041486c, FUN_004149f0, FUN_0051f148, FUN_0051f1a0, FUN_0051f1c0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall FlushInstructionCache(HANDLE hProcess,LPCVOID lpBaseAddress,SIZE_T dwSize)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004081cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = FlushInstructionCache(hProcess,lpBaseAddress,dwSize);
  return BVar1;
}


// ====================================================================== //
// addr:      004081d4
// name:      FormatMessageA
// signature: (none)
// body_size: 6
// callers (2): FUN_00410598, FUN_00432fa4
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall
FormatMessageA(DWORD dwFlags,LPCVOID lpSource,DWORD dwMessageId,DWORD dwLanguageId,LPSTR lpBuffer,
              DWORD nSize,va_list *Arguments)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004081d4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = FormatMessageA(dwFlags,lpSource,dwMessageId,dwLanguageId,lpBuffer,nSize,Arguments);
  return DVar1;
}


// ====================================================================== //
// addr:      004081d4
// name:      FormatMessageA
// signature: (none)
// body_size: 6
// callers (2): FUN_00410598, FUN_00432fa4
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall
FormatMessageA(DWORD dwFlags,LPCVOID lpSource,DWORD dwMessageId,DWORD dwLanguageId,LPSTR lpBuffer,
              DWORD nSize,va_list *Arguments)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004081d4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = FormatMessageA(dwFlags,lpSource,dwMessageId,dwLanguageId,lpBuffer,nSize,Arguments);
  return DVar1;
}


// ====================================================================== //
// addr:      004081e4
// name:      FormatMessageW
// signature: (none)
// body_size: 6
// callers (1): FUN_008e550c
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall
FormatMessageW(DWORD dwFlags,LPCVOID lpSource,DWORD dwMessageId,DWORD dwLanguageId,LPWSTR lpBuffer,
              DWORD nSize,va_list *Arguments)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004081e4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = FormatMessageW(dwFlags,lpSource,dwMessageId,dwLanguageId,lpBuffer,nSize,Arguments);
  return DVar1;
}


// ====================================================================== //
// addr:      00408984
// name:      FrameRect
// signature: (none)
// body_size: 6
// callers (2): FUN_0043275c, FUN_00490130
// callees (0): (none)
// ====================================================================== //


int __stdcall FrameRect(HDC hDC,RECT *lprc,HBRUSH hbr)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408984. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = FrameRect(hDC,lprc,hbr);
  return iVar1;
}


// ====================================================================== //
// addr:      0040820c
// name:      FreeResource
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall FreeResource(HGLOBAL hResData)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040820c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = FreeResource(hResData);
  return BVar1;
}


// ====================================================================== //
// addr:      0040857c
// name:      GdiFlush
// signature: (none)
// body_size: 6
// callers (1): FUN_00437770
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GdiFlush(void)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040857c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GdiFlush();
  return BVar1;
}


// ====================================================================== //
// addr:      00408214
// name:      GetACP
// signature: (none)
// body_size: 6
// callers (3): FUN_00411e28, FUN_00414b10, FUN_008e4f58
// callees (0): (none)
// ====================================================================== //


UINT __stdcall GetACP(void)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408214. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetACP();
  return UVar1;
}


// ====================================================================== //
// addr:      00421bc0
// name:      GetActiveObject
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


HRESULT __stdcall GetActiveObject(IID *rclsid,void *pvReserved,IUnknown **ppunk)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00421bc0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = GetActiveObject(rclsid,pvReserved,ppunk);
  return HVar1;
}


// ====================================================================== //
// addr:      0040898c
// name:      GetActiveWindow
// signature: (none)
// body_size: 6
// callers (3): FUN_0047366c, FUN_00479224, FUN_0047ca14
// callees (0): (none)
// ====================================================================== //


HWND __stdcall GetActiveWindow(void)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040898c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetActiveWindow();
  return pHVar1;
}


// ====================================================================== //
// addr:      00408994
// name:      GetAsyncKeyState
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


SHORT __stdcall GetAsyncKeyState(int vKey)

{
  SHORT SVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408994. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SVar1 = GetAsyncKeyState(vKey);
  return SVar1;
}


// ====================================================================== //
// addr:      00408584
// name:      GetBitmapBits
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


LONG __stdcall GetBitmapBits(HBITMAP hbit,LONG cb,LPVOID lpvBits)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408584. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = GetBitmapBits(hbit,cb,lpvBits);
  return LVar1;
}


// ====================================================================== //
// addr:      0040858c
// name:      GetBrushOrgEx
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetBrushOrgEx(HDC hdc,LPPOINT lppt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040858c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetBrushOrgEx(hdc,lppt);
  return BVar1;
}


// ====================================================================== //
// addr:      0040821c
// name:      GetCPInfo
// signature: (none)
// body_size: 6
// callers (1): FUN_00411e9c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetCPInfo(UINT CodePage,LPCPINFO lpCPInfo)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040821c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetCPInfo(CodePage,lpCPInfo);
  return BVar1;
}


// ====================================================================== //
// addr:      0040899c
// name:      GetCapture
// signature: (none)
// body_size: 6
// callers (11): FUN_00458ef8, FUN_0045ddec, FUN_0045ec7c, FUN_00479224, FUN_0047c4d8, FUN_00488cb4, FUN_0048fca4, FUN_0048fd38, ... +3 more
// callees (0): (none)
// ====================================================================== //


HWND __stdcall GetCapture(void)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040899c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetCapture();
  return pHVar1;
}


// ====================================================================== //
// addr:      00408594
// name:      GetCharABCWidthsA
// signature: (none)
// body_size: 6
// callers (1): FUN_008aea14
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetCharABCWidthsA(HDC hdc,UINT wFirst,UINT wLast,LPABC lpABC)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408594. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetCharABCWidthsA(hdc,wFirst,wLast,lpABC);
  return BVar1;
}


// ====================================================================== //
// addr:      0040859c
// name:      GetCharWidthA
// signature: (none)
// body_size: 6
// callers (1): FUN_008aea14
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetCharWidthA(HDC hdc,UINT iFirst,UINT iLast,LPINT lpBuffer)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040859c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetCharWidthA(hdc,iFirst,iLast,lpBuffer);
  return BVar1;
}


// ====================================================================== //
// addr:      004089ac
// name:      GetClassInfoA
// signature: (none)
// body_size: 6
// callers (5): FUN_0042f520, FUN_0047b500, FUN_0048f0dc, FUN_0048f2dc, FUN_00577da8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetClassInfoA(HINSTANCE hInstance,LPCSTR lpClassName,LPWNDCLASSA lpWndClass)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetClassInfoA(hInstance,lpClassName,lpWndClass);
  return BVar1;
}


// ====================================================================== //
// addr:      004089b4
// name:      GetClassInfoW
// signature: (none)
// body_size: 6
// callers (2): FUN_008e38f0, FUN_008e3a88
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetClassInfoW(HINSTANCE hInstance,LPCWSTR lpClassName,LPWNDCLASSW lpWndClass)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089b4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetClassInfoW(hInstance,lpClassName,lpWndClass);
  return BVar1;
}


// ====================================================================== //
// addr:      004089bc
// name:      GetClassNameA
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


int __stdcall GetClassNameA(HWND hWnd,LPSTR lpClassName,int nMaxCount)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089bc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetClassNameA(hWnd,lpClassName,nMaxCount);
  return iVar1;
}


// ====================================================================== //
// addr:      004089c4
// name:      GetClassNameW
// signature: (none)
// body_size: 6
// callers (1): FUN_008e33dc
// callees (0): (none)
// ====================================================================== //


int __stdcall GetClassNameW(HWND hWnd,LPWSTR lpClassName,int nMaxCount)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetClassNameW(hWnd,lpClassName,nMaxCount);
  return iVar1;
}


// ====================================================================== //
// addr:      004089cc
// name:      GetClientRect
// signature: (none)
// body_size: 6
// callers (5): FUN_0043d584, FUN_0043f564, FUN_004923ec, FUN_0049317c, FUN_005e9960
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetClientRect(HWND hWnd,LPRECT lpRect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetClientRect(hWnd,lpRect);
  return BVar1;
}


// ====================================================================== //
// addr:      004085a4
// name:      GetClipBox
// signature: (none)
// body_size: 6
// callers (1): FUN_00432c30
// callees (0): (none)
// ====================================================================== //


int __stdcall GetClipBox(HDC hdc,LPRECT lprect)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085a4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetClipBox(hdc,lprect);
  return iVar1;
}


// ====================================================================== //
// addr:      004089d4
// name:      GetClipboardData
// signature: (none)
// body_size: 6
// callers (4): FUN_00436118, FUN_004462e8, FUN_00446440, FUN_004466c8
// callees (0): (none)
// ====================================================================== //


HANDLE __stdcall GetClipboardData(UINT uFormat)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089d4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GetClipboardData(uFormat);
  return pvVar1;
}


// ====================================================================== //
// addr:      00401388
// name:      GetCommandLineA
// signature: (none)
// body_size: 6
// callers (2): FUN_004032a8, FUN_00403310
// callees (0): (none)
// ====================================================================== //


LPSTR __stdcall GetCommandLineA(void)

{
  LPSTR pCVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401388. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pCVar1 = GetCommandLineA();
  return pCVar1;
}


// ====================================================================== //
// addr:      00408224
// name:      GetComputerNameA
// signature: (none)
// body_size: 6
// callers (1): FUN_00606788
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetComputerNameA(LPSTR lpBuffer,LPDWORD nSize)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408224. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetComputerNameA(lpBuffer,nSize);
  return BVar1;
}


// ====================================================================== //
// addr:      0040822c
// name:      GetConsoleScreenBufferInfo
// signature: (none)
// body_size: 6
// callers (1): ConsoleClear
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
GetConsoleScreenBufferInfo
          (HANDLE hConsoleOutput,PCONSOLE_SCREEN_BUFFER_INFO lpConsoleScreenBufferInfo)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040822c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetConsoleScreenBufferInfo(hConsoleOutput,lpConsoleScreenBufferInfo);
  return BVar1;
}


// ====================================================================== //
// addr:      004085ac
// name:      GetCurrentPositionEx
// signature: (none)
// body_size: 6
// callers (1): FUN_00432b78
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetCurrentPositionEx(HDC hdc,LPPOINT lppt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetCurrentPositionEx(hdc,lppt);
  return BVar1;
}


// ====================================================================== //
// addr:      00408234
// name:      GetCurrentProcess
// signature: (none)
// body_size: 6
// callers (6): FUN_0041486c, FUN_004149f0, FUN_0051f148, FUN_0051f1a0, FUN_0051f1c0, FUN_008921b4
// callees (0): (none)
// ====================================================================== //


HANDLE __stdcall GetCurrentProcess(void)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408234. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GetCurrentProcess();
  return pvVar1;
}


// ====================================================================== //
// addr:      0040823c
// name:      GetCurrentProcessId
// signature: (none)
// body_size: 6
// callers (6): FUN_00488964, FUN_00488998, FUN_00489870, FUN_00497140, FUN_00607d08, FUN_008e42dc
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetCurrentProcessId(void)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040823c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetCurrentProcessId();
  return DVar1;
}


// ====================================================================== //
// addr:      00401440
// name:      GetCurrentThreadId
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetCurrentThreadId(void)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401440. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetCurrentThreadId();
  return DVar1;
}


// ====================================================================== //
// addr:      00401440
// name:      GetCurrentThreadId
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetCurrentThreadId(void)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401440. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetCurrentThreadId();
  return DVar1;
}


// ====================================================================== //
// addr:      004089dc
// name:      GetCursor
// signature: (none)
// body_size: 6
// callers (2): FUN_0047d610, FUN_00489cec
// callees (0): (none)
// ====================================================================== //


HCURSOR __stdcall GetCursor(void)

{
  HCURSOR pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089dc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetCursor();
  return pHVar1;
}


// ====================================================================== //
// addr:      004089e4
// name:      GetCursorPos
// signature: (none)
// body_size: 6
// callers (15): FUN_00448730, FUN_00458ef8, FUN_0045e708, FUN_0047a7d4, FUN_0047d008, FUN_0047d44c, FUN_0047d55c, FUN_00489cec, ... +7 more
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetCursorPos(LPPOINT lpPoint)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089e4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetCursorPos(lpPoint);
  return BVar1;
}


// ====================================================================== //
// addr:      004089ec
// name:      GetDC
// signature: (none)
// body_size: 6
// callers (28): FUN_0043305c, FUN_0043358c, FUN_004336a4, FUN_00433834, FUN_00433a8c, FUN_00435fd0, FUN_00436654, FUN_0043675c, ... +20 more
// callees (0): (none)
// ====================================================================== //


HDC __stdcall GetDC(HWND hWnd)

{
  HDC pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089ec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetDC(hWnd);
  return pHVar1;
}


// ====================================================================== //
// addr:      004089f4
// name:      GetDCEx
// signature: (none)
// body_size: 6
// callers (2): FUN_00444e54, FUN_00496158
// callees (0): (none)
// ====================================================================== //


HDC __stdcall GetDCEx(HWND hWnd,HRGN hrgnClip,DWORD flags)

{
  HDC pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089f4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetDCEx(hWnd,hrgnClip,flags);
  return pHVar1;
}


// ====================================================================== //
// addr:      004085b4
// name:      GetDCOrgEx
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetDCOrgEx(HDC hdc,LPPOINT lppt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085b4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetDCOrgEx(hdc,lppt);
  return BVar1;
}


// ====================================================================== //
// addr:      004085bc
// name:      GetDIBColorTable
// signature: (none)
// body_size: 6
// callers (3): FUN_0043373c, FUN_0043675c, FUN_00438908
// callees (0): (none)
// ====================================================================== //


UINT __stdcall GetDIBColorTable(HDC hdc,UINT iStart,UINT cEntries,RGBQUAD *prgbq)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085bc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetDIBColorTable(hdc,iStart,cEntries,prgbq);
  return UVar1;
}


// ====================================================================== //
// addr:      004085c4
// name:      GetDIBits
// signature: (none)
// body_size: 6
// callers (2): FUN_00433efc, FUN_0043675c
// callees (0): (none)
// ====================================================================== //


int __stdcall
GetDIBits(HDC hdc,HBITMAP hbm,UINT start,UINT cLines,LPVOID lpvBits,LPBITMAPINFO lpbmi,UINT usage)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetDIBits(hdc,hbm,start,cLines,lpvBits,lpbmi,usage);
  return iVar1;
}


// ====================================================================== //
// addr:      0040824c
// name:      GetDateFormatA
// signature: (none)
// body_size: 6
// callers (2): FUN_0040f1c4, FUN_0040f330
// callees (0): (none)
// ====================================================================== //


int __stdcall
GetDateFormatA(LCID Locale,DWORD dwFlags,SYSTEMTIME *lpDate,LPCSTR lpFormat,LPSTR lpDateStr,
              int cchDate)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040824c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetDateFormatA(Locale,dwFlags,lpDate,lpFormat,lpDateStr,cchDate);
  return iVar1;
}


// ====================================================================== //
// addr:      004089fc
// name:      GetDesktopWindow
// signature: (none)
// body_size: 6
// callers (3): FUN_00488e74, FUN_00489a1c, FUN_00489cec
// callees (0): (none)
// ====================================================================== //


HWND __stdcall GetDesktopWindow(void)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089fc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetDesktopWindow();
  return pHVar1;
}


// ====================================================================== //
// addr:      004085cc
// name:      GetDeviceCaps
// signature: (none)
// body_size: 6
// callers (11): FUN_0043358c, FUN_004336a4, FUN_00433a8c, FUN_0043675c, FUN_00437a8c, FUN_004391a0, FUN_00479fa4, FUN_004d43cc, ... +3 more
// callees (0): (none)
// ====================================================================== //


int __stdcall GetDeviceCaps(HDC hdc,int index)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetDeviceCaps(hdc,index);
  return iVar1;
}


// ====================================================================== //
// addr:      00408254
// name:      GetDiskFreeSpaceA
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
GetDiskFreeSpaceA(LPCSTR lpRootPathName,LPDWORD lpSectorsPerCluster,LPDWORD lpBytesPerSector,
                 LPDWORD lpNumberOfFreeClusters,LPDWORD lpTotalNumberOfClusters)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408254. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetDiskFreeSpaceA(lpRootPathName,lpSectorsPerCluster,lpBytesPerSector,
                            lpNumberOfFreeClusters,lpTotalNumberOfClusters);
  return BVar1;
}


// ====================================================================== //
// addr:      00408a04
// name:      GetDlgItem
// signature: (none)
// body_size: 6
// callers (1): FUN_0043f564
// callees (0): (none)
// ====================================================================== //


HWND __stdcall GetDlgItem(HWND hDlg,int nIDDlgItem)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a04. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetDlgItem(hDlg,nIDDlgItem);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408a0c
// name:      GetDoubleClickTime
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


UINT __stdcall GetDoubleClickTime(void)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetDoubleClickTime();
  return UVar1;
}


// ====================================================================== //
// addr:      004085d4
// name:      GetEnhMetaFileBits
// signature: (none)
// body_size: 6
// callers (1): FUN_00435f44
// callees (0): (none)
// ====================================================================== //


UINT __stdcall GetEnhMetaFileBits(HENHMETAFILE hEMF,UINT nSize,LPBYTE lpData)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085d4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetEnhMetaFileBits(hEMF,nSize,lpData);
  return UVar1;
}


// ====================================================================== //
// addr:      004085dc
// name:      GetEnhMetaFileHeader
// signature: (none)
// body_size: 6
// callers (2): FUN_00435a1c, FUN_00436118
// callees (0): (none)
// ====================================================================== //


UINT __stdcall GetEnhMetaFileHeader(HENHMETAFILE hemf,UINT nSize,LPENHMETAHEADER lpEnhMetaHeader)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085dc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetEnhMetaFileHeader(hemf,nSize,lpEnhMetaHeader);
  return UVar1;
}


// ====================================================================== //
// addr:      004085e4
// name:      GetEnhMetaFilePaletteEntries
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


UINT __stdcall
GetEnhMetaFilePaletteEntries(HENHMETAFILE hemf,UINT nNumEntries,LPPALETTEENTRY lpPaletteEntries)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085e4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetEnhMetaFilePaletteEntries(hemf,nNumEntries,lpPaletteEntries);
  return UVar1;
}


// ====================================================================== //
// addr:      0040825c
// name:      GetExitCodeThread
// signature: (none)
// body_size: 6
// callers (1): FUN_0042e31c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetExitCodeThread(HANDLE hThread,LPDWORD lpExitCode)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040825c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetExitCodeThread(hThread,lpExitCode);
  return BVar1;
}


// ====================================================================== //
// addr:      00408264
// name:      GetFileAttributesA
// signature: (none)
// body_size: 6
// callers (2): FUN_0040cec0, FUN_004496b8
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetFileAttributesA(LPCSTR lpFileName)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408264. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetFileAttributesA(lpFileName);
  return DVar1;
}


// ====================================================================== //
// addr:      00401300
// name:      GetFileSize
// signature: (none)
// body_size: 6
// callers (1): FUN_004035d4
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetFileSize(HANDLE hFile,LPDWORD lpFileSizeHigh)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401300. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetFileSize(hFile,lpFileSizeHigh);
  return DVar1;
}


// ====================================================================== //
// addr:      00401300
// name:      GetFileSize
// signature: (none)
// body_size: 6
// callers (1): FUN_004035d4
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetFileSize(HANDLE hFile,LPDWORD lpFileSizeHigh)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401300. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetFileSize(hFile,lpFileSizeHigh);
  return DVar1;
}


// ====================================================================== //
// addr:      004012f8
// name:      GetFileType
// signature: (none)
// body_size: 6
// callers (1): FUN_004035d4
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetFileType(HANDLE hFile)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004012f8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetFileType(hFile);
  return DVar1;
}


// ====================================================================== //
// addr:      00408494
// name:      GetFileVersionInfoA
// signature: (none)
// body_size: 6
// callers (2): FUN_00411674, FUN_00891cf0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetFileVersionInfoA(LPCSTR lptstrFilename,DWORD dwHandle,DWORD dwLen,LPVOID lpData)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408494. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetFileVersionInfoA(lptstrFilename,dwHandle,dwLen,lpData);
  return BVar1;
}


// ====================================================================== //
// addr:      0040849c
// name:      GetFileVersionInfoSizeA
// signature: (none)
// body_size: 6
// callers (2): FUN_00411674, FUN_00891cf0
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetFileVersionInfoSizeA(LPCSTR lptstrFilename,LPDWORD lpdwHandle)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040849c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetFileVersionInfoSizeA(lptstrFilename,lpdwHandle);
  return DVar1;
}


// ====================================================================== //
// addr:      00408a14
// name:      GetFocus
// signature: (none)
// body_size: 6
// callers (6): FUN_00452fc8, FUN_004779e4, FUN_0047ba80, FUN_004922dc, FUN_005e5f40, FUN_005ea128
// callees (0): (none)
// ====================================================================== //


HWND __stdcall GetFocus(void)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetFocus();
  return pHVar1;
}


// ====================================================================== //
// addr:      004085ec
// name:      GetFontLanguageInfo
// signature: (none)
// body_size: 6
// callers (1): FUN_008a0848
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetFontLanguageInfo(HDC hdc)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085ec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetFontLanguageInfo(hdc);
  return DVar1;
}


// ====================================================================== //
// addr:      00408a1c
// name:      GetForegroundWindow
// signature: (none)
// body_size: 6
// callers (1): FUN_00490958
// callees (0): (none)
// ====================================================================== //


HWND __stdcall GetForegroundWindow(void)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetForegroundWindow();
  return pHVar1;
}


// ====================================================================== //
// addr:      00408274
// name:      GetFullPathNameA
// signature: (none)
// body_size: 6
// callers (1): FUN_0040d240
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall
GetFullPathNameA(LPCSTR lpFileName,DWORD nBufferLength,LPSTR lpBuffer,LPSTR *lpFilePart)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408274. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetFullPathNameA(lpFileName,nBufferLength,lpBuffer,lpFilePart);
  return DVar1;
}


// ====================================================================== //
// addr:      00408274
// name:      GetFullPathNameA
// signature: (none)
// body_size: 6
// callers (1): FUN_0040d240
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall
GetFullPathNameA(LPCSTR lpFileName,DWORD nBufferLength,LPSTR lpBuffer,LPSTR *lpFilePart)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408274. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetFullPathNameA(lpFileName,nBufferLength,lpBuffer,lpFilePart);
  return DVar1;
}


// ====================================================================== //
// addr:      00408284
// name:      GetFullPathNameW
// signature: (none)
// body_size: 6
// callers (1): FUN_008d3ac0
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall
GetFullPathNameW(LPCWSTR lpFileName,DWORD nBufferLength,LPWSTR lpBuffer,LPWSTR *lpFilePart)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408284. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetFullPathNameW(lpFileName,nBufferLength,lpBuffer,lpFilePart);
  return DVar1;
}


// ====================================================================== //
// addr:      004085f4
// name:      GetGlyphOutlineA
// signature: (none)
// body_size: 6
// callers (1): FUN_005406d8
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall
GetGlyphOutlineA(HDC hdc,UINT uChar,UINT fuFormat,LPGLYPHMETRICS lpgm,DWORD cjBuffer,LPVOID pvBuffer
                ,MAT2 *lpmat2)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085f4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetGlyphOutlineA(hdc,uChar,fuFormat,lpgm,cjBuffer,pvBuffer,lpmat2);
  return DVar1;
}


// ====================================================================== //
// addr:      004085fc
// name:      GetGlyphOutlineW
// signature: (none)
// body_size: 6
// callers (2): FUN_00540b9c, FUN_00540df0
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall
GetGlyphOutlineW(HDC hdc,UINT uChar,UINT fuFormat,LPGLYPHMETRICS lpgm,DWORD cjBuffer,LPVOID pvBuffer
                ,MAT2 *lpmat2)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085fc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetGlyphOutlineW(hdc,uChar,fuFormat,lpgm,cjBuffer,pvBuffer,lpmat2);
  return DVar1;
}


// ====================================================================== //
// addr:      00408a24
// name:      GetIconInfo
// signature: (none)
// body_size: 6
// callers (2): FUN_00433fd0, FUN_0047d610
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetIconInfo(HICON hIcon,PICONINFO piconinfo)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetIconInfo(hIcon,piconinfo);
  return BVar1;
}


// ====================================================================== //
// addr:      00408a2c
// name:      GetKeyNameTextA
// signature: (none)
// body_size: 6
// callers (1): FUN_00480a54
// callees (0): (none)
// ====================================================================== //


int __stdcall GetKeyNameTextA(LONG lParam,LPSTR lpString,int cchSize)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetKeyNameTextA(lParam,lpString,cchSize);
  return iVar1;
}


// ====================================================================== //
// addr:      00408a34
// name:      GetKeyNameTextW
// signature: (none)
// body_size: 6
// callers (1): FUN_008e0d30
// callees (0): (none)
// ====================================================================== //


int __stdcall GetKeyNameTextW(LONG lParam,LPWSTR lpString,int cchSize)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetKeyNameTextW(lParam,lpString,cchSize);
  return iVar1;
}


// ====================================================================== //
// addr:      00408a3c
// name:      GetKeyState
// signature: (none)
// body_size: 6
// callers (7): FUN_00452fc8, FUN_0047373c, FUN_00473790, FUN_0048965c, FUN_005a2438, FUN_005f9be0, FUN_008b888c
// callees (0): (none)
// ====================================================================== //


SHORT __stdcall GetKeyState(int nVirtKey)

{
  SHORT SVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SVar1 = GetKeyState(nVirtKey);
  return SVar1;
}


// ====================================================================== //
// addr:      00408a44
// name:      GetKeyboardLayout
// signature: (none)
// body_size: 6
// callers (4): FUN_00479fa4, FUN_008e14dc, FUN_008e1874, FUN_008e4fcc
// callees (0): (none)
// ====================================================================== //


HKL __stdcall GetKeyboardLayout(DWORD idThread)

{
  HKL pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetKeyboardLayout(idThread);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408a4c
// name:      GetKeyboardLayoutList
// signature: (none)
// body_size: 6
// callers (1): FUN_0047a510
// callees (0): (none)
// ====================================================================== //


int __stdcall GetKeyboardLayoutList(int nBuff,HKL *lpList)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetKeyboardLayoutList(nBuff,lpList);
  return iVar1;
}


// ====================================================================== //
// addr:      00408a54
// name:      GetKeyboardState
// signature: (none)
// body_size: 6
// callers (3): FUN_0048cdbc, FUN_005a27d0, FUN_005e608c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetKeyboardState(PBYTE lpKeyState)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetKeyboardState(lpKeyState);
  return BVar1;
}


// ====================================================================== //
// addr:      004043a8
// name:      GetKeyboardType
// signature: (none)
// body_size: 6
// callers (1): FUN_004043b0
// callees (0): (none)
// ====================================================================== //


int __stdcall GetKeyboardType(int nTypeFlag)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004043a8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetKeyboardType(nTypeFlag);
  return iVar1;
}


// ====================================================================== //
// addr:      00408a5c
// name:      GetLastActivePopup
// signature: (none)
// body_size: 6
// callers (2): FUN_0047c34c, FUN_00490958
// callees (0): (none)
// ====================================================================== //


HWND __stdcall GetLastActivePopup(HWND hWnd)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetLastActivePopup(hWnd);
  return pHVar1;
}


// ====================================================================== //
// addr:      00401390
// name:      GetLastError
// signature: (none)
// body_size: 6
// callers (2): FUN_004035b4, FUN_004035d4
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetLastError(void)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401390. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetLastError();
  return DVar1;
}


// ====================================================================== //
// addr:      00401390
// name:      GetLastError
// signature: (none)
// body_size: 6
// callers (2): FUN_004035b4, FUN_004035d4
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetLastError(void)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401390. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetLastError();
  return DVar1;
}


// ====================================================================== //
// addr:      00408294
// name:      GetLocalTime
// signature: (none)
// body_size: 6
// callers (4): FUN_0040efc0, FUN_0040f008, FUN_0040f058, FUN_008916c4
// callees (0): (none)
// ====================================================================== //


void __stdcall GetLocalTime(LPSYSTEMTIME lpSystemTime)

{
                    /* WARNING: Could not recover jumptable at 0x00408294. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  GetLocalTime(lpSystemTime);
  return;
}


// ====================================================================== //
// addr:      00401398
// name:      GetLocaleInfoA
// signature: (none)
// body_size: 6
// callers (2): FUN_004071b0, FUN_00407b38
// callees (0): (none)
// ====================================================================== //


int __stdcall GetLocaleInfoA(LCID Locale,LCTYPE LCType,LPSTR lpLCData,int cchData)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401398. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetLocaleInfoA(Locale,LCType,lpLCData,cchData);
  return iVar1;
}


// ====================================================================== //
// addr:      00401398
// name:      GetLocaleInfoA
// signature: (none)
// body_size: 6
// callers (2): FUN_004071b0, FUN_00407b38
// callees (0): (none)
// ====================================================================== //


int __stdcall GetLocaleInfoA(LCID Locale,LCTYPE LCType,LPSTR lpLCData,int cchData)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401398. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetLocaleInfoA(Locale,LCType,lpLCData,cchData);
  return iVar1;
}


// ====================================================================== //
// addr:      00408a64
// name:      GetMenu
// signature: (none)
// body_size: 6
// callers (2): FUN_00476954, FUN_00476a1c
// callees (0): (none)
// ====================================================================== //


HMENU __stdcall GetMenu(HWND hWnd)

{
  HMENU pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetMenu(hWnd);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408a6c
// name:      GetMenuItemCount
// signature: (none)
// body_size: 6
// callers (3): FUN_00481824, FUN_00484d5c, FUN_004851b0
// callees (0): (none)
// ====================================================================== //


int __stdcall GetMenuItemCount(HMENU hMenu)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetMenuItemCount(hMenu);
  return iVar1;
}


// ====================================================================== //
// addr:      00408a74
// name:      GetMenuItemID
// signature: (none)
// body_size: 6
// callers (2): FUN_0048506c, FUN_00485328
// callees (0): (none)
// ====================================================================== //


UINT __stdcall GetMenuItemID(HMENU hMenu,int nPos)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetMenuItemID(hMenu,nPos);
  return UVar1;
}


// ====================================================================== //
// addr:      00408a7c
// name:      GetMenuItemInfoA
// signature: (none)
// body_size: 6
// callers (1): FUN_00484ca0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetMenuItemInfoA(HMENU hmenu,UINT item,BOOL fByPosition,LPMENUITEMINFOA lpmii)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetMenuItemInfoA(hmenu,item,fByPosition,lpmii);
  return BVar1;
}


// ====================================================================== //
// addr:      00408a84
// name:      GetMenuItemInfoW
// signature: (none)
// body_size: 6
// callers (2): FUN_008e1714, FUN_008e17e4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetMenuItemInfoW(HMENU hmenu,UINT item,BOOL fByPosition,LPMENUITEMINFOW lpmii)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetMenuItemInfoW(hmenu,item,fByPosition,lpmii);
  return BVar1;
}


// ====================================================================== //
// addr:      00408a8c
// name:      GetMenuState
// signature: (none)
// body_size: 6
// callers (4): FUN_00481824, FUN_00484d5c, FUN_004851b0, FUN_00485328
// callees (0): (none)
// ====================================================================== //


UINT __stdcall GetMenuState(HMENU hMenu,UINT uId,UINT uFlags)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a8c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetMenuState(hMenu,uId,uFlags);
  return UVar1;
}


// ====================================================================== //
// addr:      00408a94
// name:      GetMenuStringA
// signature: (none)
// body_size: 6
// callers (1): FUN_00485328
// callees (0): (none)
// ====================================================================== //


int __stdcall GetMenuStringA(HMENU hMenu,UINT uIDItem,LPSTR lpString,int cchMax,UINT flags)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a94. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetMenuStringA(hMenu,uIDItem,lpString,cchMax,flags);
  return iVar1;
}


// ====================================================================== //
// addr:      00408a9c
// name:      GetMenuStringW
// signature: (none)
// body_size: 6
// callers (1): FUN_008e1770
// callees (0): (none)
// ====================================================================== //


int __stdcall GetMenuStringW(HMENU hMenu,UINT uIDItem,LPWSTR lpString,int cchMax,UINT flags)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a9c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetMenuStringW(hMenu,uIDItem,lpString,cchMax,flags);
  return iVar1;
}


// ====================================================================== //
// addr:      00408aac
// name:      GetMessageTime
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


LONG __stdcall GetMessageTime(void)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408aac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = GetMessageTime();
  return LVar1;
}


// ====================================================================== //
// addr:      004013a0
// name:      GetModuleFileNameA
// signature: (none)
// body_size: 6
// callers (3): FUN_00403310, FUN_00406f1c, FUN_004071b0
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetModuleFileNameA(HMODULE hModule,LPSTR lpFilename,DWORD nSize)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013a0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetModuleFileNameA(hModule,lpFilename,nSize);
  return DVar1;
}


// ====================================================================== //
// addr:      004013a0
// name:      GetModuleFileNameA
// signature: (none)
// body_size: 6
// callers (3): FUN_00403310, FUN_00406f1c, FUN_004071b0
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetModuleFileNameA(HMODULE hModule,LPSTR lpFilename,DWORD nSize)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013a0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetModuleFileNameA(hModule,lpFilename,nSize);
  return DVar1;
}


// ====================================================================== //
// addr:      004013a0
// name:      GetModuleFileNameA
// signature: (none)
// body_size: 6
// callers (3): FUN_00403310, FUN_00406f1c, FUN_004071b0
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetModuleFileNameA(HMODULE hModule,LPSTR lpFilename,DWORD nSize)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013a0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetModuleFileNameA(hModule,lpFilename,nSize);
  return DVar1;
}


// ====================================================================== //
// addr:      004013a8
// name:      GetModuleHandleA
// signature: (none)
// body_size: 6
// callers (1): FUN_00406fd8
// callees (0): (none)
// ====================================================================== //


HMODULE __stdcall GetModuleHandleA(LPCSTR lpModuleName)

{
  HMODULE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013a8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetModuleHandleA(lpModuleName);
  return pHVar1;
}


// ====================================================================== //
// addr:      004013a8
// name:      GetModuleHandleA
// signature: (none)
// body_size: 6
// callers (1): FUN_00406fd8
// callees (0): (none)
// ====================================================================== //


HMODULE __stdcall GetModuleHandleA(LPCSTR lpModuleName)

{
  HMODULE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013a8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetModuleHandleA(lpModuleName);
  return pHVar1;
}


// ====================================================================== //
// addr:      004013a8
// name:      GetModuleHandleA
// signature: (none)
// body_size: 6
// callers (1): FUN_00406fd8
// callees (0): (none)
// ====================================================================== //


HMODULE __stdcall GetModuleHandleA(LPCSTR lpModuleName)

{
  HMODULE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013a8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetModuleHandleA(lpModuleName);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408604
// name:      GetObjectA
// signature: (none)
// body_size: 6
// callers (13): FUN_004315c4, FUN_0043305c, FUN_004337e0, FUN_00433dac, FUN_0043675c, FUN_00436dc0, FUN_00436e24, FUN_00437828, ... +5 more
// callees (0): (none)
// ====================================================================== //


int __stdcall GetObjectA(HANDLE h,int c,LPVOID pv)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408604. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetObjectA(h,c,pv);
  return iVar1;
}


// ====================================================================== //
// addr:      0040860c
// name:      GetObjectType
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetObjectType(HGDIOBJ h)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040860c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetObjectType(h);
  return DVar1;
}


// ====================================================================== //
// addr:      00408614
// name:      GetPaletteEntries
// signature: (none)
// body_size: 6
// callers (4): FUN_004336a4, FUN_004337e0, FUN_00436dc0, FUN_004d3abc
// callees (0): (none)
// ====================================================================== //


UINT __stdcall GetPaletteEntries(HPALETTE hpal,UINT iStart,UINT cEntries,LPPALETTEENTRY pPalEntries)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408614. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetPaletteEntries(hpal,iStart,cEntries,pPalEntries);
  return UVar1;
}


// ====================================================================== //
// addr:      00408abc
// name:      GetParent
// signature: (none)
// body_size: 6
// callers (7): FUN_0043f5b8, FUN_0047c4d8, FUN_00488dbc, FUN_004898d0, FUN_0048a384, FUN_005ea128, FUN_008e33dc
// callees (0): (none)
// ====================================================================== //


HWND __stdcall GetParent(HWND hWnd)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408abc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetParent(hWnd);
  return pHVar1;
}


// ====================================================================== //
// addr:      0040861c
// name:      GetPixel
// signature: (none)
// body_size: 6
// callers (1): FUN_00432bbc
// callees (0): (none)
// ====================================================================== //


COLORREF __stdcall GetPixel(HDC hdc,int x,int y)

{
  COLORREF CVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040861c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  CVar1 = GetPixel(hdc,x,y);
  return CVar1;
}


// ====================================================================== //
// addr:      00408624
// name:      GetPixelFormat
// signature: (none)
// body_size: 6
// callers (1): FUN_00577e14
// callees (0): (none)
// ====================================================================== //


int __stdcall GetPixelFormat(HDC hdc)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408624. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetPixelFormat(hdc);
  return iVar1;
}


// ====================================================================== //
// addr:      00408ac4
// name:      GetPropA
// signature: (none)
// body_size: 6
// callers (3): FUN_0043f888, FUN_00488998, FUN_00489870
// callees (0): (none)
// ====================================================================== //


HANDLE __stdcall GetPropA(HWND hWnd,LPCSTR lpString)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ac4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GetPropA(hWnd,lpString);
  return pvVar1;
}


// ====================================================================== //
// addr:      0040862c
// name:      GetRgnBox
// signature: (none)
// body_size: 6
// callers (1): FUN_0045c998
// callees (0): (none)
// ====================================================================== //


int __stdcall GetRgnBox(HRGN hrgn,LPRECT lprc)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040862c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetRgnBox(hrgn,lprc);
  return iVar1;
}


// ====================================================================== //
// addr:      00408acc
// name:      GetScrollInfo
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetScrollInfo(HWND hwnd,int nBar,LPSCROLLINFO lpsi)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408acc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetScrollInfo(hwnd,nBar,lpsi);
  return BVar1;
}


// ====================================================================== //
// addr:      00408ad4
// name:      GetScrollPos
// signature: (none)
// body_size: 6
// callers (2): FUN_00459c94, FUN_005ece08
// callees (0): (none)
// ====================================================================== //


int __stdcall GetScrollPos(HWND hWnd,int nBar)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ad4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetScrollPos(hWnd,nBar);
  return iVar1;
}


// ====================================================================== //
// addr:      00408adc
// name:      GetScrollRange
// signature: (none)
// body_size: 6
// callers (1): FUN_005ecff8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetScrollRange(HWND hWnd,int nBar,LPINT lpMinPos,LPINT lpMaxPos)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408adc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetScrollRange(hWnd,nBar,lpMinPos,lpMaxPos);
  return BVar1;
}


// ====================================================================== //
// addr:      004013b8
// name:      GetStartupInfoA
// signature: (none)
// body_size: 6
// callers (1): FUN_00401460
// callees (0): (none)
// ====================================================================== //


void __stdcall GetStartupInfoA(LPSTARTUPINFOA lpStartupInfo)

{
                    /* WARNING: Could not recover jumptable at 0x004013b8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  GetStartupInfoA(lpStartupInfo);
  return;
}


// ====================================================================== //
// addr:      00401308
// name:      GetStdHandle
// signature: (none)
// body_size: 6
// callers (2): FUN_004035d4, FUN_004051d8
// callees (0): (none)
// ====================================================================== //


HANDLE __stdcall GetStdHandle(DWORD nStdHandle)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401308. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GetStdHandle(nStdHandle);
  return pvVar1;
}


// ====================================================================== //
// addr:      00401308
// name:      GetStdHandle
// signature: (none)
// body_size: 6
// callers (2): FUN_004035d4, FUN_004051d8
// callees (0): (none)
// ====================================================================== //


HANDLE __stdcall GetStdHandle(DWORD nStdHandle)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401308. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GetStdHandle(nStdHandle);
  return pvVar1;
}


// ====================================================================== //
// addr:      00408634
// name:      GetStockObject
// signature: (none)
// body_size: 6
// callers (2): FUN_0046e138, FUN_0047a8ac
// callees (0): (none)
// ====================================================================== //


HGDIOBJ __stdcall GetStockObject(int i)

{
  HGDIOBJ pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408634. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GetStockObject(i);
  return pvVar1;
}


// ====================================================================== //
// addr:      004082cc
// name:      GetStringTypeExA
// signature: (none)
// body_size: 6
// callers (2): FUN_00411f14, FUN_008b32d0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
GetStringTypeExA(LCID Locale,DWORD dwInfoType,LPCSTR lpSrcStr,int cchSrc,LPWORD lpCharType)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004082cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetStringTypeExA(Locale,dwInfoType,lpSrcStr,cchSrc,lpCharType);
  return BVar1;
}


// ====================================================================== //
// addr:      00408ae4
// name:      GetSubMenu
// signature: (none)
// body_size: 6
// callers (5): FUN_0045e434, FUN_0048506c, FUN_004850c8, FUN_00485328, FUN_004855c0
// callees (0): (none)
// ====================================================================== //


HMENU __stdcall GetSubMenu(HMENU hMenu,int nPos)

{
  HMENU pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ae4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetSubMenu(hMenu,nPos);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408aec
// name:      GetSysColor
// signature: (none)
// body_size: 6
// callers (2): FUN_00431368, FUN_00891314
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetSysColor(int nIndex)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408aec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetSysColor(nIndex);
  return DVar1;
}


// ====================================================================== //
// addr:      00408af4
// name:      GetSysColorBrush
// signature: (none)
// body_size: 6
// callers (1): FUN_004615f0
// callees (0): (none)
// ====================================================================== //


HBRUSH __stdcall GetSysColorBrush(int nIndex)

{
  HBRUSH pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408af4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetSysColorBrush(nIndex);
  return pHVar1;
}


// ====================================================================== //
// addr:      004082d4
// name:      GetSystemInfo
// signature: (none)
// body_size: 6
// callers (1): FUN_00433534
// callees (0): (none)
// ====================================================================== //


void __stdcall GetSystemInfo(LPSYSTEM_INFO lpSystemInfo)

{
                    /* WARNING: Could not recover jumptable at 0x004082d4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  GetSystemInfo(lpSystemInfo);
  return;
}


// ====================================================================== //
// addr:      00408afc
// name:      GetSystemMenu
// signature: (none)
// body_size: 6
// callers (3): FUN_0043d998, FUN_00477f00, FUN_0047b500
// callees (0): (none)
// ====================================================================== //


HMENU __stdcall GetSystemMenu(HWND hWnd,BOOL bRevert)

{
  HMENU pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408afc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetSystemMenu(hWnd,bRevert);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408b04
// name:      GetSystemMetrics
// signature: (none)
// body_size: 6
// callers (9): FUN_00411f14, FUN_00433a8c, FUN_00453ddc, FUN_0045e8fc, FUN_004615f0, FUN_00468d94, FUN_0046dfb8, FUN_005ed234, ... +1 more
// callees (0): (none)
// ====================================================================== //


int __stdcall GetSystemMetrics(int nIndex)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b04. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetSystemMetrics(nIndex);
  return iVar1;
}


// ====================================================================== //
// addr:      0040863c
// name:      GetSystemPaletteEntries
// signature: (none)
// body_size: 6
// callers (1): FUN_0043358c
// callees (0): (none)
// ====================================================================== //


UINT __stdcall GetSystemPaletteEntries(HDC hdc,UINT iStart,UINT cEntries,LPPALETTEENTRY pPalEntries)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040863c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetSystemPaletteEntries(hdc,iStart,cEntries,pPalEntries);
  return UVar1;
}


// ====================================================================== //
// addr:      004082dc
// name:      GetTempPathA
// signature: (none)
// body_size: 6
// callers (1): FUN_005b0ac4
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetTempPathA(DWORD nBufferLength,LPSTR lpBuffer)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004082dc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetTempPathA(nBufferLength,lpBuffer);
  return DVar1;
}


// ====================================================================== //
// addr:      00408644
// name:      GetTextExtentPoint32A
// signature: (none)
// body_size: 6
// callers (3): FUN_00432a4c, FUN_00467ba0, FUN_0046dfb8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetTextExtentPoint32A(HDC hdc,LPCSTR lpString,int c,LPSIZE psizl)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408644. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetTextExtentPoint32A(hdc,lpString,c,psizl);
  return BVar1;
}


// ====================================================================== //
// addr:      0040864c
// name:      GetTextExtentPoint32W
// signature: (none)
// body_size: 6
// callers (1): FUN_008d4038
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetTextExtentPoint32W(HDC hdc,LPCWSTR lpString,int c,LPSIZE psizl)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040864c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetTextExtentPoint32W(hdc,lpString,c,psizl);
  return BVar1;
}


// ====================================================================== //
// addr:      00408654
// name:      GetTextExtentPointA
// signature: (none)
// body_size: 6
// callers (1): FUN_0043fe50
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetTextExtentPointA(HDC hdc,LPCSTR lpString,int c,LPSIZE lpsz)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408654. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetTextExtentPointA(hdc,lpString,c,lpsz);
  return BVar1;
}


// ====================================================================== //
// addr:      0040865c
// name:      GetTextMetricsA
// signature: (none)
// body_size: 6
// callers (2): FUN_004391d8, FUN_00468d94
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetTextMetricsA(HDC hdc,LPTEXTMETRICA lptm)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040865c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetTextMetricsA(hdc,lptm);
  return BVar1;
}


// ====================================================================== //
// addr:      004013c0
// name:      GetThreadLocale
// signature: (none)
// body_size: 6
// callers (1): FUN_004071b0
// callees (0): (none)
// ====================================================================== //


LCID __stdcall GetThreadLocale(void)

{
  LCID LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013c0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = GetThreadLocale();
  return LVar1;
}


// ====================================================================== //
// addr:      004013c0
// name:      GetThreadLocale
// signature: (none)
// body_size: 6
// callers (1): FUN_004071b0
// callees (0): (none)
// ====================================================================== //


LCID __stdcall GetThreadLocale(void)

{
  LCID LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013c0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = GetThreadLocale();
  return LVar1;
}


// ====================================================================== //
// addr:      004082ec
// name:      GetThreadPriority
// signature: (none)
// body_size: 6
// callers (1): FUN_0042e098
// callees (0): (none)
// ====================================================================== //


int __stdcall GetThreadPriority(HANDLE hThread)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004082ec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetThreadPriority(hThread);
  return iVar1;
}


// ====================================================================== //
// addr:      00401458
// name:      GetTickCount
// signature: (none)
// body_size: 6
// callers (1): FUN_004033b8
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetTickCount(void)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401458. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetTickCount();
  return DVar1;
}


// ====================================================================== //
// addr:      00401458
// name:      GetTickCount
// signature: (none)
// body_size: 6
// callers (1): FUN_004033b8
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetTickCount(void)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401458. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetTickCount();
  return DVar1;
}


// ====================================================================== //
// addr:      00408b0c
// name:      GetTopWindow
// signature: (none)
// body_size: 6
// callers (1): FUN_00488e74
// callees (0): (none)
// ====================================================================== //


HWND __stdcall GetTopWindow(HWND hWnd)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetTopWindow(hWnd);
  return pHVar1;
}


// ====================================================================== //
// addr:      00401448
// name:      GetVersion
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetVersion(void)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401448. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetVersion();
  return DVar1;
}


// ====================================================================== //
// addr:      00401448
// name:      GetVersion
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetVersion(void)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401448. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetVersion();
  return DVar1;
}


// ====================================================================== //
// addr:      00408304
// name:      GetVersionExA
// signature: (none)
// body_size: 6
// callers (1): FUN_004115e4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetVersionExA(LPOSVERSIONINFOA lpVersionInformation)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408304. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetVersionExA(lpVersionInformation);
  return BVar1;
}


// ====================================================================== //
// addr:      00408664
// name:      GetWinMetaFileBits
// signature: (none)
// body_size: 6
// callers (1): FUN_00435fd0
// callees (0): (none)
// ====================================================================== //


UINT __stdcall
GetWinMetaFileBits(HENHMETAFILE hemf,UINT cbData16,LPBYTE pData16,INT iMapMode,HDC hdcRef)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408664. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetWinMetaFileBits(hemf,cbData16,pData16,iMapMode,hdcRef);
  return UVar1;
}


// ====================================================================== //
// addr:      00408ab4
// name:      GetWindow
// signature: (none)
// body_size: 6
// callers (1): FUN_00488e74
// callees (0): (none)
// ====================================================================== //


HWND __stdcall GetWindow(HWND hWnd,UINT uCmd)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ab4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetWindow(hWnd,uCmd);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408ab4
// name:      GetWindow
// signature: (none)
// body_size: 6
// callers (1): FUN_00488e74
// callees (0): (none)
// ====================================================================== //


HWND __stdcall GetWindow(HWND hWnd,UINT uCmd)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ab4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetWindow(hWnd,uCmd);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408b1c
// name:      GetWindowDC
// signature: (none)
// body_size: 6
// callers (4): FUN_004525e8, FUN_004615f0, FUN_004855c0, FUN_0049317c
// callees (0): (none)
// ====================================================================== //


HDC __stdcall GetWindowDC(HWND hWnd)

{
  HDC pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetWindowDC(hWnd);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408b24
// name:      GetWindowLongA
// signature: (none)
// body_size: 6
// callers (31): FUN_0042f5d4, FUN_0043ecec, FUN_004571c8, FUN_0045724c, FUN_0045b83c, FUN_0045b944, FUN_0045ba40, FUN_004615f0, ... +23 more
// callees (0): (none)
// ====================================================================== //


LONG __stdcall GetWindowLongA(HWND hWnd,int nIndex)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = GetWindowLongA(hWnd,nIndex);
  return LVar1;
}


// ====================================================================== //
// addr:      00408b2c
// name:      GetWindowLongW
// signature: (none)
// body_size: 6
// callers (2): FUN_008dd488, FUN_008e31a8
// callees (0): (none)
// ====================================================================== //


LONG __stdcall GetWindowLongW(HWND hWnd,int nIndex)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = GetWindowLongW(hWnd,nIndex);
  return LVar1;
}


// ====================================================================== //
// addr:      0040866c
// name:      GetWindowOrgEx
// signature: (none)
// body_size: 6
// callers (3): FUN_004328f4, FUN_00488c60, FUN_0048a448
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetWindowOrgEx(HDC hdc,LPPOINT lppoint)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040866c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetWindowOrgEx(hdc,lppoint);
  return BVar1;
}


// ====================================================================== //
// addr:      00408b34
// name:      GetWindowPlacement
// signature: (none)
// body_size: 6
// callers (2): FUN_00491d10, FUN_00492634
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetWindowPlacement(HWND hWnd,WINDOWPLACEMENT *lpwndpl)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetWindowPlacement(hWnd,lpwndpl);
  return BVar1;
}


// ====================================================================== //
// addr:      00408b3c
// name:      GetWindowRect
// signature: (none)
// body_size: 6
// callers (14): FUN_0043d584, FUN_0043e960, FUN_0043f564, FUN_0043fc68, FUN_0043fcd0, FUN_0045c998, FUN_004615f0, FUN_0047ca14, ... +6 more
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GetWindowRect(HWND hWnd,LPRECT lpRect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetWindowRect(hWnd,lpRect);
  return BVar1;
}


// ====================================================================== //
// addr:      00408b44
// name:      GetWindowTextA
// signature: (none)
// body_size: 6
// callers (1): FUN_0047c388
// callees (0): (none)
// ====================================================================== //


int __stdcall GetWindowTextA(HWND hWnd,LPSTR lpString,int nMaxCount)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetWindowTextA(hWnd,lpString,nMaxCount);
  return iVar1;
}


// ====================================================================== //
// addr:      00408b54
// name:      GetWindowTextLengthW
// signature: (none)
// body_size: 6
// callers (1): FUN_008e2a68
// callees (0): (none)
// ====================================================================== //


int __stdcall GetWindowTextLengthW(HWND hWnd)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetWindowTextLengthW(hWnd);
  return iVar1;
}


// ====================================================================== //
// addr:      00408b4c
// name:      GetWindowTextW
// signature: (none)
// body_size: 6
// callers (1): FUN_008e2a68
// callees (0): (none)
// ====================================================================== //


int __stdcall GetWindowTextW(HWND hWnd,LPWSTR lpString,int nMaxCount)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetWindowTextW(hWnd,lpString,nMaxCount);
  return iVar1;
}


// ====================================================================== //
// addr:      00408b5c
// name:      GetWindowThreadProcessId
// signature: (none)
// body_size: 6
// callers (2): FUN_0046ee78, FUN_0047a7d4
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetWindowThreadProcessId(HWND hWnd,LPDWORD lpdwProcessId)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetWindowThreadProcessId(hWnd,lpdwProcessId);
  return DVar1;
}


// ====================================================================== //
// addr:      00408b5c
// name:      GetWindowThreadProcessId
// signature: (none)
// body_size: 6
// callers (2): FUN_0046ee78, FUN_0047a7d4
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall GetWindowThreadProcessId(HWND hWnd,LPDWORD lpdwProcessId)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetWindowThreadProcessId(hWnd,lpdwProcessId);
  return DVar1;
}


// ====================================================================== //
// addr:      0040830c
// name:      GlobalAddAtomA
// signature: (none)
// body_size: 6
// callers (3): FUN_00440f00, FUN_00497140, FUN_008e43cc
// callees (0): (none)
// ====================================================================== //


ATOM __stdcall GlobalAddAtomA(LPCSTR lpString)

{
  ATOM AVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040830c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  AVar1 = GlobalAddAtomA(lpString);
  return AVar1;
}


// ====================================================================== //
// addr:      00408314
// name:      GlobalAlloc
// signature: (none)
// body_size: 6
// callers (4): FUN_00408f4c, FUN_00440118, FUN_00446204, FUN_008ab6d8
// callees (0): (none)
// ====================================================================== //


HGLOBAL __stdcall GlobalAlloc(UINT uFlags,SIZE_T dwBytes)

{
  HGLOBAL pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408314. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GlobalAlloc(uFlags,dwBytes);
  return pvVar1;
}


// ====================================================================== //
// addr:      0040831c
// name:      GlobalDeleteAtom
// signature: (none)
// body_size: 6
// callers (1): FUN_004970b8
// callees (0): (none)
// ====================================================================== //


ATOM __stdcall GlobalDeleteAtom(ATOM nAtom)

{
  ATOM AVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040831c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  AVar1 = GlobalDeleteAtom(nAtom);
  return AVar1;
}


// ====================================================================== //
// addr:      00408324
// name:      GlobalFindAtomA
// signature: (none)
// body_size: 6
// callers (2): FUN_00488998, FUN_00489870
// callees (0): (none)
// ====================================================================== //


ATOM __stdcall GlobalFindAtomA(LPCSTR lpString)

{
  ATOM AVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408324. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  AVar1 = GlobalFindAtomA(lpString);
  return AVar1;
}


// ====================================================================== //
// addr:      0040832c
// name:      GlobalFree
// signature: (none)
// body_size: 6
// callers (1): FUN_00408f78
// callees (0): (none)
// ====================================================================== //


HGLOBAL __stdcall GlobalFree(HGLOBAL hMem)

{
  HGLOBAL pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040832c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GlobalFree(hMem);
  return pvVar1;
}


// ====================================================================== //
// addr:      0040833c
// name:      GlobalHandle
// signature: (none)
// body_size: 6
// callers (2): FUN_00408f5c, FUN_00408f78
// callees (0): (none)
// ====================================================================== //


HGLOBAL __stdcall GlobalHandle(LPCVOID pMem)

{
  HGLOBAL pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040833c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GlobalHandle(pMem);
  return pvVar1;
}


// ====================================================================== //
// addr:      00408334
// name:      GlobalLock
// signature: (none)
// body_size: 6
// callers (7): FUN_00408f4c, FUN_00408f5c, FUN_00440118, FUN_00446204, FUN_004462e8, FUN_008ab6d8, FUN_008afbf0
// callees (0): (none)
// ====================================================================== //


LPVOID __stdcall GlobalLock(HGLOBAL hMem)

{
  LPVOID pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408334. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GlobalLock(hMem);
  return pvVar1;
}


// ====================================================================== //
// addr:      00408344
// name:      GlobalMemoryStatus
// signature: (none)
// body_size: 6
// callers (1): FUN_00607b60
// callees (0): (none)
// ====================================================================== //


void __stdcall GlobalMemoryStatus(LPMEMORYSTATUS lpBuffer)

{
                    /* WARNING: Could not recover jumptable at 0x00408344. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  GlobalMemoryStatus(lpBuffer);
  return;
}


// ====================================================================== //
// addr:      0040834c
// name:      GlobalReAlloc
// signature: (none)
// body_size: 6
// callers (1): FUN_00408f5c
// callees (0): (none)
// ====================================================================== //


HGLOBAL __stdcall GlobalReAlloc(HGLOBAL hMem,SIZE_T dwBytes,UINT uFlags)

{
  HGLOBAL pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040834c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GlobalReAlloc(hMem,dwBytes,uFlags);
  return pvVar1;
}


// ====================================================================== //
// addr:      00408354
// name:      GlobalUnlock
// signature: (none)
// body_size: 6
// callers (7): FUN_00408f5c, FUN_00408f78, FUN_00440118, FUN_00446204, FUN_004462e8, FUN_008ab6d8, FUN_008afbf0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall GlobalUnlock(HGLOBAL hMem)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408354. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GlobalUnlock(hMem);
  return BVar1;
}


// ====================================================================== //
// addr:      00408b6c
// name:      HideCaret
// signature: (none)
// body_size: 6
// callers (1): FUN_008ac924
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall HideCaret(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = HideCaret(hWnd);
  return BVar1;
}


// ====================================================================== //
// addr:      0043dcb4
// name:      HttpQueryInfoA
// signature: (none)
// body_size: 6
// callers (1): FUN_0067e180
// callees (0): (none)
// ====================================================================== //


void HttpQueryInfoA(void)

{
                    /* WARNING: Could not recover jumptable at 0x0043dcb4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HttpQueryInfoA();
  return;
}


// ====================================================================== //
// addr:      0043aa74
// name:      ImageList_Add
// signature: (none)
// body_size: 6
// callers (2): FUN_0047e5b0, FUN_0047e67c
// callees (0): (none)
// ====================================================================== //


int __stdcall ImageList_Add(HIMAGELIST himl,HBITMAP hbmImage,HBITMAP hbmMask)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aa74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = ImageList_Add(himl,hbmImage,hbmMask);
  return iVar1;
}


// ====================================================================== //
// addr:      0043aac4
// name:      ImageList_BeginDrag
// signature: (none)
// body_size: 6
// callers (1): FUN_00493dbc
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ImageList_BeginDrag(HIMAGELIST himlTrack,int iTrack,int dxHotspot,int dyHotspot)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aac4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_BeginDrag(himlTrack,iTrack,dxHotspot,dyHotspot);
  return BVar1;
}


// ====================================================================== //
// addr:      0043aa5c
// name:      ImageList_Create
// signature: (none)
// body_size: 6
// callers (2): FUN_0047e510, FUN_00493cf0
// callees (0): (none)
// ====================================================================== //


HIMAGELIST __stdcall ImageList_Create(int cx,int cy,UINT flags,int cInitial,int cGrow)

{
  HIMAGELIST p_Var1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aa5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  p_Var1 = ImageList_Create(cx,cy,flags,cInitial,cGrow);
  return p_Var1;
}


// ====================================================================== //
// addr:      0043aa64
// name:      ImageList_Destroy
// signature: (none)
// body_size: 6
// callers (2): FUN_0047e4d8, FUN_00493cf0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ImageList_Destroy(HIMAGELIST himl)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aa64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_Destroy(himl);
  return BVar1;
}


// ====================================================================== //
// addr:      0043aad4
// name:      ImageList_DragEnter
// signature: (none)
// body_size: 6
// callers (1): FUN_00493ea8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ImageList_DragEnter(HWND hwndLock,int x,int y)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aad4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_DragEnter(hwndLock,x,y);
  return BVar1;
}


// ====================================================================== //
// addr:      0043aadc
// name:      ImageList_DragLeave
// signature: (none)
// body_size: 6
// callers (1): FUN_00493f0c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ImageList_DragLeave(HWND hwndLock)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aadc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_DragLeave(hwndLock);
  return BVar1;
}


// ====================================================================== //
// addr:      0043aae4
// name:      ImageList_DragMove
// signature: (none)
// body_size: 6
// callers (1): FUN_00493f30
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ImageList_DragMove(int x,int y)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aae4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_DragMove(x,y);
  return BVar1;
}


// ====================================================================== //
// addr:      0043aaf4
// name:      ImageList_DragShowNolock
// signature: (none)
// body_size: 6
// callers (2): FUN_00493f74, FUN_00493f8c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ImageList_DragShowNolock(BOOL fShow)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aaf4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_DragShowNolock(fShow);
  return BVar1;
}


// ====================================================================== //
// addr:      0043aaa4
// name:      ImageList_Draw
// signature: (none)
// body_size: 6
// callers (3): FUN_0045bd0c, FUN_0047e7bc, FUN_0047ed20
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ImageList_Draw(HIMAGELIST himl,int i,HDC hdcDst,int x,int y,UINT fStyle)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aaa4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_Draw(himl,i,hdcDst,x,y,fStyle);
  return BVar1;
}


// ====================================================================== //
// addr:      0043aab4
// name:      ImageList_DrawEx
// signature: (none)
// body_size: 6
// callers (3): FUN_00447b40, FUN_0047eadc, FUN_008e5bcc
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
ImageList_DrawEx(HIMAGELIST himl,int i,HDC hdcDst,int x,int y,int dx,int dy,COLORREF rgbBk,
                COLORREF rgbFg,UINT fStyle)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aab4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_DrawEx(himl,i,hdcDst,x,y,dx,dy,rgbBk,rgbFg,fStyle);
  return BVar1;
}


// ====================================================================== //
// addr:      0043aacc
// name:      ImageList_EndDrag
// signature: (none)
// body_size: 6
// callers (1): FUN_00493fa4
// callees (0): (none)
// ====================================================================== //


void __stdcall ImageList_EndDrag(void)

{
                    /* WARNING: Could not recover jumptable at 0x0043aacc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  ImageList_EndDrag();
  return;
}


// ====================================================================== //
// addr:      0043aa8c
// name:      ImageList_GetBkColor
// signature: (none)
// body_size: 6
// callers (1): FUN_0047eab4
// callees (0): (none)
// ====================================================================== //


COLORREF __stdcall ImageList_GetBkColor(HIMAGELIST himl)

{
  COLORREF CVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aa8c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  CVar1 = ImageList_GetBkColor(himl);
  return CVar1;
}


// ====================================================================== //
// addr:      0043aafc
// name:      ImageList_GetDragImage
// signature: (none)
// body_size: 6
// callers (1): FUN_00493cf0
// callees (0): (none)
// ====================================================================== //


HIMAGELIST __stdcall ImageList_GetDragImage(POINT *ppt,POINT *pptHotspot)

{
  HIMAGELIST p_Var1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aafc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  p_Var1 = ImageList_GetDragImage(ppt,pptHotspot);
  return p_Var1;
}


// ====================================================================== //
// addr:      0043ab14
// name:      ImageList_GetIconSize
// signature: (none)
// body_size: 6
// callers (1): FUN_0047e378
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ImageList_GetIconSize(HIMAGELIST himl,int *cx,int *cy)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043ab14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_GetIconSize(himl,cx,cy);
  return BVar1;
}


// ====================================================================== //
// addr:      0043aa6c
// name:      ImageList_GetImageCount
// signature: (none)
// body_size: 6
// callers (2): FUN_0047e798, FUN_0047ed20
// callees (0): (none)
// ====================================================================== //


int __stdcall ImageList_GetImageCount(HIMAGELIST himl)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aa6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = ImageList_GetImageCount(himl);
  return iVar1;
}


// ====================================================================== //
// addr:      0043ab04
// name:      ImageList_Read
// signature: (none)
// body_size: 6
// callers (1): FUN_0047f61c
// callees (0): (none)
// ====================================================================== //


HIMAGELIST __stdcall ImageList_Read(IStream *pstm)

{
  HIMAGELIST p_Var1;
  
                    /* WARNING: Could not recover jumptable at 0x0043ab04. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  p_Var1 = ImageList_Read(pstm);
  return p_Var1;
}


// ====================================================================== //
// addr:      0043aabc
// name:      ImageList_Remove
// signature: (none)
// body_size: 6
// callers (1): FUN_0047e9e4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ImageList_Remove(HIMAGELIST himl,int i)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aabc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_Remove(himl,i);
  return BVar1;
}


// ====================================================================== //
// addr:      0043aaac
// name:      ImageList_Replace
// signature: (none)
// body_size: 6
// callers (1): FUN_0047e7bc
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ImageList_Replace(HIMAGELIST himl,int i,HBITMAP hbmImage,HBITMAP hbmMask)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aaac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_Replace(himl,i,hbmImage,hbmMask);
  return BVar1;
}


// ====================================================================== //
// addr:      0043aa7c
// name:      ImageList_ReplaceIcon
// signature: (none)
// body_size: 6
// callers (1): FUN_0043aa94
// callees (0): (none)
// ====================================================================== //


int __stdcall ImageList_ReplaceIcon(HIMAGELIST himl,int i,HICON hicon)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aa7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = ImageList_ReplaceIcon(himl,i,hicon);
  return iVar1;
}


// ====================================================================== //
// addr:      0043aa84
// name:      ImageList_SetBkColor
// signature: (none)
// body_size: 6
// callers (1): FUN_0047ea7c
// callees (0): (none)
// ====================================================================== //


COLORREF __stdcall ImageList_SetBkColor(HIMAGELIST himl,COLORREF clrBk)

{
  COLORREF CVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aa84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  CVar1 = ImageList_SetBkColor(himl,clrBk);
  return CVar1;
}


// ====================================================================== //
// addr:      0043aaec
// name:      ImageList_SetDragCursorImage
// signature: (none)
// body_size: 6
// callers (1): FUN_00493cf0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
ImageList_SetDragCursorImage(HIMAGELIST himlDrag,int iDrag,int dxHotspot,int dyHotspot)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aaec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_SetDragCursorImage(himlDrag,iDrag,dxHotspot,dyHotspot);
  return BVar1;
}


// ====================================================================== //
// addr:      0043ab1c
// name:      ImageList_SetIconSize
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ImageList_SetIconSize(HIMAGELIST himl,int cx,int cy)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043ab1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_SetIconSize(himl,cx,cy);
  return BVar1;
}


// ====================================================================== //
// addr:      0043ab0c
// name:      ImageList_Write
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ImageList_Write(HIMAGELIST himl,IStream *pstm)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043ab0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_Write(himl,pstm);
  return BVar1;
}


// ====================================================================== //
// addr:      0043af78
// name:      ImmGetCompositionStringA
// signature: (none)
// body_size: 6
// callers (1): FUN_008ac94c
// callees (0): (none)
// ====================================================================== //


LONG __stdcall ImmGetCompositionStringA(HIMC param_1,DWORD param_2,LPVOID lpBuf,DWORD dwBufLen)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043af78. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = ImmGetCompositionStringA(param_1,param_2,lpBuf,dwBufLen);
  return LVar1;
}


// ====================================================================== //
// addr:      0043af68
// name:      ImmGetContext
// signature: (none)
// body_size: 6
// callers (3): FUN_008ac94c, FUN_008aca5c, FUN_008b1f08
// callees (0): (none)
// ====================================================================== //


HIMC __stdcall ImmGetContext(HWND param_1)

{
  HIMC pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043af68. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = ImmGetContext(param_1);
  return pHVar1;
}


// ====================================================================== //
// addr:      0043af70
// name:      ImmReleaseContext
// signature: (none)
// body_size: 6
// callers (1): FUN_008aca5c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ImmReleaseContext(HWND param_1,HIMC param_2)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043af70. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImmReleaseContext(param_1,param_2);
  return BVar1;
}


// ====================================================================== //
// addr:      0043af80
// name:      ImmSetCompositionFontA
// signature: (none)
// body_size: 6
// callers (1): FUN_008aca5c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ImmSetCompositionFontA(HIMC param_1,LPLOGFONTA lplf)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043af80. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImmSetCompositionFontA(param_1,lplf);
  return BVar1;
}


// ====================================================================== //
// addr:      0043af88
// name:      ImmSetCompositionWindow
// signature: (none)
// body_size: 6
// callers (1): FUN_008b1f08
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ImmSetCompositionWindow(HIMC param_1,LPCOMPOSITIONFORM lpCompForm)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043af88. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImmSetCompositionWindow(param_1,lpCompForm);
  return BVar1;
}


// ====================================================================== //
// addr:      00408b74
// name:      InflateRect
// signature: (none)
// body_size: 6
// callers (8): FUN_00443a8c, FUN_004482f8, FUN_00453d18, FUN_004615f0, FUN_00490df8, FUN_0049222c, FUN_0049317c, FUN_008ab5b8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall InflateRect(LPRECT lprc,int dx,int dy)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = InflateRect(lprc,dx,dy);
  return BVar1;
}


// ====================================================================== //
// addr:      0043a9c0
// name:      InitCommonControls
// signature: (none)
// body_size: 6
// callers (1): FUN_00450cd4
// callees (0): (none)
// ====================================================================== //


void __stdcall InitCommonControls(void)

{
                    /* WARNING: Could not recover jumptable at 0x0043a9c0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  InitCommonControls();
  return;
}


// ====================================================================== //
// addr:      004014a4
// name:      InitializeCriticalSection
// signature: (none)
// body_size: 6
// callers (1): FUN_00401ccc
// callees (0): (none)
// ====================================================================== //


void __stdcall InitializeCriticalSection(LPCRITICAL_SECTION lpCriticalSection)

{
                    /* WARNING: Could not recover jumptable at 0x004014a4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  InitializeCriticalSection(lpCriticalSection);
  return;
}


// ====================================================================== //
// addr:      004014a4
// name:      InitializeCriticalSection
// signature: (none)
// body_size: 6
// callers (1): FUN_00401ccc
// callees (0): (none)
// ====================================================================== //


void __stdcall InitializeCriticalSection(LPCRITICAL_SECTION lpCriticalSection)

{
                    /* WARNING: Could not recover jumptable at 0x004014a4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  InitializeCriticalSection(lpCriticalSection);
  return;
}


// ====================================================================== //
// addr:      00408b7c
// name:      InsertMenuA
// signature: (none)
// body_size: 6
// callers (1): FUN_00481444
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
InsertMenuA(HMENU hMenu,UINT uPosition,UINT uFlags,UINT_PTR uIDNewItem,LPCSTR lpNewItem)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = InsertMenuA(hMenu,uPosition,uFlags,uIDNewItem,lpNewItem);
  return BVar1;
}


// ====================================================================== //
// addr:      00408b84
// name:      InsertMenuItemA
// signature: (none)
// body_size: 6
// callers (1): FUN_00481444
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall InsertMenuItemA(HMENU hmenu,UINT item,BOOL fByPosition,LPCMENUITEMINFOA lpmi)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = InsertMenuItemA(hmenu,item,fByPosition,lpmi);
  return BVar1;
}


// ====================================================================== //
// addr:      00401438
// name:      InterlockedDecrement
// signature: (none)
// body_size: 6
// callers (1): FUN_00407704
// callees (0): (none)
// ====================================================================== //


LONG __stdcall InterlockedDecrement(LONG *lpAddend)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401438. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = InterlockedDecrement(lpAddend);
  return LVar1;
}


// ====================================================================== //
// addr:      00401438
// name:      InterlockedDecrement
// signature: (none)
// body_size: 6
// callers (1): FUN_00407704
// callees (0): (none)
// ====================================================================== //


LONG __stdcall InterlockedDecrement(LONG *lpAddend)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401438. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = InterlockedDecrement(lpAddend);
  return LVar1;
}


// ====================================================================== //
// addr:      004081fc
// name:      InterlockedExchange
// signature: (none)
// body_size: 6
// callers (2): FUN_0042dc50, FUN_005add2c
// callees (0): (none)
// ====================================================================== //


LONG __stdcall InterlockedExchange(LONG *Target,LONG Value)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004081fc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = InterlockedExchange(Target,Value);
  return LVar1;
}


// ====================================================================== //
// addr:      00401430
// name:      InterlockedIncrement
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


LONG __stdcall InterlockedIncrement(LONG *lpAddend)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401430. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = InterlockedIncrement(lpAddend);
  return LVar1;
}


// ====================================================================== //
// addr:      00401430
// name:      InterlockedIncrement
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


LONG __stdcall InterlockedIncrement(LONG *lpAddend)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401430. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = InterlockedIncrement(lpAddend);
  return LVar1;
}


// ====================================================================== //
// addr:      0043dcbc
// name:      InternetCloseHandle
// signature: (none)
// body_size: 6
// callers (1): FUN_0067e180
// callees (0): (none)
// ====================================================================== //


void InternetCloseHandle(void)

{
                    /* WARNING: Could not recover jumptable at 0x0043dcbc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  InternetCloseHandle();
  return;
}


// ====================================================================== //
// addr:      0043dcc4
// name:      InternetOpenA
// signature: (none)
// body_size: 6
// callers (1): FUN_0067e180
// callees (0): (none)
// ====================================================================== //


void InternetOpenA(void)

{
                    /* WARNING: Could not recover jumptable at 0x0043dcc4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  InternetOpenA();
  return;
}


// ====================================================================== //
// addr:      0043dccc
// name:      InternetOpenUrlA
// signature: (none)
// body_size: 6
// callers (1): FUN_0067e180
// callees (0): (none)
// ====================================================================== //


void InternetOpenUrlA(void)

{
                    /* WARNING: Could not recover jumptable at 0x0043dccc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  InternetOpenUrlA();
  return;
}


// ====================================================================== //
// addr:      0043dcd4
// name:      InternetReadFile
// signature: (none)
// body_size: 6
// callers (1): FUN_0067e180
// callees (0): (none)
// ====================================================================== //


void InternetReadFile(void)

{
                    /* WARNING: Could not recover jumptable at 0x0043dcd4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  InternetReadFile();
  return;
}


// ====================================================================== //
// addr:      0043dcdc
// name:      InternetSetOptionA
// signature: (none)
// body_size: 6
// callers (1): FUN_0067e180
// callees (0): (none)
// ====================================================================== //


void InternetSetOptionA(void)

{
                    /* WARNING: Could not recover jumptable at 0x0043dcdc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  InternetSetOptionA();
  return;
}


// ====================================================================== //
// addr:      00408674
// name:      IntersectClipRect
// signature: (none)
// body_size: 6
// callers (5): FUN_0043d584, FUN_0048be48, FUN_00490130, FUN_00490360, FUN_0049317c
// callees (0): (none)
// ====================================================================== //


int __stdcall IntersectClipRect(HDC hdc,int left,int top,int right,int bottom)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408674. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = IntersectClipRect(hdc,left,top,right,bottom);
  return iVar1;
}


// ====================================================================== //
// addr:      00408b8c
// name:      IntersectRect
// signature: (none)
// body_size: 6
// callers (4): FUN_00489480, FUN_0048bef0, FUN_005a730c, FUN_005e8f58
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall IntersectRect(LPRECT lprcDst,RECT *lprcSrc1,RECT *lprcSrc2)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b8c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IntersectRect(lprcDst,lprcSrc1,lprcSrc2);
  return BVar1;
}


// ====================================================================== //
// addr:      00408b94
// name:      InvalidateRect
// signature: (none)
// body_size: 6
// callers (10): FUN_00457174, FUN_00459c94, FUN_00469c34, FUN_0048bf7c, FUN_00492168, FUN_0049222c, FUN_005e9960, FUN_005eb8c8, ... +2 more
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall InvalidateRect(HWND hWnd,RECT *lpRect,BOOL bErase)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b94. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = InvalidateRect(hWnd,lpRect,bErase);
  return BVar1;
}


// ====================================================================== //
// addr:      00408b9c
// name:      IsCharAlphaA
// signature: (none)
// body_size: 6
// callers (1): FUN_005e6fe4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall IsCharAlphaA(CHAR ch)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b9c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsCharAlphaA(ch);
  return BVar1;
}


// ====================================================================== //
// addr:      00408ba4
// name:      IsCharAlphaNumericA
// signature: (none)
// body_size: 6
// callers (2): FUN_005e6fe4, FUN_008c06c4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall IsCharAlphaNumericA(CHAR ch)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ba4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsCharAlphaNumericA(ch);
  return BVar1;
}


// ====================================================================== //
// addr:      00408bac
// name:      IsChild
// signature: (none)
// body_size: 6
// callers (3): FUN_00452fc8, FUN_0047d330, FUN_00489618
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall IsChild(HWND hWndParent,HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsChild(hWndParent,hWnd);
  return BVar1;
}


// ====================================================================== //
// addr:      00408bb4
// name:      IsClipboardFormatAvailable
// signature: (none)
// body_size: 6
// callers (1): FUN_0044679c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall IsClipboardFormatAvailable(UINT format)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bb4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsClipboardFormatAvailable(format);
  return BVar1;
}


// ====================================================================== //
// addr:      00408bbc
// name:      IsDialogMessageA
// signature: (none)
// body_size: 6
// callers (1): FUN_0047c464
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall IsDialogMessageA(HWND hDlg,LPMSG lpMsg)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bbc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsDialogMessageA(hDlg,lpMsg);
  return BVar1;
}


// ====================================================================== //
// addr:      00408bbc
// name:      IsDialogMessageA
// signature: (none)
// body_size: 6
// callers (1): FUN_0047c464
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall IsDialogMessageA(HWND hDlg,LPMSG lpMsg)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bbc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsDialogMessageA(hDlg,lpMsg);
  return BVar1;
}


// ====================================================================== //
// addr:      00408bcc
// name:      IsDialogMessageW
// signature: (none)
// body_size: 6
// callers (1): FUN_008e05e4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall IsDialogMessageW(HWND hDlg,LPMSG lpMsg)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bcc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsDialogMessageW(hDlg,lpMsg);
  return BVar1;
}


// ====================================================================== //
// addr:      00408bd4
// name:      IsIconic
// signature: (none)
// body_size: 6
// callers (7): FUN_00478030, FUN_0047ba80, FUN_0047c19c, FUN_0047c24c, FUN_0049145c, FUN_00491d10, FUN_00492634
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall IsIconic(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bd4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsIconic(hWnd);
  return BVar1;
}


// ====================================================================== //
// addr:      00408bdc
// name:      IsRectEmpty
// signature: (none)
// body_size: 6
// callers (2): FUN_004929dc, FUN_005e9a4c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall IsRectEmpty(RECT *lprc)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bdc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsRectEmpty(lprc);
  return BVar1;
}


// ====================================================================== //
// addr:      00408be4
// name:      IsWindow
// signature: (none)
// body_size: 6
// callers (4): FUN_0047353c, FUN_00577c40, FUN_00577cd4, FUN_005ea128
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall IsWindow(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408be4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsWindow(hWnd);
  return BVar1;
}


// ====================================================================== //
// addr:      00408bec
// name:      IsWindowEnabled
// signature: (none)
// body_size: 6
// callers (7): FUN_0047358c, FUN_0047ba80, FUN_0047c19c, FUN_0047c24c, FUN_0047c34c, FUN_0047c5c4, FUN_0047cfa4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall IsWindowEnabled(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsWindowEnabled(hWnd);
  return BVar1;
}


// ====================================================================== //
// addr:      00408bf4
// name:      IsWindowUnicode
// signature: (none)
// body_size: 6
// callers (12): FUN_008dd0d0, FUN_008dd3f8, FUN_008dd670, FUN_008dd72c, FUN_008ddd54, FUN_008de844, FUN_008dea40, FUN_008e05e4, ... +4 more
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall IsWindowUnicode(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bf4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsWindowUnicode(hWnd);
  return BVar1;
}


// ====================================================================== //
// addr:      00408bfc
// name:      IsWindowVisible
// signature: (none)
// body_size: 6
// callers (12): FUN_0047358c, FUN_0047ba80, FUN_0047c34c, FUN_0047cfa4, FUN_0047d2d4, FUN_0047d594, FUN_0048965c, FUN_00490800, ... +4 more
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall IsWindowVisible(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bfc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsWindowVisible(hWnd);
  return BVar1;
}


// ====================================================================== //
// addr:      00408c0c
// name:      KillTimer
// signature: (none)
// body_size: 6
// callers (4): FUN_00444618, FUN_0047d424, FUN_005edee8, FUN_005eed10
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall KillTimer(HWND hWnd,UINT_PTR uIDEvent)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = KillTimer(hWnd,uIDEvent);
  return BVar1;
}


// ====================================================================== //
// addr:      004014b4
// name:      LeaveCriticalSection
// signature: (none)
// body_size: 6
// callers (6): FUN_00401ccc, FUN_00401da4, FUN_00402528, FUN_004026d4, FUN_00402ab0, FUN_00402ba0
// callees (0): (none)
// ====================================================================== //


void __stdcall LeaveCriticalSection(LPCRITICAL_SECTION lpCriticalSection)

{
                    /* WARNING: Could not recover jumptable at 0x004014b4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LeaveCriticalSection(lpCriticalSection);
  return;
}


// ====================================================================== //
// addr:      004014b4
// name:      LeaveCriticalSection
// signature: (none)
// body_size: 6
// callers (6): FUN_00401ccc, FUN_00401da4, FUN_00402528, FUN_004026d4, FUN_00402ab0, FUN_00402ba0
// callees (0): (none)
// ====================================================================== //


void __stdcall LeaveCriticalSection(LPCRITICAL_SECTION lpCriticalSection)

{
                    /* WARNING: Could not recover jumptable at 0x004014b4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LeaveCriticalSection(lpCriticalSection);
  return;
}


// ====================================================================== //
// addr:      0040867c
// name:      LineTo
// signature: (none)
// body_size: 6
// callers (1): FUN_00432798
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall LineTo(HDC hdc,int x,int y)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040867c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = LineTo(hdc,x,y);
  return BVar1;
}


// ====================================================================== //
// addr:      00408c14
// name:      LoadBitmapA
// signature: (none)
// body_size: 6
// callers (2): FUN_00481c34, FUN_0048255c
// callees (0): (none)
// ====================================================================== //


HBITMAP __stdcall LoadBitmapA(HINSTANCE hInstance,LPCSTR lpBitmapName)

{
  HBITMAP pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = LoadBitmapA(hInstance,lpBitmapName);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408c1c
// name:      LoadCursorA
// signature: (none)
// body_size: 6
// callers (4): FUN_0047a360, FUN_0047a3bc, FUN_0047a864, FUN_0048f1b0
// callees (0): (none)
// ====================================================================== //


HCURSOR __stdcall LoadCursorA(HINSTANCE hInstance,LPCSTR lpCursorName)

{
  HCURSOR pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = LoadCursorA(hInstance,lpCursorName);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408c24
// name:      LoadCursorFromFileA
// signature: (none)
// body_size: 6
// callers (1): FUN_005a62f0
// callees (0): (none)
// ====================================================================== //


HCURSOR __stdcall LoadCursorFromFileA(LPCSTR lpFileName)

{
  HCURSOR pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = LoadCursorFromFileA(lpFileName);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408c2c
// name:      LoadIconA
// signature: (none)
// body_size: 6
// callers (3): FUN_004404f4, FUN_0047b1e4, FUN_0047c180
// callees (0): (none)
// ====================================================================== //


HICON __stdcall LoadIconA(HINSTANCE hInstance,LPCSTR lpIconName)

{
  HICON pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = LoadIconA(hInstance,lpIconName);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408c34
// name:      LoadKeyboardLayoutA
// signature: (none)
// body_size: 6
// callers (1): FUN_004916d8
// callees (0): (none)
// ====================================================================== //


HKL __stdcall LoadKeyboardLayoutA(LPCSTR pwszKLID,UINT Flags)

{
  HKL pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = LoadKeyboardLayoutA(pwszKLID,Flags);
  return pHVar1;
}


// ====================================================================== //
// addr:      0040836c
// name:      LoadLibraryA
// signature: (none)
// body_size: 6
// callers (19): FUN_00412c38, FUN_0043c90c, FUN_00496d44, FUN_004af0a4, FUN_004bdc04, FUN_0056af28, FUN_0056e2d4, FUN_0056f548, ... +11 more
// callees (0): (none)
// ====================================================================== //


HMODULE __stdcall LoadLibraryA(LPCSTR lpLibFileName)

{
  HMODULE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040836c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = LoadLibraryA(lpLibFileName);
  return pHVar1;
}


// ====================================================================== //
// addr:      004013c8
// name:      LoadLibraryExA
// signature: (none)
// body_size: 6
// callers (1): FUN_004071b0
// callees (0): (none)
// ====================================================================== //


HMODULE __stdcall LoadLibraryExA(LPCSTR lpLibFileName,HANDLE hFile,DWORD dwFlags)

{
  HMODULE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013c8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = LoadLibraryExA(lpLibFileName,hFile,dwFlags);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408374
// name:      LoadResource
// signature: (none)
// body_size: 6
// callers (2): FUN_00428838, FUN_008d3d28
// callees (0): (none)
// ====================================================================== //


HGLOBAL __stdcall LoadResource(HMODULE hModule,HRSRC hResInfo)

{
  HGLOBAL pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408374. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = LoadResource(hModule,hResInfo);
  return pvVar1;
}


// ====================================================================== //
// addr:      004013d0
// name:      LoadStringA
// signature: (none)
// body_size: 6
// callers (1): FUN_00407ae0
// callees (0): (none)
// ====================================================================== //


int __stdcall LoadStringA(HINSTANCE hInstance,UINT uID,LPSTR lpBuffer,int cchBufferMax)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013d0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = LoadStringA(hInstance,uID,lpBuffer,cchBufferMax);
  return iVar1;
}


// ====================================================================== //
// addr:      004013d0
// name:      LoadStringA
// signature: (none)
// body_size: 6
// callers (1): FUN_00407ae0
// callees (0): (none)
// ====================================================================== //


int __stdcall LoadStringA(HINSTANCE hInstance,UINT uID,LPSTR lpBuffer,int cchBufferMax)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013d0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = LoadStringA(hInstance,uID,lpBuffer,cchBufferMax);
  return iVar1;
}


// ====================================================================== //
// addr:      00408c44
// name:      LoadStringW
// signature: (none)
// body_size: 6
// callers (1): FUN_008d3dd8
// callees (0): (none)
// ====================================================================== //


int __stdcall LoadStringW(HINSTANCE hInstance,UINT uID,LPWSTR lpBuffer,int cchBufferMax)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = LoadStringW(hInstance,uID,lpBuffer,cchBufferMax);
  return iVar1;
}


// ====================================================================== //
// addr:      00401484
// name:      LocalAlloc
// signature: (none)
// body_size: 6
// callers (2): FUN_004014c4, FUN_00401ccc
// callees (0): (none)
// ====================================================================== //


HLOCAL __stdcall LocalAlloc(UINT uFlags,SIZE_T uBytes)

{
  HLOCAL pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401484. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = LocalAlloc(uFlags,uBytes);
  return pvVar1;
}


// ====================================================================== //
// addr:      00401484
// name:      LocalAlloc
// signature: (none)
// body_size: 6
// callers (2): FUN_004014c4, FUN_00401ccc
// callees (0): (none)
// ====================================================================== //


HLOCAL __stdcall LocalAlloc(UINT uFlags,SIZE_T uBytes)

{
  HLOCAL pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401484. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = LocalAlloc(uFlags,uBytes);
  return pvVar1;
}


// ====================================================================== //
// addr:      0040148c
// name:      LocalFree
// signature: (none)
// body_size: 6
// callers (1): FUN_00401da4
// callees (0): (none)
// ====================================================================== //


HLOCAL __stdcall LocalFree(HLOCAL hMem)

{
  HLOCAL pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040148c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = LocalFree(hMem);
  return pvVar1;
}


// ====================================================================== //
// addr:      0040837c
// name:      LockResource
// signature: (none)
// body_size: 6
// callers (2): FUN_00428838, FUN_008d3d28
// callees (0): (none)
// ====================================================================== //


LPVOID __stdcall LockResource(HGLOBAL hResData)

{
  LPVOID pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040837c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = LockResource(hResData);
  return pvVar1;
}


// ====================================================================== //
// addr:      00408c4c
// name:      MapVirtualKeyA
// signature: (none)
// body_size: 6
// callers (5): EditorExecuteShortCut, FUN_00480a54, FUN_005a2204, FUN_005f9be0, FUN_005f9cc0
// callees (0): (none)
// ====================================================================== //


UINT __stdcall MapVirtualKeyA(UINT uCode,UINT uMapType)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = MapVirtualKeyA(uCode,uMapType);
  return UVar1;
}


// ====================================================================== //
// addr:      00408c54
// name:      MapVirtualKeyW
// signature: (none)
// body_size: 6
// callers (2): FUN_008e0d30, FUN_008e0d84
// callees (0): (none)
// ====================================================================== //


UINT __stdcall MapVirtualKeyW(UINT uCode,UINT uMapType)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = MapVirtualKeyW(uCode,uMapType);
  return UVar1;
}


// ====================================================================== //
// addr:      00408c5c
// name:      MapWindowPoints
// signature: (none)
// body_size: 6
// callers (7): FUN_0043d584, FUN_0043f564, FUN_00469ffc, FUN_0048c83c, FUN_00490fb8, FUN_0049317c, FUN_005e9960
// callees (0): (none)
// ====================================================================== //


int __stdcall MapWindowPoints(HWND hWndFrom,HWND hWndTo,LPPOINT lpPoints,UINT cPoints)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = MapWindowPoints(hWndFrom,hWndTo,lpPoints,cPoints);
  return iVar1;
}


// ====================================================================== //
// addr:      00408684
// name:      MaskBlt
// signature: (none)
// body_size: 6
// callers (1): FUN_004331f0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
MaskBlt(HDC hdcDest,int xDest,int yDest,int width,int height,HDC hdcSrc,int xSrc,int ySrc,
       HBITMAP hbmMask,int xMask,int yMask,DWORD rop)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408684. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = MaskBlt(hdcDest,xDest,yDest,width,height,hdcSrc,xSrc,ySrc,hbmMask,xMask,yMask,rop);
  return BVar1;
}


// ====================================================================== //
// addr:      00408c64
// name:      MessageBeep
// signature: (none)
// body_size: 6
// callers (1): FUN_005e6e50
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall MessageBeep(UINT uType)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = MessageBeep(uType);
  return BVar1;
}


// ====================================================================== //
// addr:      00401368
// name:      MessageBoxA
// signature: (none)
// body_size: 6
// callers (1): FUN_004051d8
// callees (0): (none)
// ====================================================================== //


int __stdcall MessageBoxA(HWND hWnd,LPCSTR lpText,LPCSTR lpCaption,UINT uType)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401368. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = MessageBoxA(hWnd,lpText,lpCaption,uType);
  return iVar1;
}


// ====================================================================== //
// addr:      00401368
// name:      MessageBoxA
// signature: (none)
// body_size: 6
// callers (1): FUN_004051d8
// callees (0): (none)
// ====================================================================== //


int __stdcall MessageBoxA(HWND hWnd,LPCSTR lpText,LPCSTR lpCaption,UINT uType)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401368. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = MessageBoxA(hWnd,lpText,lpCaption,uType);
  return iVar1;
}


// ====================================================================== //
// addr:      00401368
// name:      MessageBoxA
// signature: (none)
// body_size: 6
// callers (1): FUN_004051d8
// callees (0): (none)
// ====================================================================== //


int __stdcall MessageBoxA(HWND hWnd,LPCSTR lpText,LPCSTR lpCaption,UINT uType)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401368. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = MessageBoxA(hWnd,lpText,lpCaption,uType);
  return iVar1;
}


// ====================================================================== //
// addr:      00408384
// name:      MoveFileA
// signature: (none)
// body_size: 6
// callers (1): FUN_0040cff8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall MoveFileA(LPCSTR lpExistingFileName,LPCSTR lpNewFileName)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408384. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = MoveFileA(lpExistingFileName,lpNewFileName);
  return BVar1;
}


// ====================================================================== //
// addr:      0040838c
// name:      MoveFileExA
// signature: (none)
// body_size: 6
// callers (1): MoveFileStream
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall MoveFileExA(LPCSTR lpExistingFileName,LPCSTR lpNewFileName,DWORD dwFlags)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040838c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = MoveFileExA(lpExistingFileName,lpNewFileName,dwFlags);
  return BVar1;
}


// ====================================================================== //
// addr:      0040868c
// name:      MoveToEx
// signature: (none)
// body_size: 6
// callers (1): FUN_004327f8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall MoveToEx(HDC hdc,int x,int y,LPPOINT lppt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040868c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = MoveToEx(hdc,x,y,lppt);
  return BVar1;
}


// ====================================================================== //
// addr:      00408c7c
// name:      MsgWaitForMultipleObjects
// signature: (none)
// body_size: 6
// callers (1): FUN_0042e31c
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall
MsgWaitForMultipleObjects
          (DWORD nCount,HANDLE *pHandles,BOOL fWaitAll,DWORD dwMilliseconds,DWORD dwWakeMask)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = MsgWaitForMultipleObjects(nCount,pHandles,fWaitAll,dwMilliseconds,dwWakeMask);
  return DVar1;
}


// ====================================================================== //
// addr:      00408394
// name:      MulDiv
// signature: (none)
// body_size: 6
// callers (14): FUN_00431ad0, FUN_00431aec, FUN_00435a1c, FUN_00435fd0, FUN_0043921c, FUN_004404f4, FUN_00440bb4, FUN_00458298, ... +6 more
// callees (0): (none)
// ====================================================================== //


int __stdcall MulDiv(int nNumber,int nNumerator,int nDenominator)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408394. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = MulDiv(nNumber,nNumerator,nDenominator);
  return iVar1;
}


// ====================================================================== //
// addr:      00408394
// name:      MulDiv
// signature: (none)
// body_size: 6
// callers (14): FUN_00431ad0, FUN_00431aec, FUN_00435a1c, FUN_00435fd0, FUN_0043921c, FUN_004404f4, FUN_00440bb4, FUN_00458298, ... +6 more
// callees (0): (none)
// ====================================================================== //


int __stdcall MulDiv(int nNumber,int nNumerator,int nDenominator)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408394. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = MulDiv(nNumber,nNumerator,nDenominator);
  return iVar1;
}


// ====================================================================== //
// addr:      004013e8
// name:      MultiByteToWideChar
// signature: (none)
// body_size: 6
// callers (1): FUN_00405540
// callees (0): (none)
// ====================================================================== //


int __stdcall
MultiByteToWideChar(UINT CodePage,DWORD dwFlags,LPCSTR lpMultiByteStr,int cbMultiByte,
                   LPWSTR lpWideCharStr,int cchWideChar)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013e8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = MultiByteToWideChar(CodePage,dwFlags,lpMultiByteStr,cbMultiByte,lpWideCharStr,cchWideChar)
  ;
  return iVar1;
}


// ====================================================================== //
// addr:      004013e8
// name:      MultiByteToWideChar
// signature: (none)
// body_size: 6
// callers (1): FUN_00405540
// callees (0): (none)
// ====================================================================== //


int __stdcall
MultiByteToWideChar(UINT CodePage,DWORD dwFlags,LPCSTR lpMultiByteStr,int cbMultiByte,
                   LPWSTR lpWideCharStr,int cchWideChar)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013e8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = MultiByteToWideChar(CodePage,dwFlags,lpMultiByteStr,cbMultiByte,lpWideCharStr,cchWideChar)
  ;
  return iVar1;
}


// ====================================================================== //
// addr:      00408c84
// name:      OemToCharA
// signature: (none)
// body_size: 6
// callers (1): FUN_0047b1e4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall OemToCharA(LPCSTR pSrc,LPSTR pDst)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = OemToCharA(pSrc,pDst);
  return BVar1;
}


// ====================================================================== //
// addr:      00408c8c
// name:      OffsetRect
// signature: (none)
// body_size: 6
// callers (16): FUN_0043d584, FUN_00443bd0, FUN_00447ca4, FUN_00447d84, FUN_004615f0, FUN_00467ba0, FUN_004680cc, FUN_0047d894, ... +8 more
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall OffsetRect(LPRECT lprc,int dx,int dy)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c8c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = OffsetRect(lprc,dx,dy);
  return BVar1;
}


// ====================================================================== //
// addr:      00408c94
// name:      OpenClipboard
// signature: (none)
// body_size: 6
// callers (2): FUN_00440118, FUN_00446188
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall OpenClipboard(HWND hWndNewOwner)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c94. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = OpenClipboard(hWndNewOwner);
  return BVar1;
}


// ====================================================================== //
// addr:      004083a4
// name:      OpenProcess
// signature: (none)
// body_size: 6
// callers (1): FUN_00607d08
// callees (0): (none)
// ====================================================================== //


HANDLE __stdcall OpenProcess(DWORD dwDesiredAccess,BOOL bInheritHandle,DWORD dwProcessId)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004083a4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = OpenProcess(dwDesiredAccess,bInheritHandle,dwProcessId);
  return pvVar1;
}


// ====================================================================== //
// addr:      00408694
// name:      PatBlt
// signature: (none)
// body_size: 6
// callers (4): FUN_0043675c, FUN_00436e24, FUN_00444ed0, FUN_0049626c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall PatBlt(HDC hdc,int x,int y,int w,int h,DWORD rop)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408694. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = PatBlt(hdc,x,y,w,h,rop);
  return BVar1;
}


// ====================================================================== //
// addr:      00408c9c
// name:      PeekMessageA
// signature: (none)
// body_size: 6
// callers (5): FUN_0042e31c, FUN_0046ae2c, FUN_0047c630, FUN_005e6370, FUN_005f9b94
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
PeekMessageA(LPMSG lpMsg,HWND hWnd,UINT wMsgFilterMin,UINT wMsgFilterMax,UINT wRemoveMsg)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c9c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = PeekMessageA(lpMsg,hWnd,wMsgFilterMin,wMsgFilterMax,wRemoveMsg);
  return BVar1;
}


// ====================================================================== //
// addr:      0040869c
// name:      PlayEnhMetaFile
// signature: (none)
// body_size: 6
// callers (1): FUN_00435678
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall PlayEnhMetaFile(HDC hdc,HENHMETAFILE hmf,RECT *lprect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040869c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = PlayEnhMetaFile(hdc,hmf,lprect);
  return BVar1;
}


// ====================================================================== //
// addr:      00512968
// name:      PlaySoundA
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall PlaySoundA(LPCSTR pszSound,HMODULE hmod,DWORD fdwSound)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00512968. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = PlaySoundA(pszSound,hmod,fdwSound);
  return BVar1;
}


// ====================================================================== //
// addr:      004086a4
// name:      PolyPolyline
// signature: (none)
// body_size: 6
// callers (1): FUN_005ea69c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall PolyPolyline(HDC hdc,POINT *apt,DWORD *asz,DWORD csz)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086a4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = PolyPolyline(hdc,apt,asz,csz);
  return BVar1;
}


// ====================================================================== //
// addr:      004086ac
// name:      Polyline
// signature: (none)
// body_size: 6
// callers (1): FUN_00432824
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall Polyline(HDC hdc,POINT *apt,int cpt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = Polyline(hdc,apt,cpt);
  return BVar1;
}


// ====================================================================== //
// addr:      00408ca4
// name:      PostMessageA
// signature: (none)
// body_size: 6
// callers (12): FUN_0043fb00, FUN_0043fcd0, FUN_00443dbc, FUN_0045e434, FUN_0045f95c, FUN_00478030, FUN_00479208, FUN_0047ba80, ... +4 more
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall PostMessageA(HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ca4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = PostMessageA(hWnd,Msg,wParam,lParam);
  return BVar1;
}


// ====================================================================== //
// addr:      00408cac
// name:      PostMessageW
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall PostMessageW(HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408cac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = PostMessageW(hWnd,Msg,wParam,lParam);
  return BVar1;
}


// ====================================================================== //
// addr:      00408cb4
// name:      PostQuitMessage
// signature: (none)
// body_size: 6
// callers (2): FUN_0047c970, FUN_005e6370
// callees (0): (none)
// ====================================================================== //


void __stdcall PostQuitMessage(int nExitCode)

{
                    /* WARNING: Could not recover jumptable at 0x00408cb4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  PostQuitMessage(nExitCode);
  return;
}


// ====================================================================== //
// addr:      00421b98
// name:      ProgIDFromCLSID
// signature: (none)
// body_size: 6
// callers (1): FUN_00606724
// callees (0): (none)
// ====================================================================== //


HRESULT __stdcall ProgIDFromCLSID(IID *clsid,LPOLESTR *lplpszProgID)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00421b98. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = ProgIDFromCLSID(clsid,lplpszProgID);
  return HVar1;
}


// ====================================================================== //
// addr:      00408cbc
// name:      PtInRect
// signature: (none)
// body_size: 6
// callers (7): FUN_00444f84, FUN_0046d0d8, FUN_0047d44c, FUN_0048965c, FUN_0048d4d4, FUN_0048fb58, FUN_00495180
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall PtInRect(RECT *lprc,POINT pt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408cbc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = PtInRect(lprc,pt);
  return BVar1;
}


// ====================================================================== //
// addr:      00401450
// name:      QueryPerformanceCounter
// signature: (none)
// body_size: 6
// callers (1): FUN_004033b8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall QueryPerformanceCounter(LARGE_INTEGER *lpPerformanceCount)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401450. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = QueryPerformanceCounter(lpPerformanceCount);
  return BVar1;
}


// ====================================================================== //
// addr:      00401450
// name:      QueryPerformanceCounter
// signature: (none)
// body_size: 6
// callers (1): FUN_004033b8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall QueryPerformanceCounter(LARGE_INTEGER *lpPerformanceCount)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401450. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = QueryPerformanceCounter(lpPerformanceCount);
  return BVar1;
}


// ====================================================================== //
// addr:      004083b4
// name:      QueryPerformanceFrequency
// signature: (none)
// body_size: 6
// callers (1): FUN_00891638
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall QueryPerformanceFrequency(LARGE_INTEGER *lpFrequency)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004083b4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = QueryPerformanceFrequency(lpFrequency);
  return BVar1;
}


// ====================================================================== //
// addr:      00401318
// name:      ReadFile
// signature: (none)
// body_size: 6
// callers (1): FUN_004035d4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
ReadFile(HANDLE hFile,LPVOID lpBuffer,DWORD nNumberOfBytesToRead,LPDWORD lpNumberOfBytesRead,
        LPOVERLAPPED lpOverlapped)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401318. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ReadFile(hFile,lpBuffer,nNumberOfBytesToRead,lpNumberOfBytesRead,lpOverlapped);
  return BVar1;
}


// ====================================================================== //
// addr:      00401318
// name:      ReadFile
// signature: (none)
// body_size: 6
// callers (1): FUN_004035d4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
ReadFile(HANDLE hFile,LPVOID lpBuffer,DWORD nNumberOfBytesToRead,LPDWORD lpNumberOfBytesRead,
        LPOVERLAPPED lpOverlapped)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401318. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ReadFile(hFile,lpBuffer,nNumberOfBytesToRead,lpNumberOfBytesRead,lpOverlapped);
  return BVar1;
}


// ====================================================================== //
// addr:      004086b4
// name:      RealizePalette
// signature: (none)
// body_size: 6
// callers (9): FUN_004331f0, FUN_00433efc, FUN_00435678, FUN_0043649c, FUN_0043675c, FUN_00436e24, FUN_00437d74, FUN_0048add8, ... +1 more
// callees (0): (none)
// ====================================================================== //


UINT __stdcall RealizePalette(HDC hdc)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086b4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = RealizePalette(hdc);
  return UVar1;
}


// ====================================================================== //
// addr:      004086bc
// name:      RectVisible
// signature: (none)
// body_size: 6
// callers (2): FUN_00490130, FUN_005ea914
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall RectVisible(HDC hdc,RECT *lprect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086bc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = RectVisible(hdc,lprect);
  return BVar1;
}


// ====================================================================== //
// addr:      004086c4
// name:      Rectangle
// signature: (none)
// body_size: 6
// callers (1): FUN_0043285c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall Rectangle(HDC hdc,int left,int top,int right,int bottom)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = Rectangle(hdc,left,top,right,bottom);
  return BVar1;
}


// ====================================================================== //
// addr:      00408cc4
// name:      RedrawWindow
// signature: (none)
// body_size: 6
// callers (3): FUN_00451f78, FUN_0045c998, FUN_00479968
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall RedrawWindow(HWND hWnd,RECT *lprcUpdate,HRGN hrgnUpdate,UINT flags)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408cc4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = RedrawWindow(hWnd,lprcUpdate,hrgnUpdate,flags);
  return BVar1;
}


// ====================================================================== //
// addr:      004013f0
// name:      RegCloseKey
// signature: (none)
// body_size: 6
// callers (2): FUN_004043e0, FUN_004071b0
// callees (0): (none)
// ====================================================================== //


LSTATUS __stdcall RegCloseKey(HKEY hKey)

{
  LSTATUS LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013f0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = RegCloseKey(hKey);
  return LVar1;
}


// ====================================================================== //
// addr:      004013f0
// name:      RegCloseKey
// signature: (none)
// body_size: 6
// callers (2): FUN_004043e0, FUN_004071b0
// callees (0): (none)
// ====================================================================== //


LSTATUS __stdcall RegCloseKey(HKEY hKey)

{
  LSTATUS LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013f0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = RegCloseKey(hKey);
  return LVar1;
}


// ====================================================================== //
// addr:      004080cc
// name:      RegCreateKeyExA
// signature: (none)
// body_size: 6
// callers (1): FUN_0044a038
// callees (0): (none)
// ====================================================================== //


LSTATUS __stdcall
RegCreateKeyExA(HKEY hKey,LPCSTR lpSubKey,DWORD Reserved,LPSTR lpClass,DWORD dwOptions,
               REGSAM samDesired,LPSECURITY_ATTRIBUTES lpSecurityAttributes,PHKEY phkResult,
               LPDWORD lpdwDisposition)

{
  LSTATUS LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004080cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = RegCreateKeyExA(hKey,lpSubKey,Reserved,lpClass,dwOptions,samDesired,lpSecurityAttributes,
                          phkResult,lpdwDisposition);
  return LVar1;
}


// ====================================================================== //
// addr:      004080d4
// name:      RegEnumKeyExA
// signature: (none)
// body_size: 6
// callers (1): FUN_0044a37c
// callees (0): (none)
// ====================================================================== //


LSTATUS __stdcall
RegEnumKeyExA(HKEY hKey,DWORD dwIndex,LPSTR lpName,LPDWORD lpcchName,LPDWORD lpReserved,
             LPSTR lpClass,LPDWORD lpcchClass,PFILETIME lpftLastWriteTime)

{
  LSTATUS LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004080d4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = RegEnumKeyExA(hKey,dwIndex,lpName,lpcchName,lpReserved,lpClass,lpcchClass,
                        lpftLastWriteTime);
  return LVar1;
}


// ====================================================================== //
// addr:      004080dc
// name:      RegFlushKey
// signature: (none)
// body_size: 6
// callers (1): FUN_00449fa4
// callees (0): (none)
// ====================================================================== //


LSTATUS __stdcall RegFlushKey(HKEY hKey)

{
  LSTATUS LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004080dc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = RegFlushKey(hKey);
  return LVar1;
}


// ====================================================================== //
// addr:      004013f8
// name:      RegOpenKeyExA
// signature: (none)
// body_size: 6
// callers (2): FUN_004043e0, FUN_004071b0
// callees (0): (none)
// ====================================================================== //


LSTATUS __stdcall
RegOpenKeyExA(HKEY hKey,LPCSTR lpSubKey,DWORD ulOptions,REGSAM samDesired,PHKEY phkResult)

{
  LSTATUS LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013f8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = RegOpenKeyExA(hKey,lpSubKey,ulOptions,samDesired,phkResult);
  return LVar1;
}


// ====================================================================== //
// addr:      004013f8
// name:      RegOpenKeyExA
// signature: (none)
// body_size: 6
// callers (2): FUN_004043e0, FUN_004071b0
// callees (0): (none)
// ====================================================================== //


LSTATUS __stdcall
RegOpenKeyExA(HKEY hKey,LPCSTR lpSubKey,DWORD ulOptions,REGSAM samDesired,PHKEY phkResult)

{
  LSTATUS LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013f8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = RegOpenKeyExA(hKey,lpSubKey,ulOptions,samDesired,phkResult);
  return LVar1;
}


// ====================================================================== //
// addr:      004080ec
// name:      RegQueryInfoKeyA
// signature: (none)
// body_size: 6
// callers (1): FUN_0044a314
// callees (0): (none)
// ====================================================================== //


LSTATUS __stdcall
RegQueryInfoKeyA(HKEY hKey,LPSTR lpClass,LPDWORD lpcchClass,LPDWORD lpReserved,LPDWORD lpcSubKeys,
                LPDWORD lpcbMaxSubKeyLen,LPDWORD lpcbMaxClassLen,LPDWORD lpcValues,
                LPDWORD lpcbMaxValueNameLen,LPDWORD lpcbMaxValueLen,LPDWORD lpcbSecurityDescriptor,
                PFILETIME lpftLastWriteTime)

{
  LSTATUS LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004080ec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = RegQueryInfoKeyA(hKey,lpClass,lpcchClass,lpReserved,lpcSubKeys,lpcbMaxSubKeyLen,
                           lpcbMaxClassLen,lpcValues,lpcbMaxValueNameLen,lpcbMaxValueLen,
                           lpcbSecurityDescriptor,lpftLastWriteTime);
  return LVar1;
}


// ====================================================================== //
// addr:      00401400
// name:      RegQueryValueExA
// signature: (none)
// body_size: 6
// callers (2): FUN_004043e0, FUN_004071b0
// callees (0): (none)
// ====================================================================== //


LSTATUS __stdcall
RegQueryValueExA(HKEY hKey,LPCSTR lpValueName,LPDWORD lpReserved,LPDWORD lpType,LPBYTE lpData,
                LPDWORD lpcbData)

{
  LSTATUS LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401400. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = RegQueryValueExA(hKey,lpValueName,lpReserved,lpType,lpData,lpcbData);
  return LVar1;
}


// ====================================================================== //
// addr:      00401400
// name:      RegQueryValueExA
// signature: (none)
// body_size: 6
// callers (2): FUN_004043e0, FUN_004071b0
// callees (0): (none)
// ====================================================================== //


LSTATUS __stdcall
RegQueryValueExA(HKEY hKey,LPCSTR lpValueName,LPDWORD lpReserved,LPDWORD lpType,LPBYTE lpData,
                LPDWORD lpcbData)

{
  LSTATUS LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401400. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = RegQueryValueExA(hKey,lpValueName,lpReserved,lpType,lpData,lpcbData);
  return LVar1;
}


// ====================================================================== //
// addr:      004080fc
// name:      RegSetValueExA
// signature: (none)
// body_size: 6
// callers (1): FUN_0044a578
// callees (0): (none)
// ====================================================================== //


LSTATUS __stdcall
RegSetValueExA(HKEY hKey,LPCSTR lpValueName,DWORD Reserved,DWORD dwType,BYTE *lpData,DWORD cbData)

{
  LSTATUS LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004080fc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = RegSetValueExA(hKey,lpValueName,Reserved,dwType,lpData,cbData);
  return LVar1;
}


// ====================================================================== //
// addr:      00408ccc
// name:      RegisterClassA
// signature: (none)
// body_size: 6
// callers (4): FUN_0042f520, FUN_0047b500, FUN_0048f2dc, FUN_00577da8
// callees (0): (none)
// ====================================================================== //


ATOM __stdcall RegisterClassA(WNDCLASSA *lpWndClass)

{
  ATOM AVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ccc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  AVar1 = RegisterClassA(lpWndClass);
  return AVar1;
}


// ====================================================================== //
// addr:      00408cd4
// name:      RegisterClassW
// signature: (none)
// body_size: 6
// callers (1): FUN_008e38f0
// callees (0): (none)
// ====================================================================== //


ATOM __stdcall RegisterClassW(WNDCLASSW *lpWndClass)

{
  ATOM AVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408cd4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  AVar1 = RegisterClassW(lpWndClass);
  return AVar1;
}


// ====================================================================== //
// addr:      00408cdc
// name:      RegisterClipboardFormatA
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


UINT __stdcall RegisterClipboardFormatA(LPCSTR lpszFormat)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408cdc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = RegisterClipboardFormatA(lpszFormat);
  return UVar1;
}


// ====================================================================== //
// addr:      00408ce4
// name:      RegisterHotKey
// signature: (none)
// body_size: 6
// callers (1): FUN_008f07b0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall RegisterHotKey(HWND hWnd,int id,UINT fsModifiers,UINT vk)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ce4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = RegisterHotKey(hWnd,id,fsModifiers,vk);
  return BVar1;
}


// ====================================================================== //
// addr:      00408cec
// name:      RegisterWindowMessageA
// signature: (none)
// body_size: 6
// callers (4): FUN_00409124, FUN_00440f00, FUN_00497140, FUN_008e4488
// callees (0): (none)
// ====================================================================== //


UINT __stdcall RegisterWindowMessageA(LPCSTR lpString)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408cec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = RegisterWindowMessageA(lpString);
  return UVar1;
}


// ====================================================================== //
// addr:      00408cf4
// name:      ReleaseCapture
// signature: (none)
// body_size: 6
// callers (4): FUN_00479224, FUN_00488cdc, FUN_00488f60, FUN_00496cb8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ReleaseCapture(void)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408cf4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ReleaseCapture();
  return BVar1;
}


// ====================================================================== //
// addr:      00408cfc
// name:      ReleaseDC
// signature: (none)
// body_size: 6
// callers (30): FUN_0043305c, FUN_0043358c, FUN_004336a4, FUN_00433a8c, FUN_00436654, FUN_00436e24, FUN_00437a8c, FUN_00437d74, ... +22 more
// callees (0): (none)
// ====================================================================== //


int __stdcall ReleaseDC(HWND hWnd,HDC hDC)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408cfc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = ReleaseDC(hWnd,hDC);
  return iVar1;
}


// ====================================================================== //
// addr:      00408d04
// name:      RemoveMenu
// signature: (none)
// body_size: 6
// callers (1): FUN_00481824
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall RemoveMenu(HMENU hMenu,UINT uPosition,UINT uFlags)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d04. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = RemoveMenu(hMenu,uPosition,uFlags);
  return BVar1;
}


// ====================================================================== //
// addr:      00408d0c
// name:      RemovePropA
// signature: (none)
// body_size: 6
// callers (2): FUN_0043f8c4, FUN_00491578
// callees (0): (none)
// ====================================================================== //


HANDLE __stdcall RemovePropA(HWND hWnd,LPCSTR lpString)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = RemovePropA(hWnd,lpString);
  return pvVar1;
}


// ====================================================================== //
// addr:      004083cc
// name:      ResetEvent
// signature: (none)
// body_size: 6
// callers (3): FUN_00412900, FUN_0042dc04, FUN_0043c630
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ResetEvent(HANDLE hEvent)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004083cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ResetEvent(hEvent);
  return BVar1;
}


// ====================================================================== //
// addr:      004086cc
// name:      RestoreDC
// signature: (none)
// body_size: 6
// callers (6): FUN_00459224, FUN_004855c0, FUN_0048ffd8, FUN_00490130, FUN_00490360, FUN_008a0fc0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall RestoreDC(HDC hdc,int nSavedDC)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = RestoreDC(hdc,nSavedDC);
  return BVar1;
}


// ====================================================================== //
// addr:      004083d4
// name:      ResumeThread
// signature: (none)
// body_size: 6
// callers (1): FUN_0042e2ec
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall ResumeThread(HANDLE hThread)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004083d4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = ResumeThread(hThread);
  return DVar1;
}


// ====================================================================== //
// addr:      00873690
// name:      SFEncodeDT
// signature: (none)
// body_size: 526
// callers (1): FUN_00872de4
// callees (0): (none)
// ====================================================================== //


void SFEncodeDT(void)

{
  int iVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  ushort in_stack_00000004;
  ushort in_stack_00000008;
  ushort in_stack_0000000c;
  undefined2 local_6c;
  undefined2 local_6a;
  undefined2 local_68;
  undefined2 local_66;
  undefined2 local_64;
  undefined2 local_62;
  undefined2 local_60;
  undefined2 local_5e;
  undefined2 local_5c;
  undefined2 local_5a;
  undefined2 local_58;
  undefined2 local_56;
  undefined2 local_54;
  undefined2 local_52;
  undefined2 local_50;
  undefined2 local_4e;
  undefined2 local_4c;
  undefined2 local_4a;
  undefined2 local_48;
  undefined2 local_46;
  undefined2 local_44;
  undefined2 local_42;
  undefined2 local_40;
  ushort local_3e;
  undefined4 local_3c [8];
  undefined8 local_1c;
  byte local_d;
  
                    /* 0x473690  1  SFEncodeDT */
  local_1c = 0;
  local_54 = 0x1f;
  local_6c = 0x1f;
  local_52 = 0x1d;
  local_6a = 0x1c;
  local_50 = 0x1f;
  local_68 = 0x1f;
  local_4e = 0x1e;
  local_66 = 0x1e;
  local_4c = 0x1f;
  local_64 = 0x1f;
  local_4a = 0x1e;
  local_62 = 0x1e;
  local_48 = 0x1f;
  local_60 = 0x1f;
  local_46 = 0x1f;
  local_5e = 0x1f;
  local_44 = 0x1e;
  local_5c = 0x1e;
  local_42 = 0x1f;
  local_5a = 0x1f;
  local_40 = 0x1e;
  local_58 = 0x1e;
  local_3e = 0x1f;
  local_56 = 0x1f;
  if (((in_stack_00000004 & 3) == 0) &&
     (((uint)in_stack_00000004 % 100 != 0 || ((uint)in_stack_00000004 % 400 == 0)))) {
    local_d = 1;
  }
  else {
    local_d = 0;
  }
  puVar2 = (undefined4 *)(&local_6c + (uint)local_d * 0xc);
  puVar3 = local_3c;
  for (iVar1 = 6; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar3 = *puVar2;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
  }
  if ((((in_stack_00000004 != 0) && (in_stack_00000004 < 10000)) && (in_stack_00000008 != 0)) &&
     (((in_stack_00000008 < 0xd && (in_stack_0000000c != 0)) &&
      ((in_stack_0000000c <= *(ushort *)((int)local_3c + (uint)in_stack_00000008 * 2 + -2) &&
       (iVar1 = in_stack_00000008 - 1, 0 < iVar1)))))) {
    do {
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
  }
  return;
}


// ====================================================================== //
// addr:      0043dc34
// name:      SHFileOperationA
// signature: (none)
// body_size: 6
// callers (1): FUN_008911ac
// callees (0): (none)
// ====================================================================== //


int __stdcall SHFileOperationA(LPSHFILEOPSTRUCTA lpFileOp)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043dc34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SHFileOperationA(lpFileOp);
  return iVar1;
}


// ====================================================================== //
// addr:      0043ddbc
// name:      SHGetSpecialFolderPathA
// signature: (none)
// body_size: 6
// callers (1): FUN_00891ee0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SHGetSpecialFolderPathA(HWND hwnd,LPSTR pszPath,int csidl,BOOL fCreate)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043ddbc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SHGetSpecialFolderPathA(hwnd,pszPath,csidl,fCreate);
  return BVar1;
}


// ====================================================================== //
// addr:      00418888
// name:      SafeArrayCreate
// signature: (none)
// body_size: 6
// callers (1): FUN_00419c98
// callees (0): (none)
// ====================================================================== //


SAFEARRAY * __stdcall SafeArrayCreate(VARTYPE vt,UINT cDims,SAFEARRAYBOUND *rgsabound)

{
  SAFEARRAY *pSVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00418888. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pSVar1 = SafeArrayCreate(vt,cDims,rgsabound);
  return pSVar1;
}


// ====================================================================== //
// addr:      00418890
// name:      SafeArrayGetLBound
// signature: (none)
// body_size: 6
// callers (2): FUN_004198f4, FUN_00419c98
// callees (0): (none)
// ====================================================================== //


HRESULT __stdcall SafeArrayGetLBound(SAFEARRAY *psa,UINT nDim,LONG *plLbound)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00418890. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = SafeArrayGetLBound(psa,nDim,plLbound);
  return HVar1;
}


// ====================================================================== //
// addr:      00418898
// name:      SafeArrayGetUBound
// signature: (none)
// body_size: 6
// callers (2): FUN_004198f4, FUN_00419c98
// callees (0): (none)
// ====================================================================== //


HRESULT __stdcall SafeArrayGetUBound(SAFEARRAY *psa,UINT nDim,LONG *plUbound)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00418898. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = SafeArrayGetUBound(psa,nDim,plUbound);
  return HVar1;
}


// ====================================================================== //
// addr:      004188a0
// name:      SafeArrayPtrOfIndex
// signature: (none)
// body_size: 6
// callers (2): FUN_004198f4, FUN_00419c98
// callees (0): (none)
// ====================================================================== //


HRESULT __stdcall SafeArrayPtrOfIndex(SAFEARRAY *psa,LONG *rgIndices,void **ppvData)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004188a0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = SafeArrayPtrOfIndex(psa,rgIndices,ppvData);
  return HVar1;
}


// ====================================================================== //
// addr:      004086d4
// name:      SaveDC
// signature: (none)
// body_size: 6
// callers (5): FUN_00459224, FUN_004855c0, FUN_0048ffd8, FUN_00490130, FUN_00490360
// callees (0): (none)
// ====================================================================== //


int __stdcall SaveDC(HDC hdc)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086d4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SaveDC(hdc);
  return iVar1;
}


// ====================================================================== //
// addr:      00408d14
// name:      ScreenToClient
// signature: (none)
// body_size: 6
// callers (1): FUN_00492634
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ScreenToClient(HWND hWnd,LPPOINT lpPoint)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ScreenToClient(hWnd,lpPoint);
  return BVar1;
}


// ====================================================================== //
// addr:      00408d1c
// name:      ScrollWindow
// signature: (none)
// body_size: 6
// callers (3): FUN_00491edc, FUN_008b0ca0, FUN_008b1e1c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ScrollWindow(HWND hWnd,int XAmount,int YAmount,RECT *lpRect,RECT *lpClipRect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ScrollWindow(hWnd,XAmount,YAmount,lpRect,lpClipRect);
  return BVar1;
}


// ====================================================================== //
// addr:      00408d24
// name:      ScrollWindowEx
// signature: (none)
// body_size: 6
// callers (1): FUN_005ecb30
// callees (0): (none)
// ====================================================================== //


int __stdcall
ScrollWindowEx(HWND hWnd,int dx,int dy,RECT *prcScroll,RECT *prcClip,HRGN hrgnUpdate,
              LPRECT prcUpdate,UINT flags)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = ScrollWindowEx(hWnd,dx,dy,prcScroll,prcClip,hrgnUpdate,prcUpdate,flags);
  return iVar1;
}


// ====================================================================== //
// addr:      004086dc
// name:      SelectClipRgn
// signature: (none)
// body_size: 6
// callers (1): FUN_00467ba0
// callees (0): (none)
// ====================================================================== //


int __stdcall SelectClipRgn(HDC hdc,HRGN hrgn)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086dc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SelectClipRgn(hdc,hrgn);
  return iVar1;
}


// ====================================================================== //
// addr:      004086e4
// name:      SelectObject
// signature: (none)
// body_size: 6
// callers (26): FUN_004322a8, FUN_00432c74, FUN_00432dc4, FUN_00432df0, FUN_00432e20, FUN_0043305c, FUN_004331f0, FUN_0043373c, ... +18 more
// callees (0): (none)
// ====================================================================== //


HGDIOBJ __stdcall SelectObject(HDC hdc,HGDIOBJ h)

{
  HGDIOBJ pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086e4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = SelectObject(hdc,h);
  return pvVar1;
}


// ====================================================================== //
// addr:      004086ec
// name:      SelectPalette
// signature: (none)
// body_size: 6
// callers (10): FUN_004331f0, FUN_00433efc, FUN_00435678, FUN_004363fc, FUN_0043649c, FUN_0043675c, FUN_00436e24, FUN_00437d74, ... +2 more
// callees (0): (none)
// ====================================================================== //


HPALETTE __stdcall SelectPalette(HDC hdc,HPALETTE hPal,BOOL bForceBkgd)

{
  HPALETTE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086ec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SelectPalette(hdc,hPal,bForceBkgd);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408d2c
// name:      SendMessageA
// signature: (none)
// body_size: 6
// callers (139): FUN_00409124, FUN_0043ab24, FUN_0043ab3c, FUN_0043ab58, FUN_0043ab6c, FUN_0043ab84, FUN_0043ab9c, FUN_0043abb4, ... +131 more
// callees (0): (none)
// ====================================================================== //


LRESULT __stdcall SendMessageA(HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = SendMessageA(hWnd,Msg,wParam,lParam);
  return LVar1;
}


// ====================================================================== //
// addr:      00408d2c
// name:      SendMessageA
// signature: (none)
// body_size: 6
// callers (139): FUN_00409124, FUN_0043ab24, FUN_0043ab3c, FUN_0043ab58, FUN_0043ab6c, FUN_0043ab84, FUN_0043ab9c, FUN_0043abb4, ... +131 more
// callees (0): (none)
// ====================================================================== //


LRESULT __stdcall SendMessageA(HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = SendMessageA(hWnd,Msg,wParam,lParam);
  return LVar1;
}


// ====================================================================== //
// addr:      00408d3c
// name:      SendMessageW
// signature: (none)
// body_size: 6
// callers (8): FUN_008dca24, FUN_008dd0d0, FUN_008dd3f8, FUN_008dd72c, FUN_008ddd54, FUN_008de844, FUN_008dea40, FUN_008e7604
// callees (0): (none)
// ====================================================================== //


LRESULT __stdcall SendMessageW(HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = SendMessageW(hWnd,Msg,wParam,lParam);
  return LVar1;
}


// ====================================================================== //
// addr:      00408d44
// name:      SetActiveWindow
// signature: (none)
// body_size: 6
// callers (3): FUN_0047c19c, FUN_0047c24c, FUN_0047ca14
// callees (0): (none)
// ====================================================================== //


HWND __stdcall SetActiveWindow(HWND hWnd)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SetActiveWindow(hWnd);
  return pHVar1;
}


// ====================================================================== //
// addr:      004086f4
// name:      SetBkColor
// signature: (none)
// body_size: 6
// callers (11): FUN_004322a8, FUN_004325f0, FUN_00432e20, FUN_004331f0, FUN_0043675c, FUN_00436e24, FUN_00447568, FUN_0046a2d8, ... +3 more
// callees (0): (none)
// ====================================================================== //


COLORREF __stdcall SetBkColor(HDC hdc,COLORREF color)

{
  COLORREF CVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086f4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  CVar1 = SetBkColor(hdc,color);
  return CVar1;
}


// ====================================================================== //
// addr:      004086fc
// name:      SetBkMode
// signature: (none)
// body_size: 6
// callers (2): FUN_00432e20, FUN_0046e138
// callees (0): (none)
// ====================================================================== //


int __stdcall SetBkMode(HDC hdc,int mode)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086fc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SetBkMode(hdc,mode);
  return iVar1;
}


// ====================================================================== //
// addr:      00408704
// name:      SetBrushOrgEx
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetBrushOrgEx(HDC hdc,int x,int y,LPPOINT lppt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408704. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetBrushOrgEx(hdc,x,y,lppt);
  return BVar1;
}


// ====================================================================== //
// addr:      00408d4c
// name:      SetCapture
// signature: (none)
// body_size: 6
// callers (3): FUN_00488cdc, FUN_00488f18, FUN_00496cb8
// callees (0): (none)
// ====================================================================== //


HWND __stdcall SetCapture(HWND hWnd)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SetCapture(hWnd);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408d54
// name:      SetCaretPos
// signature: (none)
// body_size: 6
// callers (1): FUN_008b1f08
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetCaretPos(int X,int Y)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetCaretPos(X,Y);
  return BVar1;
}


// ====================================================================== //
// addr:      00408d5c
// name:      SetClassLongA
// signature: (none)
// body_size: 6
// callers (1): FUN_0047b500
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall SetClassLongA(HWND hWnd,int nIndex,LONG dwNewLong)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = SetClassLongA(hWnd,nIndex,dwNewLong);
  return DVar1;
}


// ====================================================================== //
// addr:      00408d64
// name:      SetClipboardData
// signature: (none)
// body_size: 6
// callers (4): FUN_00440118, FUN_00446204, FUN_00446574, FUN_008ab6d8
// callees (0): (none)
// ====================================================================== //


HANDLE __stdcall SetClipboardData(UINT uFormat,HANDLE hMem)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = SetClipboardData(uFormat,hMem);
  return pvVar1;
}


// ====================================================================== //
// addr:      004083dc
// name:      SetConsoleCursorPosition
// signature: (none)
// body_size: 6
// callers (1): ConsoleClear
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetConsoleCursorPosition(HANDLE hConsoleOutput,COORD dwCursorPosition)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004083dc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetConsoleCursorPosition(hConsoleOutput,dwCursorPosition);
  return BVar1;
}


// ====================================================================== //
// addr:      00408d6c
// name:      SetCursor
// signature: (none)
// body_size: 6
// callers (5): FUN_0047a7d4, FUN_00489a1c, FUN_0048a094, FUN_00490958, FUN_005eebc0
// callees (0): (none)
// ====================================================================== //


HCURSOR __stdcall SetCursor(HCURSOR hCursor)

{
  HCURSOR pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SetCursor(hCursor);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408d74
// name:      SetCursorPos
// signature: (none)
// body_size: 6
// callers (1): FUN_0057a978
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetCursorPos(int X,int Y)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetCursorPos(X,Y);
  return BVar1;
}


// ====================================================================== //
// addr:      0040870c
// name:      SetDIBColorTable
// signature: (none)
// body_size: 6
// callers (2): FUN_00436654, FUN_0043675c
// callees (0): (none)
// ====================================================================== //


UINT __stdcall SetDIBColorTable(HDC hdc,UINT iStart,UINT cEntries,RGBQUAD *prgbq)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040870c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = SetDIBColorTable(hdc,iStart,cEntries,prgbq);
  return UVar1;
}


// ====================================================================== //
// addr:      00401328
// name:      SetEndOfFile
// signature: (none)
// body_size: 6
// callers (1): FUN_004035d4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetEndOfFile(HANDLE hFile)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401328. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetEndOfFile(hFile);
  return BVar1;
}


// ====================================================================== //
// addr:      00401328
// name:      SetEndOfFile
// signature: (none)
// body_size: 6
// callers (1): FUN_004035d4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetEndOfFile(HANDLE hFile)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401328. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetEndOfFile(hFile);
  return BVar1;
}


// ====================================================================== //
// addr:      00408714
// name:      SetEnhMetaFileBits
// signature: (none)
// body_size: 6
// callers (1): FUN_0043594c
// callees (0): (none)
// ====================================================================== //


HENHMETAFILE __stdcall SetEnhMetaFileBits(UINT nSize,BYTE *pb)

{
  HENHMETAFILE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408714. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SetEnhMetaFileBits(nSize,pb);
  return pHVar1;
}


// ====================================================================== //
// addr:      004083f4
// name:      SetErrorMode
// signature: (none)
// body_size: 6
// callers (2): FUN_00412c38, FUN_00496d44
// callees (0): (none)
// ====================================================================== //


UINT __stdcall SetErrorMode(UINT uMode)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004083f4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = SetErrorMode(uMode);
  return UVar1;
}


// ====================================================================== //
// addr:      004083fc
// name:      SetEvent
// signature: (none)
// body_size: 6
// callers (5): FUN_0041290c, FUN_00412918, FUN_0042dc2c, FUN_0043c624, FUN_0047b0c0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetEvent(HANDLE hEvent)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004083fc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetEvent(hEvent);
  return BVar1;
}


// ====================================================================== //
// addr:      00401330
// name:      SetFilePointer
// signature: (none)
// body_size: 6
// callers (1): FUN_004035d4
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall
SetFilePointer(HANDLE hFile,LONG lDistanceToMove,PLONG lpDistanceToMoveHigh,DWORD dwMoveMethod)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401330. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = SetFilePointer(hFile,lDistanceToMove,lpDistanceToMoveHigh,dwMoveMethod);
  return DVar1;
}


// ====================================================================== //
// addr:      00401330
// name:      SetFilePointer
// signature: (none)
// body_size: 6
// callers (1): FUN_004035d4
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall
SetFilePointer(HANDLE hFile,LONG lDistanceToMove,PLONG lpDistanceToMoveHigh,DWORD dwMoveMethod)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401330. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = SetFilePointer(hFile,lDistanceToMove,lpDistanceToMoveHigh,dwMoveMethod);
  return DVar1;
}


// ====================================================================== //
// addr:      00408d7c
// name:      SetFocus
// signature: (none)
// body_size: 6
// callers (8): FUN_004779e4, FUN_0047ba80, FUN_0047c24c, FUN_0048f8dc, FUN_004922a4, FUN_005e99e4, FUN_005e9a4c, FUN_008ad140
// callees (0): (none)
// ====================================================================== //


HWND __stdcall SetFocus(HWND hWnd)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SetFocus(hWnd);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408d84
// name:      SetForegroundWindow
// signature: (none)
// body_size: 6
// callers (1): FUN_0047c34c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetForegroundWindow(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetForegroundWindow(hWnd);
  return BVar1;
}


// ====================================================================== //
// addr:      00408d8c
// name:      SetKeyboardState
// signature: (none)
// body_size: 6
// callers (2): FUN_005e608c, FUN_005f9be0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetKeyboardState(LPBYTE lpKeyState)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d8c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetKeyboardState(lpKeyState);
  return BVar1;
}


// ====================================================================== //
// addr:      0040840c
// name:      SetLastError
// signature: (none)
// body_size: 6
// callers (2): FUN_0040c02c, FUN_0040c0b0
// callees (0): (none)
// ====================================================================== //


void __stdcall SetLastError(DWORD dwErrCode)

{
                    /* WARNING: Could not recover jumptable at 0x0040840c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SetLastError(dwErrCode);
  return;
}


// ====================================================================== //
// addr:      0040871c
// name:      SetMapMode
// signature: (none)
// body_size: 6
// callers (1): FUN_005eb774
// callees (0): (none)
// ====================================================================== //


int __stdcall SetMapMode(HDC hdc,int iMode)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040871c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SetMapMode(hdc,iMode);
  return iVar1;
}


// ====================================================================== //
// addr:      00408d94
// name:      SetMenu
// signature: (none)
// body_size: 6
// callers (1): FUN_00476a1c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetMenu(HWND hWnd,HMENU hMenu)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d94. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetMenu(hWnd,hMenu);
  return BVar1;
}


// ====================================================================== //
// addr:      00408d9c
// name:      SetMenuItemInfoA
// signature: (none)
// body_size: 6
// callers (1): FUN_00484ca0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetMenuItemInfoA(HMENU hmenu,UINT item,BOOL fByPositon,LPCMENUITEMINFOA lpmii)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d9c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetMenuItemInfoA(hmenu,item,fByPositon,lpmii);
  return BVar1;
}


// ====================================================================== //
// addr:      00408da4
// name:      SetMenuItemInfoW
// signature: (none)
// body_size: 6
// callers (1): FUN_008e17e4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetMenuItemInfoW(HMENU hmenu,UINT item,BOOL fByPositon,LPCMENUITEMINFOW lpmii)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408da4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetMenuItemInfoW(hmenu,item,fByPositon,lpmii);
  return BVar1;
}


// ====================================================================== //
// addr:      00408dac
// name:      SetParent
// signature: (none)
// body_size: 6
// callers (1): FUN_0048fa58
// callees (0): (none)
// ====================================================================== //


HWND __stdcall SetParent(HWND hWndChild,HWND hWndNewParent)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408dac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SetParent(hWndChild,hWndNewParent);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408724
// name:      SetPixel
// signature: (none)
// body_size: 6
// callers (1): FUN_00432be8
// callees (0): (none)
// ====================================================================== //


COLORREF __stdcall SetPixel(HDC hdc,int x,int y,COLORREF color)

{
  COLORREF CVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408724. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  CVar1 = SetPixel(hdc,x,y,color);
  return CVar1;
}


// ====================================================================== //
// addr:      0040872c
// name:      SetPixelFormat
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetPixelFormat(HDC hdc,int format,PIXELFORMATDESCRIPTOR *ppfd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040872c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetPixelFormat(hdc,format,ppfd);
  return BVar1;
}


// ====================================================================== //
// addr:      00408db4
// name:      SetPropA
// signature: (none)
// body_size: 6
// callers (2): FUN_004888ac, FUN_0048f7c4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetPropA(HWND hWnd,LPCSTR lpString,HANDLE hData)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408db4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetPropA(hWnd,lpString,hData);
  return BVar1;
}


// ====================================================================== //
// addr:      00408734
// name:      SetROP2
// signature: (none)
// body_size: 6
// callers (1): FUN_00432df0
// callees (0): (none)
// ====================================================================== //


int __stdcall SetROP2(HDC hdc,int rop2)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408734. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SetROP2(hdc,rop2);
  return iVar1;
}


// ====================================================================== //
// addr:      00408dbc
// name:      SetRect
// signature: (none)
// body_size: 6
// callers (2): FUN_004404f4, FUN_00490360
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetRect(LPRECT lprc,int xLeft,int yTop,int xRight,int yBottom)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408dbc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetRect(lprc,xLeft,yTop,xRight,yBottom);
  return BVar1;
}


// ====================================================================== //
// addr:      00408dc4
// name:      SetScrollInfo
// signature: (none)
// body_size: 6
// callers (1): FUN_008b2024
// callees (0): (none)
// ====================================================================== //


int __stdcall SetScrollInfo(HWND hwnd,int nBar,LPCSCROLLINFO lpsi,BOOL redraw)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408dc4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SetScrollInfo(hwnd,nBar,lpsi,redraw);
  return iVar1;
}


// ====================================================================== //
// addr:      00408dcc
// name:      SetScrollPos
// signature: (none)
// body_size: 6
// callers (1): FUN_005ece08
// callees (0): (none)
// ====================================================================== //


int __stdcall SetScrollPos(HWND hWnd,int nBar,int nPos,BOOL bRedraw)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408dcc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SetScrollPos(hWnd,nBar,nPos,bRedraw);
  return iVar1;
}


// ====================================================================== //
// addr:      00408dd4
// name:      SetScrollRange
// signature: (none)
// body_size: 6
// callers (2): FUN_005ed0e0, FUN_005ed15c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetScrollRange(HWND hWnd,int nBar,int nMinPos,int nMaxPos,BOOL bRedraw)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408dd4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetScrollRange(hWnd,nBar,nMinPos,nMaxPos,bRedraw);
  return BVar1;
}


// ====================================================================== //
// addr:      0040873c
// name:      SetStretchBltMode
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


int __stdcall SetStretchBltMode(HDC hdc,int mode)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040873c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SetStretchBltMode(hdc,mode);
  return iVar1;
}


// ====================================================================== //
// addr:      0040874c
// name:      SetTextCharacterExtra
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


int __stdcall SetTextCharacterExtra(HDC hdc,int extra)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040874c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SetTextCharacterExtra(hdc,extra);
  return iVar1;
}


// ====================================================================== //
// addr:      00408744
// name:      SetTextColor
// signature: (none)
// body_size: 6
// callers (9): FUN_004322a8, FUN_004325f0, FUN_00432dc4, FUN_004331f0, FUN_0043675c, FUN_00447568, FUN_0046a2d8, FUN_0047eadc, ... +1 more
// callees (0): (none)
// ====================================================================== //


COLORREF __stdcall SetTextColor(HDC hdc,COLORREF color)

{
  COLORREF CVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408744. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  CVar1 = SetTextColor(hdc,color);
  return CVar1;
}


// ====================================================================== //
// addr:      00408414
// name:      SetThreadLocale
// signature: (none)
// body_size: 6
// callers (1): FUN_0047b934
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetThreadLocale(LCID Locale)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408414. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetThreadLocale(Locale);
  return BVar1;
}


// ====================================================================== //
// addr:      0040841c
// name:      SetThreadPriority
// signature: (none)
// body_size: 6
// callers (1): FUN_0042e0d4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetThreadPriority(HANDLE hThread,int nPriority)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040841c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetThreadPriority(hThread,nPriority);
  return BVar1;
}


// ====================================================================== //
// addr:      00408ddc
// name:      SetTimer
// signature: (none)
// body_size: 6
// callers (3): FUN_00444618, FUN_0047d3e0, FUN_005ed960
// callees (0): (none)
// ====================================================================== //


UINT_PTR __stdcall SetTimer(HWND hWnd,UINT_PTR nIDEvent,UINT uElapse,TIMERPROC lpTimerFunc)

{
  UINT_PTR UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ddc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = SetTimer(hWnd,nIDEvent,uElapse,lpTimerFunc);
  return UVar1;
}


// ====================================================================== //
// addr:      00408754
// name:      SetViewportExtEx
// signature: (none)
// body_size: 6
// callers (1): FUN_005eb774
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetViewportExtEx(HDC hdc,int x,int y,LPSIZE lpsz)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408754. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetViewportExtEx(hdc,x,y,lpsz);
  return BVar1;
}


// ====================================================================== //
// addr:      0040875c
// name:      SetViewportOrgEx
// signature: (none)
// body_size: 6
// callers (1): FUN_0048be48
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetViewportOrgEx(HDC hdc,int x,int y,LPPOINT lppt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040875c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetViewportOrgEx(hdc,x,y,lppt);
  return BVar1;
}


// ====================================================================== //
// addr:      00408764
// name:      SetWinMetaFileBits
// signature: (none)
// body_size: 6
// callers (1): FUN_00435a1c
// callees (0): (none)
// ====================================================================== //


HENHMETAFILE __stdcall
SetWinMetaFileBits(UINT nSize,BYTE *lpMeta16Data,HDC hdcRef,METAFILEPICT *lpMFP)

{
  HENHMETAFILE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408764. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SetWinMetaFileBits(nSize,lpMeta16Data,hdcRef,lpMFP);
  return pHVar1;
}


// ====================================================================== //
// addr:      0040876c
// name:      SetWindowExtEx
// signature: (none)
// body_size: 6
// callers (1): FUN_005eb774
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetWindowExtEx(HDC hdc,int x,int y,LPSIZE lpsz)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040876c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetWindowExtEx(hdc,x,y,lpsz);
  return BVar1;
}


// ====================================================================== //
// addr:      00408de4
// name:      SetWindowLongA
// signature: (none)
// body_size: 6
// callers (17): FUN_0042f520, FUN_0043ea14, FUN_0043ecec, FUN_004571c8, FUN_0045724c, FUN_0045b83c, FUN_0045b944, FUN_0045ba40, ... +9 more
// callees (0): (none)
// ====================================================================== //


LONG __stdcall SetWindowLongA(HWND hWnd,int nIndex,LONG dwNewLong)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408de4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = SetWindowLongA(hWnd,nIndex,dwNewLong);
  return LVar1;
}


// ====================================================================== //
// addr:      00408de4
// name:      SetWindowLongA
// signature: (none)
// body_size: 6
// callers (17): FUN_0042f520, FUN_0043ea14, FUN_0043ecec, FUN_004571c8, FUN_0045724c, FUN_0045b83c, FUN_0045b944, FUN_0045ba40, ... +9 more
// callees (0): (none)
// ====================================================================== //


LONG __stdcall SetWindowLongA(HWND hWnd,int nIndex,LONG dwNewLong)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408de4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = SetWindowLongA(hWnd,nIndex,dwNewLong);
  return LVar1;
}


// ====================================================================== //
// addr:      00408df4
// name:      SetWindowLongW
// signature: (none)
// body_size: 6
// callers (4): FUN_008dd488, FUN_008e31a8, FUN_008e3274, FUN_008e3a88
// callees (0): (none)
// ====================================================================== //


LONG __stdcall SetWindowLongW(HWND hWnd,int nIndex,LONG dwNewLong)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408df4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = SetWindowLongW(hWnd,nIndex,dwNewLong);
  return LVar1;
}


// ====================================================================== //
// addr:      00408774
// name:      SetWindowOrgEx
// signature: (none)
// body_size: 6
// callers (4): FUN_004525e8, FUN_00488c60, FUN_0048a448, FUN_005eb774
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetWindowOrgEx(HDC hdc,int x,int y,LPPOINT lppt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408774. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetWindowOrgEx(hdc,x,y,lppt);
  return BVar1;
}


// ====================================================================== //
// addr:      00408dfc
// name:      SetWindowPlacement
// signature: (none)
// body_size: 6
// callers (1): FUN_00491d10
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetWindowPlacement(HWND hWnd,WINDOWPLACEMENT *lpwndpl)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408dfc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetWindowPlacement(hWnd,lpwndpl);
  return BVar1;
}


// ====================================================================== //
// addr:      00408e04
// name:      SetWindowPos
// signature: (none)
// body_size: 6
// callers (21): FUN_0043e960, FUN_0046a734, FUN_0046d288, FUN_004733b4, FUN_00478030, FUN_0047b780, FUN_0047b898, FUN_0047c19c, ... +13 more
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetWindowPos(HWND hWnd,HWND hWndInsertAfter,int X,int Y,int cx,int cy,UINT uFlags)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e04. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetWindowPos(hWnd,hWndInsertAfter,X,Y,cx,cy,uFlags);
  return BVar1;
}


// ====================================================================== //
// addr:      00408e34
// name:      SetWindowRgn
// signature: (none)
// body_size: 6
// callers (1): FUN_008d3700
// callees (0): (none)
// ====================================================================== //


int __stdcall SetWindowRgn(HWND hWnd,HRGN hRgn,BOOL bRedraw)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SetWindowRgn(hWnd,hRgn,bRedraw);
  return iVar1;
}


// ====================================================================== //
// addr:      00408e0c
// name:      SetWindowTextA
// signature: (none)
// body_size: 6
// callers (2): FUN_004689e0, FUN_0047c3d4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetWindowTextA(HWND hWnd,LPCSTR lpString)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetWindowTextA(hWnd,lpString);
  return BVar1;
}


// ====================================================================== //
// addr:      00408e0c
// name:      SetWindowTextA
// signature: (none)
// body_size: 6
// callers (2): FUN_004689e0, FUN_0047c3d4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetWindowTextA(HWND hWnd,LPCSTR lpString)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetWindowTextA(hWnd,lpString);
  return BVar1;
}


// ====================================================================== //
// addr:      00408e1c
// name:      SetWindowTextW
// signature: (none)
// body_size: 6
// callers (1): FUN_008d38d8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SetWindowTextW(HWND hWnd,LPCWSTR lpString)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetWindowTextW(hWnd,lpString);
  return BVar1;
}


// ====================================================================== //
// addr:      00408e24
// name:      SetWindowsHookExA
// signature: (none)
// body_size: 6
// callers (4): FUN_0045e708, FUN_0045e808, FUN_0047b04c, FUN_00577c40
// callees (0): (none)
// ====================================================================== //


HHOOK __stdcall SetWindowsHookExA(int idHook,HOOKPROC lpfn,HINSTANCE hmod,DWORD dwThreadId)

{
  HHOOK pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SetWindowsHookExA(idHook,lpfn,hmod,dwThreadId);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408e2c
// name:      SetWindowsHookExW
// signature: (none)
// body_size: 6
// callers (1): FUN_008e0ae8
// callees (0): (none)
// ====================================================================== //


HHOOK __stdcall SetWindowsHookExW(int idHook,HOOKPROC lpfn,HINSTANCE hmod,DWORD dwThreadId)

{
  HHOOK pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SetWindowsHookExW(idHook,lpfn,hmod,dwThreadId);
  return pHVar1;
}


// ====================================================================== //
// addr:      0043dc3c
// name:      ShellExecuteA
// signature: (none)
// body_size: 6
// callers (2): OpenURL, SwitchApplication
// callees (0): (none)
// ====================================================================== //


HINSTANCE __stdcall
ShellExecuteA(HWND hwnd,LPCSTR lpOperation,LPCSTR lpFile,LPCSTR lpParameters,LPCSTR lpDirectory,
             INT nShowCmd)

{
  HINSTANCE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043dc3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = ShellExecuteA(hwnd,lpOperation,lpFile,lpParameters,lpDirectory,nShowCmd);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408e3c
// name:      ShowCaret
// signature: (none)
// body_size: 6
// callers (1): FUN_008b1ed4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ShowCaret(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ShowCaret(hWnd);
  return BVar1;
}


// ====================================================================== //
// addr:      00408e44
// name:      ShowCursor
// signature: (none)
// body_size: 6
// callers (3): FUN_00493e48, FUN_00493fa4, FUN_0057a96c
// callees (0): (none)
// ====================================================================== //


int __stdcall ShowCursor(BOOL bShow)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = ShowCursor(bShow);
  return iVar1;
}


// ====================================================================== //
// addr:      00408e4c
// name:      ShowOwnedPopups
// signature: (none)
// body_size: 6
// callers (1): FUN_00473400
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ShowOwnedPopups(HWND hWnd,BOOL fShow)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ShowOwnedPopups(hWnd,fShow);
  return BVar1;
}


// ====================================================================== //
// addr:      00408e54
// name:      ShowScrollBar
// signature: (none)
// body_size: 6
// callers (1): FUN_008b2024
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ShowScrollBar(HWND hWnd,int wBar,BOOL bShow)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ShowScrollBar(hWnd,wBar,bShow);
  return BVar1;
}


// ====================================================================== //
// addr:      00408e5c
// name:      ShowWindow
// signature: (none)
// body_size: 6
// callers (7): FUN_00476d50, FUN_0047b174, FUN_0047d594, FUN_0049399c, FUN_0057b1c4, FUN_0057b550, FUN_008f0918
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ShowWindow(HWND hWnd,int nCmdShow)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ShowWindow(hWnd,nCmdShow);
  return BVar1;
}


// ====================================================================== //
// addr:      00408424
// name:      SizeofResource
// signature: (none)
// body_size: 6
// callers (1): FUN_00428838
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall SizeofResource(HMODULE hModule,HRSRC hResInfo)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408424. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = SizeofResource(hModule,hResInfo);
  return DVar1;
}


// ====================================================================== //
// addr:      0040877c
// name:      StretchBlt
// signature: (none)
// body_size: 6
// callers (4): FUN_004322a8, FUN_00432568, FUN_0043305c, FUN_004331f0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
StretchBlt(HDC hdcDest,int xDest,int yDest,int wDest,int hDest,HDC hdcSrc,int xSrc,int ySrc,int wSrc
          ,int hSrc,DWORD rop)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040877c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = StretchBlt(hdcDest,xDest,yDest,wDest,hDest,hdcSrc,xSrc,ySrc,wSrc,hSrc,rop);
  return BVar1;
}


// ====================================================================== //
// addr:      00421b90
// name:      StringFromCLSID
// signature: (none)
// body_size: 6
// callers (1): FUN_0060669c
// callees (0): (none)
// ====================================================================== //


HRESULT __stdcall StringFromCLSID(IID *rclsid,LPOLESTR *lplpsz)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00421b90. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = StringFromCLSID(rclsid,lplpsz);
  return HVar1;
}


// ====================================================================== //
// addr:      00408434
// name:      SuspendThread
// signature: (none)
// body_size: 6
// callers (1): FUN_0042e280
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall SuspendThread(HANDLE hThread)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408434. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = SuspendThread(hThread);
  return DVar1;
}


// ====================================================================== //
// addr:      00408784
// name:      SwapBuffers
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SwapBuffers(HDC param_1)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408784. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SwapBuffers(param_1);
  return BVar1;
}


// ====================================================================== //
// addr:      00401418
// name:      SysAllocStringLen
// signature: (none)
// body_size: 6
// callers (3): FUN_00405b20, FUN_00405c3c, FUN_00406134
// callees (0): (none)
// ====================================================================== //


BSTR __stdcall SysAllocStringLen(OLECHAR *strIn,UINT ui)

{
  BSTR pOVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401418. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pOVar1 = SysAllocStringLen(strIn,ui);
  return pOVar1;
}


// ====================================================================== //
// addr:      00401428
// name:      SysFreeString
// signature: (none)
// body_size: 6
// callers (4): FUN_00405b38, FUN_00405b48, FUN_00405b60, FUN_00405c3c
// callees (0): (none)
// ====================================================================== //


void __stdcall SysFreeString(BSTR bstrString)

{
                    /* WARNING: Could not recover jumptable at 0x00401428. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SysFreeString(bstrString);
  return;
}


// ====================================================================== //
// addr:      00401428
// name:      SysFreeString
// signature: (none)
// body_size: 6
// callers (4): FUN_00405b38, FUN_00405b48, FUN_00405b60, FUN_00405c3c
// callees (0): (none)
// ====================================================================== //


void __stdcall SysFreeString(BSTR bstrString)

{
                    /* WARNING: Could not recover jumptable at 0x00401428. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SysFreeString(bstrString);
  return;
}


// ====================================================================== //
// addr:      00401420
// name:      SysReAllocStringLen
// signature: (none)
// body_size: 6
// callers (1): FUN_00405b84
// callees (0): (none)
// ====================================================================== //


INT __stdcall SysReAllocStringLen(BSTR *pbstr,OLECHAR *psz,uint len)

{
  INT IVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401420. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  IVar1 = SysReAllocStringLen(pbstr,psz,len);
  return IVar1;
}


// ====================================================================== //
// addr:      00408e64
// name:      SystemParametersInfoA
// signature: (none)
// body_size: 6
// callers (8): FUN_0044001c, FUN_0047a8ac, FUN_0047b11c, FUN_0047b14c, FUN_00483008, FUN_0049399c, FUN_00496c60, FUN_00496ce0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall SystemParametersInfoA(UINT uiAction,UINT uiParam,PVOID pvParam,UINT fWinIni)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SystemParametersInfoA(uiAction,uiParam,pvParam,fWinIni);
  return BVar1;
}


// ====================================================================== //
// addr:      0040878c
// name:      TextOutA
// signature: (none)
// body_size: 6
// callers (1): FUN_008a118c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall TextOutA(HDC hdc,int x,int y,LPCSTR lpString,int c)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040878c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = TextOutA(hdc,x,y,lpString,c);
  return BVar1;
}


// ====================================================================== //
// addr:      00407ce4
// name:      TlsGetValue
// signature: (none)
// body_size: 6
// callers (1): FUN_00407d4c
// callees (0): (none)
// ====================================================================== //


LPVOID __stdcall TlsGetValue(DWORD dwTlsIndex)

{
  LPVOID pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00407ce4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = TlsGetValue(dwTlsIndex);
  return pvVar1;
}


// ====================================================================== //
// addr:      00407cec
// name:      TlsSetValue
// signature: (none)
// body_size: 6
// callers (1): FUN_00407d08
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall TlsSetValue(DWORD dwTlsIndex,LPVOID lpTlsValue)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00407cec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = TlsSetValue(dwTlsIndex,lpTlsValue);
  return BVar1;
}


// ====================================================================== //
// addr:      00408e6c
// name:      ToAscii
// signature: (none)
// body_size: 6
// callers (1): FUN_005a2204
// callees (0): (none)
// ====================================================================== //


int __stdcall ToAscii(UINT uVirtKey,UINT uScanCode,BYTE *lpKeyState,LPWORD lpChar,UINT uFlags)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = ToAscii(uVirtKey,uScanCode,lpKeyState,lpChar,uFlags);
  return iVar1;
}


// ====================================================================== //
// addr:      00408e74
// name:      TrackPopupMenu
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
TrackPopupMenu(HMENU hMenu,UINT uFlags,int x,int y,int nReserved,HWND hWnd,RECT *prcRect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = TrackPopupMenu(hMenu,uFlags,x,y,nReserved,hWnd,prcRect);
  return BVar1;
}


// ====================================================================== //
// addr:      00408e7c
// name:      TranslateMDISysAccel
// signature: (none)
// body_size: 6
// callers (1): FUN_0047c488
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall TranslateMDISysAccel(HWND hWndClient,LPMSG lpMsg)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = TranslateMDISysAccel(hWndClient,lpMsg);
  return BVar1;
}


// ====================================================================== //
// addr:      00408e84
// name:      TranslateMessage
// signature: (none)
// body_size: 6
// callers (2): FUN_0047c630, FUN_005f9b94
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall TranslateMessage(MSG *lpMsg)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = TranslateMessage(lpMsg);
  return BVar1;
}


// ====================================================================== //
// addr:      00401338
// name:      UnhandledExceptionFilter
// signature: (none)
// body_size: 6
// callers (2): FUN_00404a68, FUN_00404b94
// callees (0): (none)
// ====================================================================== //


LONG __stdcall UnhandledExceptionFilter(_EXCEPTION_POINTERS *ExceptionInfo)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401338. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = UnhandledExceptionFilter(ExceptionInfo);
  return LVar1;
}


// ====================================================================== //
// addr:      00408e8c
// name:      UnhookWindowsHookEx
// signature: (none)
// body_size: 6
// callers (5): FUN_0045e740, FUN_0045e82c, FUN_0047b0c0, FUN_00577cd4, FUN_008e0b10
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall UnhookWindowsHookEx(HHOOK hhk)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e8c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = UnhookWindowsHookEx(hhk);
  return BVar1;
}


// ====================================================================== //
// addr:      00408e94
// name:      UnionRect
// signature: (none)
// body_size: 6
// callers (4): FUN_005e8f58, FUN_008acad0, FUN_008acc50, FUN_008bb6f4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall UnionRect(LPRECT lprcDst,RECT *lprcSrc1,RECT *lprcSrc2)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e94. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = UnionRect(lprcDst,lprcSrc1,lprcSrc2);
  return BVar1;
}


// ====================================================================== //
// addr:      00408794
// name:      UnrealizeObject
// signature: (none)
// body_size: 6
// callers (1): FUN_00432e20
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall UnrealizeObject(HGDIOBJ h)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408794. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = UnrealizeObject(h);
  return BVar1;
}


// ====================================================================== //
// addr:      00408e9c
// name:      UnregisterClassA
// signature: (none)
// body_size: 6
// callers (2): FUN_0042f520, FUN_0048f2dc
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall UnregisterClassA(LPCSTR lpClassName,HINSTANCE hInstance)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e9c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = UnregisterClassA(lpClassName,hInstance);
  return BVar1;
}


// ====================================================================== //
// addr:      00408ea4
// name:      UnregisterClassW
// signature: (none)
// body_size: 6
// callers (1): FUN_008e38f0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall UnregisterClassW(LPCWSTR lpClassName,HINSTANCE hInstance)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ea4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = UnregisterClassW(lpClassName,hInstance);
  return BVar1;
}


// ====================================================================== //
// addr:      00408eac
// name:      UnregisterHotKey
// signature: (none)
// body_size: 6
// callers (1): FUN_008f07e4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall UnregisterHotKey(HWND hWnd,int id)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408eac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = UnregisterHotKey(hWnd,id);
  return BVar1;
}


// ====================================================================== //
// addr:      00408eb4
// name:      UpdateWindow
// signature: (none)
// body_size: 6
// callers (1): FUN_004921f8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall UpdateWindow(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408eb4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = UpdateWindow(hWnd);
  return BVar1;
}


// ====================================================================== //
// addr:      00408ebc
// name:      ValidateRect
// signature: (none)
// body_size: 6
// callers (1): FUN_005e9960
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall ValidateRect(HWND hWnd,RECT *lpRect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ebc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ValidateRect(hWnd,lpRect);
  return BVar1;
}


// ====================================================================== //
// addr:      0041843c
// name:      VariantChangeType
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


HRESULT __stdcall
VariantChangeType(VARIANTARG *pvargDest,VARIANTARG *pvarSrc,USHORT wFlags,VARTYPE vt)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0041843c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = VariantChangeType(pvargDest,pvarSrc,wFlags,vt);
  return HVar1;
}


// ====================================================================== //
// addr:      00418424
// name:      VariantClear
// signature: (none)
// body_size: 6
// callers (2): FUN_004198f4, FUN_00419a70
// callees (0): (none)
// ====================================================================== //


HRESULT __stdcall VariantClear(VARIANTARG *pvarg)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00418424. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = VariantClear(pvarg);
  return HVar1;
}


// ====================================================================== //
// addr:      0041842c
// name:      VariantCopy
// signature: (none)
// body_size: 6
// callers (2): FUN_00419c98, FUN_00419e80
// callees (0): (none)
// ====================================================================== //


HRESULT __stdcall VariantCopy(VARIANTARG *pvargDest,VARIANTARG *pvargSrc)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0041842c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = VariantCopy(pvargDest,pvargSrc);
  return HVar1;
}


// ====================================================================== //
// addr:      00418434
// name:      VariantCopyInd
// signature: (none)
// body_size: 6
// callers (1): FUN_00419f70
// callees (0): (none)
// ====================================================================== //


HRESULT __stdcall VariantCopyInd(VARIANT *pvarDest,VARIANTARG *pvargSrc)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00418434. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = VariantCopyInd(pvarDest,pvargSrc);
  return HVar1;
}


// ====================================================================== //
// addr:      0041841c
// name:      VariantInit
// signature: (none)
// body_size: 6
// callers (34): FUN_00419b08, FUN_0041a1c0, FUN_0041a728, FUN_0041a764, FUN_0041a7c8, FUN_0041b06c, FUN_0041b218, FUN_0041b284, ... +26 more
// callees (0): (none)
// ====================================================================== //


void __stdcall VariantInit(VARIANTARG *pvarg)

{
                    /* WARNING: Could not recover jumptable at 0x0041841c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  VariantInit(pvarg);
  return;
}


// ====================================================================== //
// addr:      004084a4
// name:      VerQueryValueA
// signature: (none)
// body_size: 6
// callers (2): FUN_00411674, FUN_00891cf0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall VerQueryValueA(LPCVOID pBlock,LPCSTR lpSubBlock,LPVOID *lplpBuffer,PUINT puLen)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084a4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = VerQueryValueA(pBlock,lpSubBlock,lplpBuffer,puLen);
  return BVar1;
}


// ====================================================================== //
// addr:      00401494
// name:      VirtualAlloc
// signature: (none)
// body_size: 6
// callers (3): FUN_0040172c, FUN_00401790, FUN_004018d0
// callees (0): (none)
// ====================================================================== //


LPVOID __stdcall VirtualAlloc(LPVOID lpAddress,SIZE_T dwSize,DWORD flAllocationType,DWORD flProtect)

{
  LPVOID pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401494. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = VirtualAlloc(lpAddress,dwSize,flAllocationType,flProtect);
  return pvVar1;
}


// ====================================================================== //
// addr:      00401494
// name:      VirtualAlloc
// signature: (none)
// body_size: 6
// callers (3): FUN_0040172c, FUN_00401790, FUN_004018d0
// callees (0): (none)
// ====================================================================== //


LPVOID __stdcall VirtualAlloc(LPVOID lpAddress,SIZE_T dwSize,DWORD flAllocationType,DWORD flProtect)

{
  LPVOID pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401494. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = VirtualAlloc(lpAddress,dwSize,flAllocationType,flProtect);
  return pvVar1;
}


// ====================================================================== //
// addr:      0040149c
// name:      VirtualFree
// signature: (none)
// body_size: 6
// callers (5): FUN_0040172c, FUN_00401790, FUN_00401808, FUN_00401990, FUN_00401da4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall VirtualFree(LPVOID lpAddress,SIZE_T dwSize,DWORD dwFreeType)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040149c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = VirtualFree(lpAddress,dwSize,dwFreeType);
  return BVar1;
}


// ====================================================================== //
// addr:      0040149c
// name:      VirtualFree
// signature: (none)
// body_size: 6
// callers (5): FUN_0040172c, FUN_00401790, FUN_00401808, FUN_00401990, FUN_00401da4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall VirtualFree(LPVOID lpAddress,SIZE_T dwSize,DWORD dwFreeType)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040149c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = VirtualFree(lpAddress,dwSize,dwFreeType);
  return BVar1;
}


// ====================================================================== //
// addr:      0040844c
// name:      VirtualProtect
// signature: (none)
// body_size: 6
// callers (3): FUN_0041486c, FUN_004149f0, FUN_008e5060
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
VirtualProtect(LPVOID lpAddress,SIZE_T dwSize,DWORD flNewProtect,PDWORD lpflOldProtect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040844c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = VirtualProtect(lpAddress,dwSize,flNewProtect,lpflOldProtect);
  return BVar1;
}


// ====================================================================== //
// addr:      0040844c
// name:      VirtualProtect
// signature: (none)
// body_size: 6
// callers (3): FUN_0041486c, FUN_004149f0, FUN_008e5060
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
VirtualProtect(LPVOID lpAddress,SIZE_T dwSize,DWORD flNewProtect,PDWORD lpflOldProtect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040844c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = VirtualProtect(lpAddress,dwSize,flNewProtect,lpflOldProtect);
  return BVar1;
}


// ====================================================================== //
// addr:      00401410
// name:      VirtualQuery
// signature: (none)
// body_size: 6
// callers (1): FUN_00406eec
// callees (0): (none)
// ====================================================================== //


SIZE_T __stdcall VirtualQuery(LPCVOID lpAddress,PMEMORY_BASIC_INFORMATION lpBuffer,SIZE_T dwLength)

{
  SIZE_T SVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401410. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SVar1 = VirtualQuery(lpAddress,lpBuffer,dwLength);
  return SVar1;
}


// ====================================================================== //
// addr:      00401410
// name:      VirtualQuery
// signature: (none)
// body_size: 6
// callers (1): FUN_00406eec
// callees (0): (none)
// ====================================================================== //


SIZE_T __stdcall VirtualQuery(LPCVOID lpAddress,PMEMORY_BASIC_INFORMATION lpBuffer,SIZE_T dwLength)

{
  SIZE_T SVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401410. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SVar1 = VirtualQuery(lpAddress,lpBuffer,dwLength);
  return SVar1;
}


// ====================================================================== //
// addr:      00408ec4
// name:      VkKeyScanA
// signature: (none)
// body_size: 6
// callers (1): FUN_005f9f3c
// callees (0): (none)
// ====================================================================== //


SHORT __stdcall VkKeyScanA(CHAR ch)

{
  SHORT SVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ec4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SVar1 = VkKeyScanA(ch);
  return SVar1;
}


// ====================================================================== //
// addr:      00408ecc
// name:      VkKeyScanW
// signature: (none)
// body_size: 6
// callers (1): FUN_008e0d84
// callees (0): (none)
// ====================================================================== //


SHORT __stdcall VkKeyScanW(WCHAR ch)

{
  SHORT SVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ecc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SVar1 = VkKeyScanW(ch);
  return SVar1;
}


// ====================================================================== //
// addr:      005a2ff8
// name:      WSAAsyncGetHostByName
// signature: (none)
// body_size: 6
// callers (1): FUN_005ab07c
// callees (0): (none)
// ====================================================================== //


HANDLE __stdcall WSAAsyncGetHostByName(HWND hWnd,u_int wMsg,char *name,char *buf,int buflen)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2ff8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = WSAAsyncGetHostByName(hWnd,wMsg,name,buf,buflen);
  return pvVar1;
}


// ====================================================================== //
// addr:      005a3000
// name:      WSAAsyncGetServByName
// signature: (none)
// body_size: 6
// callers (1): FUN_005ab07c
// callees (0): (none)
// ====================================================================== //


HANDLE __stdcall
WSAAsyncGetServByName(HWND hWnd,u_int wMsg,char *name,char *proto,char *buf,int buflen)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a3000. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = WSAAsyncGetServByName(hWnd,wMsg,name,proto,buf,buflen);
  return pvVar1;
}


// ====================================================================== //
// addr:      005a2ff0
// name:      WSAAsyncSelect
// signature: (none)
// body_size: 6
// callers (1): FUN_005ab4c0
// callees (0): (none)
// ====================================================================== //


int __stdcall WSAAsyncSelect(SOCKET s,HWND hWnd,u_int wMsg,long lEvent)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2ff0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = WSAAsyncSelect(s,hWnd,wMsg,lEvent);
  return iVar1;
}


// ====================================================================== //
// addr:      005a3008
// name:      WSACancelAsyncRequest
// signature: (none)
// body_size: 6
// callers (1): FUN_005aba6c
// callees (0): (none)
// ====================================================================== //


int __stdcall WSACancelAsyncRequest(HANDLE hAsyncTaskHandle)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a3008. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = WSACancelAsyncRequest(hAsyncTaskHandle);
  return iVar1;
}


// ====================================================================== //
// addr:      005a3020
// name:      WSACleanup
// signature: (none)
// body_size: 6
// callers (1): FUN_005aaef4
// callees (0): (none)
// ====================================================================== //


int __stdcall WSACleanup(void)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a3020. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = WSACleanup();
  return iVar1;
}


// ====================================================================== //
// addr:      005a3010
// name:      WSAGetLastError
// signature: (none)
// body_size: 6
// callers (4): FUN_005aad90, FUN_005abc28, FUN_005abdb0, FUN_005abf38
// callees (0): (none)
// ====================================================================== //


int __stdcall WSAGetLastError(void)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a3010. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = WSAGetLastError();
  return iVar1;
}


// ====================================================================== //
// addr:      005a3018
// name:      WSAStartup
// signature: (none)
// body_size: 6
// callers (1): FUN_005aae48
// callees (0): (none)
// ====================================================================== //


int __stdcall WSAStartup(WORD wVersionRequired,LPWSADATA lpWSAData)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a3018. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = WSAStartup(wVersionRequired,lpWSAData);
  return iVar1;
}


// ====================================================================== //
// addr:      00408464
// name:      WaitForSingleObject
// signature: (none)
// body_size: 6
// callers (7): FUN_00412924, FUN_00412934, FUN_0042dc10, FUN_0042e100, FUN_0042e31c, FUN_0043c5dc, FUN_0047b0c0
// callees (0): (none)
// ====================================================================== //


DWORD __stdcall WaitForSingleObject(HANDLE hHandle,DWORD dwMilliseconds)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408464. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = WaitForSingleObject(hHandle,dwMilliseconds);
  return DVar1;
}


// ====================================================================== //
// addr:      00408ed4
// name:      WaitMessage
// signature: (none)
// body_size: 6
// callers (1): FUN_0047d080
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall WaitMessage(void)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ed4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = WaitMessage();
  return BVar1;
}


// ====================================================================== //
// addr:      00401408
// name:      WideCharToMultiByte
// signature: (none)
// body_size: 6
// callers (1): FUN_00405520
// callees (0): (none)
// ====================================================================== //


int __stdcall
WideCharToMultiByte(UINT CodePage,DWORD dwFlags,LPCWSTR lpWideCharStr,int cchWideChar,
                   LPSTR lpMultiByteStr,int cbMultiByte,LPCSTR lpDefaultChar,
                   LPBOOL lpUsedDefaultChar)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401408. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = WideCharToMultiByte(CodePage,dwFlags,lpWideCharStr,cchWideChar,lpMultiByteStr,cbMultiByte,
                              lpDefaultChar,lpUsedDefaultChar);
  return iVar1;
}


// ====================================================================== //
// addr:      00401408
// name:      WideCharToMultiByte
// signature: (none)
// body_size: 6
// callers (1): FUN_00405520
// callees (0): (none)
// ====================================================================== //


int __stdcall
WideCharToMultiByte(UINT CodePage,DWORD dwFlags,LPCWSTR lpWideCharStr,int cchWideChar,
                   LPSTR lpMultiByteStr,int cbMultiByte,LPCSTR lpDefaultChar,
                   LPBOOL lpUsedDefaultChar)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401408. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = WideCharToMultiByte(CodePage,dwFlags,lpWideCharStr,cchWideChar,lpMultiByteStr,cbMultiByte,
                              lpDefaultChar,lpUsedDefaultChar);
  return iVar1;
}


// ====================================================================== //
// addr:      00408edc
// name:      WinHelpA
// signature: (none)
// body_size: 6
// callers (5): FUN_0046e760, FUN_0046e7e8, FUN_0046e934, FUN_0046e9e8, FUN_0046eed4
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall WinHelpA(HWND hWndMain,LPCSTR lpszHelp,UINT uCommand,ULONG_PTR dwData)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408edc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = WinHelpA(hWndMain,lpszHelp,uCommand,dwData);
  return BVar1;
}


// ====================================================================== //
// addr:      00408ee4
// name:      WindowFromDC
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


HWND __stdcall WindowFromDC(HDC hDC)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ee4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = WindowFromDC(hDC);
  return pHVar1;
}


// ====================================================================== //
// addr:      00408eec
// name:      WindowFromPoint
// signature: (none)
// body_size: 6
// callers (3): FUN_0047a7d4, FUN_004898d0, FUN_0048a384
// callees (0): (none)
// ====================================================================== //


HWND __stdcall WindowFromPoint(POINT Point)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408eec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = WindowFromPoint(Point);
  return pHVar1;
}


// ====================================================================== //
// addr:      00401340
// name:      WriteFile
// signature: (none)
// body_size: 6
// callers (1): FUN_004051d8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
WriteFile(HANDLE hFile,LPCVOID lpBuffer,DWORD nNumberOfBytesToWrite,LPDWORD lpNumberOfBytesWritten,
         LPOVERLAPPED lpOverlapped)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401340. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = WriteFile(hFile,lpBuffer,nNumberOfBytesToWrite,lpNumberOfBytesWritten,lpOverlapped);
  return BVar1;
}


// ====================================================================== //
// addr:      00401340
// name:      WriteFile
// signature: (none)
// body_size: 6
// callers (1): FUN_004051d8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
WriteFile(HANDLE hFile,LPCVOID lpBuffer,DWORD nNumberOfBytesToWrite,LPDWORD lpNumberOfBytesWritten,
         LPOVERLAPPED lpOverlapped)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401340. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = WriteFile(hFile,lpBuffer,nNumberOfBytesToWrite,lpNumberOfBytesWritten,lpOverlapped);
  return BVar1;
}


// ====================================================================== //
// addr:      005a2f48
// name:      accept
// signature: (none)
// body_size: 6
// callers (1): FUN_005ac690
// callees (0): (none)
// ====================================================================== //


SOCKET __stdcall accept(SOCKET s,sockaddr *addr,int *addrlen)

{
  SOCKET SVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f48. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SVar1 = accept(s,addr,addrlen);
  return SVar1;
}


// ====================================================================== //
// addr:      005a2f50
// name:      bind
// signature: (none)
// body_size: 6
// callers (1): FUN_005ab51c
// callees (0): (none)
// ====================================================================== //


int __stdcall bind(SOCKET s,sockaddr *addr,int namelen)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f50. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = bind(s,addr,namelen);
  return iVar1;
}


// ====================================================================== //
// addr:      005a2f58
// name:      closesocket
// signature: (none)
// body_size: 6
// callers (1): FUN_005aba6c
// callees (0): (none)
// ====================================================================== //


int __stdcall closesocket(SOCKET s)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f58. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = closesocket(s);
  return iVar1;
}


// ====================================================================== //
// addr:      005a2f60
// name:      connect
// signature: (none)
// body_size: 6
// callers (1): FUN_005ab59c
// callees (0): (none)
// ====================================================================== //


int __stdcall connect(SOCKET s,sockaddr *name,int namelen)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f60. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = connect(s,name,namelen);
  return iVar1;
}


// ====================================================================== //
// addr:      0096c310
// name:      entry
// signature: (none)
// body_size: 5
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* WARNING: Unable to track spacebase fully for stack */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

undefined4 entry(undefined4 param_1)

{
  FUN_0096c3a0();
  return param_1;
}


// ====================================================================== //
// addr:      005a2fd8
// name:      gethostbyname
// signature: (none)
// body_size: 6
// callers (1): FUN_005ab73c
// callees (0): (none)
// ====================================================================== //


hostent * __stdcall gethostbyname(char *name)

{
  hostent *phVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fd8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  phVar1 = gethostbyname(name);
  return phVar1;
}


// ====================================================================== //
// addr:      005a2fe8
// name:      gethostname
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


int __stdcall gethostname(char *name,int namelen)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fe8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = gethostname(name,namelen);
  return iVar1;
}


// ====================================================================== //
// addr:      005a2f68
// name:      getpeername
// signature: (none)
// body_size: 6
// callers (1): FUN_005ab6b0
// callees (0): (none)
// ====================================================================== //


int __stdcall getpeername(SOCKET s,sockaddr *name,int *namelen)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f68. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = getpeername(s,name,namelen);
  return iVar1;
}


// ====================================================================== //
// addr:      005a2fe0
// name:      getservbyname
// signature: (none)
// body_size: 6
// callers (1): FUN_005ab798
// callees (0): (none)
// ====================================================================== //


servent * __stdcall getservbyname(char *name,char *proto)

{
  servent *psVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fe0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  psVar1 = getservbyname(name,proto);
  return psVar1;
}


// ====================================================================== //
// addr:      005a2f70
// name:      getsockname
// signature: (none)
// body_size: 6
// callers (1): FUN_005ab624
// callees (0): (none)
// ====================================================================== //


int __stdcall getsockname(SOCKET s,sockaddr *name,int *namelen)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f70. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = getsockname(s,name,namelen);
  return iVar1;
}


// ====================================================================== //
// addr:      005a2f78
// name:      getsockopt
// signature: (none)
// body_size: 6
// callers (1): FUN_005ac690
// callees (0): (none)
// ====================================================================== //


int __stdcall getsockopt(SOCKET s,int level,int optname,char *optval,int *optlen)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f78. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = getsockopt(s,level,optname,optval,optlen);
  return iVar1;
}


// ====================================================================== //
// addr:      004afc64
// name:      glAlphaFunc
// signature: (none)
// body_size: 6
// callers (1): FUN_0088fb34
// callees (0): (none)
// ====================================================================== //


void glAlphaFunc(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glAlphaFunc();
  return;
}


// ====================================================================== //
// addr:      004afc6c
// name:      glBegin
// signature: (none)
// body_size: 6
// callers (72): FUN_004c94a8, FUN_004fc528, FUN_004fcab0, FUN_004fd314, FUN_004fe168, FUN_004ff680, FUN_004ffc78, FUN_0050057c, ... +64 more
// callees (0): (none)
// ====================================================================== //


void glBegin(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glBegin();
  return;
}


// ====================================================================== //
// addr:      004afb0c
// name:      glBindTexture
// signature: (none)
// body_size: 6
// callers (8): FUN_004ed0d8, FUN_0055f5b0, FUN_0081c04c, FUN_0081e438, FUN_0082f5cc, FUN_00855dc4, FUN_0088d04c, FUN_0088f8a8
// callees (0): (none)
// ====================================================================== //


void glBindTexture(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glBindTexture();
  return;
}


// ====================================================================== //
// addr:      004afc74
// name:      glBitmap
// signature: (none)
// body_size: 6
// callers (1): FUN_0053f830
// callees (0): (none)
// ====================================================================== //


void glBitmap(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glBitmap();
  return;
}


// ====================================================================== //
// addr:      004afb14
// name:      glBlendFunc
// signature: (none)
// body_size: 6
// callers (1): FUN_0088fb78
// callees (0): (none)
// ====================================================================== //


void glBlendFunc(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glBlendFunc();
  return;
}


// ====================================================================== //
// addr:      004afc7c
// name:      glCallList
// signature: (none)
// body_size: 6
// callers (24): FUN_004cbf58, FUN_004cd11c, FUN_004ceb38, FUN_004cec00, FUN_004fd314, FUN_004fe168, FUN_00501420, FUN_005022ec, ... +16 more
// callees (0): (none)
// ====================================================================== //


void glCallList(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glCallList();
  return;
}


// ====================================================================== //
// addr:      004afb1c
// name:      glClear
// signature: (none)
// body_size: 6
// callers (6): FUN_004d1fbc, FUN_0055f5b0, FUN_005d1c60, FUN_0077c264, FUN_0081e438, FUN_008575d4
// callees (0): (none)
// ====================================================================== //


void glClear(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glClear();
  return;
}


// ====================================================================== //
// addr:      004afb24
// name:      glClearColor
// signature: (none)
// body_size: 6
// callers (4): FUN_004d02b4, FUN_004d10c8, FUN_004d24d8, FUN_0055f5b0
// callees (0): (none)
// ====================================================================== //


void glClearColor(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glClearColor();
  return;
}


// ====================================================================== //
// addr:      004afc84
// name:      glClipPlane
// signature: (none)
// body_size: 6
// callers (1): FUN_008575d4
// callees (0): (none)
// ====================================================================== //


void glClipPlane(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glClipPlane();
  return;
}


// ====================================================================== //
// addr:      004afc8c
// name:      glColor3f
// signature: (none)
// body_size: 6
// callers (2): FUN_004c94a8, FUN_004f862c
// callees (0): (none)
// ====================================================================== //


void glColor3f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc8c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glColor3f();
  return;
}


// ====================================================================== //
// addr:      004afc94
// name:      glColor3fv
// signature: (none)
// body_size: 6
// callers (3): FUN_008145e4, FUN_00814770, FUN_00877478
// callees (0): (none)
// ====================================================================== //


void glColor3fv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc94. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glColor3fv();
  return;
}


// ====================================================================== //
// addr:      004afc9c
// name:      glColor4f
// signature: (none)
// body_size: 6
// callers (11): FUN_004f8814, FUN_00581c48, FUN_0058b4a8, FUN_005bb7bc, FUN_005bbf84, FUN_005d1fa4, FUN_00765f90, FUN_00776850, ... +3 more
// callees (0): (none)
// ====================================================================== //


void glColor4f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc9c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glColor4f();
  return;
}


// ====================================================================== //
// addr:      004afca4
// name:      glColor4fv
// signature: (none)
// body_size: 6
// callers (52): FUN_004e9dcc, FUN_004f862c, FUN_005084a8, FUN_0053d3b8, FUN_0053f830, FUN_00542170, FUN_0055ce08, FUN_0055d070, ... +44 more
// callees (0): (none)
// ====================================================================== //


void glColor4fv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afca4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glColor4fv();
  return;
}


// ====================================================================== //
// addr:      004afb34
// name:      glColorMask
// signature: (none)
// body_size: 6
// callers (6): FUN_004cffdc, FUN_004d02b4, FUN_005811ec, FUN_00582914, FUN_005db3fc, FUN_0081e438
// callees (0): (none)
// ====================================================================== //


void glColorMask(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glColorMask();
  return;
}


// ====================================================================== //
// addr:      004afcac
// name:      glColorMaterial
// signature: (none)
// body_size: 6
// callers (1): FUN_0088fc8c
// callees (0): (none)
// ====================================================================== //


void glColorMaterial(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afcac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glColorMaterial();
  return;
}


// ====================================================================== //
// addr:      004afcb4
// name:      glColorPointer
// signature: (none)
// body_size: 6
// callers (2): FUN_004fa3e4, FUN_00566e78
// callees (0): (none)
// ====================================================================== //


void glColorPointer(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afcb4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glColorPointer();
  return;
}


// ====================================================================== //
// addr:      004afb3c
// name:      glCopyTexImage2D
// signature: (none)
// body_size: 6
// callers (1): FUN_004ed38c
// callees (0): (none)
// ====================================================================== //


void glCopyTexImage2D(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glCopyTexImage2D();
  return;
}


// ====================================================================== //
// addr:      004afb44
// name:      glCopyTexSubImage2D
// signature: (none)
// body_size: 6
// callers (3): FUN_004d1608, FUN_0055f5b0, FUN_0081e438
// callees (0): (none)
// ====================================================================== //


void glCopyTexSubImage2D(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glCopyTexSubImage2D();
  return;
}


// ====================================================================== //
// addr:      004afb4c
// name:      glCullFace
// signature: (none)
// body_size: 6
// callers (1): FUN_0088fc28
// callees (0): (none)
// ====================================================================== //


void glCullFace(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glCullFace();
  return;
}


// ====================================================================== //
// addr:      004afcbc
// name:      glDeleteLists
// signature: (none)
// body_size: 6
// callers (2): FUN_004c0854, FUN_00886cf0
// callees (0): (none)
// ====================================================================== //


void glDeleteLists(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afcbc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glDeleteLists();
  return;
}


// ====================================================================== //
// addr:      004afb54
// name:      glDeleteTextures
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


void glDeleteTextures(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glDeleteTextures();
  return;
}


// ====================================================================== //
// addr:      004afb5c
// name:      glDepthFunc
// signature: (none)
// body_size: 6
// callers (1): FUN_0088fb14
// callees (0): (none)
// ====================================================================== //


void glDepthFunc(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glDepthFunc();
  return;
}


// ====================================================================== //
// addr:      004afb64
// name:      glDepthMask
// signature: (none)
// body_size: 6
// callers (1): FUN_0088faf8
// callees (0): (none)
// ====================================================================== //


void glDepthMask(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glDepthMask();
  return;
}


// ====================================================================== //
// addr:      004afb6c
// name:      glDisable
// signature: (none)
// body_size: 6
// callers (20): FUN_004be150, FUN_004be42c, FUN_004be720, FUN_004d08bc, FUN_004d139c, FUN_004ec738, FUN_004ed028, FUN_004fa7b0, ... +12 more
// callees (0): (none)
// ====================================================================== //


void glDisable(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glDisable();
  return;
}


// ====================================================================== //
// addr:      004afcc4
// name:      glDisableClientState
// signature: (none)
// body_size: 6
// callers (22): FUN_004be234, FUN_004be4bc, FUN_004be7d4, FUN_004f2cf4, FUN_004fa3e4, FUN_004fa650, FUN_004fae10, FUN_004fc528, ... +14 more
// callees (0): (none)
// ====================================================================== //


void glDisableClientState(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afcc4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glDisableClientState();
  return;
}


// ====================================================================== //
// addr:      004afb74
// name:      glDrawArrays
// signature: (none)
// body_size: 6
// callers (16): FUN_004fae10, FUN_004fc528, FUN_004fcab0, FUN_004fd314, FUN_004fe168, FUN_004ff680, FUN_004ffc78, FUN_0050057c, ... +8 more
// callees (0): (none)
// ====================================================================== //


void glDrawArrays(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glDrawArrays();
  return;
}


// ====================================================================== //
// addr:      004afb7c
// name:      glDrawBuffer
// signature: (none)
// body_size: 6
// callers (1): FUN_004c159c
// callees (0): (none)
// ====================================================================== //


void glDrawBuffer(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glDrawBuffer();
  return;
}


// ====================================================================== //
// addr:      004afb84
// name:      glDrawElements
// signature: (none)
// body_size: 6
// callers (13): FUN_004fae10, FUN_004fc528, FUN_004fcab0, FUN_004fd314, FUN_004fe168, FUN_004ff680, FUN_004ffc78, FUN_0050057c, ... +5 more
// callees (0): (none)
// ====================================================================== //


void glDrawElements(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glDrawElements();
  return;
}


// ====================================================================== //
// addr:      004afb8c
// name:      glEnable
// signature: (none)
// body_size: 6
// callers (19): FUN_004be108, FUN_004be400, FUN_004d08bc, FUN_004d139c, FUN_004ec3f0, FUN_004ecbd8, FUN_004fa768, FUN_005811ec, ... +11 more
// callees (0): (none)
// ====================================================================== //


void glEnable(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb8c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glEnable();
  return;
}


// ====================================================================== //
// addr:      004afccc
// name:      glEnableClientState
// signature: (none)
// body_size: 6
// callers (19): FUN_004be490, FUN_004f2cc0, FUN_004fa3e4, FUN_004fae10, FUN_004fc528, FUN_004fcab0, FUN_004fd314, FUN_004fe168, ... +11 more
// callees (0): (none)
// ====================================================================== //


void glEnableClientState(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afccc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glEnableClientState();
  return;
}


// ====================================================================== //
// addr:      004afcd4
// name:      glEnd
// signature: (none)
// body_size: 6
// callers (72): FUN_004c94a8, FUN_004fc528, FUN_004fcab0, FUN_004fd314, FUN_004fe168, FUN_004ff680, FUN_004ffc78, FUN_0050057c, ... +64 more
// callees (0): (none)
// ====================================================================== //


void glEnd(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afcd4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glEnd();
  return;
}


// ====================================================================== //
// addr:      004afcdc
// name:      glEndList
// signature: (none)
// body_size: 6
// callers (19): FUN_004c98b8, FUN_004fd314, FUN_004fe168, FUN_00501420, FUN_005022ec, FUN_005034d8, FUN_00504308, FUN_00552748, ... +11 more
// callees (0): (none)
// ====================================================================== //


void glEndList(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afcdc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glEndList();
  return;
}


// ====================================================================== //
// addr:      004afce4
// name:      glEvalCoord1f
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


void glEvalCoord1f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afce4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glEvalCoord1f();
  return;
}


// ====================================================================== //
// addr:      004afb94
// name:      glFinish
// signature: (none)
// body_size: 6
// callers (1): FUN_004d224c
// callees (0): (none)
// ====================================================================== //


void glFinish(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb94. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glFinish();
  return;
}


// ====================================================================== //
// addr:      004afcec
// name:      glFogf
// signature: (none)
// body_size: 6
// callers (3): FUN_004d0cb4, FUN_00590ed8, FUN_00590f18
// callees (0): (none)
// ====================================================================== //


void glFogf(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afcec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glFogf();
  return;
}


// ====================================================================== //
// addr:      004afcf4
// name:      glFogfv
// signature: (none)
// body_size: 6
// callers (2): FUN_004d0cb4, FUN_00590ed8
// callees (0): (none)
// ====================================================================== //


void glFogfv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afcf4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glFogfv();
  return;
}


// ====================================================================== //
// addr:      004afcfc
// name:      glFogi
// signature: (none)
// body_size: 6
// callers (2): FUN_004d0cb4, FUN_00590ed8
// callees (0): (none)
// ====================================================================== //


void glFogi(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afcfc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glFogi();
  return;
}


// ====================================================================== //
// addr:      004afb9c
// name:      glFrontFace
// signature: (none)
// body_size: 6
// callers (4): FUN_0088f970, FUN_0088f99c, FUN_0088f9b4, FUN_0088f9d4
// callees (0): (none)
// ====================================================================== //


void glFrontFace(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb9c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glFrontFace();
  return;
}


// ====================================================================== //
// addr:      004afd04
// name:      glFrustum
// signature: (none)
// body_size: 6
// callers (4): FUN_004cd334, FUN_004cd798, FUN_004cdd9c, FUN_005922d4
// callees (0): (none)
// ====================================================================== //


void glFrustum(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd04. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glFrustum();
  return;
}


// ====================================================================== //
// addr:      004afd0c
// name:      glGenLists
// signature: (none)
// body_size: 6
// callers (2): FUN_005406d8, FUN_00886cf0
// callees (0): (none)
// ====================================================================== //


void glGenLists(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glGenLists();
  return;
}


// ====================================================================== //
// addr:      004afba4
// name:      glGenTextures
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


void glGenTextures(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afba4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glGenTextures();
  return;
}


// ====================================================================== //
// addr:      004afbac
// name:      glGetBooleanv
// signature: (none)
// body_size: 6
// callers (2): FUN_005811ec, FUN_00582914
// callees (0): (none)
// ====================================================================== //


void glGetBooleanv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glGetBooleanv();
  return;
}


// ====================================================================== //
// addr:      004afd14
// name:      glGetClipPlane
// signature: (none)
// body_size: 6
// callers (1): FUN_008575d4
// callees (0): (none)
// ====================================================================== //


void glGetClipPlane(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glGetClipPlane();
  return;
}


// ====================================================================== //
// addr:      004afbb4
// name:      glGetError
// signature: (none)
// body_size: 6
// callers (7): FUN_004b0304, FUN_004b03b8, FUN_004c116c, FUN_004c14d8, FUN_004ed38c, FUN_005406d8, FUN_00540df0
// callees (0): (none)
// ====================================================================== //


void glGetError(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbb4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glGetError();
  return;
}


// ====================================================================== //
// addr:      004afbbc
// name:      glGetFloatv
// signature: (none)
// body_size: 6
// callers (31): FUN_004baab8, FUN_004ce23c, FUN_004cec00, FUN_004cffa4, FUN_004d027c, FUN_004d200c, FUN_004f862c, FUN_0053f830, ... +23 more
// callees (0): (none)
// ====================================================================== //


void glGetFloatv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbbc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glGetFloatv();
  return;
}


// ====================================================================== //
// addr:      004afbc4
// name:      glGetIntegerv
// signature: (none)
// body_size: 6
// callers (13): FUN_004c11d8, FUN_004c29a4, FUN_004d02b4, FUN_004d0cb4, FUN_004d13d4, FUN_004d2140, FUN_0055f5b0, FUN_0055fe04, ... +5 more
// callees (0): (none)
// ====================================================================== //


void glGetIntegerv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbc4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glGetIntegerv();
  return;
}


// ====================================================================== //
// addr:      004afbcc
// name:      glGetString
// signature: (none)
// body_size: 6
// callers (6): FUN_004b004c, FUN_004b016c, FUN_004b0234, FUN_004baab8, FUN_00577e14, FUN_008d2618
// callees (0): (none)
// ====================================================================== //


void glGetString(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbcc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glGetString();
  return;
}


// ====================================================================== //
// addr:      004afbd4
// name:      glGetTexLevelParameteriv
// signature: (none)
// body_size: 6
// callers (1): FUN_004ed38c
// callees (0): (none)
// ====================================================================== //


void glGetTexLevelParameteriv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbd4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glGetTexLevelParameteriv();
  return;
}


// ====================================================================== //
// addr:      004afbdc
// name:      glHint
// signature: (none)
// body_size: 6
// callers (6): FUN_004d13d4, FUN_004ed28c, FUN_0055e024, FUN_0057853c, FUN_0088d04c, FUN_0088e474
// callees (0): (none)
// ====================================================================== //


void glHint(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbdc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glHint();
  return;
}


// ====================================================================== //
// addr:      004afd1c
// name:      glInterleavedArrays
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


void glInterleavedArrays(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glInterleavedArrays();
  return;
}


// ====================================================================== //
// addr:      004afbe4
// name:      glIsEnabled
// signature: (none)
// body_size: 6
// callers (1): FUN_008564a0
// callees (0): (none)
// ====================================================================== //


void glIsEnabled(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbe4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glIsEnabled();
  return;
}


// ====================================================================== //
// addr:      004afd24
// name:      glLightModelfv
// signature: (none)
// body_size: 6
// callers (2): FUN_004d13d4, FUN_0055f5b0
// callees (0): (none)
// ====================================================================== //


void glLightModelfv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glLightModelfv();
  return;
}


// ====================================================================== //
// addr:      004afd2c
// name:      glLightModeli
// signature: (none)
// body_size: 6
// callers (1): FUN_004d13d4
// callees (0): (none)
// ====================================================================== //


void glLightModeli(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glLightModeli();
  return;
}


// ====================================================================== //
// addr:      004afd34
// name:      glLightf
// signature: (none)
// body_size: 6
// callers (1): FUN_004d08bc
// callees (0): (none)
// ====================================================================== //


void glLightf(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glLightf();
  return;
}


// ====================================================================== //
// addr:      004afd3c
// name:      glLightfv
// signature: (none)
// body_size: 6
// callers (1): FUN_004d08bc
// callees (0): (none)
// ====================================================================== //


void glLightfv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glLightfv();
  return;
}


// ====================================================================== //
// addr:      004afd44
// name:      glLineStipple
// signature: (none)
// body_size: 6
// callers (2): FUN_0088fbe8, FUN_0088fc08
// callees (0): (none)
// ====================================================================== //


void glLineStipple(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glLineStipple();
  return;
}


// ====================================================================== //
// addr:      004afbec
// name:      glLineWidth
// signature: (none)
// body_size: 6
// callers (1): FUN_0088fbc0
// callees (0): (none)
// ====================================================================== //


void glLineWidth(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glLineWidth();
  return;
}


// ====================================================================== //
// addr:      004afd4c
// name:      glLoadIdentity
// signature: (none)
// body_size: 6
// callers (23): FUN_004ce23c, FUN_004cec00, FUN_004d200c, FUN_004ecb24, FUN_004ed028, FUN_004ee480, FUN_005116d8, FUN_0055f5b0, ... +15 more
// callees (0): (none)
// ====================================================================== //


void glLoadIdentity(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glLoadIdentity();
  return;
}


// ====================================================================== //
// addr:      004afd54
// name:      glLoadMatrixf
// signature: (none)
// body_size: 6
// callers (24): FUN_004ce23c, FUN_004cec00, FUN_004ec794, FUN_004ecbd8, FUN_004ee480, FUN_005116d8, FUN_005811ec, FUN_00582914, ... +16 more
// callees (0): (none)
// ====================================================================== //


void glLoadMatrixf(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glLoadMatrixf();
  return;
}


// ====================================================================== //
// addr:      004afbf4
// name:      glLogicOp
// signature: (none)
// body_size: 6
// callers (1): FUN_0088fd14
// callees (0): (none)
// ====================================================================== //


void glLogicOp(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbf4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glLogicOp();
  return;
}


// ====================================================================== //
// addr:      004afd5c
// name:      glMap1f
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


void glMap1f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glMap1f();
  return;
}


// ====================================================================== //
// addr:      004afd64
// name:      glMaterialfv
// signature: (none)
// body_size: 6
// callers (8): FUN_0088f3e8, FUN_0088f4ec, FUN_0088f5c0, FUN_0088f608, FUN_0088f650, FUN_0088f698, FUN_0088f6e0, FUN_0088f7bc
// callees (0): (none)
// ====================================================================== //


void glMaterialfv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glMaterialfv();
  return;
}


// ====================================================================== //
// addr:      004afd6c
// name:      glMateriali
// signature: (none)
// body_size: 6
// callers (4): FUN_0088f3e8, FUN_0088f4ec, FUN_0088f720, FUN_0088f7bc
// callees (0): (none)
// ====================================================================== //


void glMateriali(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glMateriali();
  return;
}


// ====================================================================== //
// addr:      004afd74
// name:      glMatrixMode
// signature: (none)
// body_size: 6
// callers (43): FUN_004ce23c, FUN_004d200c, FUN_004ec794, FUN_004ecb24, FUN_004ecbd8, FUN_004ed028, FUN_004ee480, FUN_004ee52c, ... +35 more
// callees (0): (none)
// ====================================================================== //


void glMatrixMode(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glMatrixMode();
  return;
}


// ====================================================================== //
// addr:      004afd7c
// name:      glMultMatrixf
// signature: (none)
// body_size: 6
// callers (28): FUN_004cbd38, FUN_004cd334, FUN_004cd798, FUN_004cdd9c, FUN_004ce23c, FUN_004cec00, FUN_004cf1bc, FUN_004d08bc, ... +20 more
// callees (0): (none)
// ====================================================================== //


void glMultMatrixf(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glMultMatrixf();
  return;
}


// ====================================================================== //
// addr:      004afd84
// name:      glNewList
// signature: (none)
// body_size: 6
// callers (19): FUN_004c98b8, FUN_004fd314, FUN_004fe168, FUN_00501420, FUN_005022ec, FUN_005034d8, FUN_00504308, FUN_00552748, ... +11 more
// callees (0): (none)
// ====================================================================== //


void glNewList(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glNewList();
  return;
}


// ====================================================================== //
// addr:      004afd8c
// name:      glNormal3f
// signature: (none)
// body_size: 6
// callers (1): FUN_00878740
// callees (0): (none)
// ====================================================================== //


void glNormal3f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd8c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glNormal3f();
  return;
}


// ====================================================================== //
// addr:      004afd94
// name:      glNormal3fv
// signature: (none)
// body_size: 6
// callers (33): FUN_004fc528, FUN_004fcab0, FUN_004fd314, FUN_004fe168, FUN_004ff680, FUN_004ffc78, FUN_0050057c, FUN_00500b58, ... +25 more
// callees (0): (none)
// ====================================================================== //


void glNormal3fv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd94. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glNormal3fv();
  return;
}


// ====================================================================== //
// addr:      004afd9c
// name:      glNormalPointer
// signature: (none)
// body_size: 6
// callers (15): FUN_004fa3e4, FUN_004fc528, FUN_004fcab0, FUN_004fd314, FUN_004fe168, FUN_004ff680, FUN_004ffc78, FUN_0050057c, ... +7 more
// callees (0): (none)
// ====================================================================== //


void glNormalPointer(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd9c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glNormalPointer();
  return;
}


// ====================================================================== //
// addr:      004afda4
// name:      glOrtho
// signature: (none)
// body_size: 6
// callers (6): FUN_004cd334, FUN_004cd798, FUN_004cdd9c, FUN_0055f5b0, FUN_005922d4, FUN_0081d88c
// callees (0): (none)
// ====================================================================== //


void glOrtho(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afda4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glOrtho();
  return;
}


// ====================================================================== //
// addr:      004afbfc
// name:      glPixelStorei
// signature: (none)
// body_size: 6
// callers (1): FUN_0088d04c
// callees (0): (none)
// ====================================================================== //


void glPixelStorei(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbfc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glPixelStorei();
  return;
}


// ====================================================================== //
// addr:      004afdac
// name:      glPixelTransferf
// signature: (none)
// body_size: 6
// callers (1): FUN_0055f5b0
// callees (0): (none)
// ====================================================================== //


void glPixelTransferf(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afdac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glPixelTransferf();
  return;
}


// ====================================================================== //
// addr:      004afc04
// name:      glPointSize
// signature: (none)
// body_size: 6
// callers (1): FUN_0088fcec
// callees (0): (none)
// ====================================================================== //


void glPointSize(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc04. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glPointSize();
  return;
}


// ====================================================================== //
// addr:      004afc0c
// name:      glPolygonMode
// signature: (none)
// body_size: 6
// callers (2): FUN_0088f35c, FUN_0088f3c4
// callees (0): (none)
// ====================================================================== //


void glPolygonMode(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glPolygonMode();
  return;
}


// ====================================================================== //
// addr:      004afc14
// name:      glPolygonOffset
// signature: (none)
// body_size: 6
// callers (1): FUN_0088fc48
// callees (0): (none)
// ====================================================================== //


void glPolygonOffset(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glPolygonOffset();
  return;
}


// ====================================================================== //
// addr:      004afdb4
// name:      glPopAttrib
// signature: (none)
// body_size: 6
// callers (1): FUN_0088ef88
// callees (0): (none)
// ====================================================================== //


void glPopAttrib(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afdb4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glPopAttrib();
  return;
}


// ====================================================================== //
// addr:      004afdbc
// name:      glPopMatrix
// signature: (none)
// body_size: 6
// callers (43): FUN_004cbd38, FUN_004ce23c, FUN_004d08bc, FUN_004ee52c, FUN_0051111c, FUN_005116d8, FUN_0053f830, FUN_00541270, ... +35 more
// callees (0): (none)
// ====================================================================== //


void glPopMatrix(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afdbc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glPopMatrix();
  return;
}


// ====================================================================== //
// addr:      004afdc4
// name:      glPushAttrib
// signature: (none)
// body_size: 6
// callers (1): FUN_0088ef80
// callees (0): (none)
// ====================================================================== //


void glPushAttrib(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afdc4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glPushAttrib();
  return;
}


// ====================================================================== //
// addr:      004afdcc
// name:      glPushMatrix
// signature: (none)
// body_size: 6
// callers (46): FUN_004cbd38, FUN_004ce23c, FUN_004cec00, FUN_004d08bc, FUN_004ee480, FUN_0051111c, FUN_005116d8, FUN_0053f830, ... +38 more
// callees (0): (none)
// ====================================================================== //


void glPushMatrix(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afdcc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glPushMatrix();
  return;
}


// ====================================================================== //
// addr:      004afdd4
// name:      glRasterPos2f
// signature: (none)
// body_size: 6
// callers (1): FUN_0053f830
// callees (0): (none)
// ====================================================================== //


void glRasterPos2f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afdd4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glRasterPos2f();
  return;
}


// ====================================================================== //
// addr:      004afc1c
// name:      glReadBuffer
// signature: (none)
// body_size: 6
// callers (1): FUN_004c15b0
// callees (0): (none)
// ====================================================================== //


void glReadBuffer(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glReadBuffer();
  return;
}


// ====================================================================== //
// addr:      004afc24
// name:      glReadPixels
// signature: (none)
// body_size: 6
// callers (5): FUN_004c2b68, FUN_004d1608, FUN_005811ec, FUN_00581c48, FUN_00582914
// callees (0): (none)
// ====================================================================== //


void glReadPixels(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glReadPixels();
  return;
}


// ====================================================================== //
// addr:      004afddc
// name:      glRotated
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


void glRotated(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afddc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glRotated();
  return;
}


// ====================================================================== //
// addr:      004afde4
// name:      glRotatef
// signature: (none)
// body_size: 6
// callers (2): FUN_0053f830, FUN_005a5aa0
// callees (0): (none)
// ====================================================================== //


void glRotatef(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afde4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glRotatef();
  return;
}


// ====================================================================== //
// addr:      004afdec
// name:      glScalef
// signature: (none)
// body_size: 6
// callers (13): FUN_004cec00, FUN_005116d8, FUN_0053f830, FUN_005a5aa0, FUN_005d1fa4, FUN_005d2234, FUN_005db3fc, FUN_00774cec, ... +5 more
// callees (0): (none)
// ====================================================================== //


void glScalef(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afdec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glScalef();
  return;
}


// ====================================================================== //
// addr:      004afc2c
// name:      glScissor
// signature: (none)
// body_size: 6
// callers (1): FUN_0088fcb0
// callees (0): (none)
// ====================================================================== //


void glScissor(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glScissor();
  return;
}


// ====================================================================== //
// addr:      004afdf4
// name:      glShadeModel
// signature: (none)
// body_size: 6
// callers (1): FUN_004d13d4
// callees (0): (none)
// ====================================================================== //


void glShadeModel(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afdf4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glShadeModel();
  return;
}


// ====================================================================== //
// addr:      004afdfc
// name:      glTexCoord2f
// signature: (none)
// body_size: 6
// callers (14): FUN_004be4e8, FUN_0053d3b8, FUN_0055cbd0, FUN_00582700, FUN_005827f0, FUN_00582914, FUN_005832b0, FUN_005833a0, ... +6 more
// callees (0): (none)
// ====================================================================== //


void glTexCoord2f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afdfc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexCoord2f();
  return;
}


// ====================================================================== //
// addr:      004afe04
// name:      glTexCoord2fv
// signature: (none)
// body_size: 6
// callers (5): FUN_0053d3b8, FUN_00558d90, FUN_0087aa58, FUN_0088d3c8, FUN_0088d440
// callees (0): (none)
// ====================================================================== //


void glTexCoord2fv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe04. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexCoord2fv();
  return;
}


// ====================================================================== //
// addr:      004afe0c
// name:      glTexCoord3f
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


void glTexCoord3f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexCoord3f();
  return;
}


// ====================================================================== //
// addr:      004afe14
// name:      glTexCoord3fv
// signature: (none)
// body_size: 6
// callers (1): FUN_004be560
// callees (0): (none)
// ====================================================================== //


void glTexCoord3fv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexCoord3fv();
  return;
}


// ====================================================================== //
// addr:      004afe1c
// name:      glTexCoord4f
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


void glTexCoord4f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexCoord4f();
  return;
}


// ====================================================================== //
// addr:      004afe24
// name:      glTexCoord4fv
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


void glTexCoord4fv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexCoord4fv();
  return;
}


// ====================================================================== //
// addr:      004afe2c
// name:      glTexCoordPointer
// signature: (none)
// body_size: 6
// callers (13): FUN_004be198, FUN_004be458, FUN_004be754, FUN_004fa3e4, FUN_004fcab0, FUN_004fd314, FUN_004fe168, FUN_004ffc78, ... +5 more
// callees (0): (none)
// ====================================================================== //


void glTexCoordPointer(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexCoordPointer();
  return;
}


// ====================================================================== //
// addr:      004afe34
// name:      glTexEnvf
// signature: (none)
// body_size: 6
// callers (1): FUN_00544be8
// callees (0): (none)
// ====================================================================== //


void glTexEnvf(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexEnvf();
  return;
}


// ====================================================================== //
// addr:      004afe3c
// name:      glTexEnvfv
// signature: (none)
// body_size: 6
// callers (2): FUN_004ec794, FUN_004ecbd8
// callees (0): (none)
// ====================================================================== //


void glTexEnvfv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexEnvfv();
  return;
}


// ====================================================================== //
// addr:      004afe44
// name:      glTexEnvi
// signature: (none)
// body_size: 6
// callers (6): FUN_004ec794, FUN_004ecbd8, FUN_00506204, FUN_00545148, FUN_0055d070, FUN_0081c04c
// callees (0): (none)
// ====================================================================== //


void glTexEnvi(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexEnvi();
  return;
}


// ====================================================================== //
// addr:      004afe4c
// name:      glTexGenf
// signature: (none)
// body_size: 6
// callers (1): FUN_004bdfc8
// callees (0): (none)
// ====================================================================== //


void glTexGenf(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexGenf();
  return;
}


// ====================================================================== //
// addr:      004afe54
// name:      glTexGenfv
// signature: (none)
// body_size: 6
// callers (3): FUN_004be364, FUN_004ec3f0, FUN_0081e7ec
// callees (0): (none)
// ====================================================================== //


void glTexGenfv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexGenfv();
  return;
}


// ====================================================================== //
// addr:      004afe5c
// name:      glTexGeni
// signature: (none)
// body_size: 6
// callers (5): FUN_004be068, FUN_004be398, FUN_004ec3f0, FUN_0081c04c, FUN_0081e7ec
// callees (0): (none)
// ====================================================================== //


void glTexGeni(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexGeni();
  return;
}


// ====================================================================== //
// addr:      004afe64
// name:      glTexGeniv
// signature: (none)
// body_size: 6
// callers (2): FUN_004be0b8, FUN_004be3cc
// callees (0): (none)
// ====================================================================== //


void glTexGeniv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexGeniv();
  return;
}


// ====================================================================== //
// addr:      004afc34
// name:      glTexImage2D
// signature: (none)
// body_size: 6
// callers (18): FUN_004c29a4, FUN_004d02b4, FUN_004d1608, FUN_0055e240, FUN_00581c48, FUN_005d2ad4, FUN_005d2b9c, FUN_005d2c68, ... +10 more
// callees (0): (none)
// ====================================================================== //


void glTexImage2D(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexImage2D();
  return;
}


// ====================================================================== //
// addr:      004afc3c
// name:      glTexParameterf
// signature: (none)
// body_size: 6
// callers (4): FUN_004eb910, FUN_0081c04c, FUN_0081e7ec, FUN_00826df0
// callees (0): (none)
// ====================================================================== //


void glTexParameterf(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexParameterf();
  return;
}


// ====================================================================== //
// addr:      004afc44
// name:      glTexParameterfv
// signature: (none)
// body_size: 6
// callers (1): FUN_0081c04c
// callees (0): (none)
// ====================================================================== //


void glTexParameterfv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexParameterfv();
  return;
}


// ====================================================================== //
// addr:      004afc4c
// name:      glTexParameteri
// signature: (none)
// body_size: 6
// callers (14): FUN_004c29a4, FUN_004d1608, FUN_004eb910, FUN_0055d070, FUN_0055e240, FUN_00581c48, FUN_005d2ad4, FUN_005d2b9c, ... +6 more
// callees (0): (none)
// ====================================================================== //


void glTexParameteri(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexParameteri();
  return;
}


// ====================================================================== //
// addr:      004afc54
// name:      glTexSubImage2D
// signature: (none)
// body_size: 6
// callers (1): FUN_0082f5cc
// callees (0): (none)
// ====================================================================== //


void glTexSubImage2D(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexSubImage2D();
  return;
}


// ====================================================================== //
// addr:      004afe6c
// name:      glTranslated
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


void glTranslated(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTranslated();
  return;
}


// ====================================================================== //
// addr:      004afe74
// name:      glTranslatef
// signature: (none)
// body_size: 6
// callers (18): FUN_004cec00, FUN_005116d8, FUN_0053f830, FUN_00541270, FUN_00541310, FUN_0055f5b0, FUN_005811ec, FUN_00581c48, ... +10 more
// callees (0): (none)
// ====================================================================== //


void glTranslatef(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTranslatef();
  return;
}


// ====================================================================== //
// addr:      004afe7c
// name:      glVertex2f
// signature: (none)
// body_size: 6
// callers (18): FUN_0053d3b8, FUN_00580c40, FUN_00580d18, FUN_00580e18, FUN_00581080, FUN_005811ec, FUN_00581c48, FUN_005a5aa0, ... +10 more
// callees (0): (none)
// ====================================================================== //


void glVertex2f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glVertex2f();
  return;
}


// ====================================================================== //
// addr:      004afe84
// name:      glVertex2fv
// signature: (none)
// body_size: 6
// callers (1): FUN_005116d8
// callees (0): (none)
// ====================================================================== //


void glVertex2fv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glVertex2fv();
  return;
}


// ====================================================================== //
// addr:      004afe94
// name:      glVertex3f
// signature: (none)
// body_size: 6
// callers (22): FUN_004c94a8, FUN_005811ec, FUN_00582700, FUN_005827f0, FUN_00582914, FUN_005832b0, FUN_005833a0, FUN_0058c2dc, ... +14 more
// callees (0): (none)
// ====================================================================== //


void glVertex3f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe94. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glVertex3f();
  return;
}


// ====================================================================== //
// addr:      004afe9c
// name:      glVertex3fv
// signature: (none)
// body_size: 6
// callers (35): FUN_004fc528, FUN_004fcab0, FUN_004fd314, FUN_004fe168, FUN_004ff680, FUN_004ffc78, FUN_0050057c, FUN_00500b58, ... +27 more
// callees (0): (none)
// ====================================================================== //


void glVertex3fv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe9c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glVertex3fv();
  return;
}


// ====================================================================== //
// addr:      004afea4
// name:      glVertex4f
// signature: (none)
// body_size: 6
// callers (5): FUN_00542170, FUN_0081831c, FUN_00818428, FUN_00818920, FUN_00819e58
// callees (0): (none)
// ====================================================================== //


void glVertex4f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afea4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glVertex4f();
  return;
}


// ====================================================================== //
// addr:      004afeac
// name:      glVertex4fv
// signature: (none)
// body_size: 6
// callers (4): FUN_0053d3b8, FUN_0058c2dc, FUN_0058c610, FUN_0058c964
// callees (0): (none)
// ====================================================================== //


void glVertex4fv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afeac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glVertex4fv();
  return;
}


// ====================================================================== //
// addr:      004afeb4
// name:      glVertexPointer
// signature: (none)
// body_size: 6
// callers (17): FUN_004fa3e4, FUN_004fae10, FUN_004fc528, FUN_004fcab0, FUN_004fd314, FUN_004fe168, FUN_004ff680, FUN_004ffc78, ... +9 more
// callees (0): (none)
// ====================================================================== //


void glVertexPointer(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afeb4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glVertexPointer();
  return;
}


// ====================================================================== //
// addr:      004afc5c
// name:      glViewport
// signature: (none)
// body_size: 6
// callers (13): FUN_004ce23c, FUN_004d02b4, FUN_004d10c8, FUN_004d1310, FUN_004d224c, FUN_0055f5b0, FUN_005d1c60, FUN_005d1df0, ... +5 more
// callees (0): (none)
// ====================================================================== //


void glViewport(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glViewport();
  return;
}


// ====================================================================== //
// addr:      004aff1c
// name:      gluBeginCurve
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


void gluBeginCurve(void)

{
                    /* WARNING: Could not recover jumptable at 0x004aff1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluBeginCurve();
  return;
}


// ====================================================================== //
// addr:      004aff04
// name:      gluBuild2DMipmaps
// signature: (none)
// body_size: 6
// callers (3): FUN_004c29a4, FUN_004d1608, FUN_0055e240
// callees (0): (none)
// ====================================================================== //


void gluBuild2DMipmaps(void)

{
                    /* WARNING: Could not recover jumptable at 0x004aff04. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluBuild2DMipmaps();
  return;
}


// ====================================================================== //
// addr:      004aff14
// name:      gluDeleteNurbsRenderer
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


void gluDeleteNurbsRenderer(void)

{
                    /* WARNING: Could not recover jumptable at 0x004aff14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluDeleteNurbsRenderer();
  return;
}


// ====================================================================== //
// addr:      004aff24
// name:      gluEndCurve
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


void gluEndCurve(void)

{
                    /* WARNING: Could not recover jumptable at 0x004aff24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluEndCurve();
  return;
}


// ====================================================================== //
// addr:      004afebc
// name:      gluErrorString
// signature: (none)
// body_size: 6
// callers (1): FUN_004b0304
// callees (0): (none)
// ====================================================================== //


void gluErrorString(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afebc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluErrorString();
  return;
}


// ====================================================================== //
// addr:      004afec4
// name:      gluGetString
// signature: (none)
// body_size: 6
// callers (1): FUN_004baab8
// callees (0): (none)
// ====================================================================== //


void gluGetString(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afec4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluGetString();
  return;
}


// ====================================================================== //
// addr:      004afee4
// name:      gluLookAt
// signature: (none)
// body_size: 6
// callers (3): FUN_004cdbdc, FUN_0055f5b0, FUN_0081d88c
// callees (0): (none)
// ====================================================================== //


void gluLookAt(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afee4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluLookAt();
  return;
}


// ====================================================================== //
// addr:      004aff0c
// name:      gluNewNurbsRenderer
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


void gluNewNurbsRenderer(void)

{
                    /* WARNING: Could not recover jumptable at 0x004aff0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluNewNurbsRenderer();
  return;
}


// ====================================================================== //
// addr:      004aff2c
// name:      gluNurbsCurve
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


void gluNurbsCurve(void)

{
                    /* WARNING: Could not recover jumptable at 0x004aff2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluNurbsCurve();
  return;
}


// ====================================================================== //
// addr:      004aff34
// name:      gluNurbsProperty
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


void gluNurbsProperty(void)

{
                    /* WARNING: Could not recover jumptable at 0x004aff34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluNurbsProperty();
  return;
}


// ====================================================================== //
// addr:      004afecc
// name:      gluOrtho2D
// signature: (none)
// body_size: 6
// callers (5): FUN_004cd334, FUN_004cd798, FUN_004cdd9c, FUN_00581c48, FUN_005922d4
// callees (0): (none)
// ====================================================================== //


void gluOrtho2D(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afecc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluOrtho2D();
  return;
}


// ====================================================================== //
// addr:      004afedc
// name:      gluPickMatrix
// signature: (none)
// body_size: 6
// callers (1): FUN_004d200c
// callees (0): (none)
// ====================================================================== //


void gluPickMatrix(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afedc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluPickMatrix();
  return;
}


// ====================================================================== //
// addr:      004afeec
// name:      gluProject
// signature: (none)
// body_size: 6
// callers (3): FUN_004d1ddc, FUN_005811ec, FUN_00582914
// callees (0): (none)
// ====================================================================== //


void gluProject(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afeec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluProject();
  return;
}


// ====================================================================== //
// addr:      004afefc
// name:      gluScaleImage
// signature: (none)
// body_size: 6
// callers (1): FUN_004c29a4
// callees (0): (none)
// ====================================================================== //


void gluScaleImage(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afefc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluScaleImage();
  return;
}


// ====================================================================== //
// addr:      004afef4
// name:      gluUnProject
// signature: (none)
// body_size: 6
// callers (1): FUN_004d1aa0
// callees (0): (none)
// ====================================================================== //


void gluUnProject(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afef4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluUnProject();
  return;
}


// ====================================================================== //
// addr:      005a2f80
// name:      htons
// signature: (none)
// body_size: 6
// callers (2): FUN_005ab07c, FUN_005ab7cc
// callees (0): (none)
// ====================================================================== //


u_short __stdcall htons(u_short hostshort)

{
  u_short uVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f80. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar1 = htons(hostshort);
  return uVar1;
}


// ====================================================================== //
// addr:      005a2f88
// name:      inet_addr
// signature: (none)
// body_size: 6
// callers (3): FUN_005ab07c, FUN_005ab7cc, FUN_005b4cb0
// callees (0): (none)
// ====================================================================== //


ulong __stdcall inet_addr(char *cp)

{
  ulong uVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f88. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar1 = inet_addr(cp);
  return uVar1;
}


// ====================================================================== //
// addr:      005a2f90
// name:      inet_ntoa
// signature: (none)
// body_size: 6
// callers (2): FUN_005ab624, FUN_005b4cc4
// callees (0): (none)
// ====================================================================== //


char * __stdcall inet_ntoa(in_addr in)

{
  char *pcVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f90. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pcVar1 = inet_ntoa(in);
  return pcVar1;
}


// ====================================================================== //
// addr:      005a2f98
// name:      ioctlsocket
// signature: (none)
// body_size: 6
// callers (2): FUN_005ab4c0, FUN_005abf38
// callees (0): (none)
// ====================================================================== //


int __stdcall ioctlsocket(SOCKET s,long cmd,u_long *argp)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f98. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = ioctlsocket(s,cmd,argp);
  return iVar1;
}


// ====================================================================== //
// addr:      00408ef4
// name:      keybd_event
// signature: (none)
// body_size: 6
// callers (2): EditorExecuteShortCut, FUN_005f9b94
// callees (0): (none)
// ====================================================================== //


void __stdcall keybd_event(BYTE bVk,BYTE bScan,DWORD dwFlags,ULONG_PTR dwExtraInfo)

{
                    /* WARNING: Could not recover jumptable at 0x00408ef4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  keybd_event(bVk,bScan,dwFlags,dwExtraInfo);
  return;
}


// ====================================================================== //
// addr:      005a2fa0
// name:      listen
// signature: (none)
// body_size: 6
// callers (1): FUN_005ab51c
// callees (0): (none)
// ====================================================================== //


int __stdcall listen(SOCKET s,int backlog)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fa0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = listen(s,backlog);
  return iVar1;
}


// ====================================================================== //
// addr:      00408484
// name:      lstrcmpA
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


int __stdcall lstrcmpA(LPCSTR lpString1,LPCSTR lpString2)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408484. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = lstrcmpA(lpString1,lpString2);
  return iVar1;
}


// ====================================================================== //
// addr:      0040848c
// name:      lstrcpyA
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


LPSTR __stdcall lstrcpyA(LPSTR lpString1,LPCSTR lpString2)

{
  LPSTR pCVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040848c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pCVar1 = lstrcpyA(lpString1,lpString2);
  return pCVar1;
}


// ====================================================================== //
// addr:      004013d8
// name:      lstrcpynA
// signature: (none)
// body_size: 6
// callers (2): FUN_00406fd8, FUN_004071b0
// callees (0): (none)
// ====================================================================== //


LPSTR __stdcall lstrcpynA(LPSTR lpString1,LPCSTR lpString2,int iMaxLength)

{
  LPSTR pCVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013d8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pCVar1 = lstrcpynA(lpString1,lpString2,iMaxLength);
  return pCVar1;
}


// ====================================================================== //
// addr:      004013e0
// name:      lstrlenA
// signature: (none)
// body_size: 6
// callers (2): FUN_00406fd8, FUN_004071b0
// callees (0): (none)
// ====================================================================== //


int __stdcall lstrlenA(LPCSTR lpString)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013e0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = lstrlenA(lpString);
  return iVar1;
}


// ====================================================================== //
// addr:      00512960
// name:      mmioStringToFOURCCA
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


FOURCC __stdcall mmioStringToFOURCCA(LPCSTR sz,UINT uFlags)

{
  FOURCC FVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00512960. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  FVar1 = mmioStringToFOURCCA(sz,uFlags);
  return FVar1;
}


// ====================================================================== //
// addr:      00408efc
// name:      mouse_event
// signature: (none)
// body_size: 6
// callers (3): EditorMouseMove, EditorMousePress, GUIMouseMove
// callees (0): (none)
// ====================================================================== //


void __stdcall mouse_event(DWORD dwFlags,DWORD dx,DWORD dy,DWORD dwData,ULONG_PTR dwExtraInfo)

{
                    /* WARNING: Could not recover jumptable at 0x00408efc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  mouse_event(dwFlags,dx,dy,dwData,dwExtraInfo);
  return;
}


// ====================================================================== //
// addr:      005a2fa8
// name:      ntohs
// signature: (none)
// body_size: 6
// callers (1): FUN_005ab798
// callees (0): (none)
// ====================================================================== //


u_short __stdcall ntohs(u_short netshort)

{
  u_short uVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fa8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar1 = ntohs(netshort);
  return uVar1;
}


// ====================================================================== //
// addr:      005a2fb0
// name:      recv
// signature: (none)
// body_size: 6
// callers (1): FUN_005abf38
// callees (0): (none)
// ====================================================================== //


int __stdcall recv(SOCKET s,char *buf,int len,int flags)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fb0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = recv(s,buf,len,flags);
  return iVar1;
}


// ====================================================================== //
// addr:      005a2fb8
// name:      select
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


int __stdcall select(int nfds,fd_set *readfds,fd_set *writefds,fd_set *exceptfds,timeval *timeout)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fb8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = select(nfds,readfds,writefds,exceptfds,timeout);
  return iVar1;
}


// ====================================================================== //
// addr:      005a2fc0
// name:      send
// signature: (none)
// body_size: 6
// callers (2): FUN_005abc28, FUN_005abdb0
// callees (0): (none)
// ====================================================================== //


int __stdcall send(SOCKET s,char *buf,int len,int flags)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fc0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = send(s,buf,len,flags);
  return iVar1;
}


// ====================================================================== //
// addr:      005a2fc8
// name:      setsockopt
// signature: (none)
// body_size: 6
// callers (2): FUN_005ac690, FUN_005ba0ac
// callees (0): (none)
// ====================================================================== //


int __stdcall setsockopt(SOCKET s,int level,int optname,char *optval,int optlen)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fc8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = setsockopt(s,level,optname,optval,optlen);
  return iVar1;
}


// ====================================================================== //
// addr:      005a2fd0
// name:      socket
// signature: (none)
// body_size: 6
// callers (2): FUN_005ab864, FUN_005ab96c
// callees (0): (none)
// ====================================================================== //


SOCKET __stdcall socket(int af,int type,int protocol)

{
  SOCKET SVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fd0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SVar1 = socket(af,type,protocol);
  return SVar1;
}


// ====================================================================== //
// addr:      004044b0
// name:      thunk_FUN_00403064
// signature: (none)
// body_size: 7
// callers (6): FUN_0041a80c, FUN_0041ac5c, FUN_0041ad0c, FUN_0041adb4, FUN_0041aeac, FUN_0041af84
// callees (1): FUN_00403064
// ====================================================================== //


void thunk_FUN_00403064(void)

{
  FUN_00403064(4);
  return;
}


// ====================================================================== //
// addr:      00422b84
// name:      thunk_FUN_00403490
// signature: (none)
// body_size: 5
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


void thunk_FUN_00403490(void)

{
  if (DAT_008fd02c != (code *)0x0) {
    (*DAT_008fd02c)();
  }
  FUN_00405350(0xd2);
  return;
}


// ====================================================================== //
// addr:      00422b84
// name:      thunk_FUN_00403490
// signature: (none)
// body_size: 5
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


void thunk_FUN_00403490(void)

{
  if (DAT_008fd02c != (code *)0x0) {
    (*DAT_008fd02c)();
  }
  FUN_00405350(0xd2);
  return;
}


// ====================================================================== //
// addr:      004040bc
// name:      thunk_FUN_004040c4
// signature: (none)
// body_size: 5
// callers (2): FUN_0040e75d, FUN_0040e95c
// callees (0): (none)
// ====================================================================== //


void thunk_FUN_004040c4(void)

{
  return;
}


// ====================================================================== //
// addr:      004047ac
// name:      thunk_FUN_004047b0
// signature: (none)
// body_size: 2
// callers (33): BaseObjectBehaviourCreate, BaseObjectBehaviourCreateWithKey, BaseObjectEffectCreate, BaseObjectEffectCreateWithKey, BehaviourCreate, BehaviourCreateWithKey, EffectCreate, EffectCreateWithKey, ... +25 more
// callees (0): (none)
// ====================================================================== //


undefined4 thunk_FUN_004047b0(int param_1,int param_2)

{
  while( true ) {
    if (param_1 == param_2) {
      return 1;
    }
    if (*(int **)(param_1 + -0x24) == (int *)0x0) break;
    param_1 = **(int **)(param_1 + -0x24);
  }
  return 0;
}


// ====================================================================== //
// addr:      00405910
// name:      thunk_FUN_004058cc
// signature: (none)
// body_size: 5
// callers (3): FUN_00405960, FUN_0040d310, FUN_00411674
// callees (0): (none)
// ====================================================================== //


int thunk_FUN_004058cc(int *param_1)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  
  iVar3 = *param_1;
  if ((iVar3 != 0) && (*(int *)(iVar3 + -8) != 1)) {
    iVar2 = FUN_004054c4(*(undefined4 *)(iVar3 + -4));
    iVar3 = *param_1;
    *param_1 = iVar2;
    FUN_00403104(iVar3,iVar2,*(undefined4 *)(iVar3 + -4));
    if (0 < *(int *)(iVar3 + -8)) {
      LOCK();
      piVar1 = (int *)(iVar3 + -8);
      *piVar1 = *piVar1 + -1;
      UNLOCK();
      if (*piVar1 == 0) {
        FUN_00402eac(iVar3 + -8);
      }
    }
    iVar3 = *param_1;
  }
  return iVar3;
}


// ====================================================================== //
// addr:      00405910
// name:      thunk_FUN_004058cc
// signature: (none)
// body_size: 5
// callers (3): FUN_00405960, FUN_0040d310, FUN_00411674
// callees (0): (none)
// ====================================================================== //


int thunk_FUN_004058cc(int *param_1)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  
  iVar3 = *param_1;
  if ((iVar3 != 0) && (*(int *)(iVar3 + -8) != 1)) {
    iVar2 = FUN_004054c4(*(undefined4 *)(iVar3 + -4));
    iVar3 = *param_1;
    *param_1 = iVar2;
    FUN_00403104(iVar3,iVar2,*(undefined4 *)(iVar3 + -4));
    if (0 < *(int *)(iVar3 + -8)) {
      LOCK();
      piVar1 = (int *)(iVar3 + -8);
      *piVar1 = *piVar1 + -1;
      UNLOCK();
      if (*piVar1 == 0) {
        FUN_00402eac(iVar3 + -8);
      }
    }
    iVar3 = *param_1;
  }
  return iVar3;
}


// ====================================================================== //
// addr:      00405ba8
// name:      thunk_FUN_00405b84
// signature: (none)
// body_size: 5
// callers (4): FUN_0053e138, FUN_0053eedc, FUN_008df6c4, FUN_008e1ff0
// callees (0): (none)
// ====================================================================== //


BSTR * thunk_FUN_00405b84(BSTR *param_1,OLECHAR *param_2)

{
  BSTR bstrString;
  BSTR *ppOVar1;
  
  if ((param_2 != (OLECHAR *)0x0) && (*(uint *)(param_2 + -2) >> 1 != 0)) {
    ppOVar1 = (BSTR *)SysReAllocStringLen(param_1,param_2,*(uint *)(param_2 + -2) >> 1);
    if (ppOVar1 != (BSTR *)0x0) {
      return ppOVar1;
    }
    ppOVar1 = (BSTR *)FUN_00403064(1);
    return ppOVar1;
  }
  bstrString = *param_1;
  if (bstrString != (BSTR)0x0) {
    *param_1 = (BSTR)0x0;
    SysFreeString(bstrString);
  }
  return param_1;
}


// ====================================================================== //
// addr:      00406b94
// name:      thunk_FUN_00406270
// signature: (none)
// body_size: 5
// callers (1): FUN_00406ba4
// callees (0): (none)
// ====================================================================== //


int thunk_FUN_00406270(int param_1,char *param_2,int param_3)

{
  char cVar1;
  bool bVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  
  if (param_3 != 0) {
    cVar1 = *param_2;
    uVar4 = (uint)(byte)param_2[1];
    if (cVar1 == '\n') {
      if (param_3 < 2) {
        FUN_00405400();
      }
      else {
        FUN_00405424(param_1,param_3);
      }
    }
    else if (cVar1 == '\v') {
      if (param_3 < 2) {
        FUN_00405b48();
      }
      else {
        FUN_00405b60(param_1,param_3);
      }
    }
    else {
      iVar3 = param_1;
      if (cVar1 == '\f') {
        do {
          FUN_00406258(iVar3);
          iVar6 = param_3 + -1;
          bVar2 = 0 < param_3;
          iVar3 = iVar3 + 0x10;
          param_3 = iVar6;
        } while (iVar6 != 0 && bVar2);
      }
      else if (cVar1 == '\r') {
        do {
          iVar6 = *(int *)(param_2 + uVar4 + 2);
          FUN_00406270(iVar3,**(undefined4 **)(param_2 + uVar4 + 10),
                       *(undefined4 *)(param_2 + uVar4 + 6));
          iVar5 = param_3 + -1;
          bVar2 = 0 < param_3;
          iVar3 = iVar3 + iVar6;
          param_3 = iVar5;
        } while (iVar5 != 0 && bVar2);
      }
      else if (cVar1 == '\x0e') {
        do {
          iVar6 = *(int *)(param_2 + uVar4 + 2);
          FUN_00406224(iVar3,param_2);
          iVar5 = param_3 + -1;
          bVar2 = 0 < param_3;
          iVar3 = iVar3 + iVar6;
          param_3 = iVar5;
        } while (iVar5 != 0 && bVar2);
      }
      else if (cVar1 == '\x0f') {
        do {
          FUN_0040761c(iVar3);
          iVar6 = param_3 + -1;
          bVar2 = 0 < param_3;
          iVar3 = iVar3 + 4;
          param_3 = iVar6;
        } while (iVar6 != 0 && bVar2);
      }
      else {
        if (cVar1 != '\x11') {
          iVar3 = FUN_00403064(2);
          return iVar3;
        }
        do {
          FUN_00406e7c(iVar3,param_2);
          iVar6 = param_3 + -1;
          bVar2 = 0 < param_3;
          iVar3 = iVar3 + 4;
          param_3 = iVar6;
        } while (iVar6 != 0 && bVar2);
      }
    }
  }
  return param_1;
}


// ====================================================================== //
// addr:      0047af38
// name:      thunk_FUN_0047af3d
// signature: (none)
// body_size: 2
// callers (2): FUN_0047d44c, FUN_0047d894
// callees (0): (none)
// ====================================================================== //


int thunk_FUN_0047af3d(int param_1)

{
  for (; (param_1 != 0 && (*(char *)(param_1 + 0x99) == '\0')); param_1 = *(int *)(param_1 + 0x30))
  {
  }
  if ((param_1 != 0) && ((*(byte *)(param_1 + 0x1c) & 0x10) != 0)) {
    param_1 = 0;
  }
  return param_1;
}


// ====================================================================== //
// addr:      004839bc
// name:      thunk_FUN_004839c0
// signature: (none)
// body_size: 2
// callers (11): FUN_0045e434, FUN_0045e8fc, FUN_00481444, FUN_004819e4, FUN_00482ea4, FUN_00482fd8, FUN_00483054, FUN_008e16c4, ... +3 more
// callees (0): (none)
// ====================================================================== //


undefined4 thunk_FUN_004839c0(int param_1)

{
  int iVar1;
  
  do {
    iVar1 = param_1;
    param_1 = *(int *)(iVar1 + 100);
  } while (param_1 != 0);
  return *(undefined4 *)(iVar1 + 0x70);
}


// ====================================================================== //
// addr:      00484a18
// name:      thunk_FUN_00484a1e
// signature: (none)
// body_size: 2
// callers (1): FUN_00484a28
// callees (0): (none)
// ====================================================================== //


void thunk_FUN_00484a1e(int param_1,int param_2)

{
  for (; (0 < param_2 && (param_1 != 0)); param_1 = *(int *)(param_1 + 100)) {
    param_2 = param_2 + -1;
  }
  return;
}


// ====================================================================== //
// addr:      0048ee00
// name:      thunk_FUN_0048ee05
// signature: (none)
// body_size: 2
// callers (2): FUN_004528b4, FUN_004776dc
// callees (0): (none)
// ====================================================================== //


bool thunk_FUN_0048ee05(int param_1,int param_2)

{
  for (; (param_2 != 0 && (param_1 != param_2)); param_2 = *(int *)(param_2 + 0x30)) {
  }
  return param_2 != 0;
}


// ====================================================================== //
// addr:      0052f26c
// name:      thunk_FUN_0052f280
// signature: (none)
// body_size: 2
// callers (1): FUN_0052fbac
// callees (0): (none)
// ====================================================================== //


void thunk_FUN_0052f280(int param_1)

{
  while ((0 < *(int *)(param_1 + 8) &&
         (*(int *)(param_1 + 0xc) <=
          *(int *)(*(int *)(param_1 + 4) + -4 + *(int *)(param_1 + 8) * 0xc)))) {
    *(int *)(param_1 + 8) = *(int *)(param_1 + 8) + -1;
  }
  *(int *)(param_1 + 0xc) = *(int *)(param_1 + 0xc) + -1;
  return;
}


// ====================================================================== //
// addr:      008d3f08
// name:      thunk_FUN_008d3f0d
// signature: (none)
// body_size: 2
// callers (1): FUN_008d3ef0
// callees (0): (none)
// ====================================================================== //


void thunk_FUN_008d3f0d(short *param_1)

{
  for (; *param_1 != 0; param_1 = param_1 + 1) {
  }
  return;
}


// ====================================================================== //
// addr:      008d3f4c
// name:      thunk_FUN_008d3f59
// signature: (none)
// body_size: 2
// callers (1): FUN_008d3960
// callees (0): (none)
// ====================================================================== //


short * thunk_FUN_008d3f59(short *param_1,short param_2)

{
  while( true ) {
    if (param_2 == *param_1) {
      return param_1;
    }
    if (*param_1 == 0) break;
    param_1 = param_1 + 1;
  }
  return (short *)0x0;
}


// ====================================================================== //
// addr:      00512970
// name:      waveOutClose
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


MMRESULT __stdcall waveOutClose(HWAVEOUT hwo)

{
  MMRESULT MVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00512970. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  MVar1 = waveOutClose(hwo);
  return MVar1;
}


// ====================================================================== //
// addr:      00512978
// name:      waveOutOpen
// signature: (none)
// body_size: 6
// callers (1): FUN_00512fe8
// callees (0): (none)
// ====================================================================== //


MMRESULT __stdcall
waveOutOpen(LPHWAVEOUT phwo,UINT uDeviceID,LPCWAVEFORMATEX pwfx,DWORD_PTR dwCallback,
           DWORD_PTR dwInstance,DWORD fdwOpen)

{
  MMRESULT MVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00512978. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  MVar1 = waveOutOpen(phwo,uDeviceID,pwfx,dwCallback,dwInstance,fdwOpen);
  return MVar1;
}


// ====================================================================== //
// addr:      00512980
// name:      waveOutPrepareHeader
// signature: (none)
// body_size: 6
// callers (1): FUN_00512fe8
// callees (0): (none)
// ====================================================================== //


MMRESULT __stdcall waveOutPrepareHeader(HWAVEOUT hwo,LPWAVEHDR pwh,UINT cbwh)

{
  MMRESULT MVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00512980. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  MVar1 = waveOutPrepareHeader(hwo,pwh,cbwh);
  return MVar1;
}


// ====================================================================== //
// addr:      00512988
// name:      waveOutWrite
// signature: (none)
// body_size: 6
// callers (1): FUN_00512fe8
// callees (0): (none)
// ====================================================================== //


MMRESULT __stdcall waveOutWrite(HWAVEOUT hwo,LPWAVEHDR pwh,UINT cbwh)

{
  MMRESULT MVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00512988. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  MVar1 = waveOutWrite(hwo,pwh,cbwh);
  return MVar1;
}


// ====================================================================== //
// addr:      004aff44
// name:      wglCreateContext
// signature: (none)
// body_size: 6
// callers (2): FUN_0057853c, FUN_00578c78
// callees (0): (none)
// ====================================================================== //


HGLRC __stdcall wglCreateContext(HDC param_1)

{
  HGLRC pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004aff44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = wglCreateContext(param_1);
  return pHVar1;
}


// ====================================================================== //
// addr:      004aff4c
// name:      wglDeleteContext
// signature: (none)
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall wglDeleteContext(HGLRC param_1)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004aff4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = wglDeleteContext(param_1);
  return BVar1;
}


// ====================================================================== //
// addr:      004aff54
// name:      wglGetCurrentDC
// signature: (none)
// body_size: 6
// callers (1): FUN_004bd754
// callees (0): (none)
// ====================================================================== //


HDC __stdcall wglGetCurrentDC(void)

{
  HDC pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004aff54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = wglGetCurrentDC();
  return pHVar1;
}


// ====================================================================== //
// addr:      004aff3c
// name:      wglGetProcAddress
// signature: (none)
// body_size: 6
// callers (1): FUN_004b02fc
// callees (0): (none)
// ====================================================================== //


PROC __stdcall wglGetProcAddress(LPCSTR param_1)

{
  PROC pPVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004aff3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pPVar1 = wglGetProcAddress(param_1);
  return pPVar1;
}


// ====================================================================== //
// addr:      004aff5c
// name:      wglMakeCurrent
// signature: (none)
// body_size: 6
// callers (1): FUN_0057853c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall wglMakeCurrent(HDC param_1,HGLRC param_2)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004aff5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = wglMakeCurrent(param_1,param_2);
  return BVar1;
}


// ====================================================================== //
// addr:      004aff64
// name:      wglShareLists
// signature: (none)
// body_size: 6
// callers (1): FUN_0057853c
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall wglShareLists(HGLRC param_1,HGLRC param_2)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004aff64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = wglShareLists(param_1,param_2);
  return BVar1;
}


// ====================================================================== //
// addr:      004aff7c
// name:      wglUseFontBitmapsA
// signature: (none)
// body_size: 6
// callers (1): FUN_005406d8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall wglUseFontBitmapsA(HDC param_1,DWORD param_2,DWORD param_3,DWORD param_4)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004aff7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = wglUseFontBitmapsA(param_1,param_2,param_3,param_4);
  return BVar1;
}


// ====================================================================== //
// addr:      004aff6c
// name:      wglUseFontBitmapsW
// signature: (none)
// body_size: 6
// callers (1): FUN_00540df0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall wglUseFontBitmapsW(HDC param_1,DWORD param_2,DWORD param_3,DWORD param_4)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004aff6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = wglUseFontBitmapsW(param_1,param_2,param_3,param_4);
  return BVar1;
}


// ====================================================================== //
// addr:      004aff84
// name:      wglUseFontOutlinesA
// signature: (none)
// body_size: 6
// callers (1): FUN_005406d8
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
wglUseFontOutlinesA(HDC param_1,DWORD param_2,DWORD param_3,DWORD param_4,FLOAT param_5,
                   FLOAT param_6,int param_7,LPGLYPHMETRICSFLOAT param_8)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004aff84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = wglUseFontOutlinesA(param_1,param_2,param_3,param_4,param_5,param_6,param_7,param_8);
  return BVar1;
}


// ====================================================================== //
// addr:      004aff74
// name:      wglUseFontOutlinesW
// signature: (none)
// body_size: 6
// callers (1): FUN_00540df0
// callees (0): (none)
// ====================================================================== //


BOOL __stdcall
wglUseFontOutlinesW(HDC param_1,DWORD param_2,DWORD param_3,DWORD param_4,FLOAT param_5,
                   FLOAT param_6,int param_7,LPGLYPHMETRICSFLOAT param_8)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004aff74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = wglUseFontOutlinesW(param_1,param_2,param_3,param_4,param_5,param_6,param_7,param_8);
  return BVar1;
}


