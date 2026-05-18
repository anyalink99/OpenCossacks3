// =============================================================== //
// Bucket: _imports/winapi
// Functions: 878
// =============================================================== //
//
// Table of contents:
//   ActivateKeyboardLayout                                       @ 0040879c  body=6, c=2/0
//   AddFontResourceA                                             @ 004084ac  body=6, c=1/0
//   AdjustWindowRectEx                                           @ 004087a4  body=6, c=0/0
//   BeginPaint                                                   @ 004087b4  body=6, c=3/0
//   BehaviourClassByName                                         @ 004c4254  body=157, c=17/5
//   BehaviourListAdd                                             @ 004c4a80  body=46, c=20/2
//   BehaviourListAppendIndex                                     @ 004c49a8  body=19, c=34/1
//   BehaviourListClear                                           @ 004c4b00  body=85, c=12/2
//   BehaviourListFindByClass                                     @ 004c4ba0  body=77, c=9/2
//   BehaviourListIndexOf                                         @ 004c4b58  body=69, c=21/2
//   BehaviourListItemAt                                          @ 004cc8bc  body=18, c=11/1
//   BitBlt                                                       @ 004084b4  body=6, c=5/0
//   BringWindowToTop                                             @ 004087bc  body=6, c=0/0
//   CLSIDFromProgID                                              @ 00421ba0  body=6, c=1/0
//   CallNextHookEx                                               @ 004087c4  body=6, c=4/0
//   CallNtPowerInformation                                       @ 006079b8  body=6, c=1/0
//   CallWindowProcA                                              @ 004087cc  body=6, c=7/0
//   CallWindowProcA                                              @ 004087cc  body=6, c=7/0
//   CallWindowProcW                                              @ 004087dc  body=6, c=1/0
//   ChangeDisplaySettingsA                                       @ 004087e4  body=6, c=3/0
//   CharLowerA                                                   @ 004087ac  body=6, c=1/0
//   CharLowerA                                                   @ 004087ac  body=6, c=1/0
//   CharLowerBuffA                                               @ 004087f4  body=6, c=2/0
//   CharNextA                                                    @ 00401348  body=6, c=2/0
//   CharNextA                                                    @ 00401348  body=6, c=2/0
//   CharToOemA                                                   @ 00408804  body=6, c=1/0
//   CharUpperA                                                   @ 0040880c  body=6, c=0/0
//   CharUpperBuffA                                               @ 00408814  body=6, c=1/0
//   CharUpperBuffA                                               @ 00408814  body=6, c=1/0
//   CharUpperBuffW                                               @ 00408824  body=6, c=1/0
//   CheckMenuItem                                                @ 0040882c  body=6, c=1/0
//   ChoosePixelFormat                                            @ 004084bc  body=6, c=0/0
//   ClientToScreen                                               @ 0040883c  body=6, c=2/0
//   ClipCursor                                                   @ 00408844  body=6, c=1/0
//   CloseClipboard                                               @ 0040884c  body=6, c=1/0
//   CloseHandle                                                  @ 004012e8  body=6, c=2/0
//   CloseHandle                                                  @ 004012e8  body=6, c=2/0
//   CoCreateInstance                                             @ 00421b88  body=6, c=3/0
//   CoInitialize                                                 @ 00421b78  body=6, c=2/0
//   CoTaskMemAlloc                                               @ 00421ba8  body=6, c=0/0
//   CoTaskMemFree                                                @ 00421bb0  body=6, c=2/0
//   CoUninitialize                                               @ 00421b80  body=6, c=3/0
//   CombineRgn                                                   @ 004084c4  body=6, c=2/0
//   CompareStringA                                               @ 0040810c  body=6, c=4/0
//   CompareStringA                                               @ 0040810c  body=6, c=4/0
//   CompareStringW                                               @ 0040811c  body=6, c=2/0
//   CopyEnhMetaFileA                                             @ 004084cc  body=6, c=3/0
//   CreateBrushIndirect                                          @ 004084dc  body=6, c=1/0
//   CreateCaret                                                  @ 00408854  body=6, c=1/0
//   CreateCompatibleBitmap                                       @ 004084e4  body=6, c=6/0
//   CreateCompatibleDC                                           @ 004084ec  body=6, c=14/0
//   CreateDIBSection                                             @ 004084f4  body=6, c=2/0
//   CreateDIBitmap                                               @ 004084fc  body=6, c=2/0
//   CreateDirectoryA                                             @ 00408124  body=6, c=1/0
//   CreateEventA                                                 @ 0040812c  body=6, c=5/0
//   CreateFileA                                                  @ 004012f0  body=6, c=1/0
//   CreateFileA                                                  @ 004012f0  body=6, c=1/0
//   CreateFileA                                                  @ 004012f0  body=6, c=1/0
//   CreateFileW                                                  @ 00408144  body=6, c=1/0
//   CreateFontIndirectA                                          @ 00408504  body=6, c=3/0
//   CreateHalftonePalette                                        @ 0040850c  body=6, c=2/0
//   CreateIcon                                                   @ 0040885c  body=6, c=0/0
//   CreateIconIndirect                                           @ 00408864  body=6, c=1/0
//   CreateMenu                                                   @ 0040886c  body=6, c=1/0
//   CreatePalette                                                @ 00408514  body=6, c=4/0
//   CreatePenIndirect                                            @ 0040851c  body=6, c=1/0
//   CreatePopupMenu                                              @ 00408874  body=6, c=1/0
//   CreateRectRgn                                                @ 00408524  body=6, c=2/0
//   CreateSolidBrush                                             @ 0040852c  body=6, c=1/0
//   CreateThread                                                 @ 00401350  body=6, c=1/0
//   CreateThread                                                 @ 00401350  body=6, c=1/0
//   CreateWindowExA                                              @ 0040900c  body=6, c=2/0
//   CreateWindowExW                                              @ 00409014  body=6, c=1/0
//   DefFrameProcA                                                @ 0040887c  body=6, c=0/0
//   DefWindowProcA                                               @ 0040888c  body=6, c=6/0
//   DefWindowProcW                                               @ 00408894  body=6, c=1/0
//   DeleteCriticalSection                                        @ 004014bc  body=6, c=1/0
//   DeleteCriticalSection                                        @ 004014bc  body=6, c=1/0
//   DeleteDC                                                     @ 00408534  body=6, c=13/0
//   DeleteEnhMetaFile                                            @ 0040853c  body=6, c=1/0
//   DeleteFileA                                                  @ 00408184  body=6, c=1/0
//   DeleteMenu                                                   @ 0040889c  body=6, c=3/0
//   DeleteObject                                                 @ 00408544  body=6, c=16/0
//   DescribePixelFormat                                          @ 0040854c  body=6, c=1/0
//   DestroyCaret                                                 @ 004088a4  body=6, c=1/0
//   DestroyCursor                                                @ 004088ac  body=6, c=3/0
//   DestroyMenu                                                  @ 004088bc  body=6, c=1/0
//   DestroyWindow                                                @ 004088c4  body=6, c=2/0
//   Direct3DCreate9                                              @ 008d1564  body=6, c=1/0
//   DispatchMessageA                                             @ 004088cc  body=6, c=2/0
//   DispatchMessageW                                             @ 004088d4  body=6, c=1/0
//   DragAcceptFiles                                              @ 0043dc14  body=6, c=1/0
//   DragFinish                                                   @ 0043dc1c  body=6, c=0/0
//   DragQueryFileA                                               @ 0043dc24  body=6, c=0/0
//   DragQueryPoint                                               @ 0043dc2c  body=6, c=0/0
//   DrawEdge                                                     @ 004088dc  body=6, c=9/0
//   DrawFocusRect                                                @ 004088e4  body=6, c=4/0
//   DrawFrameControl                                             @ 004088ec  body=6, c=2/0
//   DrawIcon                                                     @ 004088f4  body=6, c=1/0
//   DrawIconEx                                                   @ 004088fc  body=6, c=0/0
//   DrawMenuBar                                                  @ 00408904  body=6, c=5/0
//   DrawTextA                                                    @ 0040890c  body=6, c=8/0
//   DrawTextA                                                    @ 0040890c  body=6, c=8/0
//   DrawTextW                                                    @ 0040891c  body=6, c=1/0
//   EmptyClipboard                                               @ 00408924  body=6, c=2/0
//   EnableMenuItem                                               @ 0040892c  body=6, c=2/0
//   EnableScrollBar                                              @ 00408934  body=6, c=1/0
//   EnableWindow                                                 @ 0040893c  body=6, c=2/0
//   EndPaint                                                     @ 00408944  body=6, c=3/0
//   EnterCriticalSection                                         @ 004014ac  body=6, c=6/0
//   EnterCriticalSection                                         @ 004014ac  body=6, c=6/0
//   EnumCalendarInfoA                                            @ 00408194  body=6, c=1/0
//   EnumClipboardFormats                                         @ 0040894c  body=6, c=1/0
//   EnumThreadWindows                                            @ 0040895c  body=6, c=5/0
//   EnumWindows                                                  @ 00408964  body=6, c=2/0
//   EqualRect                                                    @ 0040896c  body=6, c=1/0
//   ExcludeClipRect                                              @ 00408554  body=6, c=6/0
//   ExitProcess                                                  @ 00401360  body=6, c=1/0
//   ExitThread                                                   @ 00401358  body=6, c=1/0
//   ExtCreatePen                                                 @ 0040855c  body=6, c=1/0
//   ExtFloodFill                                                 @ 00408564  body=6, c=1/0
//   ExtTextOutA                                                  @ 0040856c  body=6, c=2/0
//   ExtTextOutW                                                  @ 00408574  body=6, c=1/0
//   FileTimeToDosDateTime                                        @ 0040819c  body=6, c=2/0
//   FileTimeToLocalFileTime                                      @ 004081a4  body=6, c=2/0
//   FillRect                                                     @ 00408974  body=6, c=6/0
//   FindClose                                                    @ 00401370  body=6, c=1/0
//   FindClose                                                    @ 00401370  body=6, c=1/0
//   FindFirstFileA                                               @ 00401378  body=6, c=1/0
//   FindFirstFileA                                               @ 00401378  body=6, c=1/0
//   FindNextFileA                                                @ 004081bc  body=6, c=2/0
//   FindResourceA                                                @ 004081c4  body=6, c=3/0
//   FindWindowA                                                  @ 0040897c  body=6, c=2/0
//   FlushInstructionCache                                        @ 004081cc  body=6, c=5/0
//   FormatMessageA                                               @ 004081d4  body=6, c=2/0
//   FormatMessageA                                               @ 004081d4  body=6, c=2/0
//   FormatMessageW                                               @ 004081e4  body=6, c=1/0
//   FrameRect                                                    @ 00408984  body=6, c=2/0
//   FreeResource                                                 @ 0040820c  body=6, c=0/0
//   GameObjectHasBehaviours                                      @ 004cc40c  body=11, c=20/0
//   GdiFlush                                                     @ 0040857c  body=6, c=1/0
//   GetACP                                                       @ 00408214  body=6, c=3/0
//   GetAIRegionManager                                           @ 00705de0  body=18, c=39/1
//   GetActiveObject                                              @ 00421bc0  body=6, c=0/0
//   GetActiveWindow                                              @ 0040898c  body=6, c=3/0
//   GetAsyncKeyState                                             @ 00408994  body=6, c=0/0
//   GetBitmapBits                                                @ 00408584  body=6, c=0/0
//   GetBrushOrgEx                                                @ 0040858c  body=6, c=0/0
//   GetCPInfo                                                    @ 0040821c  body=6, c=1/0
//   GetCameraInfoManager                                         @ 00710270  body=13, c=27/0
//   GetCameraManager                                             @ 00710280  body=18, c=112/1
//   GetCameraTrackManager                                        @ 00705df4  body=18, c=27/1
//   GetCapture                                                   @ 0040899c  body=6, c=11/0
//   GetCharABCWidthsA                                            @ 00408594  body=6, c=1/0
//   GetCharWidthA                                                @ 0040859c  body=6, c=1/0
//   GetClassInfoA                                                @ 004089ac  body=6, c=5/0
//   GetClassInfoW                                                @ 004089b4  body=6, c=2/0
//   GetClassNameA                                                @ 004089bc  body=6, c=0/0
//   GetClassNameW                                                @ 004089c4  body=6, c=1/0
//   GetClientRect                                                @ 004089cc  body=6, c=5/0
//   GetClipBox                                                   @ 004085a4  body=6, c=1/0
//   GetClipboardData                                             @ 004089d4  body=6, c=4/0
//   GetCollectionItemByIndex                                     @ 007061c8  body=154, c=254/2
//   GetCommandLineA                                              @ 00401388  body=6, c=2/0
//   GetComputerNameA                                             @ 00408224  body=6, c=1/0
//   GetConsoleScreenBufferInfo                                   @ 0040822c  body=6, c=1/0
//   GetCurrentExecutionTarget                                    @ 00705d38  body=14, c=309/0
//   GetCurrentPositionEx                                         @ 004085ac  body=6, c=1/0
//   GetCurrentProcess                                            @ 00408234  body=6, c=6/0
//   GetCurrentProcessId                                          @ 0040823c  body=6, c=6/0
//   GetCurrentThreadId                                           @ 00401440  body=6, c=0/0
//   GetCurrentThreadId                                           @ 00401440  body=6, c=0/0
//   GetCursor                                                    @ 004089dc  body=6, c=2/0
//   GetCursorPos                                                 @ 004089e4  body=6, c=15/0
//   GetDC                                                        @ 004089ec  body=6, c=28/0
//   GetDCEx                                                      @ 004089f4  body=6, c=2/0
//   GetDCOrgEx                                                   @ 004085b4  body=6, c=0/0
//   GetDIBColorTable                                             @ 004085bc  body=6, c=3/0
//   GetDIBits                                                    @ 004085c4  body=6, c=2/0
//   GetDateFormatA                                               @ 0040824c  body=6, c=2/0
//   GetDesktopWindow                                             @ 004089fc  body=6, c=3/0
//   GetDeviceCaps                                                @ 004085cc  body=6, c=11/0
//   GetDiskFreeSpaceA                                            @ 00408254  body=6, c=0/0
//   GetDlgItem                                                   @ 00408a04  body=6, c=1/0
//   GetDoubleClickTime                                           @ 00408a0c  body=6, c=0/0
//   GetEnhMetaFileBits                                           @ 004085d4  body=6, c=1/0
//   GetEnhMetaFileHeader                                         @ 004085dc  body=6, c=2/0
//   GetEnhMetaFilePaletteEntries                                 @ 004085e4  body=6, c=0/0
//   GetExitCodeThread                                            @ 0040825c  body=6, c=1/0
//   GetFileAttributesA                                           @ 00408264  body=6, c=2/0
//   GetFileSize                                                  @ 00401300  body=6, c=1/0
//   GetFileSize                                                  @ 00401300  body=6, c=1/0
//   GetFileType                                                  @ 004012f8  body=6, c=1/0
//   GetFileVersionInfoA                                          @ 00408494  body=6, c=2/0
//   GetFileVersionInfoSizeA                                      @ 0040849c  body=6, c=2/0
//   GetFocus                                                     @ 00408a14  body=6, c=6/0
//   GetFontLanguageInfo                                          @ 004085ec  body=6, c=1/0
//   GetForegroundWindow                                          @ 00408a1c  body=6, c=1/0
//   GetFullPathNameA                                             @ 00408274  body=6, c=1/0
//   GetFullPathNameA                                             @ 00408274  body=6, c=1/0
//   GetFullPathNameW                                             @ 00408284  body=6, c=1/0
//   GetGUIRoot                                                   @ 00710248  body=13, c=265/0
//   GetGameObjectBehaviours                                      @ 004cc3e4  body=40, c=49/1
//   GetGlyphOutlineA                                             @ 004085f4  body=6, c=1/0
//   GetGlyphOutlineW                                             @ 004085fc  body=6, c=2/0
//   GetIconInfo                                                  @ 00408a24  body=6, c=2/0
//   GetKeyNameTextA                                              @ 00408a2c  body=6, c=1/0
//   GetKeyNameTextW                                              @ 00408a34  body=6, c=1/0
//   GetKeyState                                                  @ 00408a3c  body=6, c=7/0
//   GetKeyboardLayout                                            @ 00408a44  body=6, c=4/0
//   GetKeyboardLayoutList                                        @ 00408a4c  body=6, c=1/0
//   GetKeyboardState                                             @ 00408a54  body=6, c=3/0
//   GetKeyboardType                                              @ 004043a8  body=6, c=1/0
//   GetLastActivePopup                                           @ 00408a5c  body=6, c=2/0
//   GetLastError                                                 @ 00401390  body=6, c=2/0
//   GetLastError                                                 @ 00401390  body=6, c=2/0
//   GetLocalTime                                                 @ 00408294  body=6, c=4/0
//   GetLocaleInfoA                                               @ 00401398  body=6, c=2/0
//   GetLocaleInfoA                                               @ 00401398  body=6, c=2/0
//   GetMenu                                                      @ 00408a64  body=6, c=2/0
//   GetMenuItemCount                                             @ 00408a6c  body=6, c=3/0
//   GetMenuItemID                                                @ 00408a74  body=6, c=2/0
//   GetMenuItemInfoA                                             @ 00408a7c  body=6, c=1/0
//   GetMenuItemInfoW                                             @ 00408a84  body=6, c=2/0
//   GetMenuState                                                 @ 00408a8c  body=6, c=4/0
//   GetMenuStringA                                               @ 00408a94  body=6, c=1/0
//   GetMenuStringW                                               @ 00408a9c  body=6, c=1/0
//   GetMessageTime                                               @ 00408aac  body=6, c=0/0
//   GetModuleFileNameA                                           @ 004013a0  body=6, c=3/0
//   GetModuleFileNameA                                           @ 004013a0  body=6, c=3/0
//   GetModuleFileNameA                                           @ 004013a0  body=6, c=3/0
//   GetModuleHandleA                                             @ 004013a8  body=6, c=1/0
//   GetModuleHandleA                                             @ 004013a8  body=6, c=1/0
//   GetModuleHandleA                                             @ 004013a8  body=6, c=1/0
//   GetObjectA                                                   @ 00408604  body=6, c=13/0
//   GetObjectType                                                @ 0040860c  body=6, c=0/0
//   GetPaletteEntries                                            @ 00408614  body=6, c=4/0
//   GetParent                                                    @ 00408abc  body=6, c=7/0
//   GetPixel                                                     @ 0040861c  body=6, c=1/0
//   GetPixelFormat                                               @ 00408624  body=6, c=1/0
//   GetPropA                                                     @ 00408ac4  body=6, c=3/0
//   GetRgnBox                                                    @ 0040862c  body=6, c=1/0
//   GetScrollInfo                                                @ 00408acc  body=6, c=0/0
//   GetScrollPos                                                 @ 00408ad4  body=6, c=2/0
//   GetScrollRange                                               @ 00408adc  body=6, c=1/0
//   GetSoundManager                                              @ 00710238  body=13, c=59/0
//   GetStartupInfoA                                              @ 004013b8  body=6, c=1/0
//   GetStdHandle                                                 @ 00401308  body=6, c=2/0
//   GetStdHandle                                                 @ 00401308  body=6, c=2/0
//   GetStockObject                                               @ 00408634  body=6, c=2/0
//   GetStringTypeExA                                             @ 004082cc  body=6, c=2/0
//   GetSubMenu                                                   @ 00408ae4  body=6, c=5/0
//   GetSysColor                                                  @ 00408aec  body=6, c=2/0
//   GetSysColorBrush                                             @ 00408af4  body=6, c=1/0
//   GetSystemInfo                                                @ 004082d4  body=6, c=1/0
//   GetSystemMenu                                                @ 00408afc  body=6, c=3/0
//   GetSystemMetrics                                             @ 00408b04  body=6, c=9/0
//   GetSystemPaletteEntries                                      @ 0040863c  body=6, c=1/0
//   GetTempPathA                                                 @ 004082dc  body=6, c=1/0
//   GetTextExtentPoint32A                                        @ 00408644  body=6, c=3/0
//   GetTextExtentPoint32W                                        @ 0040864c  body=6, c=1/0
//   GetTextExtentPointA                                          @ 00408654  body=6, c=1/0
//   GetTextMetricsA                                              @ 0040865c  body=6, c=2/0
//   GetThreadLocale                                              @ 004013c0  body=6, c=1/0
//   GetThreadLocale                                              @ 004013c0  body=6, c=1/0
//   GetThreadPriority                                            @ 004082ec  body=6, c=1/0
//   GetTickCount                                                 @ 00401458  body=6, c=1/0
//   GetTickCount                                                 @ 00401458  body=6, c=1/0
//   GetTopWindow                                                 @ 00408b0c  body=6, c=1/0
//   GetUIRootManager                                             @ 007101f0  body=7, c=188/0
//   GetVersion                                                   @ 00401448  body=6, c=0/0
//   GetVersion                                                   @ 00401448  body=6, c=0/0
//   GetVersionExA                                                @ 00408304  body=6, c=1/0
//   GetVisualEffectManager                                       @ 00705e08  body=62, c=61/1
//   GetWinMetaFileBits                                           @ 00408664  body=6, c=1/0
//   GetWindow                                                    @ 00408ab4  body=6, c=1/0
//   GetWindow                                                    @ 00408ab4  body=6, c=1/0
//   GetWindowDC                                                  @ 00408b1c  body=6, c=4/0
//   GetWindowLongA                                               @ 00408b24  body=6, c=31/0
//   GetWindowLongW                                               @ 00408b2c  body=6, c=2/0
//   GetWindowOrgEx                                               @ 0040866c  body=6, c=3/0
//   GetWindowPlacement                                           @ 00408b34  body=6, c=2/0
//   GetWindowRect                                                @ 00408b3c  body=6, c=14/0
//   GetWindowTextA                                               @ 00408b44  body=6, c=1/0
//   GetWindowTextLengthW                                         @ 00408b54  body=6, c=1/0
//   GetWindowTextW                                               @ 00408b4c  body=6, c=1/0
//   GetWindowThreadProcessId                                     @ 00408b5c  body=6, c=2/0
//   GetWindowThreadProcessId                                     @ 00408b5c  body=6, c=2/0
//   GlobalAddAtomA                                               @ 0040830c  body=6, c=3/0
//   GlobalAlloc                                                  @ 00408314  body=6, c=4/0
//   GlobalDeleteAtom                                             @ 0040831c  body=6, c=1/0
//   GlobalFindAtomA                                              @ 00408324  body=6, c=2/0
//   GlobalFree                                                   @ 0040832c  body=6, c=1/0
//   GlobalHandle                                                 @ 0040833c  body=6, c=2/0
//   GlobalLock                                                   @ 00408334  body=6, c=7/0
//   GlobalMemoryStatus                                           @ 00408344  body=6, c=1/0
//   GlobalReAlloc                                                @ 0040834c  body=6, c=1/0
//   GlobalUnlock                                                 @ 00408354  body=6, c=7/0
//   HideCaret                                                    @ 00408b6c  body=6, c=1/0
//   HttpQueryInfoA                                               @ 0043dcb4  body=6, c=1/0
//   ImageList_Add                                                @ 0043aa74  body=6, c=2/0
//   ImageList_BeginDrag                                          @ 0043aac4  body=6, c=1/0
//   ImageList_Create                                             @ 0043aa5c  body=6, c=2/0
//   ImageList_Destroy                                            @ 0043aa64  body=6, c=2/0
//   ImageList_DragEnter                                          @ 0043aad4  body=6, c=1/0
//   ImageList_DragLeave                                          @ 0043aadc  body=6, c=1/0
//   ImageList_DragMove                                           @ 0043aae4  body=6, c=1/0
//   ImageList_DragShowNolock                                     @ 0043aaf4  body=6, c=2/0
//   ImageList_Draw                                               @ 0043aaa4  body=6, c=3/0
//   ImageList_DrawEx                                             @ 0043aab4  body=6, c=3/0
//   ImageList_EndDrag                                            @ 0043aacc  body=6, c=1/0
//   ImageList_GetBkColor                                         @ 0043aa8c  body=6, c=1/0
//   ImageList_GetDragImage                                       @ 0043aafc  body=6, c=1/0
//   ImageList_GetIconSize                                        @ 0043ab14  body=6, c=1/0
//   ImageList_GetImageCount                                      @ 0043aa6c  body=6, c=2/0
//   ImageList_Read                                               @ 0043ab04  body=6, c=1/0
//   ImageList_Remove                                             @ 0043aabc  body=6, c=1/0
//   ImageList_Replace                                            @ 0043aaac  body=6, c=1/0
//   ImageList_ReplaceIcon                                        @ 0043aa7c  body=6, c=1/0
//   ImageList_SetBkColor                                         @ 0043aa84  body=6, c=1/0
//   ImageList_SetDragCursorImage                                 @ 0043aaec  body=6, c=1/0
//   ImageList_SetIconSize                                        @ 0043ab1c  body=6, c=0/0
//   ImageList_Write                                              @ 0043ab0c  body=6, c=0/0
//   ImmGetCompositionStringA                                     @ 0043af78  body=6, c=1/0
//   ImmGetContext                                                @ 0043af68  body=6, c=3/0
//   ImmReleaseContext                                            @ 0043af70  body=6, c=1/0
//   ImmSetCompositionFontA                                       @ 0043af80  body=6, c=1/0
//   ImmSetCompositionWindow                                      @ 0043af88  body=6, c=1/0
//   InflateRect                                                  @ 00408b74  body=6, c=8/0
//   InitCommonControls                                           @ 0043a9c0  body=6, c=1/0
//   InitializeCriticalSection                                    @ 004014a4  body=6, c=1/0
//   InitializeCriticalSection                                    @ 004014a4  body=6, c=1/0
//   InsertMenuA                                                  @ 00408b7c  body=6, c=1/0
//   InsertMenuItemA                                              @ 00408b84  body=6, c=1/0
//   InterlockedDecrement                                         @ 00401438  body=6, c=1/0
//   InterlockedDecrement                                         @ 00401438  body=6, c=1/0
//   InterlockedExchange                                          @ 004081fc  body=6, c=2/0
//   InterlockedIncrement                                         @ 00401430  body=6, c=0/0
//   InterlockedIncrement                                         @ 00401430  body=6, c=0/0
//   InternetCloseHandle                                          @ 0043dcbc  body=6, c=1/0
//   InternetOpenA                                                @ 0043dcc4  body=6, c=1/0
//   InternetOpenUrlA                                             @ 0043dccc  body=6, c=1/0
//   InternetReadFile                                             @ 0043dcd4  body=6, c=1/0
//   InternetSetOptionA                                           @ 0043dcdc  body=6, c=1/0
//   IntersectClipRect                                            @ 00408674  body=6, c=5/0
//   IntersectRect                                                @ 00408b8c  body=6, c=4/0
//   InvalidateRect                                               @ 00408b94  body=6, c=10/0
//   IsCharAlphaA                                                 @ 00408b9c  body=6, c=1/0
//   IsCharAlphaNumericA                                          @ 00408ba4  body=6, c=2/0
//   IsChild                                                      @ 00408bac  body=6, c=3/0
//   IsClipboardFormatAvailable                                   @ 00408bb4  body=6, c=1/0
//   IsCurrentExecutionTargetGameObject                           @ 00705d48  body=33, c=298/2
//   IsCurrentExecutionTargetPlayer                               @ 00705d90  body=33, c=2/2
//   IsDialogMessageA                                             @ 00408bbc  body=6, c=1/0
//   IsDialogMessageA                                             @ 00408bbc  body=6, c=1/0
//   IsDialogMessageW                                             @ 00408bcc  body=6, c=1/0
//   IsIconic                                                     @ 00408bd4  body=6, c=7/0
//   IsRectEmpty                                                  @ 00408bdc  body=6, c=2/0
//   IsWindow                                                     @ 00408be4  body=6, c=4/0
//   IsWindowEnabled                                              @ 00408bec  body=6, c=7/0
//   IsWindowUnicode                                              @ 00408bf4  body=6, c=12/0
//   IsWindowVisible                                              @ 00408bfc  body=6, c=12/0
//   KillTimer                                                    @ 00408c0c  body=6, c=4/0
//   LeaveCriticalSection                                         @ 004014b4  body=6, c=6/0
//   LeaveCriticalSection                                         @ 004014b4  body=6, c=6/0
//   LineTo                                                       @ 0040867c  body=6, c=1/0
//   LoadBitmapA                                                  @ 00408c14  body=6, c=2/0
//   LoadCursorA                                                  @ 00408c1c  body=6, c=4/0
//   LoadCursorFromFileA                                          @ 00408c24  body=6, c=1/0
//   LoadIconA                                                    @ 00408c2c  body=6, c=3/0
//   LoadKeyboardLayoutA                                          @ 00408c34  body=6, c=1/0
//   LoadLibraryA                                                 @ 0040836c  body=6, c=19/0
//   LoadLibraryExA                                               @ 004013c8  body=6, c=1/0
//   LoadResource                                                 @ 00408374  body=6, c=2/0
//   LoadStringA                                                  @ 004013d0  body=6, c=1/0
//   LoadStringA                                                  @ 004013d0  body=6, c=1/0
//   LoadStringW                                                  @ 00408c44  body=6, c=1/0
//   LocalAlloc                                                   @ 00401484  body=6, c=2/0
//   LocalAlloc                                                   @ 00401484  body=6, c=2/0
//   LocalFree                                                    @ 0040148c  body=6, c=1/0
//   LockResource                                                 @ 0040837c  body=6, c=2/0
//   MapVirtualKeyA                                               @ 00408c4c  body=6, c=5/0
//   MapVirtualKeyW                                               @ 00408c54  body=6, c=2/0
//   MapWindowPoints                                              @ 00408c5c  body=6, c=7/0
//   MaskBlt                                                      @ 00408684  body=6, c=1/0
//   MessageBeep                                                  @ 00408c64  body=6, c=1/0
//   MessageBoxA                                                  @ 00401368  body=6, c=1/0
//   MessageBoxA                                                  @ 00401368  body=6, c=1/0
//   MessageBoxA                                                  @ 00401368  body=6, c=1/0
//   MoveFileA                                                    @ 00408384  body=6, c=1/0
//   MoveFileExA                                                  @ 0040838c  body=6, c=1/0
//   MoveToEx                                                     @ 0040868c  body=6, c=1/0
//   MsgWaitForMultipleObjects                                    @ 00408c7c  body=6, c=1/0
//   MulDiv                                                       @ 00408394  body=6, c=14/0
//   MulDiv                                                       @ 00408394  body=6, c=14/0
//   MultiByteToWideChar                                          @ 004013e8  body=6, c=1/0
//   MultiByteToWideChar                                          @ 004013e8  body=6, c=1/0
//   OemToCharA                                                   @ 00408c84  body=6, c=1/0
//   OffsetRect                                                   @ 00408c8c  body=6, c=16/0
//   OpenClipboard                                                @ 00408c94  body=6, c=2/0
//   OpenProcess                                                  @ 004083a4  body=6, c=1/0
//   PatBlt                                                       @ 00408694  body=6, c=4/0
//   PeekMessageA                                                 @ 00408c9c  body=6, c=5/0
//   PlayEnhMetaFile                                              @ 0040869c  body=6, c=1/0
//   PlaySoundA                                                   @ 00512968  body=6, c=0/0
//   PolyPolyline                                                 @ 004086a4  body=6, c=1/0
//   Polyline                                                     @ 004086ac  body=6, c=1/0
//   PostMessageA                                                 @ 00408ca4  body=6, c=12/0
//   PostMessageW                                                 @ 00408cac  body=6, c=0/0
//   PostQuitMessage                                              @ 00408cb4  body=6, c=2/0
//   ProgIDFromCLSID                                              @ 00421b98  body=6, c=1/0
//   PtInRect                                                     @ 00408cbc  body=6, c=7/0
//   QueryPerformanceCounter                                      @ 00401450  body=6, c=1/0
//   QueryPerformanceCounter                                      @ 00401450  body=6, c=1/0
//   QueryPerformanceFrequency                                    @ 004083b4  body=6, c=1/0
//   ReadFile                                                     @ 00401318  body=6, c=1/0
//   ReadFile                                                     @ 00401318  body=6, c=1/0
//   RealizePalette                                               @ 004086b4  body=6, c=9/0
//   RectVisible                                                  @ 004086bc  body=6, c=2/0
//   Rectangle                                                    @ 004086c4  body=6, c=1/0
//   RedrawWindow                                                 @ 00408cc4  body=6, c=3/0
//   RegCloseKey                                                  @ 004013f0  body=6, c=2/0
//   RegCloseKey                                                  @ 004013f0  body=6, c=2/0
//   RegCreateKeyExA                                              @ 004080cc  body=6, c=1/0
//   RegEnumKeyExA                                                @ 004080d4  body=6, c=1/0
//   RegFlushKey                                                  @ 004080dc  body=6, c=1/0
//   RegOpenKeyExA                                                @ 004013f8  body=6, c=2/0
//   RegOpenKeyExA                                                @ 004013f8  body=6, c=2/0
//   RegQueryInfoKeyA                                             @ 004080ec  body=6, c=1/0
//   RegQueryValueExA                                             @ 00401400  body=6, c=2/0
//   RegQueryValueExA                                             @ 00401400  body=6, c=2/0
//   RegSetValueExA                                               @ 004080fc  body=6, c=1/0
//   RegisterClassA                                               @ 00408ccc  body=6, c=4/0
//   RegisterClassW                                               @ 00408cd4  body=6, c=1/0
//   RegisterClipboardFormatA                                     @ 00408cdc  body=6, c=0/0
//   RegisterHotKey                                               @ 00408ce4  body=6, c=1/0
//   RegisterWindowMessageA                                       @ 00408cec  body=6, c=4/0
//   ReleaseCapture                                               @ 00408cf4  body=6, c=4/0
//   ReleaseDC                                                    @ 00408cfc  body=6, c=30/0
//   RemoveMenu                                                   @ 00408d04  body=6, c=1/0
//   RemovePropA                                                  @ 00408d0c  body=6, c=2/0
//   ResetEvent                                                   @ 004083cc  body=6, c=3/0
//   ResolveTaggedHandle                                          @ 007060d8  body=156, c=371/3
//   RestoreDC                                                    @ 004086cc  body=6, c=6/0
//   ResumeThread                                                 @ 004083d4  body=6, c=1/0
//   SFEncodeDT                                                   @ 00873690  body=526, c=1/0
//   SHFileOperationA                                             @ 0043dc34  body=6, c=1/0
//   SHGetSpecialFolderPathA                                      @ 0043ddbc  body=6, c=1/0
//   SafeArrayCreate                                              @ 00418888  body=6, c=1/0
//   SafeArrayGetLBound                                           @ 00418890  body=6, c=2/0
//   SafeArrayGetUBound                                           @ 00418898  body=6, c=2/0
//   SafeArrayPtrOfIndex                                          @ 004188a0  body=6, c=2/0
//   SaveDC                                                       @ 004086d4  body=6, c=5/0
//   ScreenToClient                                               @ 00408d14  body=6, c=1/0
//   ScrollWindow                                                 @ 00408d1c  body=6, c=3/0
//   ScrollWindowEx                                               @ 00408d24  body=6, c=1/0
//   SelectClipRgn                                                @ 004086dc  body=6, c=1/0
//   SelectObject                                                 @ 004086e4  body=6, c=26/0
//   SelectPalette                                                @ 004086ec  body=6, c=10/0
//   SendMessageA                                                 @ 00408d2c  body=6, c=139/0
//   SendMessageA                                                 @ 00408d2c  body=6, c=139/0
//   SendMessageW                                                 @ 00408d3c  body=6, c=8/0
//   SetActiveWindow                                              @ 00408d44  body=6, c=3/0
//   SetBkColor                                                   @ 004086f4  body=6, c=11/0
//   SetBkMode                                                    @ 004086fc  body=6, c=2/0
//   SetBrushOrgEx                                                @ 00408704  body=6, c=0/0
//   SetCapture                                                   @ 00408d4c  body=6, c=3/0
//   SetCaretPos                                                  @ 00408d54  body=6, c=1/0
//   SetClassLongA                                                @ 00408d5c  body=6, c=1/0
//   SetClipboardData                                             @ 00408d64  body=6, c=4/0
//   SetConsoleCursorPosition                                     @ 004083dc  body=6, c=1/0
//   SetCursor                                                    @ 00408d6c  body=6, c=5/0
//   SetCursorPos                                                 @ 00408d74  body=6, c=1/0
//   SetDIBColorTable                                             @ 0040870c  body=6, c=2/0
//   SetEndOfFile                                                 @ 00401328  body=6, c=1/0
//   SetEndOfFile                                                 @ 00401328  body=6, c=1/0
//   SetEnhMetaFileBits                                           @ 00408714  body=6, c=1/0
//   SetErrorMode                                                 @ 004083f4  body=6, c=2/0
//   SetEvent                                                     @ 004083fc  body=6, c=5/0
//   SetFilePointer                                               @ 00401330  body=6, c=1/0
//   SetFilePointer                                               @ 00401330  body=6, c=1/0
//   SetFocus                                                     @ 00408d7c  body=6, c=8/0
//   SetForegroundWindow                                          @ 00408d84  body=6, c=1/0
//   SetKeyboardState                                             @ 00408d8c  body=6, c=2/0
//   SetLastError                                                 @ 0040840c  body=6, c=2/0
//   SetMapMode                                                   @ 0040871c  body=6, c=1/0
//   SetMenu                                                      @ 00408d94  body=6, c=1/0
//   SetMenuItemInfoA                                             @ 00408d9c  body=6, c=1/0
//   SetMenuItemInfoW                                             @ 00408da4  body=6, c=1/0
//   SetParent                                                    @ 00408dac  body=6, c=1/0
//   SetPixel                                                     @ 00408724  body=6, c=1/0
//   SetPixelFormat                                               @ 0040872c  body=6, c=0/0
//   SetPropA                                                     @ 00408db4  body=6, c=2/0
//   SetROP2                                                      @ 00408734  body=6, c=1/0
//   SetRect                                                      @ 00408dbc  body=6, c=2/0
//   SetScrollInfo                                                @ 00408dc4  body=6, c=1/0
//   SetScrollPos                                                 @ 00408dcc  body=6, c=1/0
//   SetScrollRange                                               @ 00408dd4  body=6, c=2/0
//   SetStretchBltMode                                            @ 0040873c  body=6, c=0/0
//   SetTextCharacterExtra                                        @ 0040874c  body=6, c=0/0
//   SetTextColor                                                 @ 00408744  body=6, c=9/0
//   SetThreadLocale                                              @ 00408414  body=6, c=1/0
//   SetThreadPriority                                            @ 0040841c  body=6, c=1/0
//   SetTimer                                                     @ 00408ddc  body=6, c=3/0
//   SetViewportExtEx                                             @ 00408754  body=6, c=1/0
//   SetViewportOrgEx                                             @ 0040875c  body=6, c=1/0
//   SetWinMetaFileBits                                           @ 00408764  body=6, c=1/0
//   SetWindowExtEx                                               @ 0040876c  body=6, c=1/0
//   SetWindowLongA                                               @ 00408de4  body=6, c=17/0
//   SetWindowLongA                                               @ 00408de4  body=6, c=17/0
//   SetWindowLongW                                               @ 00408df4  body=6, c=4/0
//   SetWindowOrgEx                                               @ 00408774  body=6, c=4/0
//   SetWindowPlacement                                           @ 00408dfc  body=6, c=1/0
//   SetWindowPos                                                 @ 00408e04  body=6, c=21/0
//   SetWindowRgn                                                 @ 00408e34  body=6, c=1/0
//   SetWindowTextA                                               @ 00408e0c  body=6, c=2/0
//   SetWindowTextA                                               @ 00408e0c  body=6, c=2/0
//   SetWindowTextW                                               @ 00408e1c  body=6, c=1/0
//   SetWindowsHookExA                                            @ 00408e24  body=6, c=4/0
//   SetWindowsHookExW                                            @ 00408e2c  body=6, c=1/0
//   ShellExecuteA                                                @ 0043dc3c  body=6, c=2/0
//   ShowCaret                                                    @ 00408e3c  body=6, c=1/0
//   ShowCursor                                                   @ 00408e44  body=6, c=3/0
//   ShowOwnedPopups                                              @ 00408e4c  body=6, c=1/0
//   ShowScrollBar                                                @ 00408e54  body=6, c=1/0
//   ShowWindow                                                   @ 00408e5c  body=6, c=7/0
//   SizeofResource                                               @ 00408424  body=6, c=1/0
//   StretchBlt                                                   @ 0040877c  body=6, c=4/0
//   StringFromCLSID                                              @ 00421b90  body=6, c=1/0
//   SuspendThread                                                @ 00408434  body=6, c=1/0
//   SwapBuffers                                                  @ 00408784  body=6, c=0/0
//   SysAllocStringLen                                            @ 00401418  body=6, c=3/0
//   SysFreeString                                                @ 00401428  body=6, c=4/0
//   SysFreeString                                                @ 00401428  body=6, c=4/0
//   SysReAllocStringLen                                          @ 00401420  body=6, c=1/0
//   SystemParametersInfoA                                        @ 00408e64  body=6, c=8/0
//   TextOutA                                                     @ 0040878c  body=6, c=1/0
//   TlsGetValue                                                  @ 00407ce4  body=6, c=1/0
//   TlsSetValue                                                  @ 00407cec  body=6, c=1/0
//   ToAscii                                                      @ 00408e6c  body=6, c=1/0
//   TrackPopupMenu                                               @ 00408e74  body=6, c=0/0
//   TranslateMDISysAccel                                         @ 00408e7c  body=6, c=1/0
//   TranslateMessage                                             @ 00408e84  body=6, c=2/0
//   UnhandledExceptionFilter                                     @ 00401338  body=6, c=2/0
//   UnhookWindowsHookEx                                          @ 00408e8c  body=6, c=5/0
//   UnionRect                                                    @ 00408e94  body=6, c=4/0
//   UnrealizeObject                                              @ 00408794  body=6, c=1/0
//   UnregisterClassA                                             @ 00408e9c  body=6, c=2/0
//   UnregisterClassW                                             @ 00408ea4  body=6, c=1/0
//   UnregisterHotKey                                             @ 00408eac  body=6, c=1/0
//   UpdateWindow                                                 @ 00408eb4  body=6, c=1/0
//   ValidateAIRegionHandle                                       @ 0070631c  body=58, c=47/1
//   ValidateGameObjectHandle                                     @ 00706090  body=58, c=687/1
//   ValidatePlayerHandle                                         @ 00706180  body=58, c=220/1
//   ValidateRect                                                 @ 00408ebc  body=6, c=1/0
//   ValidateStateMachineHandle                                   @ 00706000  body=58, c=50/1
//   VariantChangeType                                            @ 0041843c  body=6, c=0/0
//   VariantClear                                                 @ 00418424  body=6, c=2/0
//   VariantCopy                                                  @ 0041842c  body=6, c=2/0
//   VariantCopyInd                                               @ 00418434  body=6, c=1/0
//   VariantInit                                                  @ 0041841c  body=6, c=34/0
//   VerQueryValueA                                               @ 004084a4  body=6, c=2/0
//   VirtualAlloc                                                 @ 00401494  body=6, c=3/0
//   VirtualAlloc                                                 @ 00401494  body=6, c=3/0
//   VirtualFree                                                  @ 0040149c  body=6, c=5/0
//   VirtualFree                                                  @ 0040149c  body=6, c=5/0
//   VirtualProtect                                               @ 0040844c  body=6, c=3/0
//   VirtualProtect                                               @ 0040844c  body=6, c=3/0
//   VirtualQuery                                                 @ 00401410  body=6, c=1/0
//   VirtualQuery                                                 @ 00401410  body=6, c=1/0
//   VkKeyScanA                                                   @ 00408ec4  body=6, c=1/0
//   VkKeyScanW                                                   @ 00408ecc  body=6, c=1/0
//   WSAAsyncGetHostByName                                        @ 005a2ff8  body=6, c=1/0
//   WSAAsyncGetServByName                                        @ 005a3000  body=6, c=1/0
//   WSAAsyncSelect                                               @ 005a2ff0  body=6, c=1/0
//   WSACancelAsyncRequest                                        @ 005a3008  body=6, c=1/0
//   WSACleanup                                                   @ 005a3020  body=6, c=1/0
//   WSAGetLastError                                              @ 005a3010  body=6, c=4/0
//   WSAStartup                                                   @ 005a3018  body=6, c=1/0
//   WaitForSingleObject                                          @ 00408464  body=6, c=7/0
//   WaitMessage                                                  @ 00408ed4  body=6, c=1/0
//   WideCharToMultiByte                                          @ 00401408  body=6, c=1/0
//   WideCharToMultiByte                                          @ 00401408  body=6, c=1/0
//   WinHelpA                                                     @ 00408edc  body=6, c=5/0
//   WindowFromDC                                                 @ 00408ee4  body=6, c=0/0
//   WindowFromPoint                                              @ 00408eec  body=6, c=3/0
//   WriteFile                                                    @ 00401340  body=6, c=1/0
//   WriteFile                                                    @ 00401340  body=6, c=1/0
//   _Behaviour_GetBaseObject                                     @ 004cc5c8  body=14, c=76/0
//   _Behaviour_GetIndex                                          @ 004c45e8  body=21, c=4/1
//   _CollectionB_Count                                           @ 0089909c  body=7, c=74/0
//   _Collection_Add                                              @ 0089dd90  body=44, c=259/1
//   _Collection_BaseInit                                         @ 0089d73c  body=53, c=7/3
//   _Collection_Count                                            @ 00425ddc  body=7, c=379/0
//   _Collection_Create                                           @ 0089dd0c  body=64, c=154/3
//   _Collection_GetItem                                          @ 0089df30  body=7, c=333/0
//   _Collection_GetItemBounded                                   @ 008990a4  body=39, c=125/2
//   _Collection_HighIndex                                        @ 00406b7c  body=7, c=151/1
//   _Collection_IndexOf                                          @ 0089df38  body=71, c=89/0
//   _Collection_SetCapacity                                      @ 0089e0c8  body=38, c=11/1
//   _GetLocaleInfoLanguageA                                      @ 00407b38  body=102, c=0/4
//   _GroupStruct_GetHandle                                       @ 007b03c0  body=60, c=34/3
//   _Group_GetCount                                              @ 007b1f4c  body=7, c=68/0
//   _Group_GetRadius                                             @ 007bfc9c  body=124, c=1/4
//   _LoadStringResourceA                                         @ 00407ae0  body=87, c=129/4
//   _LocaleString_LookupByIndex                                  @ 00846dc4  body=29, c=3/1
//   _PChar_NullToEmpty                                           @ 004058c0  body=11, c=187/0
//   _ParserCollection_Count                                      @ 008959b0  body=7, c=142/0
//   _ParserCollection_GetItem                                    @ 00895d5c  body=19, c=137/1
//   _PathThread_Clean                                            @ 007d75b8  body=15, c=3/1
//   _PathThread_GetCount                                         @ 007d761c  body=18, c=2/1
//   _PathThread_IsSuspended                                      @ 007d75a8  body=14, c=1/0
//   _PathThread_Resume                                           @ 007d750c  body=21, c=5/1
//   _PathThread_Suspend                                          @ 007d74f4  body=21, c=5/1
//   _PathThread_Terminate                                        @ 007d7598  body=15, c=1/1
//   _PlayerCollection_IndexOfGameObject                          @ 0078edf8  body=9, c=2/1
//   _PlayersCollection_Count                                     @ 0078fff4  body=7, c=27/0
//   _PlayersCollection_FindByName                                @ 0078f90c  body=122, c=59/5
//   _RecordManager_BeginTagWrite                                 @ 00733590  body=531, c=5/11
//   _ResolveBehaviourHandle                                      @ 006d87ec  body=58, c=23/1
//   _StateMachine_GetStateByIndex                                @ 00863aa0  body=39, c=35/2
//   _StateMachine_GetStateByName                                 @ 00863c3c  body=203, c=41/5
//   _StateMachine_GetStateCount                                  @ 00863b54  body=7, c=31/0
//   _StateMachine_GetVariableInt                                 @ 0086409c  body=72, c=8/3
//   _Stream_BeginBitfieldWrite                                   @ 005b4568  body=11, c=5/0
//   _Stream_EndBitfieldWrite                                     @ 005b4574  body=31, c=5/1
//   _Stream_ReadPackedFloat                                      @ 005b40f4  body=26, c=1/1
//   _Stream_WriteBit                                             @ 005b4874  body=64, c=5/1
//   _Stream_WriteByteDirect                                      @ 005b4838  body=18, c=14/1
//   _Stream_WriteByteVal                                         @ 005b4760  body=18, c=6/1
//   _Stream_WriteBytes                                           @ 005b4620  body=106, c=39/3
//   _Stream_WriteFloat                                           @ 005b468c  body=20, c=11/1
//   _Stream_WriteInt24                                           @ 005b4788  body=18, c=7/1
//   _Stream_WritePackedFloat                                     @ 005b46e0  body=116, c=8/2
//   _Stream_WriteUint32                                          @ 005b4774  body=18, c=35/1
//   _TCadencer_GetCurrentDelta                                   @ 0050b6d4  body=36, c=9/0
//   _TCadencer_Progress                                          @ 0050b090  body=1435, c=2/5
//   _TCadencer_QueryFreshTime                                    @ 0050b6a8  body=43, c=2/1
//   _TConnectionWorkerThread_Create                              @ 005acc04  body=65, c=1/3
//   _TDWSScriptEvalThread_Create                                 @ 007058d0  body=62, c=1/3
//   _TGUIWorkerThread_Create                                     @ 00771524  body=71, c=1/4
//   _TGameObject_DoFastFrmAnimProgressChildren                   @ 007c4ea4  body=71, c=1/3
//   _TGameObject_GetBaseName                                     @ 007c7db8  body=59, c=18/3
//   _TGameObject_GetChildByIndex                                 @ 004c9d70  body=31, c=95/1
//   _TGameObject_GetChildCount                                   @ 004c9d90  body=14, c=114/0
//   _TGameObject_GetCollisionRadius                              @ 007cdacc  body=41, c=2/2
//   _TGameObject_GetCustomName                                   @ 007c7d48  body=59, c=26/3
//   _TGameObject_GetStateName                                    @ 007c342c  body=44, c=2/4
//   _TGameObject_GetSyncContext                                  @ 007c32ec  body=32, c=70/1
//   _TGameObject_IsSyncContextValid                              @ 007c330c  body=25, c=19/0
//   _THeartbeatThread_Create                                     @ 005b2240  body=123, c=1/4
//   _TList_GetItem                                               @ 00424d50  body=39, c=257/1
//   _TObject_AfterConstruction                                   @ 00404954  body=15, c=121/0
//   _TObject_AfterConstructionFrame                              @ 004048ec  body=41, c=770/0
//   _TObject_Construct                                           @ 005192f8  body=77, c=1/3
//   _TObject_Free                                                @ 00404574  body=12, c=629/0
//   _TPathDataThreadPool_Create                                  @ 005b4fdc  body=400, c=1/15
//   _TPathDataWorkerThread_Create                                @ 005bb228  body=105, c=1/6
//   _TPlayerWorkerThread_Create                                  @ 007910c0  body=71, c=1/4
//   _TServerWorkerThread_Create                                  @ 005acc64  body=117, c=0/7
//   _TThread_Create                                              @ 0042de98  body=170, c=7/9
//   _TThread_Destroy                                             @ 0042df68  body=102, c=1/9
//   _TThread_ThreadProc                                          @ 0042ddf0  body=129, c=0/3
//   _TTransform_CopyPositionTo                                   @ 00890d28  body=10, c=102/1
//   _Topology_AddPathGameObject                                  @ 007dc60c  body=36, c=1/2
//   _Topology_Build                                              @ 007dcbc0  body=419, c=3/11
//   _Topology_BuildZoneGraph                                     @ 007dd27c  body=648, c=2/11
//   _Topology_ClassifyTilesIntoZones                             @ 007dcdf0  body=928, c=2/8
//   _Topology_ComputeBypassMap                                   @ 007dc66c  body=163, c=2/1
//   _Topology_ComputeConnections                                 @ 007dd574  body=1465, c=2/10
//   _Topology_ComputeZoneWeights                                 @ 007ddd78  body=81, c=1/3
//   _Topology_FinalizeZones                                      @ 007dde58  body=469, c=3/3
//   _Topology_FindPathAroundCollision                            @ 007dfe14  body=1049, c=2/12
//   _Topology_FloodSearch                                        @ 007df9d0  body=1089, c=1/6
//   _Topology_GetCellZoneIndex                                   @ 007dafb8  body=62, c=21/1
//   _Topology_GetWorld                                           @ 007db0c0  body=14, c=6/0
//   _Topology_PostBuildFinalize                                  @ 007dc710  body=362, c=2/4
//   _Topology_SetCellPathIndex                                   @ 007db07c  body=66, c=7/1
//   _Topology_SetCellZoneIndex                                   @ 007daff8  body=66, c=5/1
//   _Topology_UpdateRect                                         @ 007de2c0  body=2237, c=1/20
//   _Vector_Add3                                                 @ 004a2338  body=25, c=119/0
//   _Vector_Copy3                                                @ 004a21a0  body=17, c=44/0
//   _Vector_Init3Reversed                                        @ 004a2144  body=24, c=154/0
//   _Vector_Init3Reversed_Alt                                    @ 004a2188  body=24, c=95/0
//   _Vector_Init4Reversed                                        @ 004a21e8  body=30, c=91/0
//   _Vector_Scale3                                               @ 004a368c  body=32, c=124/0
//   _Vector_Subtract3                                            @ 004a2504  body=25, c=174/0
//   _World_IsCellWalkable                                        @ 0084a7d8  body=280, c=21/0
//   accept                                                       @ 005a2f48  body=6, c=1/0
//   bind                                                         @ 005a2f50  body=6, c=1/0
//   closesocket                                                  @ 005a2f58  body=6, c=1/0
//   connect                                                      @ 005a2f60  body=6, c=1/0
//   entry                                                        @ 0096c310  body=5, c=0/0
//   gethostbyname                                                @ 005a2fd8  body=6, c=1/0
//   gethostname                                                  @ 005a2fe8  body=6, c=0/0
//   getpeername                                                  @ 005a2f68  body=6, c=1/0
//   getservbyname                                                @ 005a2fe0  body=6, c=1/0
//   getsockname                                                  @ 005a2f70  body=6, c=1/0
//   getsockopt                                                   @ 005a2f78  body=6, c=1/0
//   glAlphaFunc                                                  @ 004afc64  body=6, c=1/0
//   glBegin                                                      @ 004afc6c  body=6, c=72/0
//   glBindTexture                                                @ 004afb0c  body=6, c=8/0
//   glBitmap                                                     @ 004afc74  body=6, c=1/0
//   glBlendFunc                                                  @ 004afb14  body=6, c=1/0
//   glCallList                                                   @ 004afc7c  body=6, c=24/0
//   glClear                                                      @ 004afb1c  body=6, c=6/0
//   glClearColor                                                 @ 004afb24  body=6, c=4/0
//   glClipPlane                                                  @ 004afc84  body=6, c=1/0
//   glColor3f                                                    @ 004afc8c  body=6, c=2/0
//   glColor3fv                                                   @ 004afc94  body=6, c=3/0
//   glColor4f                                                    @ 004afc9c  body=6, c=11/0
//   glColor4fv                                                   @ 004afca4  body=6, c=52/0
//   glColorMask                                                  @ 004afb34  body=6, c=6/0
//   glColorMaterial                                              @ 004afcac  body=6, c=1/0
//   glColorPointer                                               @ 004afcb4  body=6, c=2/0
//   glCopyTexImage2D                                             @ 004afb3c  body=6, c=1/0
//   glCopyTexSubImage2D                                          @ 004afb44  body=6, c=3/0
//   glCullFace                                                   @ 004afb4c  body=6, c=1/0
//   glDeleteLists                                                @ 004afcbc  body=6, c=2/0
//   glDeleteTextures                                             @ 004afb54  body=6, c=0/0
//   glDepthFunc                                                  @ 004afb5c  body=6, c=1/0
//   glDepthMask                                                  @ 004afb64  body=6, c=1/0
//   glDisable                                                    @ 004afb6c  body=6, c=20/0
//   glDisableClientState                                         @ 004afcc4  body=6, c=22/0
//   glDrawArrays                                                 @ 004afb74  body=6, c=16/0
//   glDrawBuffer                                                 @ 004afb7c  body=6, c=1/0
//   glDrawElements                                               @ 004afb84  body=6, c=13/0
//   glEnable                                                     @ 004afb8c  body=6, c=19/0
//   glEnableClientState                                          @ 004afccc  body=6, c=19/0
//   glEnd                                                        @ 004afcd4  body=6, c=72/0
//   glEndList                                                    @ 004afcdc  body=6, c=19/0
//   glEvalCoord1f                                                @ 004afce4  body=6, c=0/0
//   glFinish                                                     @ 004afb94  body=6, c=1/0
//   glFogf                                                       @ 004afcec  body=6, c=3/0
//   glFogfv                                                      @ 004afcf4  body=6, c=2/0
//   glFogi                                                       @ 004afcfc  body=6, c=2/0
//   glFrontFace                                                  @ 004afb9c  body=6, c=4/0
//   glFrustum                                                    @ 004afd04  body=6, c=4/0
//   glGenLists                                                   @ 004afd0c  body=6, c=2/0
//   glGenTextures                                                @ 004afba4  body=6, c=0/0
//   glGetBooleanv                                                @ 004afbac  body=6, c=2/0
//   glGetClipPlane                                               @ 004afd14  body=6, c=1/0
//   glGetError                                                   @ 004afbb4  body=6, c=7/0
//   glGetFloatv                                                  @ 004afbbc  body=6, c=31/0
//   glGetIntegerv                                                @ 004afbc4  body=6, c=13/0
//   glGetString                                                  @ 004afbcc  body=6, c=6/0
//   glGetTexLevelParameteriv                                     @ 004afbd4  body=6, c=1/0
//   glHint                                                       @ 004afbdc  body=6, c=6/0
//   glInterleavedArrays                                          @ 004afd1c  body=6, c=0/0
//   glIsEnabled                                                  @ 004afbe4  body=6, c=1/0
//   glLightModelfv                                               @ 004afd24  body=6, c=2/0
//   glLightModeli                                                @ 004afd2c  body=6, c=1/0
//   glLightf                                                     @ 004afd34  body=6, c=1/0
//   glLightfv                                                    @ 004afd3c  body=6, c=1/0
//   glLineStipple                                                @ 004afd44  body=6, c=2/0
//   glLineWidth                                                  @ 004afbec  body=6, c=1/0
//   glLoadIdentity                                               @ 004afd4c  body=6, c=23/0
//   glLoadMatrixf                                                @ 004afd54  body=6, c=24/0
//   glLogicOp                                                    @ 004afbf4  body=6, c=1/0
//   glMap1f                                                      @ 004afd5c  body=6, c=0/0
//   glMaterialfv                                                 @ 004afd64  body=6, c=8/0
//   glMateriali                                                  @ 004afd6c  body=6, c=4/0
//   glMatrixMode                                                 @ 004afd74  body=6, c=43/0
//   glMultMatrixf                                                @ 004afd7c  body=6, c=28/0
//   glNewList                                                    @ 004afd84  body=6, c=19/0
//   glNormal3f                                                   @ 004afd8c  body=6, c=1/0
//   glNormal3fv                                                  @ 004afd94  body=6, c=33/0
//   glNormalPointer                                              @ 004afd9c  body=6, c=15/0
//   glOrtho                                                      @ 004afda4  body=6, c=6/0
//   glPixelStorei                                                @ 004afbfc  body=6, c=1/0
//   glPixelTransferf                                             @ 004afdac  body=6, c=1/0
//   glPointSize                                                  @ 004afc04  body=6, c=1/0
//   glPolygonMode                                                @ 004afc0c  body=6, c=2/0
//   glPolygonOffset                                              @ 004afc14  body=6, c=1/0
//   glPopAttrib                                                  @ 004afdb4  body=6, c=1/0
//   glPopMatrix                                                  @ 004afdbc  body=6, c=43/0
//   glPushAttrib                                                 @ 004afdc4  body=6, c=1/0
//   glPushMatrix                                                 @ 004afdcc  body=6, c=46/0
//   glRasterPos2f                                                @ 004afdd4  body=6, c=1/0
//   glReadBuffer                                                 @ 004afc1c  body=6, c=1/0
//   glReadPixels                                                 @ 004afc24  body=6, c=5/0
//   glRotated                                                    @ 004afddc  body=6, c=0/0
//   glRotatef                                                    @ 004afde4  body=6, c=2/0
//   glScalef                                                     @ 004afdec  body=6, c=13/0
//   glScissor                                                    @ 004afc2c  body=6, c=1/0
//   glShadeModel                                                 @ 004afdf4  body=6, c=1/0
//   glTexCoord2f                                                 @ 004afdfc  body=6, c=14/0
//   glTexCoord2fv                                                @ 004afe04  body=6, c=5/0
//   glTexCoord3f                                                 @ 004afe0c  body=6, c=0/0
//   glTexCoord3fv                                                @ 004afe14  body=6, c=1/0
//   glTexCoord4f                                                 @ 004afe1c  body=6, c=0/0
//   glTexCoord4fv                                                @ 004afe24  body=6, c=0/0
//   glTexCoordPointer                                            @ 004afe2c  body=6, c=13/0
//   glTexEnvf                                                    @ 004afe34  body=6, c=1/0
//   glTexEnvfv                                                   @ 004afe3c  body=6, c=2/0
//   glTexEnvi                                                    @ 004afe44  body=6, c=6/0
//   glTexGenf                                                    @ 004afe4c  body=6, c=1/0
//   glTexGenfv                                                   @ 004afe54  body=6, c=3/0
//   glTexGeni                                                    @ 004afe5c  body=6, c=5/0
//   glTexGeniv                                                   @ 004afe64  body=6, c=2/0
//   glTexImage2D                                                 @ 004afc34  body=6, c=18/0
//   glTexParameterf                                              @ 004afc3c  body=6, c=4/0
//   glTexParameterfv                                             @ 004afc44  body=6, c=1/0
//   glTexParameteri                                              @ 004afc4c  body=6, c=14/0
//   glTexSubImage2D                                              @ 004afc54  body=6, c=1/0
//   glTranslated                                                 @ 004afe6c  body=6, c=0/0
//   glTranslatef                                                 @ 004afe74  body=6, c=18/0
//   glVertex2f                                                   @ 004afe7c  body=6, c=18/0
//   glVertex2fv                                                  @ 004afe84  body=6, c=1/0
//   glVertex3f                                                   @ 004afe94  body=6, c=22/0
//   glVertex3fv                                                  @ 004afe9c  body=6, c=35/0
//   glVertex4f                                                   @ 004afea4  body=6, c=5/0
//   glVertex4fv                                                  @ 004afeac  body=6, c=4/0
//   glVertexPointer                                              @ 004afeb4  body=6, c=17/0
//   glViewport                                                   @ 004afc5c  body=6, c=13/0
//   gluBeginCurve                                                @ 004aff1c  body=6, c=0/0
//   gluBuild2DMipmaps                                            @ 004aff04  body=6, c=3/0
//   gluDeleteNurbsRenderer                                       @ 004aff14  body=6, c=0/0
//   gluEndCurve                                                  @ 004aff24  body=6, c=0/0
//   gluErrorString                                               @ 004afebc  body=6, c=1/0
//   gluGetString                                                 @ 004afec4  body=6, c=1/0
//   gluLookAt                                                    @ 004afee4  body=6, c=3/0
//   gluNewNurbsRenderer                                          @ 004aff0c  body=6, c=0/0
//   gluNurbsCurve                                                @ 004aff2c  body=6, c=0/0
//   gluNurbsProperty                                             @ 004aff34  body=6, c=0/0
//   gluOrtho2D                                                   @ 004afecc  body=6, c=5/0
//   gluPickMatrix                                                @ 004afedc  body=6, c=1/0
//   gluProject                                                   @ 004afeec  body=6, c=3/0
//   gluScaleImage                                                @ 004afefc  body=6, c=1/0
//   gluUnProject                                                 @ 004afef4  body=6, c=1/0
//   htons                                                        @ 005a2f80  body=6, c=2/0
//   inet_addr                                                    @ 005a2f88  body=6, c=3/0
//   inet_ntoa                                                    @ 005a2f90  body=6, c=2/0
//   ioctlsocket                                                  @ 005a2f98  body=6, c=2/0
//   keybd_event                                                  @ 00408ef4  body=6, c=2/0
//   listen                                                       @ 005a2fa0  body=6, c=1/0
//   lstrcmpA                                                     @ 00408484  body=6, c=0/0
//   lstrcpyA                                                     @ 0040848c  body=6, c=0/0
//   lstrcpynA                                                    @ 004013d8  body=6, c=2/0
//   lstrlenA                                                     @ 004013e0  body=6, c=2/0
//   mmioStringToFOURCCA                                          @ 00512960  body=6, c=0/0
//   mouse_event                                                  @ 00408efc  body=6, c=3/0
//   ntohs                                                        @ 005a2fa8  body=6, c=1/0
//   recv                                                         @ 005a2fb0  body=6, c=1/0
//   select                                                       @ 005a2fb8  body=6, c=0/0
//   send                                                         @ 005a2fc0  body=6, c=2/0
//   setsockopt                                                   @ 005a2fc8  body=6, c=2/0
//   socket                                                       @ 005a2fd0  body=6, c=2/0
//   thunk_FUN_00403064                                           @ 004044b0  body=7, c=6/1
//   thunk_FUN_00403490                                           @ 00422b84  body=5, c=0/0
//   thunk_FUN_00403490                                           @ 00422b84  body=5, c=0/0
//   thunk_FUN_004040c4                                           @ 004040bc  body=5, c=2/0
//   thunk_FUN_004047b0                                           @ 004047ac  body=2, c=33/0
//   thunk_FUN_004058cc                                           @ 00405910  body=5, c=3/0
//   thunk_FUN_004058cc                                           @ 00405910  body=5, c=3/0
//   thunk_FUN_00405b84                                           @ 00405ba8  body=5, c=4/0
//   thunk_FUN_00406270                                           @ 00406b94  body=5, c=1/0
//   thunk_FUN_0047af3d                                           @ 0047af38  body=2, c=2/0
//   thunk_FUN_004839c0                                           @ 004839bc  body=2, c=11/0
//   thunk_FUN_00484a1e                                           @ 00484a18  body=2, c=1/0
//   thunk_FUN_0048ee05                                           @ 0048ee00  body=2, c=2/0
//   thunk_FUN_0052f280                                           @ 0052f26c  body=2, c=1/0
//   thunk_FUN_008d3f0d                                           @ 008d3f08  body=2, c=1/0
//   thunk_FUN_008d3f59                                           @ 008d3f4c  body=2, c=1/0
//   waveOutClose                                                 @ 00512970  body=6, c=0/0
//   waveOutOpen                                                  @ 00512978  body=6, c=1/0
//   waveOutPrepareHeader                                         @ 00512980  body=6, c=1/0
//   waveOutWrite                                                 @ 00512988  body=6, c=1/0
//   wglCreateContext                                             @ 004aff44  body=6, c=2/0
//   wglDeleteContext                                             @ 004aff4c  body=6, c=0/0
//   wglGetCurrentDC                                              @ 004aff54  body=6, c=1/0
//   wglGetProcAddress                                            @ 004aff3c  body=6, c=1/0
//   wglMakeCurrent                                               @ 004aff5c  body=6, c=1/0
//   wglShareLists                                                @ 004aff64  body=6, c=1/0
//   wglUseFontBitmapsA                                           @ 004aff7c  body=6, c=1/0
//   wglUseFontBitmapsW                                           @ 004aff6c  body=6, c=1/0
//   wglUseFontOutlinesA                                          @ 004aff84  body=6, c=1/0
//   wglUseFontOutlinesW                                          @ 004aff74  body=6, c=1/0
//
// =============================================================== //

// --- ActivateKeyboardLayout  @0040879c  body=6  c=2/0 ---
//   callers: FUN_00490aa8, FUN_00490b94


HKL __stdcall ActivateKeyboardLayout(HKL hkl,UINT Flags)

{
  HKL pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040879c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = ActivateKeyboardLayout(hkl,Flags);
  return pHVar1;
}


// --- AddFontResourceA  @004084ac  body=6  c=1/0 ---
//   callers: FUN_005a5788


int __stdcall AddFontResourceA(LPCSTR param_1)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = AddFontResourceA(param_1);
  return iVar1;
}


// --- AdjustWindowRectEx  @004087a4  body=6  c=0/0 ---


BOOL __stdcall AdjustWindowRectEx(LPRECT lpRect,DWORD dwStyle,BOOL bMenu,DWORD dwExStyle)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087a4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = AdjustWindowRectEx(lpRect,dwStyle,bMenu,dwExStyle);
  return BVar1;
}


// --- BeginPaint  @004087b4  body=6  c=3/0 ---
//   callers: FUN_0047ba34, FUN_0048ffd8, FUN_004904b4


HDC __stdcall BeginPaint(HWND hWnd,LPPAINTSTRUCT lpPaint)

{
  HDC pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087b4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = BeginPaint(hWnd,lpPaint);
  return pHVar1;
}


// --- BehaviourClassByName  @004c4254  body=157  c=17/5 ---
//   callees: FUN_004044c4, FUN_00405664, _System_LStrClr, _System_LStrEqu, _TList_GetItem
//   callers: BaseObjectBehaviourCreate, BaseObjectBehaviourCreateWithKey, BaseObjectEffectCreate, BaseObjectEffectCreateWithKey, ... +13 more


/* anonymous-named: Look up TBehaviourClass by name in global registry DAT_00902e70. Iterates
   registry, compares string keys, returns class ref or 0. */

undefined * BehaviourClassByName(char *classname)

{
  bool bVar1;
  undefined *puVar2;
  char *pcVar3;
  int index;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_124;
  undefined1 *puStack_120;
  undefined1 *puStack_11c;
  undefined1 local_10c [256];
  char *local_c;
  undefined *local_8;
  
  puStack_11c = &stack0xfffffffc;
  local_c = (char *)0x0;
  puStack_120 = &LAB_004c42f1;
  uStack_124 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_124;
  local_8 = (undefined *)0x0;
  if ((DAT_00902e70 != (undefined *)0x0) && (iVar4 = *(int *)(DAT_00902e70 + 8), -1 < iVar4 + -1)) {
    index = 0;
    do {
      puVar2 = _TList_GetItem(DAT_00902e70,index);
      FUN_004044c4(puVar2,local_10c);
      FUN_00405664(&local_c,local_10c);
      bVar1 = _System_LStrEqu(local_c,classname);
      if (bVar1) {
        local_8 = _TList_GetItem(DAT_00902e70,index);
        break;
      }
      index = index + 1;
      iVar4 = iVar4 + -1;
    } while (iVar4 != 0);
  }
  *in_FS_OFFSET = uStack_124;
  puStack_11c = &LAB_004c42f8;
  puStack_120 = (undefined1 *)0x4c42f0;
  pcVar3 = _System_LStrClr(&local_c);
  return pcVar3;
}


// --- BehaviourListAdd  @004c4a80  body=46  c=20/2 ---
//   callees: BehaviourListAppendIndex, BehaviourListIndexOf
//   callers: BaseObjectBehaviourCreate, BaseObjectBehaviourCreateWithKey, BaseObjectEffectCreate, BaseObjectEffectCreateWithKey, ... +16 more


/* anonymous-named: Add behaviour to object's list. If not already present (via FUN_004c4b58), calls
   behaviour's vtable[+0x1c] = AddToList method. Else appends index via FUN_004c49a8. */

void BehaviourListAdd(undefined *list,undefined *behaviour)

{
  int iVar1;
  
  iVar1 = BehaviourListIndexOf(list,behaviour);
  if (iVar1 < 0) {
    (**(code **)(behaviour + 0x1c))(behaviour,1,list);
  }
  else {
    BehaviourListAppendIndex(list,iVar1);
  }
  return;
}


// --- BehaviourListAppendIndex  @004c49a8  body=19  c=34/1 ---
//   callees: _TList_GetItem
//   callers: BehaviourListAdd, BehaviourListItemAt, FUN_004c4c94, FUN_004cc900, ... +30 more


/* anonymous-named: Append (list_ptr, index_or_existing) to behaviour list. */

void BehaviourListAppendIndex(int param_1,int param_2)

{
  _TList_GetItem(*(undefined **)(param_1 + 8),param_2);
  return;
}


// --- BehaviourListClear  @004c4b00  body=85  c=12/2 ---
//   callees: _TList_GetItem, _TObject_Free
//   callers: BaseObjectBehaviourClear, BaseObjectEffectClear, BehaviourClear, EffectClear, ... +8 more


/* anonymous-named: Iterate behaviour list, call parent's vtable[+0xc] for each, _TObject_Free each
   behaviour, set count to 0. */

void BehaviourListClear(undefined *self)

{
  undefined *obj;
  undefined *puVar1;
  int iVar2;
  int index;
  
  iVar2 = *(int *)(*(int *)(self + 8) + 8);
  if (-1 < iVar2 + -1) {
    index = 0;
    do {
      obj = _TList_GetItem(*(undefined **)(self + 8),index);
      puVar1 = _TList_GetItem(*(undefined **)(self + 8),index);
      (**(code **)(*(int *)self + 0xc))(self,puVar1);
      *(undefined4 *)(obj + 4) = 0;
      _TObject_Free(obj);
      index = index + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  (**(code **)(**(int **)(self + 8) + 8))();
  *(undefined4 *)(self + 0xc) = 0;
  return;
}


// --- BehaviourListFindByClass  @004c4ba0  body=77  c=9/2 ---
//   callees: _System_IsClass, _TList_GetItem
//   callers: BaseObjectBehaviourCreate, BehaviourCreate, EffectHighlightRemove, GetBaseObjectBehaviourByClassName, ... +5 more


/* anonymous-named: Find first behaviour of given class in object's behaviour list ((obj+8)+8
   collection). Returns behaviour or 0. */

undefined * BehaviourListFindByClass(undefined *obj,undefined *classref)

{
  bool bVar1;
  undefined *puVar2;
  int index;
  int iVar3;
  
  iVar3 = *(int *)(*(int *)(obj + 8) + 8);
  if (-1 < iVar3 + -1) {
    index = 0;
    do {
      puVar2 = _TList_GetItem(*(undefined **)(obj + 8),index);
      bVar1 = _System_IsClass(puVar2,classref);
      if (bVar1) {
        puVar2 = _TList_GetItem(*(undefined **)(obj + 8),index);
        return puVar2;
      }
      index = index + 1;
      iVar3 = iVar3 + -1;
    } while (iVar3 != 0);
  }
  return (undefined *)0x0;
}


// --- BehaviourListIndexOf  @004c4b58  body=69  c=21/2 ---
//   callees: _System_IsClass, _TList_GetItem
//   callers: BehaviourListAdd, FUN_0051497c, FUN_005f1614, FUN_007f866c, ... +17 more


/* anonymous-named: Find index of behaviour in list, or -1 if absent. */

int BehaviourListIndexOf(undefined *list,undefined *behaviour)

{
  bool bVar1;
  undefined *obj;
  int index;
  int iVar2;
  
  iVar2 = *(int *)(*(int *)(list + 8) + 8);
  if (-1 < iVar2 + -1) {
    index = 0;
    do {
      obj = _TList_GetItem(*(undefined **)(list + 8),index);
      bVar1 = _System_IsClass(obj,behaviour);
      if (bVar1) {
        return index;
      }
      index = index + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  return -1;
}


// --- BehaviourListItemAt  @004cc8bc  body=18  c=11/1 ---
//   callees: BehaviourListAppendIndex
//   callers: BaseObjectBehaviourCreateWithKey, BehaviourClearRequested, BehaviourCreateWithKey, FUN_0051497c, ... +7 more


/* anonymous-named: Returns Nth behaviour from a behaviour-list. Index access. */

void BehaviourListItemAt(undefined4 param_1,undefined4 param_2)

{
  BehaviourListAppendIndex(param_1,param_2);
  return;
}


// --- BitBlt  @004084b4  body=6  c=5/0 ---
//   callers: FUN_0043675c, FUN_00436e24, FUN_00447568, FUN_0047eadc, FUN_004904b4


BOOL __stdcall BitBlt(HDC hdc,int x,int y,int cx,int cy,HDC hdcSrc,int x1,int y1,DWORD rop)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084b4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = BitBlt(hdc,x,y,cx,cy,hdcSrc,x1,y1,rop);
  return BVar1;
}


// --- BringWindowToTop  @004087bc  body=6  c=0/0 ---


BOOL __stdcall BringWindowToTop(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087bc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = BringWindowToTop(hWnd);
  return BVar1;
}


// --- CLSIDFromProgID  @00421ba0  body=6  c=1/0 ---
//   callers: FUN_006066c8


HRESULT __stdcall CLSIDFromProgID(LPCOLESTR lpszProgID,LPCLSID lpclsid)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00421ba0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = CLSIDFromProgID(lpszProgID,lpclsid);
  return HVar1;
}


// --- CallNextHookEx  @004087c4  body=6  c=4/0 ---
//   callers: FUN_0045e434, FUN_0045e77c, FUN_0047b008, FUN_008e0a88


LRESULT __stdcall CallNextHookEx(HHOOK hhk,int nCode,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = CallNextHookEx(hhk,nCode,wParam,lParam);
  return LVar1;
}


// --- CallNtPowerInformation  @006079b8  body=6  c=1/0 ---
//   callers: FUN_00607a04


void CallNtPowerInformation(void)

{
                    /* WARNING: Could not recover jumptable at 0x006079b8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  CallNtPowerInformation();
  return;
}


// --- CallWindowProcA  @004087cc  body=6  c=7/0 ---
//   callers: FUN_0043ea14, FUN_0043eb20, FUN_0043ecec, FUN_0043f888, FUN_00469ffc, FUN_004761b4, FUN_0048fe9c


LRESULT __stdcall
CallWindowProcA(WNDPROC lpPrevWndFunc,HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = CallWindowProcA(lpPrevWndFunc,hWnd,Msg,wParam,lParam);
  return LVar1;
}


// --- CallWindowProcA  @004087cc  body=6  c=7/0 ---
//   callers: FUN_0043ea14, FUN_0043eb20, FUN_0043ecec, FUN_0043f888, FUN_00469ffc, FUN_004761b4, FUN_0048fe9c


LRESULT __stdcall
CallWindowProcA(WNDPROC lpPrevWndFunc,HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = CallWindowProcA(lpPrevWndFunc,hWnd,Msg,wParam,lParam);
  return LVar1;
}


// --- CallWindowProcW  @004087dc  body=6  c=1/0 ---
//   callers: FUN_008dd670


LRESULT __stdcall
CallWindowProcW(WNDPROC lpPrevWndFunc,HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087dc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = CallWindowProcW(lpPrevWndFunc,hWnd,Msg,wParam,lParam);
  return LVar1;
}


// --- ChangeDisplaySettingsA  @004087e4  body=6  c=3/0 ---
//   callers: FUN_0057a5a4, FUN_0057a890, FUN_0057a958


LONG __stdcall ChangeDisplaySettingsA(DEVMODEA *lpDevMode,DWORD dwFlags)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087e4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = ChangeDisplaySettingsA(lpDevMode,dwFlags);
  return LVar1;
}


// --- CharLowerA  @004087ac  body=6  c=1/0 ---
//   callers: FUN_0047b1e4


LPSTR __stdcall CharLowerA(LPSTR lpsz)

{
  LPSTR pCVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pCVar1 = CharLowerA(lpsz);
  return pCVar1;
}


// --- CharLowerA  @004087ac  body=6  c=1/0 ---
//   callers: FUN_0047b1e4


LPSTR __stdcall CharLowerA(LPSTR lpsz)

{
  LPSTR pCVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pCVar1 = CharLowerA(lpsz);
  return pCVar1;
}


// --- CharLowerBuffA  @004087f4  body=6  c=2/0 ---
//   callers: FUN_0040be88, FUN_008c0698


DWORD __stdcall CharLowerBuffA(LPSTR lpsz,DWORD cchLength)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004087f4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = CharLowerBuffA(lpsz,cchLength);
  return DVar1;
}


// --- CharNextA  @00401348  body=6  c=2/0 ---
//   callers: FUN_00403144, FUN_00406fac


LPSTR __stdcall CharNextA(LPCSTR lpsz)

{
  LPSTR pCVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401348. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pCVar1 = CharNextA(lpsz);
  return pCVar1;
}


// --- CharNextA  @00401348  body=6  c=2/0 ---
//   callers: FUN_00403144, FUN_00406fac


LPSTR __stdcall CharNextA(LPCSTR lpsz)

{
  LPSTR pCVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401348. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pCVar1 = CharNextA(lpsz);
  return pCVar1;
}


// --- CharToOemA  @00408804  body=6  c=1/0 ---
//   callers: FUN_00410ce8


BOOL __stdcall CharToOemA(LPCSTR pSrc,LPSTR pDst)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408804. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = CharToOemA(pSrc,pDst);
  return BVar1;
}


// --- CharUpperA  @0040880c  body=6  c=0/0 ---


LPSTR __stdcall CharUpperA(LPSTR lpsz)

{
  LPSTR pCVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040880c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pCVar1 = CharUpperA(lpsz);
  return pCVar1;
}


// --- CharUpperBuffA  @00408814  body=6  c=1/0 ---
//   callers: FUN_0040be54


DWORD __stdcall CharUpperBuffA(LPSTR lpsz,DWORD cchLength)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408814. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = CharUpperBuffA(lpsz,cchLength);
  return DVar1;
}


// --- CharUpperBuffA  @00408814  body=6  c=1/0 ---
//   callers: FUN_0040be54


DWORD __stdcall CharUpperBuffA(LPSTR lpsz,DWORD cchLength)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408814. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = CharUpperBuffA(lpsz,cchLength);
  return DVar1;
}


// --- CharUpperBuffW  @00408824  body=6  c=1/0 ---
//   callers: FUN_0040bf64


DWORD __stdcall CharUpperBuffW(LPWSTR lpsz,DWORD cchLength)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408824. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = CharUpperBuffW(lpsz,cchLength);
  return DVar1;
}


// --- CheckMenuItem  @0040882c  body=6  c=1/0 ---
//   callers: FUN_004832d8


DWORD __stdcall CheckMenuItem(HMENU hMenu,UINT uIDCheckItem,UINT uCheck)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040882c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = CheckMenuItem(hMenu,uIDCheckItem,uCheck);
  return DVar1;
}


// --- ChoosePixelFormat  @004084bc  body=6  c=0/0 ---


int __stdcall ChoosePixelFormat(HDC hdc,PIXELFORMATDESCRIPTOR *ppfd)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084bc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = ChoosePixelFormat(hdc,ppfd);
  return iVar1;
}


// --- ClientToScreen  @0040883c  body=6  c=2/0 ---
//   callers: FUN_0047d894, FUN_00493c98


BOOL __stdcall ClientToScreen(HWND hWnd,LPPOINT lpPoint)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040883c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ClientToScreen(hWnd,lpPoint);
  return BVar1;
}


// --- ClipCursor  @00408844  body=6  c=1/0 ---
//   callers: FUN_007179a4


BOOL __stdcall ClipCursor(RECT *lpRect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408844. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ClipCursor(lpRect);
  return BVar1;
}


// --- CloseClipboard  @0040884c  body=6  c=1/0 ---
//   callers: FUN_0044615c


BOOL __stdcall CloseClipboard(void)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040884c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = CloseClipboard();
  return BVar1;
}


// --- CloseHandle  @004012e8  body=6  c=2/0 ---
//   callers: FUN_004035a4, FUN_004035d4


BOOL __stdcall CloseHandle(HANDLE hObject)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004012e8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = CloseHandle(hObject);
  return BVar1;
}


// --- CloseHandle  @004012e8  body=6  c=2/0 ---
//   callers: FUN_004035a4, FUN_004035d4


BOOL __stdcall CloseHandle(HANDLE hObject)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004012e8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = CloseHandle(hObject);
  return BVar1;
}


// --- CoCreateInstance  @00421b88  body=6  c=3/0 ---
//   callers: FUN_00606750, FUN_006068ec, FUN_008d1f24


HRESULT __stdcall
CoCreateInstance(IID *rclsid,LPUNKNOWN pUnkOuter,DWORD dwClsContext,IID *riid,LPVOID *ppv)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00421b88. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = CoCreateInstance(rclsid,pUnkOuter,dwClsContext,riid,ppv);
  return HVar1;
}


// --- CoInitialize  @00421b78  body=6  c=2/0 ---
//   callers: FUN_008d1f24, GetWin32VideoControllerInfo


HRESULT __stdcall CoInitialize(LPVOID pvReserved)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00421b78. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = CoInitialize(pvReserved);
  return HVar1;
}


// --- CoTaskMemAlloc  @00421ba8  body=6  c=0/0 ---


LPVOID __stdcall CoTaskMemAlloc(SIZE_T cb)

{
  LPVOID pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00421ba8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = CoTaskMemAlloc(cb);
  return pvVar1;
}


// --- CoTaskMemFree  @00421bb0  body=6  c=2/0 ---
//   callers: FUN_0060669c, FUN_00606724


void __stdcall CoTaskMemFree(LPVOID pv)

{
                    /* WARNING: Could not recover jumptable at 0x00421bb0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  CoTaskMemFree(pv);
  return;
}


// --- CoUninitialize  @00421b80  body=6  c=3/0 ---
//   callers: FUN_008d1f1c, FUN_008d1f24, GetWin32VideoControllerInfo


void __stdcall CoUninitialize(void)

{
                    /* WARNING: Could not recover jumptable at 0x00421b80. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  CoUninitialize();
  return;
}


// --- CombineRgn  @004084c4  body=6  c=2/0 ---
//   callers: FUN_0045c998, FUN_008d3700


int __stdcall CombineRgn(HRGN hrgnDst,HRGN hrgnSrc1,HRGN hrgnSrc2,int iMode)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = CombineRgn(hrgnDst,hrgnSrc1,hrgnSrc2,iMode);
  return iVar1;
}


// --- CompareStringA  @0040810c  body=6  c=4/0 ---
//   callers: FUN_0040bebc, FUN_0040bef4, FUN_0040bf44, FUN_00411cd8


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


// --- CompareStringA  @0040810c  body=6  c=4/0 ---
//   callers: FUN_0040bebc, FUN_0040bef4, FUN_0040bf44, FUN_00411cd8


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


// --- CompareStringW  @0040811c  body=6  c=2/0 ---
//   callers: FUN_0040c02c, FUN_0040c0b0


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


// --- CopyEnhMetaFileA  @004084cc  body=6  c=3/0 ---
//   callers: FUN_00435e40, FUN_00436118, FUN_0043619c


HENHMETAFILE __stdcall CopyEnhMetaFileA(HENHMETAFILE hEnh,LPCSTR lpFileName)

{
  HENHMETAFILE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CopyEnhMetaFileA(hEnh,lpFileName);
  return pHVar1;
}


// --- CreateBrushIndirect  @004084dc  body=6  c=1/0 ---
//   callers: FUN_0043206c


HBRUSH __stdcall CreateBrushIndirect(LOGBRUSH *plbrush)

{
  HBRUSH pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084dc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateBrushIndirect(plbrush);
  return pHVar1;
}


// --- CreateCaret  @00408854  body=6  c=1/0 ---
//   callers: FUN_008b53d8


BOOL __stdcall CreateCaret(HWND hWnd,HBITMAP hBitmap,int nWidth,int nHeight)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408854. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = CreateCaret(hWnd,hBitmap,nWidth,nHeight);
  return BVar1;
}


// --- CreateCompatibleBitmap  @004084e4  body=6  c=6/0 ---
//   callers: FUN_0043305c, FUN_004331f0, FUN_0043675c, FUN_00437d74, FUN_0047e2b4, FUN_004904b4


HBITMAP __stdcall CreateCompatibleBitmap(HDC hdc,int cx,int cy)

{
  HBITMAP pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084e4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateCompatibleBitmap(hdc,cx,cy);
  return pHVar1;
}


// --- CreateCompatibleDC  @004084ec  body=6  c=14/0 ---
//   callers: FUN_004322a8, FUN_0043305c, FUN_004331f0, FUN_0043373c, ... +10 more


HDC __stdcall CreateCompatibleDC(HDC hdc)

{
  HDC pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084ec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateCompatibleDC(hdc);
  return pHVar1;
}


// --- CreateDIBSection  @004084f4  body=6  c=2/0 ---
//   callers: FUN_0043675c, FUN_00437d74


HBITMAP __stdcall
CreateDIBSection(HDC hdc,BITMAPINFO *lpbmi,UINT usage,void **ppvBits,HANDLE hSection,DWORD offset)

{
  HBITMAP pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084f4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateDIBSection(hdc,lpbmi,usage,ppvBits,hSection,offset);
  return pHVar1;
}


// --- CreateDIBitmap  @004084fc  body=6  c=2/0 ---
//   callers: FUN_00433834, FUN_00437d74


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


// --- CreateDirectoryA  @00408124  body=6  c=1/0 ---
//   callers: FUN_0040d674


BOOL __stdcall CreateDirectoryA(LPCSTR lpPathName,LPSECURITY_ATTRIBUTES lpSecurityAttributes)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408124. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = CreateDirectoryA(lpPathName,lpSecurityAttributes);
  return BVar1;
}


// --- CreateEventA  @0040812c  body=6  c=5/0 ---
//   callers: FUN_00412844, FUN_0042dbb8, FUN_0042e100, FUN_0043c584, FUN_0047b04c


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


// --- CreateFileA  @004012f0  body=6  c=1/0 ---
//   callers: FUN_004035d4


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


// --- CreateFileA  @004012f0  body=6  c=1/0 ---
//   callers: FUN_004035d4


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


// --- CreateFileA  @004012f0  body=6  c=1/0 ---
//   callers: FUN_004035d4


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


// --- CreateFileW  @00408144  body=6  c=1/0 ---
//   callers: FUN_008d3bf0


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


// --- CreateFontIndirectA  @00408504  body=6  c=3/0 ---
//   callers: FUN_00431860, FUN_0044001c, FUN_0047a8ac


HFONT __stdcall CreateFontIndirectA(LOGFONTA *lplf)

{
  HFONT pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408504. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateFontIndirectA(lplf);
  return pHVar1;
}


// --- CreateHalftonePalette  @0040850c  body=6  c=2/0 ---
//   callers: FUN_00437a8c, FUN_004386f4


HPALETTE __stdcall CreateHalftonePalette(HDC hdc)

{
  HPALETTE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040850c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateHalftonePalette(hdc);
  return pHVar1;
}


// --- CreateIcon  @0040885c  body=6  c=0/0 ---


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


// --- CreateIconIndirect  @00408864  body=6  c=1/0 ---
//   callers: FUN_005a62f0


HICON __stdcall CreateIconIndirect(PICONINFO piconinfo)

{
  HICON pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408864. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateIconIndirect(piconinfo);
  return pHVar1;
}


// --- CreateMenu  @0040886c  body=6  c=1/0 ---
//   callers: FUN_00481954


HMENU __stdcall CreateMenu(void)

{
  HMENU pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040886c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateMenu();
  return pHVar1;
}


// --- CreatePalette  @00408514  body=6  c=4/0 ---
//   callers: FUN_0043373c, FUN_00436dc0, FUN_004d3a14, FUN_00577f24


HPALETTE __stdcall CreatePalette(LOGPALETTE *plpal)

{
  HPALETTE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408514. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreatePalette(plpal);
  return pHVar1;
}


// --- CreatePenIndirect  @0040851c  body=6  c=1/0 ---
//   callers: FUN_00431d60


HPEN __stdcall CreatePenIndirect(LOGPEN *plpen)

{
  HPEN pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040851c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreatePenIndirect(plpen);
  return pHVar1;
}


// --- CreatePopupMenu  @00408874  body=6  c=1/0 ---
//   callers: FUN_00481954


HMENU __stdcall CreatePopupMenu(void)

{
  HMENU pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408874. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreatePopupMenu();
  return pHVar1;
}


// --- CreateRectRgn  @00408524  body=6  c=2/0 ---
//   callers: FUN_0045c998, FUN_008d3700


HRGN __stdcall CreateRectRgn(int x1,int y1,int x2,int y2)

{
  HRGN pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408524. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateRectRgn(x1,y1,x2,y2);
  return pHVar1;
}


// --- CreateSolidBrush  @0040852c  body=6  c=1/0 ---
//   callers: FUN_00490130


HBRUSH __stdcall CreateSolidBrush(COLORREF color)

{
  HBRUSH pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040852c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = CreateSolidBrush(color);
  return pHVar1;
}


// --- CreateThread  @00401350  body=6  c=1/0 ---
//   callers: _System_BeginThread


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


// --- CreateThread  @00401350  body=6  c=1/0 ---
//   callers: _System_BeginThread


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


// --- CreateWindowExA  @0040900c  body=6  c=2/0 ---
//   callers: FUN_0040901c, FUN_004090cc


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


// --- CreateWindowExW  @00409014  body=6  c=1/0 ---
//   callers: FUN_00409074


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


// --- DefFrameProcA  @0040887c  body=6  c=0/0 ---


LRESULT __stdcall DefFrameProcA(HWND hWnd,HWND hWndMDIClient,UINT uMsg,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040887c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = DefFrameProcA(hWnd,hWndMDIClient,uMsg,wParam,lParam);
  return LVar1;
}


// --- DefWindowProcA  @0040888c  body=6  c=6/0 ---
//   callers: FUN_004445a4, FUN_0047b9f8, FUN_0047c19c, FUN_0047c24c, FUN_004855c0, FUN_0048fd38


LRESULT __stdcall DefWindowProcA(HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040888c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = DefWindowProcA(hWnd,Msg,wParam,lParam);
  return LVar1;
}


// --- DefWindowProcW  @00408894  body=6  c=1/0 ---
//   callers: FUN_008e0368


LRESULT __stdcall DefWindowProcW(HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408894. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = DefWindowProcW(hWnd,Msg,wParam,lParam);
  return LVar1;
}


// --- DeleteCriticalSection  @004014bc  body=6  c=1/0 ---
//   callers: FUN_00401da4


void __stdcall DeleteCriticalSection(LPCRITICAL_SECTION lpCriticalSection)

{
                    /* WARNING: Could not recover jumptable at 0x004014bc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DeleteCriticalSection(lpCriticalSection);
  return;
}


// --- DeleteCriticalSection  @004014bc  body=6  c=1/0 ---
//   callers: FUN_00401da4


void __stdcall DeleteCriticalSection(LPCRITICAL_SECTION lpCriticalSection)

{
                    /* WARNING: Could not recover jumptable at 0x004014bc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DeleteCriticalSection(lpCriticalSection);
  return;
}


// --- DeleteDC  @00408534  body=6  c=13/0 ---
//   callers: FUN_004322a8, FUN_0043305c, FUN_004331f0, FUN_0043373c, ... +9 more


BOOL __stdcall DeleteDC(HDC hdc)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408534. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DeleteDC(hdc);
  return BVar1;
}


// --- DeleteEnhMetaFile  @0040853c  body=6  c=1/0 ---
//   callers: FUN_00435a1c


BOOL __stdcall DeleteEnhMetaFile(HENHMETAFILE hmf)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040853c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DeleteEnhMetaFile(hmf);
  return BVar1;
}


// --- DeleteFileA  @00408184  body=6  c=1/0 ---
//   callers: FUN_0040cfe0


BOOL __stdcall DeleteFileA(LPCSTR lpFileName)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408184. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DeleteFileA(lpFileName);
  return BVar1;
}


// --- DeleteMenu  @0040889c  body=6  c=3/0 ---
//   callers: FUN_0043d998, FUN_00477f00, FUN_0047b500


BOOL __stdcall DeleteMenu(HMENU hMenu,UINT uPosition,UINT uFlags)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040889c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DeleteMenu(hMenu,uPosition,uFlags);
  return BVar1;
}


// --- DeleteObject  @00408544  body=6  c=16/0 ---
//   callers: FUN_00430a98, FUN_00430e10, FUN_004331f0, FUN_00433834, ... +12 more


BOOL __stdcall DeleteObject(HGDIOBJ ho)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408544. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DeleteObject(ho);
  return BVar1;
}


// --- DescribePixelFormat  @0040854c  body=6  c=1/0 ---
//   callers: FUN_005786c0


int __stdcall DescribePixelFormat(HDC hdc,int iPixelFormat,UINT nBytes,LPPIXELFORMATDESCRIPTOR ppfd)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040854c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = DescribePixelFormat(hdc,iPixelFormat,nBytes,ppfd);
  return iVar1;
}


// --- DestroyCaret  @004088a4  body=6  c=1/0 ---
//   callers: FUN_008b2850


BOOL __stdcall DestroyCaret(void)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088a4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DestroyCaret();
  return BVar1;
}


// --- DestroyCursor  @004088ac  body=6  c=3/0 ---
//   callers: FUN_0047a3bc, FUN_0047a434, FUN_005a62f0


BOOL __stdcall DestroyCursor(HCURSOR hCursor)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DestroyCursor(hCursor);
  return BVar1;
}


// --- DestroyMenu  @004088bc  body=6  c=1/0 ---
//   callers: FUN_00481824


BOOL __stdcall DestroyMenu(HMENU hMenu)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088bc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DestroyMenu(hMenu);
  return BVar1;
}


// --- DestroyWindow  @004088c4  body=6  c=2/0 ---
//   callers: FUN_0042f5d4, FUN_0048f718


BOOL __stdcall DestroyWindow(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DestroyWindow(hWnd);
  return BVar1;
}


// --- Direct3DCreate9  @008d1564  body=6  c=1/0 ---
//   callers: FUN_008d156c


void Direct3DCreate9(void)

{
                    /* WARNING: Could not recover jumptable at 0x008d1564. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  Direct3DCreate9();
  return;
}


// --- DispatchMessageA  @004088cc  body=6  c=2/0 ---
//   callers: FUN_0047c630, FUN_005f9b94


LRESULT __stdcall DispatchMessageA(MSG *lpMsg)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = DispatchMessageA(lpMsg);
  return LVar1;
}


// --- DispatchMessageW  @004088d4  body=6  c=1/0 ---
//   callers: FUN_008e0850


LRESULT __stdcall DispatchMessageW(MSG *lpMsg)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088d4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = DispatchMessageW(lpMsg);
  return LVar1;
}


// --- DragAcceptFiles  @0043dc14  body=6  c=1/0 ---
//   callers: FUN_008b921c


void __stdcall DragAcceptFiles(HWND hWnd,BOOL fAccept)

{
                    /* WARNING: Could not recover jumptable at 0x0043dc14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DragAcceptFiles(hWnd,fAccept);
  return;
}


// --- DragFinish  @0043dc1c  body=6  c=0/0 ---


void __stdcall DragFinish(HDROP hDrop)

{
                    /* WARNING: Could not recover jumptable at 0x0043dc1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DragFinish(hDrop);
  return;
}


// --- DragQueryFileA  @0043dc24  body=6  c=0/0 ---


UINT __stdcall DragQueryFileA(HDROP hDrop,UINT iFile,LPSTR lpszFile,UINT cch)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043dc24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = DragQueryFileA(hDrop,iFile,lpszFile,cch);
  return UVar1;
}


// --- DragQueryPoint  @0043dc2c  body=6  c=0/0 ---


BOOL __stdcall DragQueryPoint(HDROP hDrop,LPPOINT lppt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043dc2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DragQueryPoint(hDrop,lppt);
  return BVar1;
}


// --- DrawEdge  @004088dc  body=6  c=9/0 ---
//   callers: FUN_0043d584, FUN_004482f8, FUN_0045a120, FUN_004819e4, ... +5 more


BOOL __stdcall DrawEdge(HDC hdc,LPRECT qrc,UINT edge,UINT grfFlags)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088dc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DrawEdge(hdc,qrc,edge,grfFlags);
  return BVar1;
}


// --- DrawFocusRect  @004088e4  body=6  c=4/0 ---
//   callers: FUN_0043269c, FUN_0046b3dc, FUN_0046d84c, FUN_005ea914


BOOL __stdcall DrawFocusRect(HDC hDC,RECT *lprc)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088e4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DrawFocusRect(hDC,lprc);
  return BVar1;
}


// --- DrawFrameControl  @004088ec  body=6  c=2/0 ---
//   callers: FUN_004482f8, FUN_004954ec


BOOL __stdcall DrawFrameControl(HDC param_1,LPRECT param_2,UINT param_3,UINT param_4)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088ec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DrawFrameControl(param_1,param_2,param_3,param_4);
  return BVar1;
}


// --- DrawIcon  @004088f4  body=6  c=1/0 ---
//   callers: FUN_0047ba34


BOOL __stdcall DrawIcon(HDC hDC,int X,int Y,HICON hIcon)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004088f4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DrawIcon(hDC,X,Y,hIcon);
  return BVar1;
}


// --- DrawIconEx  @004088fc  body=6  c=0/0 ---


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


// --- DrawMenuBar  @00408904  body=6  c=5/0 ---
//   callers: FUN_00476954, FUN_0048493c, FUN_00484ca0, FUN_004854a8, FUN_008e1874


BOOL __stdcall DrawMenuBar(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408904. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = DrawMenuBar(hWnd);
  return BVar1;
}


// --- DrawTextA  @0040890c  body=6  c=8/0 ---
//   callers: FUN_004404f4, FUN_00447ca4, FUN_00447d84, FUN_00467ba0, FUN_004680cc, FUN_004819e4, FUN_004937f0, FUN_00493bac


int __stdcall DrawTextA(HDC hdc,LPCSTR lpchText,int cchText,LPRECT lprc,UINT format)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040890c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = DrawTextA(hdc,lpchText,cchText,lprc,format);
  return iVar1;
}


// --- DrawTextA  @0040890c  body=6  c=8/0 ---
//   callers: FUN_004404f4, FUN_00447ca4, FUN_00447d84, FUN_00467ba0, FUN_004680cc, FUN_004819e4, FUN_004937f0, FUN_00493bac


int __stdcall DrawTextA(HDC hdc,LPCSTR lpchText,int cchText,LPRECT lprc,UINT format)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040890c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = DrawTextA(hdc,lpchText,cchText,lprc,format);
  return iVar1;
}


// --- DrawTextW  @0040891c  body=6  c=1/0 ---
//   callers: FUN_008d3c88


int __stdcall DrawTextW(HDC hdc,LPCWSTR lpchText,int cchText,LPRECT lprc,UINT format)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040891c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = DrawTextW(hdc,lpchText,cchText,lprc,format);
  return iVar1;
}


// --- EmptyClipboard  @00408924  body=6  c=2/0 ---
//   callers: FUN_00440118, FUN_008ab6d8


BOOL __stdcall EmptyClipboard(void)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408924. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = EmptyClipboard();
  return BVar1;
}


// --- EnableMenuItem  @0040892c  body=6  c=2/0 ---
//   callers: FUN_00477f00, FUN_0048332c


BOOL __stdcall EnableMenuItem(HMENU hMenu,UINT uIDEnableItem,UINT uEnable)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040892c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = EnableMenuItem(hMenu,uIDEnableItem,uEnable);
  return BVar1;
}


// --- EnableScrollBar  @00408934  body=6  c=1/0 ---
//   callers: FUN_008b2024


BOOL __stdcall EnableScrollBar(HWND hWnd,UINT wSBflags,UINT wArrows)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408934. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = EnableScrollBar(hWnd,wSBflags,wArrows);
  return BVar1;
}


// --- EnableWindow  @0040893c  body=6  c=2/0 ---
//   callers: FUN_0047353c, FUN_00491810


BOOL __stdcall EnableWindow(HWND hWnd,BOOL bEnable)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040893c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = EnableWindow(hWnd,bEnable);
  return BVar1;
}


// --- EndPaint  @00408944  body=6  c=3/0 ---
//   callers: FUN_0047ba34, FUN_0048ffd8, FUN_004904b4


BOOL __stdcall EndPaint(HWND hWnd,PAINTSTRUCT *lpPaint)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408944. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = EndPaint(hWnd,lpPaint);
  return BVar1;
}


// --- EnterCriticalSection  @004014ac  body=6  c=6/0 ---
//   callers: FUN_00401ccc, FUN_00401da4, FUN_00402528, FUN_004026d4, FUN_00402ab0, FUN_00402ba0


void __stdcall EnterCriticalSection(LPCRITICAL_SECTION lpCriticalSection)

{
                    /* WARNING: Could not recover jumptable at 0x004014ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  EnterCriticalSection(lpCriticalSection);
  return;
}


// --- EnterCriticalSection  @004014ac  body=6  c=6/0 ---
//   callers: FUN_00401ccc, FUN_00401da4, FUN_00402528, FUN_004026d4, FUN_00402ab0, FUN_00402ba0


void __stdcall EnterCriticalSection(LPCRITICAL_SECTION lpCriticalSection)

{
                    /* WARNING: Could not recover jumptable at 0x004014ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  EnterCriticalSection(lpCriticalSection);
  return;
}


// --- EnumCalendarInfoA  @00408194  body=6  c=1/0 ---
//   callers: FUN_0041086c


BOOL __stdcall
EnumCalendarInfoA(CALINFO_ENUMPROCA lpCalInfoEnumProc,LCID Locale,CALID Calendar,CALTYPE CalType)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408194. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = EnumCalendarInfoA(lpCalInfoEnumProc,Locale,Calendar,CalType);
  return BVar1;
}


// --- EnumClipboardFormats  @0040894c  body=6  c=1/0 ---
//   callers: FUN_0044671c


UINT __stdcall EnumClipboardFormats(UINT format)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040894c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = EnumClipboardFormats(format);
  return UVar1;
}


// --- EnumThreadWindows  @0040895c  body=6  c=5/0 ---
//   callers: FUN_0046ee78, FUN_00473488, FUN_004735f0, FUN_0047366c, FUN_00489480


BOOL __stdcall EnumThreadWindows(DWORD dwThreadId,WNDENUMPROC lpfn,LPARAM lParam)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040895c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = EnumThreadWindows(dwThreadId,lpfn,lParam);
  return BVar1;
}


// --- EnumWindows  @00408964  body=6  c=2/0 ---
//   callers: FUN_0046edb4, FUN_0047b780


BOOL __stdcall EnumWindows(WNDENUMPROC lpEnumFunc,LPARAM lParam)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408964. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = EnumWindows(lpEnumFunc,lParam);
  return BVar1;
}


// --- EqualRect  @0040896c  body=6  c=1/0 ---
//   callers: FUN_0048bef0


BOOL __stdcall EqualRect(RECT *lprc1,RECT *lprc2)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040896c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = EqualRect(lprc1,lprc2);
  return BVar1;
}


// --- ExcludeClipRect  @00408554  body=6  c=6/0 ---
//   callers: FUN_0043d584, FUN_004525e8, FUN_004615f0, FUN_00467ba0, FUN_0048ffd8, FUN_0049317c


int __stdcall ExcludeClipRect(HDC hdc,int left,int top,int right,int bottom)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408554. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = ExcludeClipRect(hdc,left,top,right,bottom);
  return iVar1;
}


// --- ExitProcess  @00401360  body=6  c=1/0 ---
//   callers: FUN_00405264


void __stdcall ExitProcess(UINT uExitCode)

{
                    /* WARNING: Could not recover jumptable at 0x00401360. Too many branches */
                    /* WARNING: Subroutine does not return */
                    /* WARNING: Treating indirect jump as call */
  ExitProcess(uExitCode);
  return;
}


// --- ExitThread  @00401358  body=6  c=1/0 ---
//   callers: FUN_004053f8


void __stdcall ExitThread(DWORD dwExitCode)

{
                    /* WARNING: Could not recover jumptable at 0x00401358. Too many branches */
                    /* WARNING: Subroutine does not return */
                    /* WARNING: Treating indirect jump as call */
  ExitThread(dwExitCode);
  return;
}


// --- ExtCreatePen  @0040855c  body=6  c=1/0 ---
//   callers: FUN_005ea69c


HPEN __stdcall
ExtCreatePen(DWORD iPenStyle,DWORD cWidth,LOGBRUSH *plbrush,DWORD cStyle,DWORD *pstyle)

{
  HPEN pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040855c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = ExtCreatePen(iPenStyle,cWidth,plbrush,cStyle,pstyle);
  return pHVar1;
}


// --- ExtFloodFill  @00408564  body=6  c=1/0 ---
//   callers: FUN_0043270c


BOOL __stdcall ExtFloodFill(HDC hdc,int x,int y,COLORREF color,UINT type)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408564. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ExtFloodFill(hdc,x,y,color,type);
  return BVar1;
}


// --- ExtTextOutA  @0040856c  body=6  c=2/0 ---
//   callers: FUN_00432920, FUN_004329ac


BOOL __stdcall
ExtTextOutA(HDC hdc,int x,int y,UINT options,RECT *lprect,LPCSTR lpString,UINT c,INT *lpDx)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040856c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ExtTextOutA(hdc,x,y,options,lprect,lpString,c,lpDx);
  return BVar1;
}


// --- ExtTextOutW  @00408574  body=6  c=1/0 ---
//   callers: FUN_008d3f9c


BOOL __stdcall
ExtTextOutW(HDC hdc,int x,int y,UINT options,RECT *lprect,LPCWSTR lpString,UINT c,INT *lpDx)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408574. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ExtTextOutW(hdc,x,y,options,lprect,lpString,c,lpDx);
  return BVar1;
}


// --- FileTimeToDosDateTime  @0040819c  body=6  c=2/0 ---
//   callers: FUN_0040ce48, FUN_0040cee4


BOOL __stdcall FileTimeToDosDateTime(FILETIME *lpFileTime,LPWORD lpFatDate,LPWORD lpFatTime)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040819c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = FileTimeToDosDateTime(lpFileTime,lpFatDate,lpFatTime);
  return BVar1;
}


// --- FileTimeToLocalFileTime  @004081a4  body=6  c=2/0 ---
//   callers: FUN_0040ce48, FUN_0040cee4


BOOL __stdcall FileTimeToLocalFileTime(FILETIME *lpFileTime,LPFILETIME lpLocalFileTime)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004081a4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = FileTimeToLocalFileTime(lpFileTime,lpLocalFileTime);
  return BVar1;
}


// --- FillRect  @00408974  body=6  c=6/0 ---
//   callers: FUN_004326d0, FUN_0043675c, FUN_0043d584, FUN_004615f0, FUN_00490778, FUN_0049317c


int __stdcall FillRect(HDC hDC,RECT *lprc,HBRUSH hbr)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408974. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = FillRect(hDC,lprc,hbr);
  return iVar1;
}


// --- FindClose  @00401370  body=6  c=1/0 ---
//   callers: FUN_00406fd8


BOOL __stdcall FindClose(HANDLE hFindFile)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401370. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = FindClose(hFindFile);
  return BVar1;
}


// --- FindClose  @00401370  body=6  c=1/0 ---
//   callers: FUN_00406fd8


BOOL __stdcall FindClose(HANDLE hFindFile)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401370. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = FindClose(hFindFile);
  return BVar1;
}


// --- FindFirstFileA  @00401378  body=6  c=1/0 ---
//   callers: FUN_00406fd8


HANDLE __stdcall FindFirstFileA(LPCSTR lpFileName,LPWIN32_FIND_DATAA lpFindFileData)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401378. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = FindFirstFileA(lpFileName,lpFindFileData);
  return pvVar1;
}


// --- FindFirstFileA  @00401378  body=6  c=1/0 ---
//   callers: FUN_00406fd8


HANDLE __stdcall FindFirstFileA(LPCSTR lpFileName,LPWIN32_FIND_DATAA lpFindFileData)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401378. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = FindFirstFileA(lpFileName,lpFindFileData);
  return pvVar1;
}


// --- FindNextFileA  @004081bc  body=6  c=2/0 ---
//   callers: FUN_0040cee4, FUN_0040cfa0


BOOL __stdcall FindNextFileA(HANDLE hFindFile,LPWIN32_FIND_DATAA lpFindFileData)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004081bc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = FindNextFileA(hFindFile,lpFindFileData);
  return BVar1;
}


// --- FindResourceA  @004081c4  body=6  c=3/0 ---
//   callers: FUN_00424724, FUN_00428838, FUN_008d3d28


HRSRC __stdcall FindResourceA(HMODULE hModule,LPCSTR lpName,LPCSTR lpType)

{
  HRSRC pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004081c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = FindResourceA(hModule,lpName,lpType);
  return pHVar1;
}


// --- FindWindowA  @0040897c  body=6  c=2/0 ---
//   callers: FUN_00409124, FUN_0057b550


HWND __stdcall FindWindowA(LPCSTR lpClassName,LPCSTR lpWindowName)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040897c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = FindWindowA(lpClassName,lpWindowName);
  return pHVar1;
}


// --- FlushInstructionCache  @004081cc  body=6  c=5/0 ---
//   callers: FUN_0041486c, FUN_004149f0, FUN_0051f148, FUN_0051f1a0, FUN_0051f1c0


BOOL __stdcall FlushInstructionCache(HANDLE hProcess,LPCVOID lpBaseAddress,SIZE_T dwSize)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004081cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = FlushInstructionCache(hProcess,lpBaseAddress,dwSize);
  return BVar1;
}


// --- FormatMessageA  @004081d4  body=6  c=2/0 ---
//   callers: FUN_00410598, FUN_00432fa4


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


// --- FormatMessageA  @004081d4  body=6  c=2/0 ---
//   callers: FUN_00410598, FUN_00432fa4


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


// --- FormatMessageW  @004081e4  body=6  c=1/0 ---
//   callers: FUN_008e550c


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


// --- FrameRect  @00408984  body=6  c=2/0 ---
//   callers: FUN_0043275c, FUN_00490130


int __stdcall FrameRect(HDC hDC,RECT *lprc,HBRUSH hbr)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408984. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = FrameRect(hDC,lprc,hbr);
  return iVar1;
}


// --- FreeResource  @0040820c  body=6  c=0/0 ---


BOOL __stdcall FreeResource(HGLOBAL hResData)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040820c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = FreeResource(hResData);
  return BVar1;
}


// --- GameObjectHasBehaviours  @004cc40c  body=11  c=20/0 ---
//   callers: BaseObjectBehaviourClear, BehaviourClear, BehaviourClearRequested, FUN_007c965c, ... +16 more


/* anonymous-named: Bool check: does this TGameObject have any behaviours attached? Used as guard
   before Behaviour iteration. */

bool GameObjectHasBehaviours(int param_1)

{
  return *(int *)(param_1 + 0x90) != 0;
}


// --- GdiFlush  @0040857c  body=6  c=1/0 ---
//   callers: FUN_00437770


BOOL __stdcall GdiFlush(void)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040857c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GdiFlush();
  return BVar1;
}


// --- GetACP  @00408214  body=6  c=3/0 ---
//   callers: FUN_00411e28, FUN_00414b10, FUN_008e4f58


UINT __stdcall GetACP(void)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408214. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetACP();
  return UVar1;
}


// --- GetAIRegionManager  @00705de0  body=18  c=39/1 ---
//   callees: FUN_00710260
//   callers: AIRegionDoClearObjects, AIRegionDoScanObjects, AIRegionDoUpdateObject, AIRegionFromParserStruct, ... +35 more


/* anonymous-named: AIRegion collection. Returns AI manager submanager. Used by AIRegionDo*Objects
   (without handle param) and CreateAIRegion. */

undefined * GetAIRegionManager(void)

{
  int in_EAX;
  undefined *puVar1;
  
  if (*(int *)(in_EAX + 0x4c) != 0) {
    puVar1 = (undefined *)FUN_00710260(*(int *)(in_EAX + 0x4c));
    return puVar1;
  }
  return (undefined *)0x0;
}


// --- GetActiveObject  @00421bc0  body=6  c=0/0 ---


HRESULT __stdcall GetActiveObject(IID *rclsid,void *pvReserved,IUnknown **ppunk)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00421bc0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = GetActiveObject(rclsid,pvReserved,ppunk);
  return HVar1;
}


// --- GetActiveWindow  @0040898c  body=6  c=3/0 ---
//   callers: FUN_0047366c, FUN_00479224, FUN_0047ca14


HWND __stdcall GetActiveWindow(void)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040898c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetActiveWindow();
  return pHVar1;
}


// --- GetAsyncKeyState  @00408994  body=6  c=0/0 ---


SHORT __stdcall GetAsyncKeyState(int vKey)

{
  SHORT SVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408994. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SVar1 = GetAsyncKeyState(vKey);
  return SVar1;
}


// --- GetBitmapBits  @00408584  body=6  c=0/0 ---


LONG __stdcall GetBitmapBits(HBITMAP hbit,LONG cb,LPVOID lpvBits)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408584. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = GetBitmapBits(hbit,cb,lpvBits);
  return LVar1;
}


// --- GetBrushOrgEx  @0040858c  body=6  c=0/0 ---


BOOL __stdcall GetBrushOrgEx(HDC hdc,LPPOINT lppt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040858c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetBrushOrgEx(hdc,lppt);
  return BVar1;
}


// --- GetCPInfo  @0040821c  body=6  c=1/0 ---
//   callers: FUN_00411e9c


BOOL __stdcall GetCPInfo(UINT CodePage,LPCPINFO lpCPInfo)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040821c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetCPInfo(CodePage,lpCPInfo);
  return BVar1;
}


// --- GetCameraInfoManager  @00710270  body=13  c=27/0 ---
//   callers: AddCameraInfo, CameraInfoAssignFromCamera, CameraInfoLoadToCurrentView, CameraInfoLoadWithProperties, ... +23 more


/* anonymous-named: CameraInfo presets collection. Chain accessor on submanager. Used by all
   CameraInfo*/AddCameraInfo/DeleteCameraInfo DWS funcs. */

undefined * GetCameraInfoManager(undefined *submanager)

{
  return *(undefined **)(*(int *)(*(int *)(submanager + 0x58) + 0x34) + 0xbc);
}


// --- GetCameraManager  @00710280  body=18  c=112/1 ---
//   callees: GetCameraInfoManager
//   callers: CameraInfoLoadWithProperties, FUN_00710e88, FUN_007130a0, FUN_00714940, ... +108 more


/* anonymous-named: Live Camera state manager. Chain accessor on submanager. Used by all
   GetCamera*/SetCamera* DWS functions (camera/_misc bucket). */

undefined * GetCameraManager(undefined *submanager)

{
  undefined *puVar1;
  
  puVar1 = GetCameraInfoManager(submanager);
  return *(undefined **)(puVar1 + 0x11c);
}


// --- GetCameraTrackManager  @00705df4  body=18  c=27/1 ---
//   callees: FUN_00710268
//   callers: AddCameraTrack, AddCameraTrackPoint, CameraTrackClear, CameraTrackListClear, ... +23 more


/* anonymous-named: Camera tracks collection. Used by AddCameraTrack and all *CameraTrack* DWS
   functions. */

undefined * GetCameraTrackManager(void)

{
  int in_EAX;
  undefined *puVar1;
  
  if (*(int *)(in_EAX + 0x4c) != 0) {
    puVar1 = (undefined *)FUN_00710268(*(int *)(in_EAX + 0x4c));
    return puVar1;
  }
  return (undefined *)0x0;
}


// --- GetCapture  @0040899c  body=6  c=11/0 ---
//   callers: FUN_00458ef8, FUN_0045ddec, FUN_0045ec7c, FUN_00479224, ... +7 more


HWND __stdcall GetCapture(void)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040899c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetCapture();
  return pHVar1;
}


// --- GetCharABCWidthsA  @00408594  body=6  c=1/0 ---
//   callers: FUN_008aea14


BOOL __stdcall GetCharABCWidthsA(HDC hdc,UINT wFirst,UINT wLast,LPABC lpABC)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408594. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetCharABCWidthsA(hdc,wFirst,wLast,lpABC);
  return BVar1;
}


// --- GetCharWidthA  @0040859c  body=6  c=1/0 ---
//   callers: FUN_008aea14


BOOL __stdcall GetCharWidthA(HDC hdc,UINT iFirst,UINT iLast,LPINT lpBuffer)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040859c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetCharWidthA(hdc,iFirst,iLast,lpBuffer);
  return BVar1;
}


// --- GetClassInfoA  @004089ac  body=6  c=5/0 ---
//   callers: FUN_0042f520, FUN_0047b500, FUN_0048f0dc, FUN_0048f2dc, FUN_00577da8


BOOL __stdcall GetClassInfoA(HINSTANCE hInstance,LPCSTR lpClassName,LPWNDCLASSA lpWndClass)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetClassInfoA(hInstance,lpClassName,lpWndClass);
  return BVar1;
}


// --- GetClassInfoW  @004089b4  body=6  c=2/0 ---
//   callers: FUN_008e38f0, FUN_008e3a88


BOOL __stdcall GetClassInfoW(HINSTANCE hInstance,LPCWSTR lpClassName,LPWNDCLASSW lpWndClass)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089b4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetClassInfoW(hInstance,lpClassName,lpWndClass);
  return BVar1;
}


// --- GetClassNameA  @004089bc  body=6  c=0/0 ---


int __stdcall GetClassNameA(HWND hWnd,LPSTR lpClassName,int nMaxCount)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089bc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetClassNameA(hWnd,lpClassName,nMaxCount);
  return iVar1;
}


// --- GetClassNameW  @004089c4  body=6  c=1/0 ---
//   callers: FUN_008e33dc


int __stdcall GetClassNameW(HWND hWnd,LPWSTR lpClassName,int nMaxCount)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetClassNameW(hWnd,lpClassName,nMaxCount);
  return iVar1;
}


// --- GetClientRect  @004089cc  body=6  c=5/0 ---
//   callers: FUN_0043d584, FUN_0043f564, FUN_004923ec, FUN_0049317c, FUN_005e9960


BOOL __stdcall GetClientRect(HWND hWnd,LPRECT lpRect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetClientRect(hWnd,lpRect);
  return BVar1;
}


// --- GetClipBox  @004085a4  body=6  c=1/0 ---
//   callers: FUN_00432c30


int __stdcall GetClipBox(HDC hdc,LPRECT lprect)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085a4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetClipBox(hdc,lprect);
  return iVar1;
}


// --- GetClipboardData  @004089d4  body=6  c=4/0 ---
//   callers: FUN_00436118, FUN_004462e8, FUN_00446440, FUN_004466c8


HANDLE __stdcall GetClipboardData(UINT uFormat)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089d4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GetClipboardData(uFormat);
  return pvVar1;
}


// --- GetCollectionItemByIndex  @007061c8  body=154  c=254/2 ---
//   callees: GetGUIRoot, _System_IsClass
//   callers: AddGUIListBoxTabProperty, AddNewElementByClassNameParent, AddNewElementContainer, AddNewElementLayer, ... +250 more


/* anonymous-named: Generic collection accessor: takes (root, index), returns item or 0. 270+
   callers across many subsystems where indexed access is needed (GUI elements, group items, etc.).
    */

undefined * GetCollectionItemByIndex(int param_1,undefined *param_2)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_0070625b;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (param_2 == (undefined *)0x0) {
    param_2 = (undefined *)0x0;
  }
  else if (param_2 == (undefined *)0xffffffff) {
    puStack_14 = &stack0xfffffffc;
    puVar2 = GetGUIRoot(*(undefined **)(param_1 + 0x4c));
    param_2 = *(undefined **)(puVar2 + 0x2b0);
  }
  else if (param_2 == (undefined *)0xfffffffe) {
    puStack_14 = &stack0xfffffffc;
    puVar2 = GetGUIRoot(*(undefined **)(param_1 + 0x4c));
    param_2 = *(undefined **)(puVar2 + 0x2b4);
  }
  else if (param_2 == (undefined *)0xfffffffd) {
    puStack_14 = &stack0xfffffffc;
    puVar2 = GetGUIRoot(*(undefined **)(param_1 + 0x4c));
    param_2 = *(undefined **)(puVar2 + 0x2b8);
  }
  else if (param_2 == (undefined *)0xfffffffc) {
    puStack_14 = &stack0xfffffffc;
    param_2 = GetGUIRoot(*(undefined **)(param_1 + 0x4c));
  }
  else {
    bVar1 = _System_IsClass(param_2,(undefined *)&PTR_FUN_00867298);
    if (!bVar1) {
      param_2 = (undefined *)0x0;
    }
  }
  *in_FS_OFFSET = uStack_1c;
  return param_2;
}


// --- GetCommandLineA  @00401388  body=6  c=2/0 ---
//   callers: FUN_004032a8, FUN_00403310


LPSTR __stdcall GetCommandLineA(void)

{
  LPSTR pCVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401388. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pCVar1 = GetCommandLineA();
  return pCVar1;
}


// --- GetComputerNameA  @00408224  body=6  c=1/0 ---
//   callers: FUN_00606788


BOOL __stdcall GetComputerNameA(LPSTR lpBuffer,LPDWORD nSize)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408224. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetComputerNameA(lpBuffer,nSize);
  return BVar1;
}


// --- GetConsoleScreenBufferInfo  @0040822c  body=6  c=1/0 ---
//   callers: ConsoleClear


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


// --- GetCurrentExecutionTarget  @00705d38  body=14  c=309/0 ---
//   callers: DoGameObjectProcLogic0AnimationReachedCav, DoGameObjectProcLogic0AnimationReachedCavArch, DoGameObjectProcLogic0AnimationReachedInf, DoGameObjectProcLogic0AnimationReachedInfArch, ... +305 more


/* anonymous-named: Returns the 'current execution target' object stored in
   DMScriptRoot.+0x50.+0x10. This is the implicit object context for GameObjectMy*, GroupGetMy*,
   PlayerGetMy* DWS functions â set by the engine before invoking a SM-state handler. ~270
   callers. */

undefined * GetCurrentExecutionTarget(undefined *root)

{
  if (*(int *)(root + 0x50) != 0) {
    return *(undefined **)(*(int *)(root + 0x50) + 0x10);
  }
  return (undefined *)0x0;
}


// --- GetCurrentPositionEx  @004085ac  body=6  c=1/0 ---
//   callers: FUN_00432b78


BOOL __stdcall GetCurrentPositionEx(HDC hdc,LPPOINT lppt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetCurrentPositionEx(hdc,lppt);
  return BVar1;
}


// --- GetCurrentProcess  @00408234  body=6  c=6/0 ---
//   callers: FUN_0041486c, FUN_004149f0, FUN_0051f148, FUN_0051f1a0, FUN_0051f1c0, FUN_008921b4


HANDLE __stdcall GetCurrentProcess(void)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408234. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GetCurrentProcess();
  return pvVar1;
}


// --- GetCurrentProcessId  @0040823c  body=6  c=6/0 ---
//   callers: FUN_00488964, FUN_00488998, FUN_00489870, FUN_00497140, FUN_00607d08, FUN_008e42dc


DWORD __stdcall GetCurrentProcessId(void)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040823c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetCurrentProcessId();
  return DVar1;
}


// --- GetCurrentThreadId  @00401440  body=6  c=0/0 ---


DWORD __stdcall GetCurrentThreadId(void)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401440. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetCurrentThreadId();
  return DVar1;
}


// --- GetCurrentThreadId  @00401440  body=6  c=0/0 ---


DWORD __stdcall GetCurrentThreadId(void)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401440. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetCurrentThreadId();
  return DVar1;
}


// --- GetCursor  @004089dc  body=6  c=2/0 ---
//   callers: FUN_0047d610, FUN_00489cec


HCURSOR __stdcall GetCursor(void)

{
  HCURSOR pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089dc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetCursor();
  return pHVar1;
}


// --- GetCursorPos  @004089e4  body=6  c=15/0 ---
//   callers: FUN_00448730, FUN_00458ef8, FUN_0045e708, FUN_0047a7d4, ... +11 more


BOOL __stdcall GetCursorPos(LPPOINT lpPoint)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089e4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetCursorPos(lpPoint);
  return BVar1;
}


// --- GetDC  @004089ec  body=6  c=28/0 ---
//   callers: FUN_0043305c, FUN_0043358c, FUN_004336a4, FUN_00433834, ... +24 more


HDC __stdcall GetDC(HWND hWnd)

{
  HDC pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089ec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetDC(hWnd);
  return pHVar1;
}


// --- GetDCEx  @004089f4  body=6  c=2/0 ---
//   callers: FUN_00444e54, FUN_00496158


HDC __stdcall GetDCEx(HWND hWnd,HRGN hrgnClip,DWORD flags)

{
  HDC pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089f4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetDCEx(hWnd,hrgnClip,flags);
  return pHVar1;
}


// --- GetDCOrgEx  @004085b4  body=6  c=0/0 ---


BOOL __stdcall GetDCOrgEx(HDC hdc,LPPOINT lppt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085b4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetDCOrgEx(hdc,lppt);
  return BVar1;
}


// --- GetDIBColorTable  @004085bc  body=6  c=3/0 ---
//   callers: FUN_0043373c, FUN_0043675c, FUN_00438908


UINT __stdcall GetDIBColorTable(HDC hdc,UINT iStart,UINT cEntries,RGBQUAD *prgbq)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085bc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetDIBColorTable(hdc,iStart,cEntries,prgbq);
  return UVar1;
}


// --- GetDIBits  @004085c4  body=6  c=2/0 ---
//   callers: FUN_00433efc, FUN_0043675c


int __stdcall
GetDIBits(HDC hdc,HBITMAP hbm,UINT start,UINT cLines,LPVOID lpvBits,LPBITMAPINFO lpbmi,UINT usage)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetDIBits(hdc,hbm,start,cLines,lpvBits,lpbmi,usage);
  return iVar1;
}


// --- GetDateFormatA  @0040824c  body=6  c=2/0 ---
//   callers: FUN_0040f1c4, FUN_0040f330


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


// --- GetDesktopWindow  @004089fc  body=6  c=3/0 ---
//   callers: FUN_00488e74, FUN_00489a1c, FUN_00489cec


HWND __stdcall GetDesktopWindow(void)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004089fc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetDesktopWindow();
  return pHVar1;
}


// --- GetDeviceCaps  @004085cc  body=6  c=11/0 ---
//   callers: FUN_0043358c, FUN_004336a4, FUN_00433a8c, FUN_0043675c, ... +7 more


int __stdcall GetDeviceCaps(HDC hdc,int index)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetDeviceCaps(hdc,index);
  return iVar1;
}


// --- GetDiskFreeSpaceA  @00408254  body=6  c=0/0 ---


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


// --- GetDlgItem  @00408a04  body=6  c=1/0 ---
//   callers: FUN_0043f564


HWND __stdcall GetDlgItem(HWND hDlg,int nIDDlgItem)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a04. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetDlgItem(hDlg,nIDDlgItem);
  return pHVar1;
}


// --- GetDoubleClickTime  @00408a0c  body=6  c=0/0 ---


UINT __stdcall GetDoubleClickTime(void)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetDoubleClickTime();
  return UVar1;
}


// --- GetEnhMetaFileBits  @004085d4  body=6  c=1/0 ---
//   callers: FUN_00435f44


UINT __stdcall GetEnhMetaFileBits(HENHMETAFILE hEMF,UINT nSize,LPBYTE lpData)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085d4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetEnhMetaFileBits(hEMF,nSize,lpData);
  return UVar1;
}


// --- GetEnhMetaFileHeader  @004085dc  body=6  c=2/0 ---
//   callers: FUN_00435a1c, FUN_00436118


UINT __stdcall GetEnhMetaFileHeader(HENHMETAFILE hemf,UINT nSize,LPENHMETAHEADER lpEnhMetaHeader)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085dc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetEnhMetaFileHeader(hemf,nSize,lpEnhMetaHeader);
  return UVar1;
}


// --- GetEnhMetaFilePaletteEntries  @004085e4  body=6  c=0/0 ---


UINT __stdcall
GetEnhMetaFilePaletteEntries(HENHMETAFILE hemf,UINT nNumEntries,LPPALETTEENTRY lpPaletteEntries)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085e4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetEnhMetaFilePaletteEntries(hemf,nNumEntries,lpPaletteEntries);
  return UVar1;
}


// --- GetExitCodeThread  @0040825c  body=6  c=1/0 ---
//   callers: FUN_0042e31c


BOOL __stdcall GetExitCodeThread(HANDLE hThread,LPDWORD lpExitCode)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040825c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetExitCodeThread(hThread,lpExitCode);
  return BVar1;
}


// --- GetFileAttributesA  @00408264  body=6  c=2/0 ---
//   callers: FUN_0040cec0, FUN_004496b8


DWORD __stdcall GetFileAttributesA(LPCSTR lpFileName)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408264. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetFileAttributesA(lpFileName);
  return DVar1;
}


// --- GetFileSize  @00401300  body=6  c=1/0 ---
//   callers: FUN_004035d4


DWORD __stdcall GetFileSize(HANDLE hFile,LPDWORD lpFileSizeHigh)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401300. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetFileSize(hFile,lpFileSizeHigh);
  return DVar1;
}


// --- GetFileSize  @00401300  body=6  c=1/0 ---
//   callers: FUN_004035d4


DWORD __stdcall GetFileSize(HANDLE hFile,LPDWORD lpFileSizeHigh)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401300. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetFileSize(hFile,lpFileSizeHigh);
  return DVar1;
}


// --- GetFileType  @004012f8  body=6  c=1/0 ---
//   callers: FUN_004035d4


DWORD __stdcall GetFileType(HANDLE hFile)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004012f8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetFileType(hFile);
  return DVar1;
}


// --- GetFileVersionInfoA  @00408494  body=6  c=2/0 ---
//   callers: FUN_00411674, FUN_00891cf0


BOOL __stdcall GetFileVersionInfoA(LPCSTR lptstrFilename,DWORD dwHandle,DWORD dwLen,LPVOID lpData)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408494. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetFileVersionInfoA(lptstrFilename,dwHandle,dwLen,lpData);
  return BVar1;
}


// --- GetFileVersionInfoSizeA  @0040849c  body=6  c=2/0 ---
//   callers: FUN_00411674, FUN_00891cf0


DWORD __stdcall GetFileVersionInfoSizeA(LPCSTR lptstrFilename,LPDWORD lpdwHandle)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040849c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetFileVersionInfoSizeA(lptstrFilename,lpdwHandle);
  return DVar1;
}


// --- GetFocus  @00408a14  body=6  c=6/0 ---
//   callers: FUN_00452fc8, FUN_004779e4, FUN_0047ba80, FUN_004922dc, FUN_005e5f40, FUN_005ea128


HWND __stdcall GetFocus(void)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetFocus();
  return pHVar1;
}


// --- GetFontLanguageInfo  @004085ec  body=6  c=1/0 ---
//   callers: FUN_008a0848


DWORD __stdcall GetFontLanguageInfo(HDC hdc)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004085ec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetFontLanguageInfo(hdc);
  return DVar1;
}


// --- GetForegroundWindow  @00408a1c  body=6  c=1/0 ---
//   callers: FUN_00490958


HWND __stdcall GetForegroundWindow(void)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetForegroundWindow();
  return pHVar1;
}


// --- GetFullPathNameA  @00408274  body=6  c=1/0 ---
//   callers: FUN_0040d240


DWORD __stdcall
GetFullPathNameA(LPCSTR lpFileName,DWORD nBufferLength,LPSTR lpBuffer,LPSTR *lpFilePart)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408274. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetFullPathNameA(lpFileName,nBufferLength,lpBuffer,lpFilePart);
  return DVar1;
}


// --- GetFullPathNameA  @00408274  body=6  c=1/0 ---
//   callers: FUN_0040d240


DWORD __stdcall
GetFullPathNameA(LPCSTR lpFileName,DWORD nBufferLength,LPSTR lpBuffer,LPSTR *lpFilePart)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408274. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetFullPathNameA(lpFileName,nBufferLength,lpBuffer,lpFilePart);
  return DVar1;
}


// --- GetFullPathNameW  @00408284  body=6  c=1/0 ---
//   callers: FUN_008d3ac0


DWORD __stdcall
GetFullPathNameW(LPCWSTR lpFileName,DWORD nBufferLength,LPWSTR lpBuffer,LPWSTR *lpFilePart)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408284. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetFullPathNameW(lpFileName,nBufferLength,lpBuffer,lpFilePart);
  return DVar1;
}


// --- GetGUIRoot  @00710248  body=13  c=265/0 ---
//   callers: AddNewElementByClassNameParent, AddNewElementLayer, AddNewElementParent, AddNewElementTop, ... +261 more


/* anonymous-named: GUI subsystem root. Chain: submanager.+0x58.+0x34.+0xcc. 270+ callers â
   every GUI* DWS function. Note: takes the submanager (root.+0x4c) as parameter, not the root
   itself. */

undefined * GetGUIRoot(undefined *submanager)

{
  return *(undefined **)(*(int *)(*(int *)(submanager + 0x58) + 0x34) + 0xcc);
}


// --- GetGameObjectBehaviours  @004cc3e4  body=40  c=49/1 ---
//   callees: FUN_004cc7cc
//   callers: BaseObjectBehaviourClear, BaseObjectBehaviourCreate, BaseObjectBehaviourCreateWithKey, BaseObjectBehavioursAssign, ... +45 more


/* anonymous-named: Returns the behaviour-list field from a TGameObject. Used by every Behaviour*
   DWS function as the first step after handle validation. */

undefined4 GetGameObjectBehaviours(int param_1)

{
  undefined4 uVar1;
  
  if (*(int *)(param_1 + 0x90) == 0) {
    uVar1 = FUN_004cc7cc(&PTR_FUN_004c68f8,1,param_1);
    *(undefined4 *)(param_1 + 0x90) = uVar1;
  }
  return *(undefined4 *)(param_1 + 0x90);
}


// --- GetGlyphOutlineA  @004085f4  body=6  c=1/0 ---
//   callers: FUN_005406d8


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


// --- GetGlyphOutlineW  @004085fc  body=6  c=2/0 ---
//   callers: FUN_00540b9c, FUN_00540df0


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


// --- GetIconInfo  @00408a24  body=6  c=2/0 ---
//   callers: FUN_00433fd0, FUN_0047d610


BOOL __stdcall GetIconInfo(HICON hIcon,PICONINFO piconinfo)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetIconInfo(hIcon,piconinfo);
  return BVar1;
}


// --- GetKeyNameTextA  @00408a2c  body=6  c=1/0 ---
//   callers: FUN_00480a54


int __stdcall GetKeyNameTextA(LONG lParam,LPSTR lpString,int cchSize)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetKeyNameTextA(lParam,lpString,cchSize);
  return iVar1;
}


// --- GetKeyNameTextW  @00408a34  body=6  c=1/0 ---
//   callers: FUN_008e0d30


int __stdcall GetKeyNameTextW(LONG lParam,LPWSTR lpString,int cchSize)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetKeyNameTextW(lParam,lpString,cchSize);
  return iVar1;
}


// --- GetKeyState  @00408a3c  body=6  c=7/0 ---
//   callers: FUN_00452fc8, FUN_0047373c, FUN_00473790, FUN_0048965c, FUN_005a2438, FUN_005f9be0, FUN_008b888c


SHORT __stdcall GetKeyState(int nVirtKey)

{
  SHORT SVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SVar1 = GetKeyState(nVirtKey);
  return SVar1;
}


// --- GetKeyboardLayout  @00408a44  body=6  c=4/0 ---
//   callers: FUN_00479fa4, FUN_008e14dc, FUN_008e1874, FUN_008e4fcc


HKL __stdcall GetKeyboardLayout(DWORD idThread)

{
  HKL pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetKeyboardLayout(idThread);
  return pHVar1;
}


// --- GetKeyboardLayoutList  @00408a4c  body=6  c=1/0 ---
//   callers: FUN_0047a510


int __stdcall GetKeyboardLayoutList(int nBuff,HKL *lpList)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetKeyboardLayoutList(nBuff,lpList);
  return iVar1;
}


// --- GetKeyboardState  @00408a54  body=6  c=3/0 ---
//   callers: FUN_0048cdbc, FUN_005a27d0, FUN_005e608c


BOOL __stdcall GetKeyboardState(PBYTE lpKeyState)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetKeyboardState(lpKeyState);
  return BVar1;
}


// --- GetKeyboardType  @004043a8  body=6  c=1/0 ---
//   callers: FUN_004043b0


int __stdcall GetKeyboardType(int nTypeFlag)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004043a8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetKeyboardType(nTypeFlag);
  return iVar1;
}


// --- GetLastActivePopup  @00408a5c  body=6  c=2/0 ---
//   callers: FUN_0047c34c, FUN_00490958


HWND __stdcall GetLastActivePopup(HWND hWnd)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetLastActivePopup(hWnd);
  return pHVar1;
}


// --- GetLastError  @00401390  body=6  c=2/0 ---
//   callers: FUN_004035b4, FUN_004035d4


DWORD __stdcall GetLastError(void)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401390. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetLastError();
  return DVar1;
}


// --- GetLastError  @00401390  body=6  c=2/0 ---
//   callers: FUN_004035b4, FUN_004035d4


DWORD __stdcall GetLastError(void)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401390. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetLastError();
  return DVar1;
}


// --- GetLocalTime  @00408294  body=6  c=4/0 ---
//   callers: FUN_0040efc0, FUN_0040f008, FUN_0040f058, FUN_008916c4


void __stdcall GetLocalTime(LPSYSTEMTIME lpSystemTime)

{
                    /* WARNING: Could not recover jumptable at 0x00408294. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  GetLocalTime(lpSystemTime);
  return;
}


// --- GetLocaleInfoA  @00401398  body=6  c=2/0 ---
//   callers: FUN_004071b0, _GetLocaleInfoLanguageA


int __stdcall GetLocaleInfoA(LCID Locale,LCTYPE LCType,LPSTR lpLCData,int cchData)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401398. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetLocaleInfoA(Locale,LCType,lpLCData,cchData);
  return iVar1;
}


// --- GetLocaleInfoA  @00401398  body=6  c=2/0 ---
//   callers: FUN_004071b0, _GetLocaleInfoLanguageA


int __stdcall GetLocaleInfoA(LCID Locale,LCTYPE LCType,LPSTR lpLCData,int cchData)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401398. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetLocaleInfoA(Locale,LCType,lpLCData,cchData);
  return iVar1;
}


// --- GetMenu  @00408a64  body=6  c=2/0 ---
//   callers: FUN_00476954, FUN_00476a1c


HMENU __stdcall GetMenu(HWND hWnd)

{
  HMENU pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetMenu(hWnd);
  return pHVar1;
}


// --- GetMenuItemCount  @00408a6c  body=6  c=3/0 ---
//   callers: FUN_00481824, FUN_00484d5c, FUN_004851b0


int __stdcall GetMenuItemCount(HMENU hMenu)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetMenuItemCount(hMenu);
  return iVar1;
}


// --- GetMenuItemID  @00408a74  body=6  c=2/0 ---
//   callers: FUN_0048506c, FUN_00485328


UINT __stdcall GetMenuItemID(HMENU hMenu,int nPos)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetMenuItemID(hMenu,nPos);
  return UVar1;
}


// --- GetMenuItemInfoA  @00408a7c  body=6  c=1/0 ---
//   callers: FUN_00484ca0


BOOL __stdcall GetMenuItemInfoA(HMENU hmenu,UINT item,BOOL fByPosition,LPMENUITEMINFOA lpmii)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetMenuItemInfoA(hmenu,item,fByPosition,lpmii);
  return BVar1;
}


// --- GetMenuItemInfoW  @00408a84  body=6  c=2/0 ---
//   callers: FUN_008e1714, FUN_008e17e4


BOOL __stdcall GetMenuItemInfoW(HMENU hmenu,UINT item,BOOL fByPosition,LPMENUITEMINFOW lpmii)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetMenuItemInfoW(hmenu,item,fByPosition,lpmii);
  return BVar1;
}


// --- GetMenuState  @00408a8c  body=6  c=4/0 ---
//   callers: FUN_00481824, FUN_00484d5c, FUN_004851b0, FUN_00485328


UINT __stdcall GetMenuState(HMENU hMenu,UINT uId,UINT uFlags)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a8c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetMenuState(hMenu,uId,uFlags);
  return UVar1;
}


// --- GetMenuStringA  @00408a94  body=6  c=1/0 ---
//   callers: FUN_00485328


int __stdcall GetMenuStringA(HMENU hMenu,UINT uIDItem,LPSTR lpString,int cchMax,UINT flags)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a94. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetMenuStringA(hMenu,uIDItem,lpString,cchMax,flags);
  return iVar1;
}


// --- GetMenuStringW  @00408a9c  body=6  c=1/0 ---
//   callers: FUN_008e1770


int __stdcall GetMenuStringW(HMENU hMenu,UINT uIDItem,LPWSTR lpString,int cchMax,UINT flags)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408a9c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetMenuStringW(hMenu,uIDItem,lpString,cchMax,flags);
  return iVar1;
}


// --- GetMessageTime  @00408aac  body=6  c=0/0 ---


LONG __stdcall GetMessageTime(void)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408aac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = GetMessageTime();
  return LVar1;
}


// --- GetModuleFileNameA  @004013a0  body=6  c=3/0 ---
//   callers: FUN_00403310, FUN_00406f1c, FUN_004071b0


DWORD __stdcall GetModuleFileNameA(HMODULE hModule,LPSTR lpFilename,DWORD nSize)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013a0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetModuleFileNameA(hModule,lpFilename,nSize);
  return DVar1;
}


// --- GetModuleFileNameA  @004013a0  body=6  c=3/0 ---
//   callers: FUN_00403310, FUN_00406f1c, FUN_004071b0


DWORD __stdcall GetModuleFileNameA(HMODULE hModule,LPSTR lpFilename,DWORD nSize)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013a0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetModuleFileNameA(hModule,lpFilename,nSize);
  return DVar1;
}


// --- GetModuleFileNameA  @004013a0  body=6  c=3/0 ---
//   callers: FUN_00403310, FUN_00406f1c, FUN_004071b0


DWORD __stdcall GetModuleFileNameA(HMODULE hModule,LPSTR lpFilename,DWORD nSize)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013a0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetModuleFileNameA(hModule,lpFilename,nSize);
  return DVar1;
}


// --- GetModuleHandleA  @004013a8  body=6  c=1/0 ---
//   callers: FUN_00406fd8


HMODULE __stdcall GetModuleHandleA(LPCSTR lpModuleName)

{
  HMODULE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013a8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetModuleHandleA(lpModuleName);
  return pHVar1;
}


// --- GetModuleHandleA  @004013a8  body=6  c=1/0 ---
//   callers: FUN_00406fd8


HMODULE __stdcall GetModuleHandleA(LPCSTR lpModuleName)

{
  HMODULE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013a8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetModuleHandleA(lpModuleName);
  return pHVar1;
}


// --- GetModuleHandleA  @004013a8  body=6  c=1/0 ---
//   callers: FUN_00406fd8


HMODULE __stdcall GetModuleHandleA(LPCSTR lpModuleName)

{
  HMODULE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013a8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetModuleHandleA(lpModuleName);
  return pHVar1;
}


// --- GetObjectA  @00408604  body=6  c=13/0 ---
//   callers: FUN_004315c4, FUN_0043305c, FUN_004337e0, FUN_00433dac, ... +9 more


int __stdcall GetObjectA(HANDLE h,int c,LPVOID pv)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408604. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetObjectA(h,c,pv);
  return iVar1;
}


// --- GetObjectType  @0040860c  body=6  c=0/0 ---


DWORD __stdcall GetObjectType(HGDIOBJ h)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040860c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetObjectType(h);
  return DVar1;
}


// --- GetPaletteEntries  @00408614  body=6  c=4/0 ---
//   callers: FUN_004336a4, FUN_004337e0, FUN_00436dc0, FUN_004d3abc


UINT __stdcall GetPaletteEntries(HPALETTE hpal,UINT iStart,UINT cEntries,LPPALETTEENTRY pPalEntries)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408614. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetPaletteEntries(hpal,iStart,cEntries,pPalEntries);
  return UVar1;
}


// --- GetParent  @00408abc  body=6  c=7/0 ---
//   callers: FUN_0043f5b8, FUN_0047c4d8, FUN_00488dbc, FUN_004898d0, FUN_0048a384, FUN_005ea128, FUN_008e33dc


HWND __stdcall GetParent(HWND hWnd)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408abc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetParent(hWnd);
  return pHVar1;
}


// --- GetPixel  @0040861c  body=6  c=1/0 ---
//   callers: FUN_00432bbc


COLORREF __stdcall GetPixel(HDC hdc,int x,int y)

{
  COLORREF CVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040861c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  CVar1 = GetPixel(hdc,x,y);
  return CVar1;
}


// --- GetPixelFormat  @00408624  body=6  c=1/0 ---
//   callers: FUN_00577e14


int __stdcall GetPixelFormat(HDC hdc)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408624. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetPixelFormat(hdc);
  return iVar1;
}


// --- GetPropA  @00408ac4  body=6  c=3/0 ---
//   callers: FUN_0043f888, FUN_00488998, FUN_00489870


HANDLE __stdcall GetPropA(HWND hWnd,LPCSTR lpString)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ac4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GetPropA(hWnd,lpString);
  return pvVar1;
}


// --- GetRgnBox  @0040862c  body=6  c=1/0 ---
//   callers: FUN_0045c998


int __stdcall GetRgnBox(HRGN hrgn,LPRECT lprc)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040862c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetRgnBox(hrgn,lprc);
  return iVar1;
}


// --- GetScrollInfo  @00408acc  body=6  c=0/0 ---


BOOL __stdcall GetScrollInfo(HWND hwnd,int nBar,LPSCROLLINFO lpsi)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408acc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetScrollInfo(hwnd,nBar,lpsi);
  return BVar1;
}


// --- GetScrollPos  @00408ad4  body=6  c=2/0 ---
//   callers: FUN_00459c94, FUN_005ece08


int __stdcall GetScrollPos(HWND hWnd,int nBar)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ad4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetScrollPos(hWnd,nBar);
  return iVar1;
}


// --- GetScrollRange  @00408adc  body=6  c=1/0 ---
//   callers: FUN_005ecff8


BOOL __stdcall GetScrollRange(HWND hWnd,int nBar,LPINT lpMinPos,LPINT lpMaxPos)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408adc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetScrollRange(hWnd,nBar,lpMinPos,lpMaxPos);
  return BVar1;
}


// --- GetSoundManager  @00710238  body=13  c=59/0 ---
//   callers: AddObjectToDestroyList, BehaviourClearRequested, ClearGameObjectsUniqId, EffectClearRequested, ... +55 more


/* anonymous-named: Returns *(submanager+0x58+0x34) + 0xb0 â Sound submanager, derived from
   UIRootManager. Used by Snd* and audio DWS functions. */

undefined * GetSoundManager(undefined *submanager)

{
  return *(undefined **)(*(int *)(*(int *)(submanager + 0x58) + 0x34) + 0xb0);
}


// --- GetStartupInfoA  @004013b8  body=6  c=1/0 ---
//   callers: FUN_00401460


void __stdcall GetStartupInfoA(LPSTARTUPINFOA lpStartupInfo)

{
                    /* WARNING: Could not recover jumptable at 0x004013b8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  GetStartupInfoA(lpStartupInfo);
  return;
}


// --- GetStdHandle  @00401308  body=6  c=2/0 ---
//   callers: FUN_004035d4, FUN_004051d8


HANDLE __stdcall GetStdHandle(DWORD nStdHandle)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401308. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GetStdHandle(nStdHandle);
  return pvVar1;
}


// --- GetStdHandle  @00401308  body=6  c=2/0 ---
//   callers: FUN_004035d4, FUN_004051d8


HANDLE __stdcall GetStdHandle(DWORD nStdHandle)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401308. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GetStdHandle(nStdHandle);
  return pvVar1;
}


// --- GetStockObject  @00408634  body=6  c=2/0 ---
//   callers: FUN_0046e138, FUN_0047a8ac


HGDIOBJ __stdcall GetStockObject(int i)

{
  HGDIOBJ pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408634. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GetStockObject(i);
  return pvVar1;
}


// --- GetStringTypeExA  @004082cc  body=6  c=2/0 ---
//   callers: FUN_00411f14, FUN_008b32d0


BOOL __stdcall
GetStringTypeExA(LCID Locale,DWORD dwInfoType,LPCSTR lpSrcStr,int cchSrc,LPWORD lpCharType)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004082cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetStringTypeExA(Locale,dwInfoType,lpSrcStr,cchSrc,lpCharType);
  return BVar1;
}


// --- GetSubMenu  @00408ae4  body=6  c=5/0 ---
//   callers: FUN_0045e434, FUN_0048506c, FUN_004850c8, FUN_00485328, FUN_004855c0


HMENU __stdcall GetSubMenu(HMENU hMenu,int nPos)

{
  HMENU pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ae4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetSubMenu(hMenu,nPos);
  return pHVar1;
}


// --- GetSysColor  @00408aec  body=6  c=2/0 ---
//   callers: FUN_00431368, FUN_00891314


DWORD __stdcall GetSysColor(int nIndex)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408aec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetSysColor(nIndex);
  return DVar1;
}


// --- GetSysColorBrush  @00408af4  body=6  c=1/0 ---
//   callers: FUN_004615f0


HBRUSH __stdcall GetSysColorBrush(int nIndex)

{
  HBRUSH pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408af4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetSysColorBrush(nIndex);
  return pHVar1;
}


// --- GetSystemInfo  @004082d4  body=6  c=1/0 ---
//   callers: FUN_00433534


void __stdcall GetSystemInfo(LPSYSTEM_INFO lpSystemInfo)

{
                    /* WARNING: Could not recover jumptable at 0x004082d4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  GetSystemInfo(lpSystemInfo);
  return;
}


// --- GetSystemMenu  @00408afc  body=6  c=3/0 ---
//   callers: FUN_0043d998, FUN_00477f00, FUN_0047b500


HMENU __stdcall GetSystemMenu(HWND hWnd,BOOL bRevert)

{
  HMENU pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408afc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetSystemMenu(hWnd,bRevert);
  return pHVar1;
}


// --- GetSystemMetrics  @00408b04  body=6  c=9/0 ---
//   callers: FUN_00411f14, FUN_00433a8c, FUN_00453ddc, FUN_0045e8fc, ... +5 more


int __stdcall GetSystemMetrics(int nIndex)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b04. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetSystemMetrics(nIndex);
  return iVar1;
}


// --- GetSystemPaletteEntries  @0040863c  body=6  c=1/0 ---
//   callers: FUN_0043358c


UINT __stdcall GetSystemPaletteEntries(HDC hdc,UINT iStart,UINT cEntries,LPPALETTEENTRY pPalEntries)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040863c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetSystemPaletteEntries(hdc,iStart,cEntries,pPalEntries);
  return UVar1;
}


// --- GetTempPathA  @004082dc  body=6  c=1/0 ---
//   callers: FUN_005b0ac4


DWORD __stdcall GetTempPathA(DWORD nBufferLength,LPSTR lpBuffer)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004082dc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetTempPathA(nBufferLength,lpBuffer);
  return DVar1;
}


// --- GetTextExtentPoint32A  @00408644  body=6  c=3/0 ---
//   callers: FUN_00432a4c, FUN_00467ba0, FUN_0046dfb8


BOOL __stdcall GetTextExtentPoint32A(HDC hdc,LPCSTR lpString,int c,LPSIZE psizl)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408644. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetTextExtentPoint32A(hdc,lpString,c,psizl);
  return BVar1;
}


// --- GetTextExtentPoint32W  @0040864c  body=6  c=1/0 ---
//   callers: FUN_008d4038


BOOL __stdcall GetTextExtentPoint32W(HDC hdc,LPCWSTR lpString,int c,LPSIZE psizl)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040864c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetTextExtentPoint32W(hdc,lpString,c,psizl);
  return BVar1;
}


// --- GetTextExtentPointA  @00408654  body=6  c=1/0 ---
//   callers: FUN_0043fe50


BOOL __stdcall GetTextExtentPointA(HDC hdc,LPCSTR lpString,int c,LPSIZE lpsz)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408654. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetTextExtentPointA(hdc,lpString,c,lpsz);
  return BVar1;
}


// --- GetTextMetricsA  @0040865c  body=6  c=2/0 ---
//   callers: FUN_004391d8, FUN_00468d94


BOOL __stdcall GetTextMetricsA(HDC hdc,LPTEXTMETRICA lptm)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040865c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetTextMetricsA(hdc,lptm);
  return BVar1;
}


// --- GetThreadLocale  @004013c0  body=6  c=1/0 ---
//   callers: FUN_004071b0


LCID __stdcall GetThreadLocale(void)

{
  LCID LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013c0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = GetThreadLocale();
  return LVar1;
}


// --- GetThreadLocale  @004013c0  body=6  c=1/0 ---
//   callers: FUN_004071b0


LCID __stdcall GetThreadLocale(void)

{
  LCID LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013c0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = GetThreadLocale();
  return LVar1;
}


// --- GetThreadPriority  @004082ec  body=6  c=1/0 ---
//   callers: FUN_0042e098


int __stdcall GetThreadPriority(HANDLE hThread)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004082ec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetThreadPriority(hThread);
  return iVar1;
}


// --- GetTickCount  @00401458  body=6  c=1/0 ---
//   callers: FUN_004033b8


DWORD __stdcall GetTickCount(void)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401458. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetTickCount();
  return DVar1;
}


// --- GetTickCount  @00401458  body=6  c=1/0 ---
//   callers: FUN_004033b8


DWORD __stdcall GetTickCount(void)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401458. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetTickCount();
  return DVar1;
}


// --- GetTopWindow  @00408b0c  body=6  c=1/0 ---
//   callers: FUN_00488e74


HWND __stdcall GetTopWindow(HWND hWnd)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetTopWindow(hWnd);
  return pHVar1;
}


// --- GetUIRootManager  @007101f0  body=7  c=188/0 ---
//   callers: AddFOWObjects, AddFOWPlayers, ClearFOWObjects, ClearFOWPlayers, ... +184 more


/* anonymous-named: Returns *(submanager + 0x58) + 0x34. This is the base GUI/UI submanager from
   which GUI root, Sound manager, etc. are reached. ~70 callers. */

undefined * GetUIRootManager(undefined *submanager)

{
  return *(undefined **)(*(int *)(submanager + 0x58) + 0x34);
}


// --- GetVersion  @00401448  body=6  c=0/0 ---


DWORD __stdcall GetVersion(void)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401448. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetVersion();
  return DVar1;
}


// --- GetVersion  @00401448  body=6  c=0/0 ---


DWORD __stdcall GetVersion(void)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401448. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetVersion();
  return DVar1;
}


// --- GetVersionExA  @00408304  body=6  c=1/0 ---
//   callers: FUN_004115e4


BOOL __stdcall GetVersionExA(LPOSVERSIONINFOA lpVersionInformation)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408304. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetVersionExA(lpVersionInformation);
  return BVar1;
}


// --- GetVisualEffectManager  @00705e08  body=62  c=61/1 ---
//   callees: GetUIRootManager
//   callers: GetAirActive, GetAirWeather, GetAirWeatherIntervalTarget, GetAirWeatherRandom, ... +57 more


/* anonymous-named: Visual effects / clouds manager. Used by MakeRandomClouds and similar visual DWS
   functions. */

undefined4 GetVisualEffectManager(int param_1)

{
  undefined *puVar1;
  undefined4 uVar2;
  
  uVar2 = 0;
  if (*(undefined **)(param_1 + 0x4c) != (undefined *)0x0) {
    puVar1 = GetUIRootManager(*(undefined **)(param_1 + 0x4c));
    if (puVar1 != (undefined *)0x0) {
      puVar1 = GetUIRootManager(*(undefined **)(param_1 + 0x4c));
      if (*(int *)(puVar1 + 0xb8) != 0) {
        puVar1 = GetUIRootManager(*(undefined **)(param_1 + 0x4c));
        uVar2 = *(undefined4 *)(puVar1 + 0xb8);
      }
    }
  }
  return uVar2;
}


// --- GetWinMetaFileBits  @00408664  body=6  c=1/0 ---
//   callers: FUN_00435fd0


UINT __stdcall
GetWinMetaFileBits(HENHMETAFILE hemf,UINT cbData16,LPBYTE pData16,INT iMapMode,HDC hdcRef)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408664. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = GetWinMetaFileBits(hemf,cbData16,pData16,iMapMode,hdcRef);
  return UVar1;
}


// --- GetWindow  @00408ab4  body=6  c=1/0 ---
//   callers: FUN_00488e74


HWND __stdcall GetWindow(HWND hWnd,UINT uCmd)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ab4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetWindow(hWnd,uCmd);
  return pHVar1;
}


// --- GetWindow  @00408ab4  body=6  c=1/0 ---
//   callers: FUN_00488e74


HWND __stdcall GetWindow(HWND hWnd,UINT uCmd)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ab4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetWindow(hWnd,uCmd);
  return pHVar1;
}


// --- GetWindowDC  @00408b1c  body=6  c=4/0 ---
//   callers: FUN_004525e8, FUN_004615f0, FUN_004855c0, FUN_0049317c


HDC __stdcall GetWindowDC(HWND hWnd)

{
  HDC pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = GetWindowDC(hWnd);
  return pHVar1;
}


// --- GetWindowLongA  @00408b24  body=6  c=31/0 ---
//   callers: FUN_0042f5d4, FUN_0043ecec, FUN_004571c8, FUN_0045724c, ... +27 more


LONG __stdcall GetWindowLongA(HWND hWnd,int nIndex)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = GetWindowLongA(hWnd,nIndex);
  return LVar1;
}


// --- GetWindowLongW  @00408b2c  body=6  c=2/0 ---
//   callers: FUN_008dd488, FUN_008e31a8


LONG __stdcall GetWindowLongW(HWND hWnd,int nIndex)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = GetWindowLongW(hWnd,nIndex);
  return LVar1;
}


// --- GetWindowOrgEx  @0040866c  body=6  c=3/0 ---
//   callers: FUN_004328f4, FUN_00488c60, FUN_0048a448


BOOL __stdcall GetWindowOrgEx(HDC hdc,LPPOINT lppoint)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040866c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetWindowOrgEx(hdc,lppoint);
  return BVar1;
}


// --- GetWindowPlacement  @00408b34  body=6  c=2/0 ---
//   callers: FUN_00491d10, FUN_00492634


BOOL __stdcall GetWindowPlacement(HWND hWnd,WINDOWPLACEMENT *lpwndpl)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetWindowPlacement(hWnd,lpwndpl);
  return BVar1;
}


// --- GetWindowRect  @00408b3c  body=6  c=14/0 ---
//   callers: FUN_0043d584, FUN_0043e960, FUN_0043f564, FUN_0043fc68, ... +10 more


BOOL __stdcall GetWindowRect(HWND hWnd,LPRECT lpRect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GetWindowRect(hWnd,lpRect);
  return BVar1;
}


// --- GetWindowTextA  @00408b44  body=6  c=1/0 ---
//   callers: FUN_0047c388


int __stdcall GetWindowTextA(HWND hWnd,LPSTR lpString,int nMaxCount)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetWindowTextA(hWnd,lpString,nMaxCount);
  return iVar1;
}


// --- GetWindowTextLengthW  @00408b54  body=6  c=1/0 ---
//   callers: FUN_008e2a68


int __stdcall GetWindowTextLengthW(HWND hWnd)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetWindowTextLengthW(hWnd);
  return iVar1;
}


// --- GetWindowTextW  @00408b4c  body=6  c=1/0 ---
//   callers: FUN_008e2a68


int __stdcall GetWindowTextW(HWND hWnd,LPWSTR lpString,int nMaxCount)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = GetWindowTextW(hWnd,lpString,nMaxCount);
  return iVar1;
}


// --- GetWindowThreadProcessId  @00408b5c  body=6  c=2/0 ---
//   callers: FUN_0046ee78, FUN_0047a7d4


DWORD __stdcall GetWindowThreadProcessId(HWND hWnd,LPDWORD lpdwProcessId)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetWindowThreadProcessId(hWnd,lpdwProcessId);
  return DVar1;
}


// --- GetWindowThreadProcessId  @00408b5c  body=6  c=2/0 ---
//   callers: FUN_0046ee78, FUN_0047a7d4


DWORD __stdcall GetWindowThreadProcessId(HWND hWnd,LPDWORD lpdwProcessId)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = GetWindowThreadProcessId(hWnd,lpdwProcessId);
  return DVar1;
}


// --- GlobalAddAtomA  @0040830c  body=6  c=3/0 ---
//   callers: FUN_00440f00, FUN_00497140, FUN_008e43cc


ATOM __stdcall GlobalAddAtomA(LPCSTR lpString)

{
  ATOM AVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040830c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  AVar1 = GlobalAddAtomA(lpString);
  return AVar1;
}


// --- GlobalAlloc  @00408314  body=6  c=4/0 ---
//   callers: FUN_00408f4c, FUN_00440118, FUN_00446204, FUN_008ab6d8


HGLOBAL __stdcall GlobalAlloc(UINT uFlags,SIZE_T dwBytes)

{
  HGLOBAL pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408314. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GlobalAlloc(uFlags,dwBytes);
  return pvVar1;
}


// --- GlobalDeleteAtom  @0040831c  body=6  c=1/0 ---
//   callers: FUN_004970b8


ATOM __stdcall GlobalDeleteAtom(ATOM nAtom)

{
  ATOM AVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040831c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  AVar1 = GlobalDeleteAtom(nAtom);
  return AVar1;
}


// --- GlobalFindAtomA  @00408324  body=6  c=2/0 ---
//   callers: FUN_00488998, FUN_00489870


ATOM __stdcall GlobalFindAtomA(LPCSTR lpString)

{
  ATOM AVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408324. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  AVar1 = GlobalFindAtomA(lpString);
  return AVar1;
}


// --- GlobalFree  @0040832c  body=6  c=1/0 ---
//   callers: FUN_00408f78


HGLOBAL __stdcall GlobalFree(HGLOBAL hMem)

{
  HGLOBAL pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040832c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GlobalFree(hMem);
  return pvVar1;
}


// --- GlobalHandle  @0040833c  body=6  c=2/0 ---
//   callers: FUN_00408f5c, FUN_00408f78


HGLOBAL __stdcall GlobalHandle(LPCVOID pMem)

{
  HGLOBAL pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040833c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GlobalHandle(pMem);
  return pvVar1;
}


// --- GlobalLock  @00408334  body=6  c=7/0 ---
//   callers: FUN_00408f4c, FUN_00408f5c, FUN_00440118, FUN_00446204, FUN_004462e8, FUN_008ab6d8, FUN_008afbf0


LPVOID __stdcall GlobalLock(HGLOBAL hMem)

{
  LPVOID pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408334. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GlobalLock(hMem);
  return pvVar1;
}


// --- GlobalMemoryStatus  @00408344  body=6  c=1/0 ---
//   callers: FUN_00607b60


void __stdcall GlobalMemoryStatus(LPMEMORYSTATUS lpBuffer)

{
                    /* WARNING: Could not recover jumptable at 0x00408344. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  GlobalMemoryStatus(lpBuffer);
  return;
}


// --- GlobalReAlloc  @0040834c  body=6  c=1/0 ---
//   callers: FUN_00408f5c


HGLOBAL __stdcall GlobalReAlloc(HGLOBAL hMem,SIZE_T dwBytes,UINT uFlags)

{
  HGLOBAL pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040834c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = GlobalReAlloc(hMem,dwBytes,uFlags);
  return pvVar1;
}


// --- GlobalUnlock  @00408354  body=6  c=7/0 ---
//   callers: FUN_00408f5c, FUN_00408f78, FUN_00440118, FUN_00446204, FUN_004462e8, FUN_008ab6d8, FUN_008afbf0


BOOL __stdcall GlobalUnlock(HGLOBAL hMem)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408354. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = GlobalUnlock(hMem);
  return BVar1;
}


// --- HideCaret  @00408b6c  body=6  c=1/0 ---
//   callers: FUN_008ac924


BOOL __stdcall HideCaret(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = HideCaret(hWnd);
  return BVar1;
}


// --- HttpQueryInfoA  @0043dcb4  body=6  c=1/0 ---
//   callers: FUN_0067e180


void HttpQueryInfoA(void)

{
                    /* WARNING: Could not recover jumptable at 0x0043dcb4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HttpQueryInfoA();
  return;
}


// --- ImageList_Add  @0043aa74  body=6  c=2/0 ---
//   callers: FUN_0047e5b0, FUN_0047e67c


int __stdcall ImageList_Add(HIMAGELIST himl,HBITMAP hbmImage,HBITMAP hbmMask)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aa74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = ImageList_Add(himl,hbmImage,hbmMask);
  return iVar1;
}


// --- ImageList_BeginDrag  @0043aac4  body=6  c=1/0 ---
//   callers: FUN_00493dbc


BOOL __stdcall ImageList_BeginDrag(HIMAGELIST himlTrack,int iTrack,int dxHotspot,int dyHotspot)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aac4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_BeginDrag(himlTrack,iTrack,dxHotspot,dyHotspot);
  return BVar1;
}


// --- ImageList_Create  @0043aa5c  body=6  c=2/0 ---
//   callers: FUN_0047e510, FUN_00493cf0


HIMAGELIST __stdcall ImageList_Create(int cx,int cy,UINT flags,int cInitial,int cGrow)

{
  HIMAGELIST p_Var1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aa5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  p_Var1 = ImageList_Create(cx,cy,flags,cInitial,cGrow);
  return p_Var1;
}


// --- ImageList_Destroy  @0043aa64  body=6  c=2/0 ---
//   callers: FUN_0047e4d8, FUN_00493cf0


BOOL __stdcall ImageList_Destroy(HIMAGELIST himl)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aa64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_Destroy(himl);
  return BVar1;
}


// --- ImageList_DragEnter  @0043aad4  body=6  c=1/0 ---
//   callers: FUN_00493ea8


BOOL __stdcall ImageList_DragEnter(HWND hwndLock,int x,int y)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aad4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_DragEnter(hwndLock,x,y);
  return BVar1;
}


// --- ImageList_DragLeave  @0043aadc  body=6  c=1/0 ---
//   callers: FUN_00493f0c


BOOL __stdcall ImageList_DragLeave(HWND hwndLock)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aadc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_DragLeave(hwndLock);
  return BVar1;
}


// --- ImageList_DragMove  @0043aae4  body=6  c=1/0 ---
//   callers: FUN_00493f30


BOOL __stdcall ImageList_DragMove(int x,int y)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aae4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_DragMove(x,y);
  return BVar1;
}


// --- ImageList_DragShowNolock  @0043aaf4  body=6  c=2/0 ---
//   callers: FUN_00493f74, FUN_00493f8c


BOOL __stdcall ImageList_DragShowNolock(BOOL fShow)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aaf4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_DragShowNolock(fShow);
  return BVar1;
}


// --- ImageList_Draw  @0043aaa4  body=6  c=3/0 ---
//   callers: FUN_0045bd0c, FUN_0047e7bc, FUN_0047ed20


BOOL __stdcall ImageList_Draw(HIMAGELIST himl,int i,HDC hdcDst,int x,int y,UINT fStyle)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aaa4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_Draw(himl,i,hdcDst,x,y,fStyle);
  return BVar1;
}


// --- ImageList_DrawEx  @0043aab4  body=6  c=3/0 ---
//   callers: FUN_00447b40, FUN_0047eadc, FUN_008e5bcc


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


// --- ImageList_EndDrag  @0043aacc  body=6  c=1/0 ---
//   callers: FUN_00493fa4


void __stdcall ImageList_EndDrag(void)

{
                    /* WARNING: Could not recover jumptable at 0x0043aacc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  ImageList_EndDrag();
  return;
}


// --- ImageList_GetBkColor  @0043aa8c  body=6  c=1/0 ---
//   callers: FUN_0047eab4


COLORREF __stdcall ImageList_GetBkColor(HIMAGELIST himl)

{
  COLORREF CVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aa8c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  CVar1 = ImageList_GetBkColor(himl);
  return CVar1;
}


// --- ImageList_GetDragImage  @0043aafc  body=6  c=1/0 ---
//   callers: FUN_00493cf0


HIMAGELIST __stdcall ImageList_GetDragImage(POINT *ppt,POINT *pptHotspot)

{
  HIMAGELIST p_Var1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aafc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  p_Var1 = ImageList_GetDragImage(ppt,pptHotspot);
  return p_Var1;
}


// --- ImageList_GetIconSize  @0043ab14  body=6  c=1/0 ---
//   callers: FUN_0047e378


BOOL __stdcall ImageList_GetIconSize(HIMAGELIST himl,int *cx,int *cy)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043ab14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_GetIconSize(himl,cx,cy);
  return BVar1;
}


// --- ImageList_GetImageCount  @0043aa6c  body=6  c=2/0 ---
//   callers: FUN_0047e798, FUN_0047ed20


int __stdcall ImageList_GetImageCount(HIMAGELIST himl)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aa6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = ImageList_GetImageCount(himl);
  return iVar1;
}


// --- ImageList_Read  @0043ab04  body=6  c=1/0 ---
//   callers: FUN_0047f61c


HIMAGELIST __stdcall ImageList_Read(IStream *pstm)

{
  HIMAGELIST p_Var1;
  
                    /* WARNING: Could not recover jumptable at 0x0043ab04. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  p_Var1 = ImageList_Read(pstm);
  return p_Var1;
}


// --- ImageList_Remove  @0043aabc  body=6  c=1/0 ---
//   callers: FUN_0047e9e4


BOOL __stdcall ImageList_Remove(HIMAGELIST himl,int i)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aabc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_Remove(himl,i);
  return BVar1;
}


// --- ImageList_Replace  @0043aaac  body=6  c=1/0 ---
//   callers: FUN_0047e7bc


BOOL __stdcall ImageList_Replace(HIMAGELIST himl,int i,HBITMAP hbmImage,HBITMAP hbmMask)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aaac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_Replace(himl,i,hbmImage,hbmMask);
  return BVar1;
}


// --- ImageList_ReplaceIcon  @0043aa7c  body=6  c=1/0 ---
//   callers: FUN_0043aa94


int __stdcall ImageList_ReplaceIcon(HIMAGELIST himl,int i,HICON hicon)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aa7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = ImageList_ReplaceIcon(himl,i,hicon);
  return iVar1;
}


// --- ImageList_SetBkColor  @0043aa84  body=6  c=1/0 ---
//   callers: FUN_0047ea7c


COLORREF __stdcall ImageList_SetBkColor(HIMAGELIST himl,COLORREF clrBk)

{
  COLORREF CVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aa84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  CVar1 = ImageList_SetBkColor(himl,clrBk);
  return CVar1;
}


// --- ImageList_SetDragCursorImage  @0043aaec  body=6  c=1/0 ---
//   callers: FUN_00493cf0


BOOL __stdcall
ImageList_SetDragCursorImage(HIMAGELIST himlDrag,int iDrag,int dxHotspot,int dyHotspot)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043aaec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_SetDragCursorImage(himlDrag,iDrag,dxHotspot,dyHotspot);
  return BVar1;
}


// --- ImageList_SetIconSize  @0043ab1c  body=6  c=0/0 ---


BOOL __stdcall ImageList_SetIconSize(HIMAGELIST himl,int cx,int cy)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043ab1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_SetIconSize(himl,cx,cy);
  return BVar1;
}


// --- ImageList_Write  @0043ab0c  body=6  c=0/0 ---


BOOL __stdcall ImageList_Write(HIMAGELIST himl,IStream *pstm)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043ab0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImageList_Write(himl,pstm);
  return BVar1;
}


// --- ImmGetCompositionStringA  @0043af78  body=6  c=1/0 ---
//   callers: FUN_008ac94c


LONG __stdcall ImmGetCompositionStringA(HIMC param_1,DWORD param_2,LPVOID lpBuf,DWORD dwBufLen)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043af78. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = ImmGetCompositionStringA(param_1,param_2,lpBuf,dwBufLen);
  return LVar1;
}


// --- ImmGetContext  @0043af68  body=6  c=3/0 ---
//   callers: FUN_008ac94c, FUN_008aca5c, FUN_008b1f08


HIMC __stdcall ImmGetContext(HWND param_1)

{
  HIMC pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043af68. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = ImmGetContext(param_1);
  return pHVar1;
}


// --- ImmReleaseContext  @0043af70  body=6  c=1/0 ---
//   callers: FUN_008aca5c


BOOL __stdcall ImmReleaseContext(HWND param_1,HIMC param_2)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043af70. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImmReleaseContext(param_1,param_2);
  return BVar1;
}


// --- ImmSetCompositionFontA  @0043af80  body=6  c=1/0 ---
//   callers: FUN_008aca5c


BOOL __stdcall ImmSetCompositionFontA(HIMC param_1,LPLOGFONTA lplf)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043af80. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImmSetCompositionFontA(param_1,lplf);
  return BVar1;
}


// --- ImmSetCompositionWindow  @0043af88  body=6  c=1/0 ---
//   callers: FUN_008b1f08


BOOL __stdcall ImmSetCompositionWindow(HIMC param_1,LPCOMPOSITIONFORM lpCompForm)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043af88. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ImmSetCompositionWindow(param_1,lpCompForm);
  return BVar1;
}


// --- InflateRect  @00408b74  body=6  c=8/0 ---
//   callers: FUN_00443a8c, FUN_004482f8, FUN_00453d18, FUN_004615f0, FUN_00490df8, FUN_0049222c, FUN_0049317c, FUN_008ab5b8


BOOL __stdcall InflateRect(LPRECT lprc,int dx,int dy)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = InflateRect(lprc,dx,dy);
  return BVar1;
}


// --- InitCommonControls  @0043a9c0  body=6  c=1/0 ---
//   callers: FUN_00450cd4


void __stdcall InitCommonControls(void)

{
                    /* WARNING: Could not recover jumptable at 0x0043a9c0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  InitCommonControls();
  return;
}


// --- InitializeCriticalSection  @004014a4  body=6  c=1/0 ---
//   callers: FUN_00401ccc


void __stdcall InitializeCriticalSection(LPCRITICAL_SECTION lpCriticalSection)

{
                    /* WARNING: Could not recover jumptable at 0x004014a4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  InitializeCriticalSection(lpCriticalSection);
  return;
}


// --- InitializeCriticalSection  @004014a4  body=6  c=1/0 ---
//   callers: FUN_00401ccc


void __stdcall InitializeCriticalSection(LPCRITICAL_SECTION lpCriticalSection)

{
                    /* WARNING: Could not recover jumptable at 0x004014a4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  InitializeCriticalSection(lpCriticalSection);
  return;
}


// --- InsertMenuA  @00408b7c  body=6  c=1/0 ---
//   callers: FUN_00481444


BOOL __stdcall
InsertMenuA(HMENU hMenu,UINT uPosition,UINT uFlags,UINT_PTR uIDNewItem,LPCSTR lpNewItem)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = InsertMenuA(hMenu,uPosition,uFlags,uIDNewItem,lpNewItem);
  return BVar1;
}


// --- InsertMenuItemA  @00408b84  body=6  c=1/0 ---
//   callers: FUN_00481444


BOOL __stdcall InsertMenuItemA(HMENU hmenu,UINT item,BOOL fByPosition,LPCMENUITEMINFOA lpmi)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = InsertMenuItemA(hmenu,item,fByPosition,lpmi);
  return BVar1;
}


// --- InterlockedDecrement  @00401438  body=6  c=1/0 ---
//   callers: FUN_00407704


LONG __stdcall InterlockedDecrement(LONG *lpAddend)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401438. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = InterlockedDecrement(lpAddend);
  return LVar1;
}


// --- InterlockedDecrement  @00401438  body=6  c=1/0 ---
//   callers: FUN_00407704


LONG __stdcall InterlockedDecrement(LONG *lpAddend)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401438. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = InterlockedDecrement(lpAddend);
  return LVar1;
}


// --- InterlockedExchange  @004081fc  body=6  c=2/0 ---
//   callers: FUN_0042dc50, FUN_005add2c


LONG __stdcall InterlockedExchange(LONG *Target,LONG Value)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004081fc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = InterlockedExchange(Target,Value);
  return LVar1;
}


// --- InterlockedIncrement  @00401430  body=6  c=0/0 ---


LONG __stdcall InterlockedIncrement(LONG *lpAddend)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401430. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = InterlockedIncrement(lpAddend);
  return LVar1;
}


// --- InterlockedIncrement  @00401430  body=6  c=0/0 ---


LONG __stdcall InterlockedIncrement(LONG *lpAddend)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401430. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = InterlockedIncrement(lpAddend);
  return LVar1;
}


// --- InternetCloseHandle  @0043dcbc  body=6  c=1/0 ---
//   callers: FUN_0067e180


void InternetCloseHandle(void)

{
                    /* WARNING: Could not recover jumptable at 0x0043dcbc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  InternetCloseHandle();
  return;
}


// --- InternetOpenA  @0043dcc4  body=6  c=1/0 ---
//   callers: FUN_0067e180


void InternetOpenA(void)

{
                    /* WARNING: Could not recover jumptable at 0x0043dcc4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  InternetOpenA();
  return;
}


// --- InternetOpenUrlA  @0043dccc  body=6  c=1/0 ---
//   callers: FUN_0067e180


void InternetOpenUrlA(void)

{
                    /* WARNING: Could not recover jumptable at 0x0043dccc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  InternetOpenUrlA();
  return;
}


// --- InternetReadFile  @0043dcd4  body=6  c=1/0 ---
//   callers: FUN_0067e180


void InternetReadFile(void)

{
                    /* WARNING: Could not recover jumptable at 0x0043dcd4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  InternetReadFile();
  return;
}


// --- InternetSetOptionA  @0043dcdc  body=6  c=1/0 ---
//   callers: FUN_0067e180


void InternetSetOptionA(void)

{
                    /* WARNING: Could not recover jumptable at 0x0043dcdc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  InternetSetOptionA();
  return;
}


// --- IntersectClipRect  @00408674  body=6  c=5/0 ---
//   callers: FUN_0043d584, FUN_0048be48, FUN_00490130, FUN_00490360, FUN_0049317c


int __stdcall IntersectClipRect(HDC hdc,int left,int top,int right,int bottom)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408674. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = IntersectClipRect(hdc,left,top,right,bottom);
  return iVar1;
}


// --- IntersectRect  @00408b8c  body=6  c=4/0 ---
//   callers: FUN_00489480, FUN_0048bef0, FUN_005a730c, FUN_005e8f58


BOOL __stdcall IntersectRect(LPRECT lprcDst,RECT *lprcSrc1,RECT *lprcSrc2)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b8c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IntersectRect(lprcDst,lprcSrc1,lprcSrc2);
  return BVar1;
}


// --- InvalidateRect  @00408b94  body=6  c=10/0 ---
//   callers: FUN_00457174, FUN_00459c94, FUN_00469c34, FUN_0048bf7c, ... +6 more


BOOL __stdcall InvalidateRect(HWND hWnd,RECT *lpRect,BOOL bErase)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b94. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = InvalidateRect(hWnd,lpRect,bErase);
  return BVar1;
}


// --- IsCharAlphaA  @00408b9c  body=6  c=1/0 ---
//   callers: FUN_005e6fe4


BOOL __stdcall IsCharAlphaA(CHAR ch)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408b9c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsCharAlphaA(ch);
  return BVar1;
}


// --- IsCharAlphaNumericA  @00408ba4  body=6  c=2/0 ---
//   callers: FUN_005e6fe4, FUN_008c06c4


BOOL __stdcall IsCharAlphaNumericA(CHAR ch)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ba4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsCharAlphaNumericA(ch);
  return BVar1;
}


// --- IsChild  @00408bac  body=6  c=3/0 ---
//   callers: FUN_00452fc8, FUN_0047d330, FUN_00489618


BOOL __stdcall IsChild(HWND hWndParent,HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsChild(hWndParent,hWnd);
  return BVar1;
}


// --- IsClipboardFormatAvailable  @00408bb4  body=6  c=1/0 ---
//   callers: FUN_0044679c


BOOL __stdcall IsClipboardFormatAvailable(UINT format)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bb4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsClipboardFormatAvailable(format);
  return BVar1;
}


// --- IsCurrentExecutionTargetGameObject  @00705d48  body=33  c=298/2 ---
//   callees: GetCurrentExecutionTarget, _System_IsClass
//   callers: DoGameObjectProcLogic0AnimationReachedCav, DoGameObjectProcLogic0AnimationReachedCavArch, DoGameObjectProcLogic0AnimationReachedInf, DoGameObjectProcLogic0AnimationReachedInfArch, ... +294 more


/* anonymous-named: Bool guard: returns true if GetCurrentExecutionTarget() returns a valid
   TGameObject pointer (uses _System_IsClass). Used at the top of every GameObjectMy* function as
   'do we have a valid context'. */

bool IsCurrentExecutionTargetGameObject(undefined *root)

{
  bool bVar1;
  undefined *obj;
  
  obj = GetCurrentExecutionTarget(root);
  bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_007c31ac);
  if (bVar1) {
    return true;
  }
  return false;
}


// --- IsCurrentExecutionTargetPlayer  @00705d90  body=33  c=2/2 ---
//   callees: GetCurrentExecutionTarget, _System_IsClass
//   callers: GetCurrentPlayerName, GetPlayerCurrentPlHandle


/* anonymous-named: Bool guard: true if GetCurrentExecutionTarget(root) is a TPlayer (uses
   _System_IsClass). Mirror of IsCurrentExecutionTargetGameObject for player context. */

undefined4 IsCurrentExecutionTargetPlayer(undefined *param_1)

{
  bool bVar1;
  undefined *obj;
  
  obj = GetCurrentExecutionTarget(param_1);
  bVar1 = _System_IsClass(obj,&DAT_007899cc);
  if (bVar1) {
    return 1;
  }
  return 0;
}


// --- IsDialogMessageA  @00408bbc  body=6  c=1/0 ---
//   callers: FUN_0047c464


BOOL __stdcall IsDialogMessageA(HWND hDlg,LPMSG lpMsg)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bbc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsDialogMessageA(hDlg,lpMsg);
  return BVar1;
}


// --- IsDialogMessageA  @00408bbc  body=6  c=1/0 ---
//   callers: FUN_0047c464


BOOL __stdcall IsDialogMessageA(HWND hDlg,LPMSG lpMsg)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bbc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsDialogMessageA(hDlg,lpMsg);
  return BVar1;
}


// --- IsDialogMessageW  @00408bcc  body=6  c=1/0 ---
//   callers: FUN_008e05e4


BOOL __stdcall IsDialogMessageW(HWND hDlg,LPMSG lpMsg)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bcc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsDialogMessageW(hDlg,lpMsg);
  return BVar1;
}


// --- IsIconic  @00408bd4  body=6  c=7/0 ---
//   callers: FUN_00478030, FUN_0047ba80, FUN_0047c19c, FUN_0047c24c, FUN_0049145c, FUN_00491d10, FUN_00492634


BOOL __stdcall IsIconic(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bd4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsIconic(hWnd);
  return BVar1;
}


// --- IsRectEmpty  @00408bdc  body=6  c=2/0 ---
//   callers: FUN_004929dc, FUN_005e9a4c


BOOL __stdcall IsRectEmpty(RECT *lprc)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bdc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsRectEmpty(lprc);
  return BVar1;
}


// --- IsWindow  @00408be4  body=6  c=4/0 ---
//   callers: FUN_0047353c, FUN_00577c40, FUN_00577cd4, FUN_005ea128


BOOL __stdcall IsWindow(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408be4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsWindow(hWnd);
  return BVar1;
}


// --- IsWindowEnabled  @00408bec  body=6  c=7/0 ---
//   callers: FUN_0047358c, FUN_0047ba80, FUN_0047c19c, FUN_0047c24c, FUN_0047c34c, FUN_0047c5c4, FUN_0047cfa4


BOOL __stdcall IsWindowEnabled(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsWindowEnabled(hWnd);
  return BVar1;
}


// --- IsWindowUnicode  @00408bf4  body=6  c=12/0 ---
//   callers: FUN_008dd0d0, FUN_008dd3f8, FUN_008dd670, FUN_008dd72c, ... +8 more


BOOL __stdcall IsWindowUnicode(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bf4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsWindowUnicode(hWnd);
  return BVar1;
}


// --- IsWindowVisible  @00408bfc  body=6  c=12/0 ---
//   callers: FUN_0047358c, FUN_0047ba80, FUN_0047c34c, FUN_0047cfa4, ... +8 more


BOOL __stdcall IsWindowVisible(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408bfc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = IsWindowVisible(hWnd);
  return BVar1;
}


// --- KillTimer  @00408c0c  body=6  c=4/0 ---
//   callers: FUN_00444618, FUN_0047d424, FUN_005edee8, FUN_005eed10


BOOL __stdcall KillTimer(HWND hWnd,UINT_PTR uIDEvent)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = KillTimer(hWnd,uIDEvent);
  return BVar1;
}


// --- LeaveCriticalSection  @004014b4  body=6  c=6/0 ---
//   callers: FUN_00401ccc, FUN_00401da4, FUN_00402528, FUN_004026d4, FUN_00402ab0, FUN_00402ba0


void __stdcall LeaveCriticalSection(LPCRITICAL_SECTION lpCriticalSection)

{
                    /* WARNING: Could not recover jumptable at 0x004014b4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LeaveCriticalSection(lpCriticalSection);
  return;
}


// --- LeaveCriticalSection  @004014b4  body=6  c=6/0 ---
//   callers: FUN_00401ccc, FUN_00401da4, FUN_00402528, FUN_004026d4, FUN_00402ab0, FUN_00402ba0


void __stdcall LeaveCriticalSection(LPCRITICAL_SECTION lpCriticalSection)

{
                    /* WARNING: Could not recover jumptable at 0x004014b4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LeaveCriticalSection(lpCriticalSection);
  return;
}


// --- LineTo  @0040867c  body=6  c=1/0 ---
//   callers: FUN_00432798


BOOL __stdcall LineTo(HDC hdc,int x,int y)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040867c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = LineTo(hdc,x,y);
  return BVar1;
}


// --- LoadBitmapA  @00408c14  body=6  c=2/0 ---
//   callers: FUN_00481c34, FUN_0048255c


HBITMAP __stdcall LoadBitmapA(HINSTANCE hInstance,LPCSTR lpBitmapName)

{
  HBITMAP pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = LoadBitmapA(hInstance,lpBitmapName);
  return pHVar1;
}


// --- LoadCursorA  @00408c1c  body=6  c=4/0 ---
//   callers: FUN_0047a360, FUN_0047a3bc, FUN_0047a864, FUN_0048f1b0


HCURSOR __stdcall LoadCursorA(HINSTANCE hInstance,LPCSTR lpCursorName)

{
  HCURSOR pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = LoadCursorA(hInstance,lpCursorName);
  return pHVar1;
}


// --- LoadCursorFromFileA  @00408c24  body=6  c=1/0 ---
//   callers: FUN_005a62f0


HCURSOR __stdcall LoadCursorFromFileA(LPCSTR lpFileName)

{
  HCURSOR pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = LoadCursorFromFileA(lpFileName);
  return pHVar1;
}


// --- LoadIconA  @00408c2c  body=6  c=3/0 ---
//   callers: FUN_004404f4, FUN_0047b1e4, FUN_0047c180


HICON __stdcall LoadIconA(HINSTANCE hInstance,LPCSTR lpIconName)

{
  HICON pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = LoadIconA(hInstance,lpIconName);
  return pHVar1;
}


// --- LoadKeyboardLayoutA  @00408c34  body=6  c=1/0 ---
//   callers: FUN_004916d8


HKL __stdcall LoadKeyboardLayoutA(LPCSTR pwszKLID,UINT Flags)

{
  HKL pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = LoadKeyboardLayoutA(pwszKLID,Flags);
  return pHVar1;
}


// --- LoadLibraryA  @0040836c  body=6  c=19/0 ---
//   callers: FUN_00412c38, FUN_0043c90c, FUN_00496d44, FUN_004af0a4, ... +15 more


HMODULE __stdcall LoadLibraryA(LPCSTR lpLibFileName)

{
  HMODULE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040836c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = LoadLibraryA(lpLibFileName);
  return pHVar1;
}


// --- LoadLibraryExA  @004013c8  body=6  c=1/0 ---
//   callers: FUN_004071b0


HMODULE __stdcall LoadLibraryExA(LPCSTR lpLibFileName,HANDLE hFile,DWORD dwFlags)

{
  HMODULE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013c8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = LoadLibraryExA(lpLibFileName,hFile,dwFlags);
  return pHVar1;
}


// --- LoadResource  @00408374  body=6  c=2/0 ---
//   callers: FUN_00428838, FUN_008d3d28


HGLOBAL __stdcall LoadResource(HMODULE hModule,HRSRC hResInfo)

{
  HGLOBAL pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408374. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = LoadResource(hModule,hResInfo);
  return pvVar1;
}


// --- LoadStringA  @004013d0  body=6  c=1/0 ---
//   callers: _LoadStringResourceA


int __stdcall LoadStringA(HINSTANCE hInstance,UINT uID,LPSTR lpBuffer,int cchBufferMax)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013d0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = LoadStringA(hInstance,uID,lpBuffer,cchBufferMax);
  return iVar1;
}


// --- LoadStringA  @004013d0  body=6  c=1/0 ---
//   callers: _LoadStringResourceA


int __stdcall LoadStringA(HINSTANCE hInstance,UINT uID,LPSTR lpBuffer,int cchBufferMax)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013d0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = LoadStringA(hInstance,uID,lpBuffer,cchBufferMax);
  return iVar1;
}


// --- LoadStringW  @00408c44  body=6  c=1/0 ---
//   callers: FUN_008d3dd8


int __stdcall LoadStringW(HINSTANCE hInstance,UINT uID,LPWSTR lpBuffer,int cchBufferMax)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = LoadStringW(hInstance,uID,lpBuffer,cchBufferMax);
  return iVar1;
}


// --- LocalAlloc  @00401484  body=6  c=2/0 ---
//   callers: FUN_004014c4, FUN_00401ccc


HLOCAL __stdcall LocalAlloc(UINT uFlags,SIZE_T uBytes)

{
  HLOCAL pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401484. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = LocalAlloc(uFlags,uBytes);
  return pvVar1;
}


// --- LocalAlloc  @00401484  body=6  c=2/0 ---
//   callers: FUN_004014c4, FUN_00401ccc


HLOCAL __stdcall LocalAlloc(UINT uFlags,SIZE_T uBytes)

{
  HLOCAL pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401484. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = LocalAlloc(uFlags,uBytes);
  return pvVar1;
}


// --- LocalFree  @0040148c  body=6  c=1/0 ---
//   callers: FUN_00401da4


HLOCAL __stdcall LocalFree(HLOCAL hMem)

{
  HLOCAL pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040148c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = LocalFree(hMem);
  return pvVar1;
}


// --- LockResource  @0040837c  body=6  c=2/0 ---
//   callers: FUN_00428838, FUN_008d3d28


LPVOID __stdcall LockResource(HGLOBAL hResData)

{
  LPVOID pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040837c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = LockResource(hResData);
  return pvVar1;
}


// --- MapVirtualKeyA  @00408c4c  body=6  c=5/0 ---
//   callers: EditorExecuteShortCut, FUN_00480a54, FUN_005a2204, FUN_005f9be0, FUN_005f9cc0


UINT __stdcall MapVirtualKeyA(UINT uCode,UINT uMapType)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = MapVirtualKeyA(uCode,uMapType);
  return UVar1;
}


// --- MapVirtualKeyW  @00408c54  body=6  c=2/0 ---
//   callers: FUN_008e0d30, FUN_008e0d84


UINT __stdcall MapVirtualKeyW(UINT uCode,UINT uMapType)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = MapVirtualKeyW(uCode,uMapType);
  return UVar1;
}


// --- MapWindowPoints  @00408c5c  body=6  c=7/0 ---
//   callers: FUN_0043d584, FUN_0043f564, FUN_00469ffc, FUN_0048c83c, FUN_00490fb8, FUN_0049317c, FUN_005e9960


int __stdcall MapWindowPoints(HWND hWndFrom,HWND hWndTo,LPPOINT lpPoints,UINT cPoints)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = MapWindowPoints(hWndFrom,hWndTo,lpPoints,cPoints);
  return iVar1;
}


// --- MaskBlt  @00408684  body=6  c=1/0 ---
//   callers: FUN_004331f0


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


// --- MessageBeep  @00408c64  body=6  c=1/0 ---
//   callers: FUN_005e6e50


BOOL __stdcall MessageBeep(UINT uType)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = MessageBeep(uType);
  return BVar1;
}


// --- MessageBoxA  @00401368  body=6  c=1/0 ---
//   callers: FUN_004051d8


int __stdcall MessageBoxA(HWND hWnd,LPCSTR lpText,LPCSTR lpCaption,UINT uType)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401368. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = MessageBoxA(hWnd,lpText,lpCaption,uType);
  return iVar1;
}


// --- MessageBoxA  @00401368  body=6  c=1/0 ---
//   callers: FUN_004051d8


int __stdcall MessageBoxA(HWND hWnd,LPCSTR lpText,LPCSTR lpCaption,UINT uType)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401368. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = MessageBoxA(hWnd,lpText,lpCaption,uType);
  return iVar1;
}


// --- MessageBoxA  @00401368  body=6  c=1/0 ---
//   callers: FUN_004051d8


int __stdcall MessageBoxA(HWND hWnd,LPCSTR lpText,LPCSTR lpCaption,UINT uType)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401368. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = MessageBoxA(hWnd,lpText,lpCaption,uType);
  return iVar1;
}


// --- MoveFileA  @00408384  body=6  c=1/0 ---
//   callers: FUN_0040cff8


BOOL __stdcall MoveFileA(LPCSTR lpExistingFileName,LPCSTR lpNewFileName)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408384. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = MoveFileA(lpExistingFileName,lpNewFileName);
  return BVar1;
}


// --- MoveFileExA  @0040838c  body=6  c=1/0 ---
//   callers: MoveFileStream


BOOL __stdcall MoveFileExA(LPCSTR lpExistingFileName,LPCSTR lpNewFileName,DWORD dwFlags)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040838c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = MoveFileExA(lpExistingFileName,lpNewFileName,dwFlags);
  return BVar1;
}


// --- MoveToEx  @0040868c  body=6  c=1/0 ---
//   callers: FUN_004327f8


BOOL __stdcall MoveToEx(HDC hdc,int x,int y,LPPOINT lppt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040868c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = MoveToEx(hdc,x,y,lppt);
  return BVar1;
}


// --- MsgWaitForMultipleObjects  @00408c7c  body=6  c=1/0 ---
//   callers: FUN_0042e31c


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


// --- MulDiv  @00408394  body=6  c=14/0 ---
//   callers: FUN_00431ad0, FUN_00431aec, FUN_00435a1c, FUN_00435fd0, ... +10 more


int __stdcall MulDiv(int nNumber,int nNumerator,int nDenominator)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408394. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = MulDiv(nNumber,nNumerator,nDenominator);
  return iVar1;
}


// --- MulDiv  @00408394  body=6  c=14/0 ---
//   callers: FUN_00431ad0, FUN_00431aec, FUN_00435a1c, FUN_00435fd0, ... +10 more


int __stdcall MulDiv(int nNumber,int nNumerator,int nDenominator)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408394. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = MulDiv(nNumber,nNumerator,nDenominator);
  return iVar1;
}


// --- MultiByteToWideChar  @004013e8  body=6  c=1/0 ---
//   callers: FUN_00405540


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


// --- MultiByteToWideChar  @004013e8  body=6  c=1/0 ---
//   callers: FUN_00405540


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


// --- OemToCharA  @00408c84  body=6  c=1/0 ---
//   callers: FUN_0047b1e4


BOOL __stdcall OemToCharA(LPCSTR pSrc,LPSTR pDst)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = OemToCharA(pSrc,pDst);
  return BVar1;
}


// --- OffsetRect  @00408c8c  body=6  c=16/0 ---
//   callers: FUN_0043d584, FUN_00443bd0, FUN_00447ca4, FUN_00447d84, ... +12 more


BOOL __stdcall OffsetRect(LPRECT lprc,int dx,int dy)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c8c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = OffsetRect(lprc,dx,dy);
  return BVar1;
}


// --- OpenClipboard  @00408c94  body=6  c=2/0 ---
//   callers: FUN_00440118, FUN_00446188


BOOL __stdcall OpenClipboard(HWND hWndNewOwner)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c94. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = OpenClipboard(hWndNewOwner);
  return BVar1;
}


// --- OpenProcess  @004083a4  body=6  c=1/0 ---
//   callers: FUN_00607d08


HANDLE __stdcall OpenProcess(DWORD dwDesiredAccess,BOOL bInheritHandle,DWORD dwProcessId)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004083a4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = OpenProcess(dwDesiredAccess,bInheritHandle,dwProcessId);
  return pvVar1;
}


// --- PatBlt  @00408694  body=6  c=4/0 ---
//   callers: FUN_0043675c, FUN_00436e24, FUN_00444ed0, FUN_0049626c


BOOL __stdcall PatBlt(HDC hdc,int x,int y,int w,int h,DWORD rop)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408694. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = PatBlt(hdc,x,y,w,h,rop);
  return BVar1;
}


// --- PeekMessageA  @00408c9c  body=6  c=5/0 ---
//   callers: FUN_0042e31c, FUN_0046ae2c, FUN_0047c630, FUN_005e6370, FUN_005f9b94


BOOL __stdcall
PeekMessageA(LPMSG lpMsg,HWND hWnd,UINT wMsgFilterMin,UINT wMsgFilterMax,UINT wRemoveMsg)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408c9c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = PeekMessageA(lpMsg,hWnd,wMsgFilterMin,wMsgFilterMax,wRemoveMsg);
  return BVar1;
}


// --- PlayEnhMetaFile  @0040869c  body=6  c=1/0 ---
//   callers: FUN_00435678


BOOL __stdcall PlayEnhMetaFile(HDC hdc,HENHMETAFILE hmf,RECT *lprect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040869c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = PlayEnhMetaFile(hdc,hmf,lprect);
  return BVar1;
}


// --- PlaySoundA  @00512968  body=6  c=0/0 ---


BOOL __stdcall PlaySoundA(LPCSTR pszSound,HMODULE hmod,DWORD fdwSound)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00512968. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = PlaySoundA(pszSound,hmod,fdwSound);
  return BVar1;
}


// --- PolyPolyline  @004086a4  body=6  c=1/0 ---
//   callers: FUN_005ea69c


BOOL __stdcall PolyPolyline(HDC hdc,POINT *apt,DWORD *asz,DWORD csz)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086a4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = PolyPolyline(hdc,apt,asz,csz);
  return BVar1;
}


// --- Polyline  @004086ac  body=6  c=1/0 ---
//   callers: FUN_00432824


BOOL __stdcall Polyline(HDC hdc,POINT *apt,int cpt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = Polyline(hdc,apt,cpt);
  return BVar1;
}


// --- PostMessageA  @00408ca4  body=6  c=12/0 ---
//   callers: FUN_0043fb00, FUN_0043fcd0, FUN_00443dbc, FUN_0045e434, ... +8 more


BOOL __stdcall PostMessageA(HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ca4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = PostMessageA(hWnd,Msg,wParam,lParam);
  return BVar1;
}


// --- PostMessageW  @00408cac  body=6  c=0/0 ---


BOOL __stdcall PostMessageW(HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408cac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = PostMessageW(hWnd,Msg,wParam,lParam);
  return BVar1;
}


// --- PostQuitMessage  @00408cb4  body=6  c=2/0 ---
//   callers: FUN_0047c970, FUN_005e6370


void __stdcall PostQuitMessage(int nExitCode)

{
                    /* WARNING: Could not recover jumptable at 0x00408cb4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  PostQuitMessage(nExitCode);
  return;
}


// --- ProgIDFromCLSID  @00421b98  body=6  c=1/0 ---
//   callers: FUN_00606724


HRESULT __stdcall ProgIDFromCLSID(IID *clsid,LPOLESTR *lplpszProgID)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00421b98. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = ProgIDFromCLSID(clsid,lplpszProgID);
  return HVar1;
}


// --- PtInRect  @00408cbc  body=6  c=7/0 ---
//   callers: FUN_00444f84, FUN_0046d0d8, FUN_0047d44c, FUN_0048965c, FUN_0048d4d4, FUN_0048fb58, FUN_00495180


BOOL __stdcall PtInRect(RECT *lprc,POINT pt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408cbc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = PtInRect(lprc,pt);
  return BVar1;
}


// --- QueryPerformanceCounter  @00401450  body=6  c=1/0 ---
//   callers: FUN_004033b8


BOOL __stdcall QueryPerformanceCounter(LARGE_INTEGER *lpPerformanceCount)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401450. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = QueryPerformanceCounter(lpPerformanceCount);
  return BVar1;
}


// --- QueryPerformanceCounter  @00401450  body=6  c=1/0 ---
//   callers: FUN_004033b8


BOOL __stdcall QueryPerformanceCounter(LARGE_INTEGER *lpPerformanceCount)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401450. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = QueryPerformanceCounter(lpPerformanceCount);
  return BVar1;
}


// --- QueryPerformanceFrequency  @004083b4  body=6  c=1/0 ---
//   callers: FUN_00891638


BOOL __stdcall QueryPerformanceFrequency(LARGE_INTEGER *lpFrequency)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004083b4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = QueryPerformanceFrequency(lpFrequency);
  return BVar1;
}


// --- ReadFile  @00401318  body=6  c=1/0 ---
//   callers: FUN_004035d4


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


// --- ReadFile  @00401318  body=6  c=1/0 ---
//   callers: FUN_004035d4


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


// --- RealizePalette  @004086b4  body=6  c=9/0 ---
//   callers: FUN_004331f0, FUN_00433efc, FUN_00435678, FUN_0043649c, ... +5 more


UINT __stdcall RealizePalette(HDC hdc)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086b4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = RealizePalette(hdc);
  return UVar1;
}


// --- RectVisible  @004086bc  body=6  c=2/0 ---
//   callers: FUN_00490130, FUN_005ea914


BOOL __stdcall RectVisible(HDC hdc,RECT *lprect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086bc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = RectVisible(hdc,lprect);
  return BVar1;
}


// --- Rectangle  @004086c4  body=6  c=1/0 ---
//   callers: FUN_0043285c


BOOL __stdcall Rectangle(HDC hdc,int left,int top,int right,int bottom)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = Rectangle(hdc,left,top,right,bottom);
  return BVar1;
}


// --- RedrawWindow  @00408cc4  body=6  c=3/0 ---
//   callers: FUN_00451f78, FUN_0045c998, FUN_00479968


BOOL __stdcall RedrawWindow(HWND hWnd,RECT *lprcUpdate,HRGN hrgnUpdate,UINT flags)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408cc4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = RedrawWindow(hWnd,lprcUpdate,hrgnUpdate,flags);
  return BVar1;
}


// --- RegCloseKey  @004013f0  body=6  c=2/0 ---
//   callers: FUN_004043e0, FUN_004071b0


LSTATUS __stdcall RegCloseKey(HKEY hKey)

{
  LSTATUS LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013f0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = RegCloseKey(hKey);
  return LVar1;
}


// --- RegCloseKey  @004013f0  body=6  c=2/0 ---
//   callers: FUN_004043e0, FUN_004071b0


LSTATUS __stdcall RegCloseKey(HKEY hKey)

{
  LSTATUS LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013f0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = RegCloseKey(hKey);
  return LVar1;
}


// --- RegCreateKeyExA  @004080cc  body=6  c=1/0 ---
//   callers: FUN_0044a038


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


// --- RegEnumKeyExA  @004080d4  body=6  c=1/0 ---
//   callers: FUN_0044a37c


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


// --- RegFlushKey  @004080dc  body=6  c=1/0 ---
//   callers: FUN_00449fa4


LSTATUS __stdcall RegFlushKey(HKEY hKey)

{
  LSTATUS LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004080dc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = RegFlushKey(hKey);
  return LVar1;
}


// --- RegOpenKeyExA  @004013f8  body=6  c=2/0 ---
//   callers: FUN_004043e0, FUN_004071b0


LSTATUS __stdcall
RegOpenKeyExA(HKEY hKey,LPCSTR lpSubKey,DWORD ulOptions,REGSAM samDesired,PHKEY phkResult)

{
  LSTATUS LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013f8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = RegOpenKeyExA(hKey,lpSubKey,ulOptions,samDesired,phkResult);
  return LVar1;
}


// --- RegOpenKeyExA  @004013f8  body=6  c=2/0 ---
//   callers: FUN_004043e0, FUN_004071b0


LSTATUS __stdcall
RegOpenKeyExA(HKEY hKey,LPCSTR lpSubKey,DWORD ulOptions,REGSAM samDesired,PHKEY phkResult)

{
  LSTATUS LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013f8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = RegOpenKeyExA(hKey,lpSubKey,ulOptions,samDesired,phkResult);
  return LVar1;
}


// --- RegQueryInfoKeyA  @004080ec  body=6  c=1/0 ---
//   callers: FUN_0044a314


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


// --- RegQueryValueExA  @00401400  body=6  c=2/0 ---
//   callers: FUN_004043e0, FUN_004071b0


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


// --- RegQueryValueExA  @00401400  body=6  c=2/0 ---
//   callers: FUN_004043e0, FUN_004071b0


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


// --- RegSetValueExA  @004080fc  body=6  c=1/0 ---
//   callers: FUN_0044a578


LSTATUS __stdcall
RegSetValueExA(HKEY hKey,LPCSTR lpValueName,DWORD Reserved,DWORD dwType,BYTE *lpData,DWORD cbData)

{
  LSTATUS LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004080fc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = RegSetValueExA(hKey,lpValueName,Reserved,dwType,lpData,cbData);
  return LVar1;
}


// --- RegisterClassA  @00408ccc  body=6  c=4/0 ---
//   callers: FUN_0042f520, FUN_0047b500, FUN_0048f2dc, FUN_00577da8


ATOM __stdcall RegisterClassA(WNDCLASSA *lpWndClass)

{
  ATOM AVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ccc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  AVar1 = RegisterClassA(lpWndClass);
  return AVar1;
}


// --- RegisterClassW  @00408cd4  body=6  c=1/0 ---
//   callers: FUN_008e38f0


ATOM __stdcall RegisterClassW(WNDCLASSW *lpWndClass)

{
  ATOM AVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408cd4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  AVar1 = RegisterClassW(lpWndClass);
  return AVar1;
}


// --- RegisterClipboardFormatA  @00408cdc  body=6  c=0/0 ---


UINT __stdcall RegisterClipboardFormatA(LPCSTR lpszFormat)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408cdc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = RegisterClipboardFormatA(lpszFormat);
  return UVar1;
}


// --- RegisterHotKey  @00408ce4  body=6  c=1/0 ---
//   callers: FUN_008f07b0


BOOL __stdcall RegisterHotKey(HWND hWnd,int id,UINT fsModifiers,UINT vk)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ce4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = RegisterHotKey(hWnd,id,fsModifiers,vk);
  return BVar1;
}


// --- RegisterWindowMessageA  @00408cec  body=6  c=4/0 ---
//   callers: FUN_00409124, FUN_00440f00, FUN_00497140, FUN_008e4488


UINT __stdcall RegisterWindowMessageA(LPCSTR lpString)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408cec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = RegisterWindowMessageA(lpString);
  return UVar1;
}


// --- ReleaseCapture  @00408cf4  body=6  c=4/0 ---
//   callers: FUN_00479224, FUN_00488cdc, FUN_00488f60, FUN_00496cb8


BOOL __stdcall ReleaseCapture(void)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408cf4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ReleaseCapture();
  return BVar1;
}


// --- ReleaseDC  @00408cfc  body=6  c=30/0 ---
//   callers: FUN_0043305c, FUN_0043358c, FUN_004336a4, FUN_00433a8c, ... +26 more


int __stdcall ReleaseDC(HWND hWnd,HDC hDC)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408cfc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = ReleaseDC(hWnd,hDC);
  return iVar1;
}


// --- RemoveMenu  @00408d04  body=6  c=1/0 ---
//   callers: FUN_00481824


BOOL __stdcall RemoveMenu(HMENU hMenu,UINT uPosition,UINT uFlags)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d04. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = RemoveMenu(hMenu,uPosition,uFlags);
  return BVar1;
}


// --- RemovePropA  @00408d0c  body=6  c=2/0 ---
//   callers: FUN_0043f8c4, FUN_00491578


HANDLE __stdcall RemovePropA(HWND hWnd,LPCSTR lpString)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = RemovePropA(hWnd,lpString);
  return pvVar1;
}


// --- ResetEvent  @004083cc  body=6  c=3/0 ---
//   callers: FUN_00412900, FUN_0042dc04, FUN_0043c630


BOOL __stdcall ResetEvent(HANDLE hEvent)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004083cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ResetEvent(hEvent);
  return BVar1;
}


// --- ResolveTaggedHandle  @007060d8  body=156  c=371/3 ---
//   callees: FUN_0078f8e4, FUN_007c00f0, _Collection_Count
//   callers: AddPlayerStretchBrushGroupHandle, ApplyGroupStretchBrush, CalcGroupUnitsMinMaxDistanceByHandle, DeleteUserStretchGroupByGroupHandle, ... +367 more


/* anonymous-named: Resolves a packed handle (high 16 = collection, low 16 = item) via the +0x60
   submanager field. Both halves must have high bit set (0x8000) to be a valid tag-handle. ~390
   callers from tagged Get*/Set* DWS functions and RecordCustomBeginTagObject. */

undefined * ResolveTaggedHandle(undefined *root,int packed_handle)

{
  int iVar1;
  int iVar2;
  undefined *puVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_1c = &LAB_0070616c;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  local_8._0_2_ = (short)packed_handle;
  if ((((int)(short)local_8 & 0x8000U) == 0x8000) &&
     (local_8._2_2_ = (short)((uint)packed_handle >> 0x10), ((int)local_8._2_2_ & 0x8000U) == 0x8000
     )) {
    local_8 = packed_handle & 0x7fff7fff;
    iVar1 = FUN_0078f8e4(*(undefined4 *)(*(int *)(root + 0x4c) + 0x60),(short)local_8);
    if ((iVar1 != 0) && (-1 < (int)local_8)) {
      iVar2 = _Collection_Count(*(TCollection_Internal **)(iVar1 + 0x30));
      if (local_8._2_2_ < iVar2) {
        puVar3 = (undefined *)FUN_007c00f0(*(undefined4 *)(iVar1 + 0x30),local_8._2_2_);
        goto LAB_00706162;
      }
    }
    puVar3 = (undefined *)0x0;
  }
  else {
    puVar3 = (undefined *)0x0;
  }
LAB_00706162:
  *in_FS_OFFSET = uStack_20;
  return puVar3;
}


// --- RestoreDC  @004086cc  body=6  c=6/0 ---
//   callers: FUN_00459224, FUN_004855c0, FUN_0048ffd8, FUN_00490130, FUN_00490360, FUN_008a0fc0


BOOL __stdcall RestoreDC(HDC hdc,int nSavedDC)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086cc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = RestoreDC(hdc,nSavedDC);
  return BVar1;
}


// --- ResumeThread  @004083d4  body=6  c=1/0 ---
//   callers: FUN_0042e2ec


DWORD __stdcall ResumeThread(HANDLE hThread)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004083d4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = ResumeThread(hThread);
  return DVar1;
}


// --- SFEncodeDT  @00873690  body=526  c=1/0 ---
//   callers: FUN_00872de4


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


// --- SHFileOperationA  @0043dc34  body=6  c=1/0 ---
//   callers: FUN_008911ac


int __stdcall SHFileOperationA(LPSHFILEOPSTRUCTA lpFileOp)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043dc34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SHFileOperationA(lpFileOp);
  return iVar1;
}


// --- SHGetSpecialFolderPathA  @0043ddbc  body=6  c=1/0 ---
//   callers: FUN_00891ee0


BOOL __stdcall SHGetSpecialFolderPathA(HWND hwnd,LPSTR pszPath,int csidl,BOOL fCreate)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0043ddbc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SHGetSpecialFolderPathA(hwnd,pszPath,csidl,fCreate);
  return BVar1;
}


// --- SafeArrayCreate  @00418888  body=6  c=1/0 ---
//   callers: FUN_00419c98


SAFEARRAY * __stdcall SafeArrayCreate(VARTYPE vt,UINT cDims,SAFEARRAYBOUND *rgsabound)

{
  SAFEARRAY *pSVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00418888. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pSVar1 = SafeArrayCreate(vt,cDims,rgsabound);
  return pSVar1;
}


// --- SafeArrayGetLBound  @00418890  body=6  c=2/0 ---
//   callers: FUN_004198f4, FUN_00419c98


HRESULT __stdcall SafeArrayGetLBound(SAFEARRAY *psa,UINT nDim,LONG *plLbound)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00418890. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = SafeArrayGetLBound(psa,nDim,plLbound);
  return HVar1;
}


// --- SafeArrayGetUBound  @00418898  body=6  c=2/0 ---
//   callers: FUN_004198f4, FUN_00419c98


HRESULT __stdcall SafeArrayGetUBound(SAFEARRAY *psa,UINT nDim,LONG *plUbound)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00418898. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = SafeArrayGetUBound(psa,nDim,plUbound);
  return HVar1;
}


// --- SafeArrayPtrOfIndex  @004188a0  body=6  c=2/0 ---
//   callers: FUN_004198f4, FUN_00419c98


HRESULT __stdcall SafeArrayPtrOfIndex(SAFEARRAY *psa,LONG *rgIndices,void **ppvData)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004188a0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = SafeArrayPtrOfIndex(psa,rgIndices,ppvData);
  return HVar1;
}


// --- SaveDC  @004086d4  body=6  c=5/0 ---
//   callers: FUN_00459224, FUN_004855c0, FUN_0048ffd8, FUN_00490130, FUN_00490360


int __stdcall SaveDC(HDC hdc)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086d4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SaveDC(hdc);
  return iVar1;
}


// --- ScreenToClient  @00408d14  body=6  c=1/0 ---
//   callers: FUN_00492634


BOOL __stdcall ScreenToClient(HWND hWnd,LPPOINT lpPoint)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ScreenToClient(hWnd,lpPoint);
  return BVar1;
}


// --- ScrollWindow  @00408d1c  body=6  c=3/0 ---
//   callers: FUN_00491edc, FUN_008b0ca0, FUN_008b1e1c


BOOL __stdcall ScrollWindow(HWND hWnd,int XAmount,int YAmount,RECT *lpRect,RECT *lpClipRect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ScrollWindow(hWnd,XAmount,YAmount,lpRect,lpClipRect);
  return BVar1;
}


// --- ScrollWindowEx  @00408d24  body=6  c=1/0 ---
//   callers: FUN_005ecb30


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


// --- SelectClipRgn  @004086dc  body=6  c=1/0 ---
//   callers: FUN_00467ba0


int __stdcall SelectClipRgn(HDC hdc,HRGN hrgn)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086dc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SelectClipRgn(hdc,hrgn);
  return iVar1;
}


// --- SelectObject  @004086e4  body=6  c=26/0 ---
//   callers: FUN_004322a8, FUN_00432c74, FUN_00432dc4, FUN_00432df0, ... +22 more


HGDIOBJ __stdcall SelectObject(HDC hdc,HGDIOBJ h)

{
  HGDIOBJ pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086e4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = SelectObject(hdc,h);
  return pvVar1;
}


// --- SelectPalette  @004086ec  body=6  c=10/0 ---
//   callers: FUN_004331f0, FUN_00433efc, FUN_00435678, FUN_004363fc, ... +6 more


HPALETTE __stdcall SelectPalette(HDC hdc,HPALETTE hPal,BOOL bForceBkgd)

{
  HPALETTE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086ec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SelectPalette(hdc,hPal,bForceBkgd);
  return pHVar1;
}


// --- SendMessageA  @00408d2c  body=6  c=139/0 ---
//   callers: FUN_00409124, FUN_0043ab24, FUN_0043ab3c, FUN_0043ab58, ... +135 more


LRESULT __stdcall SendMessageA(HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = SendMessageA(hWnd,Msg,wParam,lParam);
  return LVar1;
}


// --- SendMessageA  @00408d2c  body=6  c=139/0 ---
//   callers: FUN_00409124, FUN_0043ab24, FUN_0043ab3c, FUN_0043ab58, ... +135 more


LRESULT __stdcall SendMessageA(HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = SendMessageA(hWnd,Msg,wParam,lParam);
  return LVar1;
}


// --- SendMessageW  @00408d3c  body=6  c=8/0 ---
//   callers: FUN_008dca24, FUN_008dd0d0, FUN_008dd3f8, FUN_008dd72c, FUN_008ddd54, FUN_008de844, FUN_008dea40, FUN_008e7604


LRESULT __stdcall SendMessageW(HWND hWnd,UINT Msg,WPARAM wParam,LPARAM lParam)

{
  LRESULT LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = SendMessageW(hWnd,Msg,wParam,lParam);
  return LVar1;
}


// --- SetActiveWindow  @00408d44  body=6  c=3/0 ---
//   callers: FUN_0047c19c, FUN_0047c24c, FUN_0047ca14


HWND __stdcall SetActiveWindow(HWND hWnd)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SetActiveWindow(hWnd);
  return pHVar1;
}


// --- SetBkColor  @004086f4  body=6  c=11/0 ---
//   callers: FUN_004322a8, FUN_004325f0, FUN_00432e20, FUN_004331f0, ... +7 more


COLORREF __stdcall SetBkColor(HDC hdc,COLORREF color)

{
  COLORREF CVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086f4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  CVar1 = SetBkColor(hdc,color);
  return CVar1;
}


// --- SetBkMode  @004086fc  body=6  c=2/0 ---
//   callers: FUN_00432e20, FUN_0046e138


int __stdcall SetBkMode(HDC hdc,int mode)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004086fc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SetBkMode(hdc,mode);
  return iVar1;
}


// --- SetBrushOrgEx  @00408704  body=6  c=0/0 ---


BOOL __stdcall SetBrushOrgEx(HDC hdc,int x,int y,LPPOINT lppt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408704. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetBrushOrgEx(hdc,x,y,lppt);
  return BVar1;
}


// --- SetCapture  @00408d4c  body=6  c=3/0 ---
//   callers: FUN_00488cdc, FUN_00488f18, FUN_00496cb8


HWND __stdcall SetCapture(HWND hWnd)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SetCapture(hWnd);
  return pHVar1;
}


// --- SetCaretPos  @00408d54  body=6  c=1/0 ---
//   callers: FUN_008b1f08


BOOL __stdcall SetCaretPos(int X,int Y)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetCaretPos(X,Y);
  return BVar1;
}


// --- SetClassLongA  @00408d5c  body=6  c=1/0 ---
//   callers: FUN_0047b500


DWORD __stdcall SetClassLongA(HWND hWnd,int nIndex,LONG dwNewLong)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = SetClassLongA(hWnd,nIndex,dwNewLong);
  return DVar1;
}


// --- SetClipboardData  @00408d64  body=6  c=4/0 ---
//   callers: FUN_00440118, FUN_00446204, FUN_00446574, FUN_008ab6d8


HANDLE __stdcall SetClipboardData(UINT uFormat,HANDLE hMem)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = SetClipboardData(uFormat,hMem);
  return pvVar1;
}


// --- SetConsoleCursorPosition  @004083dc  body=6  c=1/0 ---
//   callers: ConsoleClear


BOOL __stdcall SetConsoleCursorPosition(HANDLE hConsoleOutput,COORD dwCursorPosition)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004083dc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetConsoleCursorPosition(hConsoleOutput,dwCursorPosition);
  return BVar1;
}


// --- SetCursor  @00408d6c  body=6  c=5/0 ---
//   callers: FUN_0047a7d4, FUN_00489a1c, FUN_0048a094, FUN_00490958, FUN_005eebc0


HCURSOR __stdcall SetCursor(HCURSOR hCursor)

{
  HCURSOR pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SetCursor(hCursor);
  return pHVar1;
}


// --- SetCursorPos  @00408d74  body=6  c=1/0 ---
//   callers: FUN_0057a978


BOOL __stdcall SetCursorPos(int X,int Y)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetCursorPos(X,Y);
  return BVar1;
}


// --- SetDIBColorTable  @0040870c  body=6  c=2/0 ---
//   callers: FUN_00436654, FUN_0043675c


UINT __stdcall SetDIBColorTable(HDC hdc,UINT iStart,UINT cEntries,RGBQUAD *prgbq)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040870c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = SetDIBColorTable(hdc,iStart,cEntries,prgbq);
  return UVar1;
}


// --- SetEndOfFile  @00401328  body=6  c=1/0 ---
//   callers: FUN_004035d4


BOOL __stdcall SetEndOfFile(HANDLE hFile)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401328. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetEndOfFile(hFile);
  return BVar1;
}


// --- SetEndOfFile  @00401328  body=6  c=1/0 ---
//   callers: FUN_004035d4


BOOL __stdcall SetEndOfFile(HANDLE hFile)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401328. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetEndOfFile(hFile);
  return BVar1;
}


// --- SetEnhMetaFileBits  @00408714  body=6  c=1/0 ---
//   callers: FUN_0043594c


HENHMETAFILE __stdcall SetEnhMetaFileBits(UINT nSize,BYTE *pb)

{
  HENHMETAFILE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408714. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SetEnhMetaFileBits(nSize,pb);
  return pHVar1;
}


// --- SetErrorMode  @004083f4  body=6  c=2/0 ---
//   callers: FUN_00412c38, FUN_00496d44


UINT __stdcall SetErrorMode(UINT uMode)

{
  UINT UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004083f4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = SetErrorMode(uMode);
  return UVar1;
}


// --- SetEvent  @004083fc  body=6  c=5/0 ---
//   callers: FUN_0041290c, FUN_00412918, FUN_0042dc2c, FUN_0043c624, FUN_0047b0c0


BOOL __stdcall SetEvent(HANDLE hEvent)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004083fc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetEvent(hEvent);
  return BVar1;
}


// --- SetFilePointer  @00401330  body=6  c=1/0 ---
//   callers: FUN_004035d4


DWORD __stdcall
SetFilePointer(HANDLE hFile,LONG lDistanceToMove,PLONG lpDistanceToMoveHigh,DWORD dwMoveMethod)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401330. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = SetFilePointer(hFile,lDistanceToMove,lpDistanceToMoveHigh,dwMoveMethod);
  return DVar1;
}


// --- SetFilePointer  @00401330  body=6  c=1/0 ---
//   callers: FUN_004035d4


DWORD __stdcall
SetFilePointer(HANDLE hFile,LONG lDistanceToMove,PLONG lpDistanceToMoveHigh,DWORD dwMoveMethod)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401330. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = SetFilePointer(hFile,lDistanceToMove,lpDistanceToMoveHigh,dwMoveMethod);
  return DVar1;
}


// --- SetFocus  @00408d7c  body=6  c=8/0 ---
//   callers: FUN_004779e4, FUN_0047ba80, FUN_0047c24c, FUN_0048f8dc, FUN_004922a4, FUN_005e99e4, FUN_005e9a4c, FUN_008ad140


HWND __stdcall SetFocus(HWND hWnd)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SetFocus(hWnd);
  return pHVar1;
}


// --- SetForegroundWindow  @00408d84  body=6  c=1/0 ---
//   callers: FUN_0047c34c


BOOL __stdcall SetForegroundWindow(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetForegroundWindow(hWnd);
  return BVar1;
}


// --- SetKeyboardState  @00408d8c  body=6  c=2/0 ---
//   callers: FUN_005e608c, FUN_005f9be0


BOOL __stdcall SetKeyboardState(LPBYTE lpKeyState)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d8c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetKeyboardState(lpKeyState);
  return BVar1;
}


// --- SetLastError  @0040840c  body=6  c=2/0 ---
//   callers: FUN_0040c02c, FUN_0040c0b0


void __stdcall SetLastError(DWORD dwErrCode)

{
                    /* WARNING: Could not recover jumptable at 0x0040840c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SetLastError(dwErrCode);
  return;
}


// --- SetMapMode  @0040871c  body=6  c=1/0 ---
//   callers: FUN_005eb774


int __stdcall SetMapMode(HDC hdc,int iMode)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040871c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SetMapMode(hdc,iMode);
  return iVar1;
}


// --- SetMenu  @00408d94  body=6  c=1/0 ---
//   callers: FUN_00476a1c


BOOL __stdcall SetMenu(HWND hWnd,HMENU hMenu)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d94. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetMenu(hWnd,hMenu);
  return BVar1;
}


// --- SetMenuItemInfoA  @00408d9c  body=6  c=1/0 ---
//   callers: FUN_00484ca0


BOOL __stdcall SetMenuItemInfoA(HMENU hmenu,UINT item,BOOL fByPositon,LPCMENUITEMINFOA lpmii)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408d9c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetMenuItemInfoA(hmenu,item,fByPositon,lpmii);
  return BVar1;
}


// --- SetMenuItemInfoW  @00408da4  body=6  c=1/0 ---
//   callers: FUN_008e17e4


BOOL __stdcall SetMenuItemInfoW(HMENU hmenu,UINT item,BOOL fByPositon,LPCMENUITEMINFOW lpmii)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408da4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetMenuItemInfoW(hmenu,item,fByPositon,lpmii);
  return BVar1;
}


// --- SetParent  @00408dac  body=6  c=1/0 ---
//   callers: FUN_0048fa58


HWND __stdcall SetParent(HWND hWndChild,HWND hWndNewParent)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408dac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SetParent(hWndChild,hWndNewParent);
  return pHVar1;
}


// --- SetPixel  @00408724  body=6  c=1/0 ---
//   callers: FUN_00432be8


COLORREF __stdcall SetPixel(HDC hdc,int x,int y,COLORREF color)

{
  COLORREF CVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408724. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  CVar1 = SetPixel(hdc,x,y,color);
  return CVar1;
}


// --- SetPixelFormat  @0040872c  body=6  c=0/0 ---


BOOL __stdcall SetPixelFormat(HDC hdc,int format,PIXELFORMATDESCRIPTOR *ppfd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040872c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetPixelFormat(hdc,format,ppfd);
  return BVar1;
}


// --- SetPropA  @00408db4  body=6  c=2/0 ---
//   callers: FUN_004888ac, FUN_0048f7c4


BOOL __stdcall SetPropA(HWND hWnd,LPCSTR lpString,HANDLE hData)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408db4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetPropA(hWnd,lpString,hData);
  return BVar1;
}


// --- SetROP2  @00408734  body=6  c=1/0 ---
//   callers: FUN_00432df0


int __stdcall SetROP2(HDC hdc,int rop2)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408734. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SetROP2(hdc,rop2);
  return iVar1;
}


// --- SetRect  @00408dbc  body=6  c=2/0 ---
//   callers: FUN_004404f4, FUN_00490360


BOOL __stdcall SetRect(LPRECT lprc,int xLeft,int yTop,int xRight,int yBottom)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408dbc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetRect(lprc,xLeft,yTop,xRight,yBottom);
  return BVar1;
}


// --- SetScrollInfo  @00408dc4  body=6  c=1/0 ---
//   callers: FUN_008b2024


int __stdcall SetScrollInfo(HWND hwnd,int nBar,LPCSCROLLINFO lpsi,BOOL redraw)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408dc4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SetScrollInfo(hwnd,nBar,lpsi,redraw);
  return iVar1;
}


// --- SetScrollPos  @00408dcc  body=6  c=1/0 ---
//   callers: FUN_005ece08


int __stdcall SetScrollPos(HWND hWnd,int nBar,int nPos,BOOL bRedraw)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408dcc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SetScrollPos(hWnd,nBar,nPos,bRedraw);
  return iVar1;
}


// --- SetScrollRange  @00408dd4  body=6  c=2/0 ---
//   callers: FUN_005ed0e0, FUN_005ed15c


BOOL __stdcall SetScrollRange(HWND hWnd,int nBar,int nMinPos,int nMaxPos,BOOL bRedraw)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408dd4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetScrollRange(hWnd,nBar,nMinPos,nMaxPos,bRedraw);
  return BVar1;
}


// --- SetStretchBltMode  @0040873c  body=6  c=0/0 ---


int __stdcall SetStretchBltMode(HDC hdc,int mode)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040873c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SetStretchBltMode(hdc,mode);
  return iVar1;
}


// --- SetTextCharacterExtra  @0040874c  body=6  c=0/0 ---


int __stdcall SetTextCharacterExtra(HDC hdc,int extra)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040874c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SetTextCharacterExtra(hdc,extra);
  return iVar1;
}


// --- SetTextColor  @00408744  body=6  c=9/0 ---
//   callers: FUN_004322a8, FUN_004325f0, FUN_00432dc4, FUN_004331f0, ... +5 more


COLORREF __stdcall SetTextColor(HDC hdc,COLORREF color)

{
  COLORREF CVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408744. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  CVar1 = SetTextColor(hdc,color);
  return CVar1;
}


// --- SetThreadLocale  @00408414  body=6  c=1/0 ---
//   callers: FUN_0047b934


BOOL __stdcall SetThreadLocale(LCID Locale)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408414. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetThreadLocale(Locale);
  return BVar1;
}


// --- SetThreadPriority  @0040841c  body=6  c=1/0 ---
//   callers: FUN_0042e0d4


BOOL __stdcall SetThreadPriority(HANDLE hThread,int nPriority)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040841c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetThreadPriority(hThread,nPriority);
  return BVar1;
}


// --- SetTimer  @00408ddc  body=6  c=3/0 ---
//   callers: FUN_00444618, FUN_0047d3e0, FUN_005ed960


UINT_PTR __stdcall SetTimer(HWND hWnd,UINT_PTR nIDEvent,UINT uElapse,TIMERPROC lpTimerFunc)

{
  UINT_PTR UVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ddc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  UVar1 = SetTimer(hWnd,nIDEvent,uElapse,lpTimerFunc);
  return UVar1;
}


// --- SetViewportExtEx  @00408754  body=6  c=1/0 ---
//   callers: FUN_005eb774


BOOL __stdcall SetViewportExtEx(HDC hdc,int x,int y,LPSIZE lpsz)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408754. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetViewportExtEx(hdc,x,y,lpsz);
  return BVar1;
}


// --- SetViewportOrgEx  @0040875c  body=6  c=1/0 ---
//   callers: FUN_0048be48


BOOL __stdcall SetViewportOrgEx(HDC hdc,int x,int y,LPPOINT lppt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040875c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetViewportOrgEx(hdc,x,y,lppt);
  return BVar1;
}


// --- SetWinMetaFileBits  @00408764  body=6  c=1/0 ---
//   callers: FUN_00435a1c


HENHMETAFILE __stdcall
SetWinMetaFileBits(UINT nSize,BYTE *lpMeta16Data,HDC hdcRef,METAFILEPICT *lpMFP)

{
  HENHMETAFILE pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408764. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SetWinMetaFileBits(nSize,lpMeta16Data,hdcRef,lpMFP);
  return pHVar1;
}


// --- SetWindowExtEx  @0040876c  body=6  c=1/0 ---
//   callers: FUN_005eb774


BOOL __stdcall SetWindowExtEx(HDC hdc,int x,int y,LPSIZE lpsz)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040876c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetWindowExtEx(hdc,x,y,lpsz);
  return BVar1;
}


// --- SetWindowLongA  @00408de4  body=6  c=17/0 ---
//   callers: FUN_0042f520, FUN_0043ea14, FUN_0043ecec, FUN_004571c8, ... +13 more


LONG __stdcall SetWindowLongA(HWND hWnd,int nIndex,LONG dwNewLong)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408de4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = SetWindowLongA(hWnd,nIndex,dwNewLong);
  return LVar1;
}


// --- SetWindowLongA  @00408de4  body=6  c=17/0 ---
//   callers: FUN_0042f520, FUN_0043ea14, FUN_0043ecec, FUN_004571c8, ... +13 more


LONG __stdcall SetWindowLongA(HWND hWnd,int nIndex,LONG dwNewLong)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408de4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = SetWindowLongA(hWnd,nIndex,dwNewLong);
  return LVar1;
}


// --- SetWindowLongW  @00408df4  body=6  c=4/0 ---
//   callers: FUN_008dd488, FUN_008e31a8, FUN_008e3274, FUN_008e3a88


LONG __stdcall SetWindowLongW(HWND hWnd,int nIndex,LONG dwNewLong)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408df4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = SetWindowLongW(hWnd,nIndex,dwNewLong);
  return LVar1;
}


// --- SetWindowOrgEx  @00408774  body=6  c=4/0 ---
//   callers: FUN_004525e8, FUN_00488c60, FUN_0048a448, FUN_005eb774


BOOL __stdcall SetWindowOrgEx(HDC hdc,int x,int y,LPPOINT lppt)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408774. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetWindowOrgEx(hdc,x,y,lppt);
  return BVar1;
}


// --- SetWindowPlacement  @00408dfc  body=6  c=1/0 ---
//   callers: FUN_00491d10


BOOL __stdcall SetWindowPlacement(HWND hWnd,WINDOWPLACEMENT *lpwndpl)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408dfc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetWindowPlacement(hWnd,lpwndpl);
  return BVar1;
}


// --- SetWindowPos  @00408e04  body=6  c=21/0 ---
//   callers: FUN_0043e960, FUN_0046a734, FUN_0046d288, FUN_004733b4, ... +17 more


BOOL __stdcall SetWindowPos(HWND hWnd,HWND hWndInsertAfter,int X,int Y,int cx,int cy,UINT uFlags)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e04. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetWindowPos(hWnd,hWndInsertAfter,X,Y,cx,cy,uFlags);
  return BVar1;
}


// --- SetWindowRgn  @00408e34  body=6  c=1/0 ---
//   callers: FUN_008d3700


int __stdcall SetWindowRgn(HWND hWnd,HRGN hRgn,BOOL bRedraw)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = SetWindowRgn(hWnd,hRgn,bRedraw);
  return iVar1;
}


// --- SetWindowTextA  @00408e0c  body=6  c=2/0 ---
//   callers: FUN_004689e0, FUN_0047c3d4


BOOL __stdcall SetWindowTextA(HWND hWnd,LPCSTR lpString)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetWindowTextA(hWnd,lpString);
  return BVar1;
}


// --- SetWindowTextA  @00408e0c  body=6  c=2/0 ---
//   callers: FUN_004689e0, FUN_0047c3d4


BOOL __stdcall SetWindowTextA(HWND hWnd,LPCSTR lpString)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetWindowTextA(hWnd,lpString);
  return BVar1;
}


// --- SetWindowTextW  @00408e1c  body=6  c=1/0 ---
//   callers: FUN_008d38d8


BOOL __stdcall SetWindowTextW(HWND hWnd,LPCWSTR lpString)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SetWindowTextW(hWnd,lpString);
  return BVar1;
}


// --- SetWindowsHookExA  @00408e24  body=6  c=4/0 ---
//   callers: FUN_0045e708, FUN_0045e808, FUN_0047b04c, FUN_00577c40


HHOOK __stdcall SetWindowsHookExA(int idHook,HOOKPROC lpfn,HINSTANCE hmod,DWORD dwThreadId)

{
  HHOOK pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SetWindowsHookExA(idHook,lpfn,hmod,dwThreadId);
  return pHVar1;
}


// --- SetWindowsHookExW  @00408e2c  body=6  c=1/0 ---
//   callers: FUN_008e0ae8


HHOOK __stdcall SetWindowsHookExW(int idHook,HOOKPROC lpfn,HINSTANCE hmod,DWORD dwThreadId)

{
  HHOOK pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = SetWindowsHookExW(idHook,lpfn,hmod,dwThreadId);
  return pHVar1;
}


// --- ShellExecuteA  @0043dc3c  body=6  c=2/0 ---
//   callers: OpenURL, SwitchApplication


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


// --- ShowCaret  @00408e3c  body=6  c=1/0 ---
//   callers: FUN_008b1ed4


BOOL __stdcall ShowCaret(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ShowCaret(hWnd);
  return BVar1;
}


// --- ShowCursor  @00408e44  body=6  c=3/0 ---
//   callers: FUN_00493e48, FUN_00493fa4, FUN_0057a96c


int __stdcall ShowCursor(BOOL bShow)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = ShowCursor(bShow);
  return iVar1;
}


// --- ShowOwnedPopups  @00408e4c  body=6  c=1/0 ---
//   callers: FUN_00473400


BOOL __stdcall ShowOwnedPopups(HWND hWnd,BOOL fShow)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ShowOwnedPopups(hWnd,fShow);
  return BVar1;
}


// --- ShowScrollBar  @00408e54  body=6  c=1/0 ---
//   callers: FUN_008b2024


BOOL __stdcall ShowScrollBar(HWND hWnd,int wBar,BOOL bShow)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ShowScrollBar(hWnd,wBar,bShow);
  return BVar1;
}


// --- ShowWindow  @00408e5c  body=6  c=7/0 ---
//   callers: FUN_00476d50, FUN_0047b174, FUN_0047d594, FUN_0049399c, FUN_0057b1c4, FUN_0057b550, FUN_008f0918


BOOL __stdcall ShowWindow(HWND hWnd,int nCmdShow)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ShowWindow(hWnd,nCmdShow);
  return BVar1;
}


// --- SizeofResource  @00408424  body=6  c=1/0 ---
//   callers: FUN_00428838


DWORD __stdcall SizeofResource(HMODULE hModule,HRSRC hResInfo)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408424. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = SizeofResource(hModule,hResInfo);
  return DVar1;
}


// --- StretchBlt  @0040877c  body=6  c=4/0 ---
//   callers: FUN_004322a8, FUN_00432568, FUN_0043305c, FUN_004331f0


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


// --- StringFromCLSID  @00421b90  body=6  c=1/0 ---
//   callers: FUN_0060669c


HRESULT __stdcall StringFromCLSID(IID *rclsid,LPOLESTR *lplpsz)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00421b90. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = StringFromCLSID(rclsid,lplpsz);
  return HVar1;
}


// --- SuspendThread  @00408434  body=6  c=1/0 ---
//   callers: FUN_0042e280


DWORD __stdcall SuspendThread(HANDLE hThread)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408434. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = SuspendThread(hThread);
  return DVar1;
}


// --- SwapBuffers  @00408784  body=6  c=0/0 ---


BOOL __stdcall SwapBuffers(HDC param_1)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408784. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SwapBuffers(param_1);
  return BVar1;
}


// --- SysAllocStringLen  @00401418  body=6  c=3/0 ---
//   callers: FUN_00405b20, FUN_00405c3c, FUN_00406134


BSTR __stdcall SysAllocStringLen(OLECHAR *strIn,UINT ui)

{
  BSTR pOVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401418. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pOVar1 = SysAllocStringLen(strIn,ui);
  return pOVar1;
}


// --- SysFreeString  @00401428  body=6  c=4/0 ---
//   callers: FUN_00405b38, FUN_00405b60, FUN_00405c3c, _System_WStrClr


void __stdcall SysFreeString(BSTR bstrString)

{
                    /* WARNING: Could not recover jumptable at 0x00401428. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SysFreeString(bstrString);
  return;
}


// --- SysFreeString  @00401428  body=6  c=4/0 ---
//   callers: FUN_00405b38, FUN_00405b60, FUN_00405c3c, _System_WStrClr


void __stdcall SysFreeString(BSTR bstrString)

{
                    /* WARNING: Could not recover jumptable at 0x00401428. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SysFreeString(bstrString);
  return;
}


// --- SysReAllocStringLen  @00401420  body=6  c=1/0 ---
//   callers: FUN_00405b84


INT __stdcall SysReAllocStringLen(BSTR *pbstr,OLECHAR *psz,uint len)

{
  INT IVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401420. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  IVar1 = SysReAllocStringLen(pbstr,psz,len);
  return IVar1;
}


// --- SystemParametersInfoA  @00408e64  body=6  c=8/0 ---
//   callers: FUN_0044001c, FUN_0047a8ac, FUN_0047b11c, FUN_0047b14c, FUN_00483008, FUN_0049399c, FUN_00496c60, FUN_00496ce0


BOOL __stdcall SystemParametersInfoA(UINT uiAction,UINT uiParam,PVOID pvParam,UINT fWinIni)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = SystemParametersInfoA(uiAction,uiParam,pvParam,fWinIni);
  return BVar1;
}


// --- TextOutA  @0040878c  body=6  c=1/0 ---
//   callers: FUN_008a118c


BOOL __stdcall TextOutA(HDC hdc,int x,int y,LPCSTR lpString,int c)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040878c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = TextOutA(hdc,x,y,lpString,c);
  return BVar1;
}


// --- TlsGetValue  @00407ce4  body=6  c=1/0 ---
//   callers: FUN_00407d4c


LPVOID __stdcall TlsGetValue(DWORD dwTlsIndex)

{
  LPVOID pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00407ce4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = TlsGetValue(dwTlsIndex);
  return pvVar1;
}


// --- TlsSetValue  @00407cec  body=6  c=1/0 ---
//   callers: FUN_00407d08


BOOL __stdcall TlsSetValue(DWORD dwTlsIndex,LPVOID lpTlsValue)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00407cec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = TlsSetValue(dwTlsIndex,lpTlsValue);
  return BVar1;
}


// --- ToAscii  @00408e6c  body=6  c=1/0 ---
//   callers: FUN_005a2204


int __stdcall ToAscii(UINT uVirtKey,UINT uScanCode,BYTE *lpKeyState,LPWORD lpChar,UINT uFlags)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = ToAscii(uVirtKey,uScanCode,lpKeyState,lpChar,uFlags);
  return iVar1;
}


// --- TrackPopupMenu  @00408e74  body=6  c=0/0 ---


BOOL __stdcall
TrackPopupMenu(HMENU hMenu,UINT uFlags,int x,int y,int nReserved,HWND hWnd,RECT *prcRect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = TrackPopupMenu(hMenu,uFlags,x,y,nReserved,hWnd,prcRect);
  return BVar1;
}


// --- TranslateMDISysAccel  @00408e7c  body=6  c=1/0 ---
//   callers: FUN_0047c488


BOOL __stdcall TranslateMDISysAccel(HWND hWndClient,LPMSG lpMsg)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = TranslateMDISysAccel(hWndClient,lpMsg);
  return BVar1;
}


// --- TranslateMessage  @00408e84  body=6  c=2/0 ---
//   callers: FUN_0047c630, FUN_005f9b94


BOOL __stdcall TranslateMessage(MSG *lpMsg)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = TranslateMessage(lpMsg);
  return BVar1;
}


// --- UnhandledExceptionFilter  @00401338  body=6  c=2/0 ---
//   callers: FUN_00404a68, FUN_00404b94


LONG __stdcall UnhandledExceptionFilter(_EXCEPTION_POINTERS *ExceptionInfo)

{
  LONG LVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401338. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  LVar1 = UnhandledExceptionFilter(ExceptionInfo);
  return LVar1;
}


// --- UnhookWindowsHookEx  @00408e8c  body=6  c=5/0 ---
//   callers: FUN_0045e740, FUN_0045e82c, FUN_0047b0c0, FUN_00577cd4, FUN_008e0b10


BOOL __stdcall UnhookWindowsHookEx(HHOOK hhk)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e8c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = UnhookWindowsHookEx(hhk);
  return BVar1;
}


// --- UnionRect  @00408e94  body=6  c=4/0 ---
//   callers: FUN_005e8f58, FUN_008acad0, FUN_008acc50, FUN_008bb6f4


BOOL __stdcall UnionRect(LPRECT lprcDst,RECT *lprcSrc1,RECT *lprcSrc2)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e94. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = UnionRect(lprcDst,lprcSrc1,lprcSrc2);
  return BVar1;
}


// --- UnrealizeObject  @00408794  body=6  c=1/0 ---
//   callers: FUN_00432e20


BOOL __stdcall UnrealizeObject(HGDIOBJ h)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408794. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = UnrealizeObject(h);
  return BVar1;
}


// --- UnregisterClassA  @00408e9c  body=6  c=2/0 ---
//   callers: FUN_0042f520, FUN_0048f2dc


BOOL __stdcall UnregisterClassA(LPCSTR lpClassName,HINSTANCE hInstance)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408e9c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = UnregisterClassA(lpClassName,hInstance);
  return BVar1;
}


// --- UnregisterClassW  @00408ea4  body=6  c=1/0 ---
//   callers: FUN_008e38f0


BOOL __stdcall UnregisterClassW(LPCWSTR lpClassName,HINSTANCE hInstance)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ea4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = UnregisterClassW(lpClassName,hInstance);
  return BVar1;
}


// --- UnregisterHotKey  @00408eac  body=6  c=1/0 ---
//   callers: FUN_008f07e4


BOOL __stdcall UnregisterHotKey(HWND hWnd,int id)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408eac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = UnregisterHotKey(hWnd,id);
  return BVar1;
}


// --- UpdateWindow  @00408eb4  body=6  c=1/0 ---
//   callers: FUN_004921f8


BOOL __stdcall UpdateWindow(HWND hWnd)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408eb4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = UpdateWindow(hWnd);
  return BVar1;
}


// --- ValidateAIRegionHandle  @0070631c  body=58  c=47/1 ---
//   callees: _System_IsClass
//   callers: AIRegionDoClearObjectsByHandle, AIRegionDoScanObjectsByHandle, AIRegionDoScanObjectsExtByHandle, AIRegionDoUpdateObject, ... +43 more


/* anonymous-named: (handle is TAIRegion) ? handle : 0. Same pattern. ~30 callers from
   AIRegion*ByHandle functions. */

int ValidateAIRegionHandle(undefined *root,int handle)

{
  bool bVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_0070634f;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  bVar1 = _System_IsClass((undefined *)handle,(undefined *)&PTR_FUN_007664ec);
  if (!bVar1) {
    handle = 0;
  }
  *in_FS_OFFSET = uStack_1c;
  return handle;
}


// --- ValidateGameObjectHandle  @00706090  body=58  c=687/1 ---
//   callees: _System_IsClass
//   callers: AIRegionDoUpdateObject, AddNewDecalByLibName, AssignTrackPointFromParent, BehaviourClear, ... +683 more


/* anonymous-named: (handle is TGameObject) ? handle : 0. Type-checked handle resolution. 687+
   callers â used by every Get*ByHandle GameObject function as the first guard. Internally
   calls _System_IsClass with PTR_FUN_007c31ac (TGameObject vtable). */

TGameObject * ValidateGameObjectHandle(undefined *root,int handle)

{
  bool bVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_007060c3;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  bVar1 = _System_IsClass((undefined *)handle,(undefined *)&PTR_FUN_007c31ac);
  if (!bVar1) {
    handle = 0;
  }
  *in_FS_OFFSET = uStack_1c;
  return (TGameObject *)handle;
}


// --- ValidatePlayerHandle  @00706180  body=58  c=220/1 ---
//   callees: _System_IsClass
//   callers: AddPlayerEnemyPlayerByHandle, AddPlayerFriendPlayerByHandle, ApplyPlayerStretchBrush, ClearEnemyPlayersByHandle, ... +216 more


/* anonymous-named: (handle is TPlayer) ? handle : 0. Same pattern as
   ValidateGameObjectHandle/StateMachineHandle, but for class with vtable at DAT_007899cc. ~80
   callers from Player* functions. */

TPlayer * ValidatePlayerHandle(undefined *root,int handle)

{
  bool bVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_007061b3;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  bVar1 = _System_IsClass((undefined *)handle,&DAT_007899cc);
  if (!bVar1) {
    handle = 0;
  }
  *in_FS_OFFSET = uStack_1c;
  return (TPlayer *)handle;
}


// --- ValidateRect  @00408ebc  body=6  c=1/0 ---
//   callers: FUN_005e9960


BOOL __stdcall ValidateRect(HWND hWnd,RECT *lpRect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ebc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = ValidateRect(hWnd,lpRect);
  return BVar1;
}


// --- ValidateStateMachineHandle  @00706000  body=58  c=50/1 ---
//   callees: _System_IsClass
//   callers: ArgumentsToSerialTypes, GetTagObjectByStateMachine, RecordCustomBeginStateMachine, StateDirectExecuteByHnd, ... +46 more


/* anonymous-named: (handle is TStateMachine) ? handle : 0. Same pattern as ValidateGameObjectHandle
   but for SM (DAT_008624a8 vtable). 50+ callers from all StateMachine* DWS functions. */

TStateMachine * ValidateStateMachineHandle(undefined *root,int handle)

{
  bool bVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00706033;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  bVar1 = _System_IsClass((undefined *)handle,&DAT_008624a8);
  if (!bVar1) {
    handle = 0;
  }
  *in_FS_OFFSET = uStack_1c;
  return (TStateMachine *)handle;
}


// --- VariantChangeType  @0041843c  body=6  c=0/0 ---


HRESULT __stdcall
VariantChangeType(VARIANTARG *pvargDest,VARIANTARG *pvarSrc,USHORT wFlags,VARTYPE vt)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0041843c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = VariantChangeType(pvargDest,pvarSrc,wFlags,vt);
  return HVar1;
}


// --- VariantClear  @00418424  body=6  c=2/0 ---
//   callers: FUN_004198f4, FUN_00419a70


HRESULT __stdcall VariantClear(VARIANTARG *pvarg)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00418424. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = VariantClear(pvarg);
  return HVar1;
}


// --- VariantCopy  @0041842c  body=6  c=2/0 ---
//   callers: FUN_00419c98, FUN_00419e80


HRESULT __stdcall VariantCopy(VARIANTARG *pvargDest,VARIANTARG *pvargSrc)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0041842c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = VariantCopy(pvargDest,pvargSrc);
  return HVar1;
}


// --- VariantCopyInd  @00418434  body=6  c=1/0 ---
//   callers: FUN_00419f70


HRESULT __stdcall VariantCopyInd(VARIANT *pvarDest,VARIANTARG *pvargSrc)

{
  HRESULT HVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00418434. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  HVar1 = VariantCopyInd(pvarDest,pvargSrc);
  return HVar1;
}


// --- VariantInit  @0041841c  body=6  c=34/0 ---
//   callers: FUN_00419b08, FUN_0041a1c0, FUN_0041a728, FUN_0041a764, ... +30 more


void __stdcall VariantInit(VARIANTARG *pvarg)

{
                    /* WARNING: Could not recover jumptable at 0x0041841c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  VariantInit(pvarg);
  return;
}


// --- VerQueryValueA  @004084a4  body=6  c=2/0 ---
//   callers: FUN_00411674, FUN_00891cf0


BOOL __stdcall VerQueryValueA(LPCVOID pBlock,LPCSTR lpSubBlock,LPVOID *lplpBuffer,PUINT puLen)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084a4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = VerQueryValueA(pBlock,lpSubBlock,lplpBuffer,puLen);
  return BVar1;
}


// --- VirtualAlloc  @00401494  body=6  c=3/0 ---
//   callers: FUN_0040172c, FUN_00401790, FUN_004018d0


LPVOID __stdcall VirtualAlloc(LPVOID lpAddress,SIZE_T dwSize,DWORD flAllocationType,DWORD flProtect)

{
  LPVOID pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401494. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = VirtualAlloc(lpAddress,dwSize,flAllocationType,flProtect);
  return pvVar1;
}


// --- VirtualAlloc  @00401494  body=6  c=3/0 ---
//   callers: FUN_0040172c, FUN_00401790, FUN_004018d0


LPVOID __stdcall VirtualAlloc(LPVOID lpAddress,SIZE_T dwSize,DWORD flAllocationType,DWORD flProtect)

{
  LPVOID pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401494. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = VirtualAlloc(lpAddress,dwSize,flAllocationType,flProtect);
  return pvVar1;
}


// --- VirtualFree  @0040149c  body=6  c=5/0 ---
//   callers: FUN_0040172c, FUN_00401790, FUN_00401808, FUN_00401990, FUN_00401da4


BOOL __stdcall VirtualFree(LPVOID lpAddress,SIZE_T dwSize,DWORD dwFreeType)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040149c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = VirtualFree(lpAddress,dwSize,dwFreeType);
  return BVar1;
}


// --- VirtualFree  @0040149c  body=6  c=5/0 ---
//   callers: FUN_0040172c, FUN_00401790, FUN_00401808, FUN_00401990, FUN_00401da4


BOOL __stdcall VirtualFree(LPVOID lpAddress,SIZE_T dwSize,DWORD dwFreeType)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040149c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = VirtualFree(lpAddress,dwSize,dwFreeType);
  return BVar1;
}


// --- VirtualProtect  @0040844c  body=6  c=3/0 ---
//   callers: FUN_0041486c, FUN_004149f0, FUN_008e5060


BOOL __stdcall
VirtualProtect(LPVOID lpAddress,SIZE_T dwSize,DWORD flNewProtect,PDWORD lpflOldProtect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040844c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = VirtualProtect(lpAddress,dwSize,flNewProtect,lpflOldProtect);
  return BVar1;
}


// --- VirtualProtect  @0040844c  body=6  c=3/0 ---
//   callers: FUN_0041486c, FUN_004149f0, FUN_008e5060


BOOL __stdcall
VirtualProtect(LPVOID lpAddress,SIZE_T dwSize,DWORD flNewProtect,PDWORD lpflOldProtect)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040844c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = VirtualProtect(lpAddress,dwSize,flNewProtect,lpflOldProtect);
  return BVar1;
}


// --- VirtualQuery  @00401410  body=6  c=1/0 ---
//   callers: FUN_00406eec


SIZE_T __stdcall VirtualQuery(LPCVOID lpAddress,PMEMORY_BASIC_INFORMATION lpBuffer,SIZE_T dwLength)

{
  SIZE_T SVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401410. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SVar1 = VirtualQuery(lpAddress,lpBuffer,dwLength);
  return SVar1;
}


// --- VirtualQuery  @00401410  body=6  c=1/0 ---
//   callers: FUN_00406eec


SIZE_T __stdcall VirtualQuery(LPCVOID lpAddress,PMEMORY_BASIC_INFORMATION lpBuffer,SIZE_T dwLength)

{
  SIZE_T SVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401410. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SVar1 = VirtualQuery(lpAddress,lpBuffer,dwLength);
  return SVar1;
}


// --- VkKeyScanA  @00408ec4  body=6  c=1/0 ---
//   callers: FUN_005f9f3c


SHORT __stdcall VkKeyScanA(CHAR ch)

{
  SHORT SVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ec4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SVar1 = VkKeyScanA(ch);
  return SVar1;
}


// --- VkKeyScanW  @00408ecc  body=6  c=1/0 ---
//   callers: FUN_008e0d84


SHORT __stdcall VkKeyScanW(WCHAR ch)

{
  SHORT SVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ecc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SVar1 = VkKeyScanW(ch);
  return SVar1;
}


// --- WSAAsyncGetHostByName  @005a2ff8  body=6  c=1/0 ---
//   callers: FUN_005ab07c


HANDLE __stdcall WSAAsyncGetHostByName(HWND hWnd,u_int wMsg,char *name,char *buf,int buflen)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2ff8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = WSAAsyncGetHostByName(hWnd,wMsg,name,buf,buflen);
  return pvVar1;
}


// --- WSAAsyncGetServByName  @005a3000  body=6  c=1/0 ---
//   callers: FUN_005ab07c


HANDLE __stdcall
WSAAsyncGetServByName(HWND hWnd,u_int wMsg,char *name,char *proto,char *buf,int buflen)

{
  HANDLE pvVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a3000. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pvVar1 = WSAAsyncGetServByName(hWnd,wMsg,name,proto,buf,buflen);
  return pvVar1;
}


// --- WSAAsyncSelect  @005a2ff0  body=6  c=1/0 ---
//   callers: FUN_005ab4c0


int __stdcall WSAAsyncSelect(SOCKET s,HWND hWnd,u_int wMsg,long lEvent)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2ff0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = WSAAsyncSelect(s,hWnd,wMsg,lEvent);
  return iVar1;
}


// --- WSACancelAsyncRequest  @005a3008  body=6  c=1/0 ---
//   callers: FUN_005aba6c


int __stdcall WSACancelAsyncRequest(HANDLE hAsyncTaskHandle)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a3008. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = WSACancelAsyncRequest(hAsyncTaskHandle);
  return iVar1;
}


// --- WSACleanup  @005a3020  body=6  c=1/0 ---
//   callers: FUN_005aaef4


int __stdcall WSACleanup(void)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a3020. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = WSACleanup();
  return iVar1;
}


// --- WSAGetLastError  @005a3010  body=6  c=4/0 ---
//   callers: FUN_005aad90, FUN_005abc28, FUN_005abdb0, FUN_005abf38


int __stdcall WSAGetLastError(void)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a3010. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = WSAGetLastError();
  return iVar1;
}


// --- WSAStartup  @005a3018  body=6  c=1/0 ---
//   callers: FUN_005aae48


int __stdcall WSAStartup(WORD wVersionRequired,LPWSADATA lpWSAData)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a3018. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = WSAStartup(wVersionRequired,lpWSAData);
  return iVar1;
}


// --- WaitForSingleObject  @00408464  body=6  c=7/0 ---
//   callers: FUN_00412924, FUN_00412934, FUN_0042dc10, FUN_0042e100, FUN_0042e31c, FUN_0043c5dc, FUN_0047b0c0


DWORD __stdcall WaitForSingleObject(HANDLE hHandle,DWORD dwMilliseconds)

{
  DWORD DVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408464. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  DVar1 = WaitForSingleObject(hHandle,dwMilliseconds);
  return DVar1;
}


// --- WaitMessage  @00408ed4  body=6  c=1/0 ---
//   callers: FUN_0047d080


BOOL __stdcall WaitMessage(void)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ed4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = WaitMessage();
  return BVar1;
}


// --- WideCharToMultiByte  @00401408  body=6  c=1/0 ---
//   callers: FUN_00405520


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


// --- WideCharToMultiByte  @00401408  body=6  c=1/0 ---
//   callers: FUN_00405520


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


// --- WinHelpA  @00408edc  body=6  c=5/0 ---
//   callers: FUN_0046e760, FUN_0046e7e8, FUN_0046e934, FUN_0046e9e8, FUN_0046eed4


BOOL __stdcall WinHelpA(HWND hWndMain,LPCSTR lpszHelp,UINT uCommand,ULONG_PTR dwData)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408edc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = WinHelpA(hWndMain,lpszHelp,uCommand,dwData);
  return BVar1;
}


// --- WindowFromDC  @00408ee4  body=6  c=0/0 ---


HWND __stdcall WindowFromDC(HDC hDC)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408ee4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = WindowFromDC(hDC);
  return pHVar1;
}


// --- WindowFromPoint  @00408eec  body=6  c=3/0 ---
//   callers: FUN_0047a7d4, FUN_004898d0, FUN_0048a384


HWND __stdcall WindowFromPoint(POINT Point)

{
  HWND pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408eec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = WindowFromPoint(Point);
  return pHVar1;
}


// --- WriteFile  @00401340  body=6  c=1/0 ---
//   callers: FUN_004051d8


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


// --- WriteFile  @00401340  body=6  c=1/0 ---
//   callers: FUN_004051d8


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


// --- _Behaviour_GetBaseObject  @004cc5c8  body=14  c=76/0 ---
//   callers: FUN_004cc5d8, FUN_005161d0, FUN_005165a8, FUN_00516c9c, ... +72 more


/* anonymous-named: Return the TGameObject that owns this behaviour. Used by GetBehaviourBaseObject.
    */

undefined4 _Behaviour_GetBaseObject(int param_1)

{
  if (*(int *)(param_1 + 4) != 0) {
    return *(undefined4 *)(*(int *)(param_1 + 4) + 4);
  }
  return 0;
}


// --- _Behaviour_GetIndex  @004c45e8  body=21  c=4/1 ---
//   callees: FUN_00424dac
//   callers: FUN_004c458c, FUN_004c4ab0, FUN_0062b754, GetBehaviourIndex


/* anonymous-named: Return the behaviour's index in its parent's behaviour-list. Used by
   GetBehaviourIndex. */

undefined4 _Behaviour_GetIndex(int param_1)

{
  undefined4 uVar1;
  
  if (*(int *)(param_1 + 4) != 0) {
    uVar1 = FUN_00424dac(*(undefined4 *)(*(int *)(param_1 + 4) + 8),param_1);
    return uVar1;
  }
  return 0xffffffff;
}


// --- _CollectionB_Count  @0089909c  body=7  c=74/0 ---
//   callers: AmbientThreadListImportFile, FUN_004f1a78, FUN_004f26dc, FUN_00543620, ... +70 more


/* anonymous-named: Count for a sibling collection class with items-container at obj.+4 (vs +8 in
   _Collection_Count). Returns *(*(obj+4)+0xc). Used by Parser and similar wrappers. */

undefined4 _CollectionB_Count(int param_1)

{
  return *(undefined4 *)(*(int *)(param_1 + 4) + 0xc);
}


// --- _Collection_Add  @0089dd90  body=44  c=259/1 ---
//   callees: _Collection_SetCapacity
//   callers: AddFOWObjects, AddFOWPlayers, DebugDrawLine, FUN_004c9e8c, ... +255 more


/* anonymous-named: Generic Add: grows capacity if needed (via FUN_0089e0c8), appends value,
   increments count, returns old count (insertion index). Collection layout: +8 items, +0xc count,
   +0x10 capacity, +0x14 grow_amount. */

int _Collection_Add(TCollection_Internal *self,undefined *value)

{
  int iVar1;
  
  iVar1 = self->count;
  if (iVar1 == self->capacity) {
    _Collection_SetCapacity(self,self->capacity + self->grow_amount);
  }
  self->items[iVar1] = value;
  self->count = self->count + 1;
  return iVar1;
}


// --- _Collection_BaseInit  @0089d73c  body=53  c=7/3 ---
//   callees: _System_FinalizeRecord, _System_FinallyHandler, _TObject_AfterConstructionFrame
//   callers: FUN_004a943c, FUN_004f7318, FUN_004f7b1c, FUN_004f8b4c, FUN_0050631c, FUN_00888df4, _Collection_Create


/* anonymous-named: Base-class init helper for _Collection (and siblings). Sets up SEH finally
   frame, calls _TObject_AfterConstructionFrame if needed. Wraps the parent-class constructor for
   the _Collection hierarchy. */

undefined * _Collection_BaseInit(undefined *param_1,char param_2)

{
  char extraout_DL;
  char cVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  
  cVar1 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)_TObject_AfterConstructionFrame();
    cVar1 = extraout_DL;
  }
  _System_FinallyHandler(param_1,0);
  if (cVar1 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_18;
  }
  return param_1;
}


// --- _Collection_Count  @00425ddc  body=7  c=379/0 ---
//   callers: CountGroup, CountGroupByHandle, CountOfAIRegions, FUN_00424a64, ... +375 more


/* anonymous-named: Generic count getter for a TList-like collection-owner: returns
   *(int*)(*(obj+8)+8). Pattern: obj has items-collection at +8, count at +8 of that. 379+ callers
   â CountOf*/CountGroup* delegate here. */

int _Collection_Count(TCollection_Internal *self)

{
  return (int)self->items[2];
}


// --- _Collection_Create  @0089dd0c  body=64  c=154/3 ---
//   callees: _Collection_BaseInit, _System_FinalizeRecord, _TObject_AfterConstructionFrame
//   callers: FUN_004c9e6c, FUN_004c9e8c, FUN_004cbba0, FUN_004cbfb4, ... +150 more


/* anonymous-named: Generic constructor for the same collection: +0x18 = 1, +0x14 grow_amount = 16,
   FUN_0089d73c inits storage. */

undefined * _Collection_Create(undefined *param_1,char param_2)

{
  char extraout_DL;
  char cVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  
  cVar1 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)_TObject_AfterConstructionFrame();
    cVar1 = extraout_DL;
  }
  param_1[0x18] = 1;
  _Collection_BaseInit(param_1,0);
  *(undefined4 *)(param_1 + 0x14) = 0x10;
  if (cVar1 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_18;
  }
  return param_1;
}


// --- _Collection_GetItem  @0089df30  body=7  c=333/0 ---
//   callers: ArrayGetValueByIndex, DebugDrawClean, FUN_004cab18, FUN_004cbc90, ... +329 more


/* anonymous-named: Generic Items[i] for the same collection: returns (*(obj+8))[idx]. 333+ callers
   â *ByIndex DWS functions delegate here. */

undefined * _Collection_GetItem(TCollection_Internal *self,int idx)

{
  return self->items[idx];
}


// --- _Collection_GetItemBounded  @008990a4  body=39  c=125/2 ---
//   callees: _CollectionB_Count, _Collection_GetItem
//   callers: AmbientThreadListImportFile, FUN_004f1a78, FUN_004f26dc, FUN_0051186c, ... +121 more


/* anonymous-named: Bounds-checked Items[i] for a _Collection-like object: if 0 <= idx < count,
   returns items[idx]; else returns 0. 125+ callers. */

undefined * _Collection_GetItemBounded(int param_1,int param_2)

{
  int iVar1;
  undefined *puVar2;
  
  if (-1 < param_2) {
    iVar1 = _CollectionB_Count(param_1);
    if (param_2 < iVar1) {
      puVar2 = _Collection_GetItem(*(TCollection_Internal **)(param_1 + 4),param_2);
      return puVar2;
    }
  }
  return (undefined *)0x0;
}


// --- _Collection_HighIndex  @00406b7c  body=7  c=151/1 ---
//   callees: FUN_00406b74
//   callers: FUN_0040cb60, FUN_0042087c, FUN_004a0844, FUN_004a0d74, ... +147 more


/* anonymous-named: Returns Count-1 for a collection (Delphi High(Items)). Wraps FUN_00406b74 and
   subtracts 1. 151+ callers. */

int _Collection_HighIndex(TCollection_Internal *self)

{
  int iVar1;
  
  iVar1 = FUN_00406b74();
  return iVar1 + -1;
}


// --- _Collection_IndexOf  @0089df38  body=71  c=89/0 ---
//   callers: AddFOWObjects, AddFOWPlayers, ArrayGetIndexByValue, FUN_004cb730, ... +85 more


/* anonymous-named: Linear search through a _Collection's items: iterate (*(obj+8)) comparing each
   to param_2. Returns 0-based index or -1. 90+ callers. */

int _Collection_IndexOf(TCollection_Internal *self,undefined *value)

{
  int iVar1;
  int iVar2;
  undefined **ppuVar3;
  bool bVar4;
  int local_14;
  
  iVar1 = self->count;
  bVar4 = iVar1 == 0;
  if (iVar1 < 1) {
    local_14 = -1;
  }
  else {
    iVar2 = iVar1;
    ppuVar3 = self->items;
    do {
      if (iVar2 == 0) break;
      iVar2 = iVar2 + -1;
      bVar4 = value == *ppuVar3;
      ppuVar3 = ppuVar3 + 1;
    } while (!bVar4);
    if (bVar4) {
      local_14 = (iVar1 - iVar2) + -1;
    }
    else {
      local_14 = -1;
    }
  }
  return local_14;
}


// --- _Collection_SetCapacity  @0089e0c8  body=38  c=11/1 ---
//   callees: FUN_00402ecc
//   callers: FUN_00731e9c, FUN_00774038, FUN_0078ef74, FUN_00828694, ... +7 more


/* anonymous-named: Resize the items buffer of a _Collection: realloc to N*4 bytes, update +0x10
   capacity, truncate +0xc count if it exceeded N. Called from _Collection_Add when count ==
   capacity to grow. */

void _Collection_SetCapacity(TCollection_Internal *self,int new_capacity)

{
  if (new_capacity != self->capacity) {
    if (new_capacity < self->count) {
      self->count = new_capacity;
    }
    FUN_00402ecc(&self->items,new_capacity << 2);
    self->capacity = new_capacity;
  }
  return;
}


// --- _GetLocaleInfoLanguageA  @00407b38  body=102  c=0/4 ---
//   callees: FUN_00403c80, FUN_00405670, GetLocaleInfoA, _System_LStrClr


/* anonymous-named: Wraps WinAPI GetLocaleInfoA with LOCALE_SISO639LANGNAME (0x1004) â returns
   2-letter language code. */

void _GetLocaleInfoLanguageA(LCID param_1)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  char *local_14;
  CHAR local_f [7];
  undefined4 local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_14 = (char *)0x0;
  puStack_20 = &LAB_00407b9e;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  GetLocaleInfoA(param_1,0x1004,local_f,7);
  FUN_00405670(&local_14,local_f,7);
  FUN_00403c80(local_14,&local_8);
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_00407ba5;
  puStack_20 = (undefined1 *)0x407b9d;
  _System_LStrClr(&local_14);
  return;
}


// --- _GroupStruct_GetHandle  @007b03c0  body=60  c=34/3 ---
//   callees: FUN_00425a7c, FUN_0078e2b0, FUN_007b049c
//   callers: CreateGroup, CreateGroupByPlHandle, FUN_007681bc, FUN_007c965c, ... +30 more


/* anonymous-named: Extract group handle from group-struct pointer (TGroup at TGameObject.+0xac).
   Used by GetGameObjectGrHandleByHandle. */

uint _GroupStruct_GetHandle(int param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined4 local_8;
  
  if (param_1 == 0) {
    local_8 = 0;
  }
  else {
    FUN_007b049c(param_1);
    uVar1 = FUN_0078e2b0();
    uVar2 = FUN_00425a7c(param_1);
    local_8 = CONCAT22(uVar2,uVar1) | 0x80008000;
  }
  return local_8;
}


// --- _Group_GetCount  @007b1f4c  body=7  c=68/0 ---
//   callers: CalcGroupUnitsMinMaxDistanceByHandle, CreatePoolGameObjectHandle, DoGroupProcLogic0, FUN_005d71a0, ... +64 more


/* anonymous-named: Count of GameObjects in a TGroup. Used by GetGroupCountGameObjectsByHandle. */

undefined4 _Group_GetCount(int param_1)

{
  return *(undefined4 *)(*(int *)(param_1 + 0x10) + 0xc);
}


// --- _Group_GetRadius  @007bfc9c  body=124  c=1/4 ---
//   callees: FUN_004a3910, FUN_007be1c0, FUN_007be2ac, FUN_007be398
//   callers: GroupGetRadiusByHandle


/* anonymous-named: Compute TGroup's bounding radius (likely max distance from center to any
   member). Used by GroupGetRadiusByHandle. */

void _Group_GetRadius(undefined4 param_1)

{
  undefined1 local_34 [12];
  undefined1 local_28 [12];
  undefined1 local_1c [24];
  
  FUN_007be1c0(param_1,local_34);
  FUN_007be2ac(param_1,local_28);
  FUN_007be398(param_1,local_1c);
  FUN_004a3910(local_34,local_28);
  FUN_004a3910(local_34,local_1c);
  return;
}


// --- _LoadStringResourceA  @00407ae0  body=87  c=129/4 ---
//   callees: FUN_004054f0, FUN_004055f8, FUN_00406f64, LoadStringA
//   callers: FUN_004050c0, FUN_004050e4, FUN_00410658, FUN_00410e90, ... +125 more


/* anonymous-named: Wraps WinAPI LoadStringA â load string from resource by ID into buffer.
   Used in locale-loading paths. */

void _LoadStringResourceA(undefined4 *param_1,undefined4 param_2)

{
  HINSTANCE hInstance;
  UINT uID;
  undefined4 **lpBuffer;
  int iVar1;
  undefined4 *local_1008 [1024];
  
  lpBuffer = local_1008;
  if (param_1 != (undefined4 *)0x0) {
    local_1008[0] = param_1;
    if ((int)param_1[1] < 0x10000) {
      iVar1 = 0x1000;
      uID = param_1[1];
      hInstance = (HINSTANCE)FUN_00406f64(*(undefined4 *)*param_1);
      iVar1 = LoadStringA(hInstance,uID,(LPSTR)lpBuffer,iVar1);
      FUN_004054f0(param_2,local_1008,iVar1);
    }
    else {
      FUN_004055f8(param_2,param_1[1]);
    }
  }
  return;
}


// --- _LocaleString_LookupByIndex  @00846dc4  body=29  c=3/1 ---
//   callees: _System_LStrAsg
//   callers: GetPlayerControlMode, GetPlayerControlModeByHandle, GetPlayerControlModeByIndex


/* anonymous-named: Returns localized string by index (or default if 0). Used in
   GetPlayerControlMode to map mode-byte to readable string. */

void _LocaleString_LookupByIndex(byte param_1,char **param_2)

{
  _System_LStrAsg(param_2,*(char **)(PTR_PTR_008fbcbc + (uint)param_1 * 4));
  return;
}


// --- _PChar_NullToEmpty  @004058c0  body=11  c=187/0 ---
//   callers: AddProcAddress, FUN_00403780, FUN_00407940, FUN_004079ec, ... +183 more


/* anonymous-named: Returns param if non-null, else &DAT_004058c5 (static empty string). Used by API
   wrappers (LoadLibrary, GetProcAddress, OpenURL) to avoid passing NULL to WinAPI expecting PChar.
    */

undefined * _PChar_NullToEmpty(undefined *param_1)

{
  if (param_1 != (undefined *)0x0) {
    return param_1;
  }
  return &DAT_004058c5;
}


// --- _ParserCollection_Count  @008959b0  body=7  c=142/0 ---
//   callers: FUN_004eed04, FUN_004eee8c, FUN_0050c7bc, FUN_00546dbc, ... +138 more


/* anonymous-named: Like _Collection_Count but for the Parser-class collection: items at obj.+0xc,
   count at +0xc of that. Used by all ParserGet*Count/index. */

undefined4 _ParserCollection_Count(int param_1)

{
  return *(undefined4 *)(*(int *)(param_1 + 0xc) + 0xc);
}


// --- _ParserCollection_GetItem  @00895d5c  body=19  c=137/1 ---
//   callees: _Collection_GetItem
//   callers: FUN_004eed04, FUN_004eee8c, FUN_0050c7bc, FUN_00546dbc, ... +133 more


/* anonymous-named: Like _Collection_GetItem but for the Parser collection: items at obj.+0xc. Used
   by ParserGet*ByIndex. */

void _ParserCollection_GetItem(int param_1,int param_2)

{
  _Collection_GetItem(*(TCollection_Internal **)(param_1 + 0xc),param_2);
  return;
}


// --- _PathThread_Clean  @007d75b8  body=15  c=3/1 ---
//   callees: FUN_0084e1f8
//   callers: FUN_00717b7c, FastClearPlayers, PathDataThreadSafeClean


/* anonymous-named: Call FUN_0084e1f8(inner) â clear pending tasks. */

void _PathThread_Clean(int param_1)

{
  if (*(int *)(param_1 + 0x58) != 0) {
    FUN_0084e1f8(*(int *)(param_1 + 0x58));
  }
  return;
}


// --- _PathThread_GetCount  @007d761c  body=18  c=2/1 ---
//   callees: FUN_0084e098
//   callers: FUN_00717b7c, PathDataThreadCount


/* anonymous-named: Read thread count via FUN_0084e098(inner). Returns 0 if inner null. */

undefined4 _PathThread_GetCount(int param_1)

{
  undefined4 uVar1;
  
  if (*(int *)(param_1 + 0x58) != 0) {
    uVar1 = FUN_0084e098(*(int *)(param_1 + 0x58));
    return uVar1;
  }
  return 0;
}


// --- _PathThread_IsSuspended  @007d75a8  body=14  c=1/0 ---
//   callers: PathDataThreadSuspended


/* anonymous-named: Returns the byte at inner+0xe â the suspended flag. */

undefined1 _PathThread_IsSuspended(int param_1)

{
  if (*(int *)(param_1 + 0x58) != 0) {
    return *(undefined1 *)(*(int *)(param_1 + 0x58) + 0xe);
  }
  return 1;
}


// --- _PathThread_Resume  @007d750c  body=21  c=5/1 ---
//   callees: FUN_0042e2ec
//   callers: FUN_0071228c, FUN_007130a0, FUN_00714270, FUN_007145d4, PathDataThreadResume


/* anonymous-named: Call FUN_0042e2ec on inner if it IS suspended (inner+0xe != 0). */

void _PathThread_Resume(int param_1)

{
  int iVar1;
  
  iVar1 = *(int *)(param_1 + 0x58);
  if ((iVar1 != 0) && (*(char *)(iVar1 + 0xe) != '\0')) {
    FUN_0042e2ec(iVar1);
  }
  return;
}


// --- _PathThread_Suspend  @007d74f4  body=21  c=5/1 ---
//   callees: FUN_0042e280
//   callers: FUN_0071228c, FUN_007130a0, FUN_00714270, FUN_007145d4, PathDataThreadSuspend


/* anonymous-named: Call FUN_0042e280 on inner if it's not already suspended (inner+0xe == 0). */

void _PathThread_Suspend(int param_1)

{
  int iVar1;
  
  iVar1 = *(int *)(param_1 + 0x58);
  if ((iVar1 != 0) && (*(char *)(iVar1 + 0xe) == '\0')) {
    FUN_0042e280(iVar1);
  }
  return;
}


// --- _PathThread_Terminate  @007d7598  body=15  c=1/1 ---
//   callees: FUN_0084e1d0
//   callers: PathDataThreadTerminate


/* anonymous-named: Call FUN_0084e1d0(inner) â terminate the thread cleanly. */

void _PathThread_Terminate(int param_1)

{
  if (*(int *)(param_1 + 0x58) != 0) {
    FUN_0084e1d0(*(int *)(param_1 + 0x58));
  }
  return;
}


// --- _PlayerCollection_IndexOfGameObject  @0078edf8  body=9  c=2/1 ---
//   callees: FUN_0078e108
//   callers: FUN_007c965c, GetGameObjectIndexByHandle


/* anonymous-named: Player's collection: find GameObject's index in player's owned list. Used by
   GetGameObjectIndexByHandle. */

void _PlayerCollection_IndexOfGameObject(int param_1)

{
  FUN_0078e108(*(undefined4 *)(param_1 + 0x18));
  return;
}


// --- _PlayersCollection_Count  @0078fff4  body=7  c=27/0 ---
//   callers: FUN_007130a0, FUN_00714940, FUN_0077621c, FUN_0078e4c0, ... +23 more


/* anonymous-named: Returns total number of players. Body: 5 bytes â trivial accessor. */

undefined4 _PlayersCollection_Count(int param_1)

{
  return *(undefined4 *)(*(int *)(param_1 + 0x30) + 0xc);
}


// --- _PlayersCollection_FindByName  @0078f90c  body=122  c=59/5 ---
//   callees: FUN_0078f8e4, _PlayersCollection_Count, _System_LStrAddRef, _System_LStrClr, _System_LStrEqu
//   callers: CountGroup, CreateGroup, CreatePlayerGameObject, CreatePlayerGameObject2, ... +55 more


/* anonymous-named: Find TPlayer in players-collection by name string. Called by
   GetPlayerControlMode, GetPlayerStatic, GetPlayerCountOfGameObjects etc. when caller uses
   player-name form. */

void _PlayersCollection_FindByName(undefined4 param_1,char *param_2)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  char *local_8;
  
  puStack_1c = (undefined1 *)0x78f922;
  local_8 = param_2;
  _System_LStrAddRef(param_2);
  puStack_20 = &LAB_0078f986;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  puStack_1c = &stack0xfffffffc;
  iVar2 = _PlayersCollection_Count(param_1);
  if (-1 < iVar2 + -1) {
    iVar4 = 0;
    do {
      iVar3 = FUN_0078f8e4(param_1,iVar4);
      bVar1 = _System_LStrEqu(*(char **)(iVar3 + 0xc),local_8);
      if (bVar1) {
        FUN_0078f8e4(param_1,iVar4);
        break;
      }
      iVar4 = iVar4 + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_0078f98d;
  puStack_20 = (undefined1 *)0x78f985;
  _System_LStrClr(&local_8);
  return;
}


// --- _RecordManager_BeginTagWrite  @00733590  body=531  c=5/11 ---
//   callees: FUN_005b3d08, FUN_005b4544, FUN_00734134, FUN_00734178, FUN_007341a4, FUN_008ce250, GetGUIRoot, _StateMachine_GetStateCount, ... +3 more
//   callers: RecordCustomBegin, RecordCustomBeginGUI, RecordCustomBeginMap, RecordCustomBeginStateMachine, RecordCustomBeginTagObject


/* anonymous-named: Polymorphic tag-write entry point for RecordManager. Dispatches by object class
   (TGameObject vs alternative TClass at PTR_FUN_007af634), opens binary write buffer at +0x118.
   Used by RecordCustomBeginTagObject/StateMachine/GUI/Map and RecordSynchBegin* â core
   sync/replay write entry. */

undefined1 _RecordManager_BeginTagWrite(int param_1,int param_2,uint param_3)

{
  undefined *obj;
  bool bVar1;
  int iVar2;
  undefined *puVar3;
  undefined4 uVar4;
  char cVar5;
  uint local_18;
  undefined1 local_14;
  undefined1 local_13;
  undefined1 local_12 [2];
  
  local_14 = 0;
  local_18 = param_3;
  if (*(int *)(param_1 + 0x118) == 0) {
    if (((((param_2 != 0) && (*(int *)(param_2 + 0x10) != 0)) && (1 < *(byte *)(param_1 + 0xf1))) &&
        ((*(char *)(param_1 + 0x130) != '\0' &&
         ((*(char *)(param_1 + 0xf1) != '\x03' || (*(char *)(param_1 + 0xe8) == '\x03')))))) &&
       ((-1 < (int)param_3 &&
        (iVar2 = _StateMachine_GetStateCount(param_2), (int)local_18 <= iVar2 + -1)))) {
      local_14 = 1;
      obj = *(undefined **)(param_2 + 0x10);
      bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_007c31ac);
      if (bVar1) {
        cVar5 = '\x02';
      }
      else {
        bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_007af634);
        if (bVar1) {
          cVar5 = '\x01';
        }
        else {
          bVar1 = _System_IsClass(obj,&DAT_007899cc);
          if (bVar1) {
            cVar5 = '\x03';
          }
          else {
            puVar3 = GetGUIRoot(*(undefined **)(param_1 + 0x70));
            if (obj == puVar3) {
              cVar5 = '\x04';
            }
            else if (*(int *)(*(int *)(param_1 + 0x70) + 0x5c) == *(int *)(param_2 + 0x10)) {
              cVar5 = '\x05';
            }
            else {
              cVar5 = '\0';
            }
          }
        }
      }
      if (cVar5 == '\0') {
        *(undefined4 *)(param_1 + 0x120) = 0;
        *(undefined4 *)(param_1 + 0x11c) = 0;
        *(undefined1 *)(param_1 + 0x124) = 0;
      }
      else {
        uVar4 = FUN_005b3d08();
        *(undefined4 *)(param_1 + 0x118) = uVar4;
        FUN_005b4544(uVar4,0);
        *(char *)(param_1 + 0x124) = cVar5;
        *(int *)(param_1 + 0x11c) = param_2;
        *(undefined4 *)(param_1 + 0x120) = *(undefined4 *)(param_2 + 0x10);
        local_13 = 0;
        _Stream_WriteBytes(*(undefined4 *)(param_1 + 0x118),&local_13,1);
        _Stream_WriteBytes(*(undefined4 *)(param_1 + 0x118),param_1 + 0x124,1);
        cVar5 = *(char *)(param_1 + 0x124);
        if (cVar5 == '\x01') {
          FUN_007341a4(param_1,*(undefined4 *)(param_1 + 0x118),*(undefined4 *)(param_1 + 0x120));
        }
        else if (cVar5 == '\x02') {
          FUN_00734134(param_1,*(undefined4 *)(param_1 + 0x118),*(undefined4 *)(param_1 + 0x120));
        }
        else if (cVar5 == '\x03') {
          FUN_00734178(param_1,*(undefined4 *)(param_1 + 0x118),*(undefined4 *)(param_1 + 0x120));
        }
        if (*(int *)(param_1 + 0x13c) < 1) {
          _Stream_WriteBytes(*(undefined4 *)(param_1 + 0x118),&local_18,4);
        }
        else {
          _Stream_WriteByteDirect(*(undefined4 *)(param_1 + 0x118),local_18 & 0xff);
        }
        local_12[0] = 0;
        _Stream_WriteBytes(*(undefined4 *)(param_1 + 0x118),local_12,1);
        local_14 = 1;
      }
    }
  }
  else {
    FUN_008ce250(0,"TXRecordManager.BeginCustomPackage in progress");
  }
  return local_14;
}


// --- _ResolveBehaviourHandle  @006d87ec  body=58  c=23/1 ---
//   callees: _System_IsClass
//   callers: BehaviourDestroy, GetBehaviourAffineVectorProperty, GetBehaviourBaseObject, GetBehaviourBoolProperty, ... +19 more


/* anonymous-named: Resolve a behaviour handle to its TBehaviour pointer (or 0). All
   Get/SetBehaviour* DWS functions call this first. Same pattern as ValidateGameObjectHandle but for
   TBehaviour. */

undefined * _ResolveBehaviourHandle(undefined *param_1)

{
  bool bVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006d881f;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  bVar1 = _System_IsClass(param_1,(undefined *)&PTR_FUN_004c66f8);
  if (!bVar1) {
    param_1 = (undefined *)0x0;
  }
  *in_FS_OFFSET = uStack_1c;
  return param_1;
}


// --- _StateMachine_GetStateByIndex  @00863aa0  body=39  c=35/2 ---
//   callees: _Collection_GetItem, _StateMachine_GetStateCount
//   callers: FUN_0056a9b4, FUN_00618c64, FUN_00705ca0, FUN_00732414, ... +31 more


/* anonymous-named: Get state record by index. Returns ptr to state record. */

undefined * _StateMachine_GetStateByIndex(int param_1,int param_2)

{
  int iVar1;
  undefined *puVar2;
  
  if (-1 < param_2) {
    iVar1 = _StateMachine_GetStateCount(param_1);
    if (param_2 < iVar1) {
      puVar2 = _Collection_GetItem(*(TCollection_Internal **)(param_1 + 0x14),param_2);
      return puVar2;
    }
  }
  return (undefined *)0x0;
}


// --- _StateMachine_GetStateByName  @00863c3c  body=203  c=41/5 ---
//   callees: FUN_008cec54, _StateMachine_GetStateByIndex, _StateMachine_GetStateCount, _System_LStrClr, _System_LStrEqu
//   callers: DoGroupProcLogic0, FUN_00617ffc, FUN_00618ca8, FUN_0073a744, ... +37 more


/* anonymous-named: Lookup SM-state by name string. First short-circuits via current state index
   (sm.+0x24), then iterates if no match. Used in RecordCustomBegin* and
   StateMachineSwitchTo/Execute. State record layout: +0x08 = name (PChar). */

void _StateMachine_GetStateByName(int param_1,char *param_2)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int *in_FS_OFFSET;
  char **ppcStack_38;
  int iStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 local_1c;
  undefined1 local_18;
  char *local_14;
  undefined1 local_10;
  char *local_c;
  char *local_8;
  
  puStack_2c = &stack0xfffffffc;
  local_c = (char *)0x0;
  puStack_30 = &LAB_00863d07;
  iStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_34;
  local_8 = param_2;
  iVar2 = _StateMachine_GetStateByIndex(param_1,*(undefined4 *)(param_1 + 0x24));
  if (iVar2 != 0) {
    ppcStack_38 = (char **)0x863c7c;
    bVar1 = _System_LStrEqu(*(char **)(iVar2 + 8),local_8);
    if (bVar1) goto LAB_00863cf1;
  }
  *(undefined4 *)(param_1 + 0x24) = 0xffffffff;
  ppcStack_38 = (char **)0x863c8e;
  iVar2 = _StateMachine_GetStateCount(param_1);
  if (-1 < iVar2 + -1) {
    iVar4 = 0;
    do {
      iVar3 = _StateMachine_GetStateByIndex(param_1,iVar4);
      ppcStack_38 = (char **)0x863cac;
      bVar1 = _System_LStrEqu(*(char **)(iVar3 + 8),local_8);
      if (bVar1) {
        *(int *)(param_1 + 0x24) = iVar4;
        break;
      }
      iVar4 = iVar4 + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  if ((*(int *)(param_1 + 0x24) == -1) && (local_8 != (char *)0x0)) {
    ppcStack_38 = &local_c;
    local_1c = *(undefined4 *)(param_1 + 0x20);
    local_18 = 0xb;
    local_14 = local_8;
    local_10 = 0xb;
    FUN_008cec54("error (%s): TXStateMachine.IndexOfState(%s)",&local_1c,1);
  }
LAB_00863cf1:
  *in_FS_OFFSET = (int)ppcStack_38;
  puStack_30 = &LAB_00863d0e;
  iStack_34 = 0x863d06;
  _System_LStrClr(&local_c);
  return;
}


// --- _StateMachine_GetStateCount  @00863b54  body=7  c=31/0 ---
//   callers: FUN_0056a9b4, FUN_00618c64, FUN_00705ca0, FUN_007359f0, ... +27 more


/* anonymous-named: Return total state count in a TStateMachine. Used by
   _StateMachine_GetStateByName as the loop bound. */

undefined4 _StateMachine_GetStateCount(int param_1)

{
  return *(undefined4 *)(*(int *)(param_1 + 0x14) + 0xc);
}


// --- _StateMachine_GetVariableInt  @0086409c  body=72  c=8/3 ---
//   callees: FUN_0040c9b4, FUN_008653e4, _System_LStrClr
//   callers: GetGUIIntValue, GetGameObjectIntValueByHandle, GetGroupIntValueByHandle, GetIntValueByName, GetMapIntValue, GetPlayerIntValueByHandle, GetUserIntValue, StateMachineGetIntValueByName


/* anonymous-named: Read int variable from a StateMachine's vars-collection (sm.+0x18). Takes (sm:
   TStateMachine*, key: PChar). Earlier name _VarsCollection_GetInt was misleading: param is a SM,
   not the vars-collection directly. Evidence: GetPlayerIntValueByHandle passes player.+0x24 (which
   is TStateMachine* per RecordCustomBeginTagObject Player branch) to this fn. */

void _StateMachine_GetVariableInt(int param_1,undefined4 param_2)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_18 = &LAB_008640e4;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  FUN_008653e4(*(undefined4 *)(param_1 + 0x18),param_2,&local_8);
  FUN_0040c9b4(local_8,0);
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_008640eb;
  puStack_18 = (undefined1 *)0x8640e3;
  _System_LStrClr(&local_8);
  return;
}


// --- _Stream_BeginBitfieldWrite  @005b4568  body=11  c=5/0 ---
//   callers: FUN_007324dc, FUN_00732a2c, FUN_00732bdc, FUN_00732d8c, RecordCustomWriteBeginBitFields


/* anonymous-named: Reset bitfield accumulator (+0x14) and mask (+0x15) to 0. Begins a bit-packing
   run. */

undefined4 _Stream_BeginBitfieldWrite(int param_1)

{
  *(undefined1 *)(param_1 + 0x14) = 0;
  *(undefined1 *)(param_1 + 0x15) = 0;
  return 1;
}


// --- _Stream_EndBitfieldWrite  @005b4574  body=31  c=5/1 ---
//   callees: _Stream_WriteByteDirect
//   callers: FUN_007324dc, FUN_00732a2c, FUN_00732bdc, FUN_00732d8c, RecordCustomWriteEndBitFields


/* anonymous-named: Flush bitfield accumulator: if mask != 0 (have pending bits), writes the
   accumulator byte via _Stream_WriteByteDirect. */

undefined4 _Stream_EndBitfieldWrite(int param_1)

{
  undefined4 uVar1;
  
  uVar1 = 1;
  if (*(char *)(param_1 + 0x15) != '\0') {
    uVar1 = _Stream_WriteByteDirect(param_1,*(undefined1 *)(param_1 + 0x14));
    *(undefined1 *)(param_1 + 0x14) = 0;
    *(undefined1 *)(param_1 + 0x15) = 0;
  }
  return uVar1;
}


// --- _Stream_ReadPackedFloat  @005b40f4  body=26  c=1/1 ---
//   callees: FUN_005b3f08
//   callers: RecordCustomReadPackedFloat


/* anonymous-named: Read 2-byte packed float. Symmetric to _Stream_WritePackedFloat. Reads uint16,
   converts back to float via inverse normalization. */

void _Stream_ReadPackedFloat
               (undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
               undefined4 param_5)

{
  undefined4 local_8;
  
  local_8 = param_3;
  FUN_005b3f08(param_1,&local_8,param_3,param_4,param_5);
  return;
}


// --- _Stream_WriteBit  @005b4874  body=64  c=5/1 ---
//   callees: _Stream_WriteByteDirect
//   callers: FUN_007324dc, FUN_00732a2c, FUN_00732bdc, FUN_00732d8c, RecordCustomWriteBit


/* anonymous-named: Set/clear bit in accumulator based on param_2. Auto-flushes when mask wraps (8
   bits filled). */

undefined4 _Stream_WriteBit(int param_1,char param_2)

{
  undefined4 uVar1;
  
  uVar1 = 1;
  if (*(char *)(param_1 + 0x15) == '\0') {
    *(undefined1 *)(param_1 + 0x15) = 1;
  }
  if (param_2 == '\0') {
    *(byte *)(param_1 + 0x14) = *(byte *)(param_1 + 0x14) & ~*(byte *)(param_1 + 0x15);
  }
  else {
    *(byte *)(param_1 + 0x14) = *(byte *)(param_1 + 0x14) | *(byte *)(param_1 + 0x15);
  }
  *(char *)(param_1 + 0x15) = *(char *)(param_1 + 0x15) << 1;
  if (*(char *)(param_1 + 0x15) == '\0') {
    uVar1 = _Stream_WriteByteDirect(param_1,*(undefined1 *)(param_1 + 0x14));
    *(undefined1 *)(param_1 + 0x14) = 0;
    *(undefined1 *)(param_1 + 0x15) = 0;
  }
  return uVar1;
}


// --- _Stream_WriteByteDirect  @005b4838  body=18  c=14/1 ---
//   callees: _Stream_WriteBytes
//   callers: FUN_005b47f4, FUN_005b53a8, FUN_005bac08, FUN_00733230, ... +10 more


/* anonymous-named: Write 1 byte directly. Used by RecordCustomWriteByte and as the bitfield-flush
   target. */

void _Stream_WriteByteDirect(undefined4 param_1,undefined1 param_2,undefined4 param_3)

{
  undefined1 local_4;
  undefined3 uStack_3;
  
  _local_4 = CONCAT31((int3)((uint)param_3 >> 8),param_2);
  _Stream_WriteBytes(param_1,&local_4,1);
  return;
}


// --- _Stream_WriteByteVal  @005b4760  body=18  c=6/1 ---
//   callees: _Stream_WriteBytes
//   callers: FUN_005b4d70, FUN_005b53a8, FUN_005bac08, FUN_00732ef8, FUN_00733124, RecordCustomWriteBoolean


/* anonymous-named: Write 1 byte from value parameter (wraps to local then _Stream_WriteBytes). Used
   by RecordCustomWriteBoolean. */

void _Stream_WriteByteVal(undefined4 param_1,undefined1 param_2,undefined4 param_3)

{
  undefined1 local_4;
  undefined3 uStack_3;
  
  _local_4 = CONCAT31((int3)((uint)param_3 >> 8),param_2);
  _Stream_WriteBytes(param_1,&local_4,1);
  return;
}


// --- _Stream_WriteBytes  @005b4620  body=106  c=39/3 ---
//   callees: FUN_005b3dd4, FUN_005b3e48, FUN_005b4334
//   callers: FUN_005b46a0, FUN_005b46ac, FUN_005b479c, FUN_005b47b0, ... +35 more


/* anonymous-named: Core stream-write primitive. Takes (stream, data_ptr, length). Resizes via
   FUN_005b4334 if needed, copies bytes to stream.buffer+stream.pos. All higher-level Write*
   primitives delegate here. */

undefined4 _Stream_WriteBytes(int param_1,int param_2,int param_3)

{
  int *piVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  
  cVar2 = FUN_005b3e48(param_1);
  if (cVar2 == '\0') {
    uVar3 = 0;
  }
  else {
    iVar4 = FUN_005b3dd4(param_1);
    if (iVar4 < *(int *)(param_1 + 0xc) + param_3) {
      FUN_005b4334(param_1,*(int *)(param_1 + 0xc) + param_3);
    }
    iVar4 = param_3 + -1;
    if (-1 < iVar4) {
      do {
        *(undefined1 *)(*(int *)(param_1 + 8) + *(int *)(param_1 + 0xc) + iVar4) =
             *(undefined1 *)(param_2 + iVar4);
        iVar4 = iVar4 + -1;
      } while (iVar4 != -1);
    }
    *(int *)(param_1 + 0xc) = *(int *)(param_1 + 0xc) + param_3;
    piVar1 = *(int **)(param_1 + 8);
    *piVar1 = *(int *)(param_1 + 0xc) + -0xe;
    uVar3 = CONCAT31((int3)((uint)piVar1 >> 8),1);
  }
  return uVar3;
}


// --- _Stream_WriteFloat  @005b468c  body=20  c=11/1 ---
//   callees: _Stream_WriteBytes
//   callers: FUN_007324dc, FUN_00732a2c, FUN_00732bdc, FUN_00732ef8, ... +7 more


/* anonymous-named: Write 4 bytes (Float). Used by RecordCustomWriteFloat. */

void _Stream_WriteFloat(undefined4 param_1)

{
  _Stream_WriteBytes(param_1,&stack0x00000004,4);
  return;
}


// --- _Stream_WriteInt24  @005b4788  body=18  c=7/1 ---
//   callees: _Stream_WriteBytes
//   callers: FUN_007324dc, FUN_00732a2c, FUN_00732bdc, FUN_007333ac, FUN_00733828, FUN_00734134, RecordCustomWriteInt24


/* anonymous-named: Write 3 bytes (Int24 nonstandard length). Used by RecordCustomWriteInt24. */

void _Stream_WriteInt24(undefined4 param_1,undefined4 param_2)

{
  undefined4 local_4;
  
  local_4 = param_2;
  _Stream_WriteBytes(param_1,&local_4,3);
  return;
}


// --- _Stream_WritePackedFloat  @005b46e0  body=116  c=8/2 ---
//   callees: _Stream_WriteBytes, _System_RoundFloatToInt
//   callers: FUN_007324dc, FUN_00732a2c, FUN_00732bdc, FUN_00732ef8, FUN_00733230, FUN_007333ac, FUN_00733828, RecordCustomWritePackedFloat


/* anonymous-named: Write 2-byte packed float. Body: normalize value to [0,1] via
   (value-min)/(max-min), clamp, convert to uint16 via FUN_004a6a5c, write 2 bytes. Confirmed
   format: PackedFloat = uint16 in [min,max] range â i.e. ~16 bits of precision over given
   range. */

void _Stream_WritePackedFloat
               (undefined4 param_1,undefined4 param_2,undefined4 param_3,float param_4,float param_5
               ,float param_6)

{
  undefined2 local_a;
  float local_8;
  
  local_8 = (param_6 - param_5) / (param_4 - param_5);
  if (local_8 <= 1.0) {
    if (local_8 < 0.0) {
      local_8 = 0.0;
    }
  }
  else {
    local_8 = 1.0;
  }
  local_a = _System_RoundFloatToInt();
  _Stream_WriteBytes(param_1,&local_a,2);
  return;
}


// --- _Stream_WriteUint32  @005b4774  body=18  c=35/1 ---
//   callees: _Stream_WriteBytes
//   callers: FUN_005b4d70, FUN_005b5254, FUN_005b53a8, FUN_005b56a8, ... +31 more


/* anonymous-named: Write 4 bytes (Integer). Used by RecordCustomWriteInteger. */

void _Stream_WriteUint32(undefined4 param_1,undefined4 param_2)

{
  undefined4 local_4;
  
  local_4 = param_2;
  _Stream_WriteBytes(param_1,&local_4,4);
  return;
}


// --- _TCadencer_GetCurrentDelta  @0050b6d4  body=36  c=9/0 ---
//   callers: BehaviourInertiaApplyForce, BehaviourInertiaApplyTorque, BehaviourInertiaApplyTranslationAcceleration, FUN_007c34c8, ... +5 more


/* anonymous-named: Copy 4 ints from cadencer.+0xc0..+0xcc into out_struct. Layout: out[0/1] =
   current dt (double), out[2/3] = accumulated_time (double). Used by GameObjectDoProgressByHandle
   and similar to pass cadencer's dt to per-unit Progress without re-querying. */

void _TCadencer_GetCurrentDelta(int param_1,undefined4 *param_2)

{
  *param_2 = *(undefined4 *)(param_1 + 0xc0);
  param_2[1] = *(undefined4 *)(param_1 + 0xc4);
  param_2[2] = *(undefined4 *)(param_1 + 200);
  param_2[3] = *(undefined4 *)(param_1 + 0xcc);
  return;
}


// --- _TCadencer_Progress  @0050b090  body=1435  c=2/5 ---
//   callees: FUN_00424dac, FUN_0047c6c8, FUN_004d06d4, Sleep, _TCadencer_QueryFreshTime
//   callers: ApplicationInvalidate, CadencerProgress


/* anonymous-named: TCadencer.Progress: the per-frame tick advancer. Reads OS timer, computes
   elapsed = now - last; clamps to max_step (+0x60) to prevent spiral-of-death; if fixed-substep
   mode (+0x70 > 0), subdivides elapsed into N steps of fixed dt and re-enters listener loop N
   times. Listeners at +0x30 (TList); each vtable[+0x30](self, dt_struct) called per substep. Note:
   per-unit Progress is NOT in the cadencer listener list â scripts call
   GameObjectDoProgressByHandle explicitly with cadencer's current dt. */

void _TCadencer_Progress(int param_1)

{
  uint uVar1;
  int *piVar2;
  int iVar3;
  int extraout_ECX;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  float10 in_ST0;
  undefined4 uStack_50;
  undefined1 *puStack_4c;
  undefined1 *puStack_48;
  undefined4 uStack_44;
  undefined1 *puStack_40;
  undefined4 local_2c;
  undefined4 local_28;
  undefined4 local_24;
  undefined4 local_20;
  int local_18;
  double local_14;
  int local_8;
  
  if ((-1 < *(int *)(param_1 + 0x90)) && (*(char *)(param_1 + 0x40) != '\0')) {
    local_8 = param_1;
    if (-1 < (int)*(DWORD *)(param_1 + 0x44)) {
      puStack_40 = (undefined1 *)0x50b0c8;
      Sleep(*(DWORD *)(param_1 + 0x44));
    }
    if (*(char *)(local_8 + 0x48) != '\x01') {
LAB_0050b0ff:
      *(int *)(local_8 + 0x90) = *(int *)(local_8 + 0x90) + 1;
      puStack_40 = &LAB_0050b62c;
      uStack_44 = *in_FS_OFFSET;
      *in_FS_OFFSET = &uStack_44;
      uVar1 = *(uint *)(local_8 + 0xa0);
      *(uint *)(local_8 + 0xa0) = uVar1 + 1;
      *(uint *)(local_8 + 0xa4) = *(int *)(local_8 + 0xa4) + (uint)(0xfffffffe < uVar1);
      if (*(char *)(local_8 + 0x98) == '\0') {
        if (*(int *)(local_8 + 0xd0) < 1) {
          puStack_48 = (undefined1 *)0x50b266;
          _TCadencer_QueryFreshTime(local_8);
          *(double *)(local_8 + 200) = (double)in_ST0;
          *(double *)(local_8 + 0xc0) = *(double *)(local_8 + 200) - *(double *)(local_8 + 0xa8);
          iVar3 = extraout_ECX;
        }
        else {
          *(double *)(local_8 + 0xc0) =
               (double)((1.0 / (float)*(int *)(local_8 + 0xd0)) * (float)*(double *)(local_8 + 0x38)
                       );
          *(double *)(local_8 + 200) = *(double *)(local_8 + 200) + *(double *)(local_8 + 0xc0);
          iVar3 = local_8;
        }
      }
      else {
        if (*(int *)(local_8 + 0xd0) < 1) {
          puStack_48 = (undefined1 *)0x50b17d;
          _TCadencer_QueryFreshTime(local_8);
          *(double *)(local_8 + 0xc0) = (double)(in_ST0 - (float10)*(double *)(local_8 + 200));
        }
        else {
          *(double *)(local_8 + 0xc0) =
               (double)((1.0 / (float)*(int *)(local_8 + 0xd0)) * (float)*(double *)(local_8 + 0x38)
                       );
        }
        *(undefined4 *)(local_8 + 0x50) = *(undefined4 *)(local_8 + 200);
        iVar3 = *(int *)(local_8 + 0xcc);
        *(int *)(local_8 + 0x54) = iVar3;
        *(double *)(local_8 + 0x58) =
             *(double *)(local_8 + 0xc0) / *(double *)(local_8 + 0x38) + *(double *)(local_8 + 0x58)
        ;
        if (*(double *)(local_8 + 200) < *(double *)(local_8 + 0xc0)) {
          *(undefined4 *)(local_8 + 0xc0) = *(undefined4 *)(local_8 + 200);
          iVar3 = *(int *)(local_8 + 0xcc);
          *(int *)(local_8 + 0xc4) = iVar3;
        }
        *(double *)(local_8 + 0xa8) = *(double *)(local_8 + 200) - *(double *)(local_8 + 0xc0);
      }
      if ((*(double *)(local_8 + 0x68) <= *(double *)(local_8 + 0xc0)) &&
         (*(double *)(local_8 + 0x70) <= *(double *)(local_8 + 0xc0))) {
        if ((0.0 < *(double *)(local_8 + 0x60)) &&
           (*(double *)(local_8 + 0x60) < *(double *)(local_8 + 0xc0))) {
          if (*(char *)(local_8 + 0x98) == '\0') {
            *(double *)(local_8 + 0x58) =
                 (*(double *)(local_8 + 0xc0) - *(double *)(local_8 + 0x60)) /
                 *(double *)(local_8 + 0x38) + *(double *)(local_8 + 0x58);
            *(undefined4 *)(local_8 + 0xc0) = *(undefined4 *)(local_8 + 0x60);
            *(undefined4 *)(local_8 + 0xc4) = *(undefined4 *)(local_8 + 100);
            *(double *)(local_8 + 200) = *(double *)(local_8 + 0xa8) + *(double *)(local_8 + 0xc0);
          }
          else {
            *(undefined4 *)(local_8 + 0xc0) = *(undefined4 *)(local_8 + 0x60);
            *(undefined4 *)(local_8 + 0xc4) = *(undefined4 *)(local_8 + 100);
            *(double *)(local_8 + 0xa8) = *(double *)(local_8 + 200) - *(double *)(local_8 + 0xc0);
          }
          *(undefined4 *)(local_8 + 0x50) = *(undefined4 *)(local_8 + 200);
          iVar3 = *(int *)(local_8 + 0xcc);
          *(int *)(local_8 + 0x54) = iVar3;
        }
        local_14 = *(double *)(local_8 + 0xc0);
        if (0.0 < *(double *)(local_8 + 0x70)) {
          *(undefined4 *)(local_8 + 0xc0) = *(undefined4 *)(local_8 + 0x70);
          iVar3 = *(int *)(local_8 + 0x74);
          *(int *)(local_8 + 0xc4) = iVar3;
        }
        local_18 = 0;
        if (((*(double *)(local_8 + 0xc0) <= local_14) && (*(short *)(local_8 + 0x82) != 0)) &&
           ((*(byte *)(local_8 + 0x1c) & 0x10) == 0)) {
          puStack_48 = *(undefined1 **)(local_8 + 0xc4);
          puStack_4c = *(undefined1 **)(local_8 + 0xc0);
          uStack_50 = *(undefined4 *)(local_8 + 0xcc);
          (**(code **)(local_8 + 0x80))
                    (*(undefined4 *)(local_8 + 0x84),local_8,iVar3,*(undefined4 *)(local_8 + 200));
          local_18 = 1;
        }
        for (; *(double *)(local_8 + 0xc0) <= local_14;
            local_14 = local_14 - *(double *)(local_8 + 0xc0)) {
          local_18 = local_18 + 1;
          *(double *)(local_8 + 0xa8) = *(double *)(local_8 + 0xa8) + *(double *)(local_8 + 0xc0);
          if ((*(int *)(local_8 + 0x34) != 0) && (*(double *)(local_8 + 0xc0) != 0.0)) {
            *(int *)(local_8 + 0x90) = -*(int *)(local_8 + 0x90);
            puStack_4c = &LAB_0050b4de;
            uStack_50 = *in_FS_OFFSET;
            *in_FS_OFFSET = &uStack_50;
            puStack_48 = &stack0xfffffffc;
            FUN_004d06d4(*(undefined4 *)(local_8 + 0x34));
            *in_FS_OFFSET = uStack_50;
            *(int *)(local_8 + 0x90) = -*(int *)(local_8 + 0x90);
            return;
          }
          local_2c = *(undefined4 *)(local_8 + 0xc0);
          local_28 = *(undefined4 *)(local_8 + 0xc4);
          local_24 = *(undefined4 *)(local_8 + 0xa8);
          local_20 = *(undefined4 *)(local_8 + 0xac);
          if ((*(char *)(local_8 + 0x98) == '\0') &&
             ((*(int *)(local_8 + 0x30) != 0 &&
              (iVar3 = *(int *)(*(int *)(local_8 + 0x30) + 8), -1 < iVar3 + -1)))) {
            iVar4 = 0;
            do {
              if (*(int *)(*(int *)(*(int *)(local_8 + 0x30) + 4) + iVar4 * 4) != 0) {
                piVar2 = *(int **)(*(int *)(*(int *)(local_8 + 0x30) + 4) + iVar4 * 4);
                puStack_48 = (undefined1 *)0x50b558;
                (**(code **)(*piVar2 + 0x30))(piVar2,&local_2c);
              }
              iVar4 = iVar4 + 1;
              iVar3 = iVar3 + -1;
            } while (iVar3 != 0);
          }
          if ((*(short *)(local_8 + 0x7a) != 0) && ((*(byte *)(local_8 + 0x1c) & 0x10) == 0)) {
            puStack_48 = *(undefined1 **)(local_8 + 0xc4);
            puStack_4c = *(undefined1 **)(local_8 + 0xc0);
            uStack_50 = *(undefined4 *)(local_8 + 0xac);
            (**(code **)(local_8 + 0x78))(*(undefined4 *)(local_8 + 0x7c),local_8);
          }
          if (*(double *)(local_8 + 0xc0) <= 0.0) break;
        }
        if ((0 < local_18) && (*(short *)(local_8 + 0x8a) != 0)) {
          puStack_48 = *(undefined1 **)(local_8 + 0xc4);
          puStack_4c = *(undefined1 **)(local_8 + 0xc0);
          uStack_50 = *(undefined4 *)(local_8 + 0xcc);
          (**(code **)(local_8 + 0x88))(*(undefined4 *)(local_8 + 0x8c),local_8);
        }
      }
      *in_FS_OFFSET = uStack_44;
      *(int *)(local_8 + 0x90) = *(int *)(local_8 + 0x90) + -1;
      return;
    }
    FUN_0047c6c8(*(undefined4 *)PTR_DAT_008fc6ac);
    if (DAT_00902ef8 != 0) {
      iVar3 = FUN_00424dac(DAT_00902ef8,local_8);
      if (-1 < iVar3) goto LAB_0050b0ff;
    }
  }
  return;
}


// --- _TCadencer_QueryFreshTime  @0050b6a8  body=43  c=2/1 ---
//   callees: FUN_0050b644
//   callers: FUN_0050ae4c, _TCadencer_Progress


/* anonymous-named: Refresh current timestamp from FUN_0050b644 (probably QueryPerformanceCounter
   wrapper); store at +0x50 = (now - start_time) * time_multiplier (+0x38). */

void _TCadencer_QueryFreshTime(int param_1)

{
  float10 in_ST0;
  
  FUN_0050b644(param_1);
  *(double *)(param_1 + 0x50) =
       (double)((in_ST0 - (float10)*(double *)(param_1 + 0x58)) *
               (float10)*(double *)(param_1 + 0x38));
  return;
}


// --- _TConnectionWorkerThread_Create  @005acc04  body=65  c=1/3 ---
//   callees: _System_FinalizeRecord, _TObject_AfterConstructionFrame, _TThread_Create
//   callers: FUN_005ac8bc


/* anonymous-named: Constructor for a network connection worker (class @ PTR_FUN_005aa4b4). Created
   when owner.+0x58 == 1 (server-side). Stored at owner.+0x6c. One per connection. */

undefined *
_TConnectionWorkerThread_Create
          (undefined *param_1,char param_2,undefined4 param_3,undefined4 param_4)

{
  char extraout_DL;
  char cVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  
  cVar1 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)_TObject_AfterConstructionFrame();
    cVar1 = extraout_DL;
  }
  *(undefined4 *)(param_1 + 0x40) = param_4;
  _TThread_Create(param_1,0);
  if (cVar1 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_1c;
  }
  return param_1;
}


// --- _TDWSScriptEvalThread_Create  @007058d0  body=62  c=1/3 ---
//   callees: _System_FinalizeRecord, _TObject_AfterConstructionFrame, _TThread_Create
//   callers: FUN_0070ad00


/* anonymous-named: Constructor for the DWS script-evaluator thread (class @ LAB_007058a0).
   DWS-native EvaluateCodeThread invokes this. Used when scripts want to run heavy DWS expression in
   background. FreeOnTerminate=1. */

undefined * _TDWSScriptEvalThread_Create(undefined *param_1,char param_2,undefined4 param_3)

{
  undefined4 extraout_ECX;
  char extraout_DL;
  char cVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  
  cVar1 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)_TObject_AfterConstructionFrame();
    param_3 = extraout_ECX;
    cVar1 = extraout_DL;
  }
  *(undefined4 *)(param_1 + 0x40) = param_3;
  param_1[0xf] = 1;
  _TThread_Create(param_1,0,0);
  if (cVar1 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_18;
  }
  return param_1;
}


// --- _TGUIWorkerThread_Create  @00771524  body=71  c=1/4 ---
//   callees: FUN_0042e0d4, _System_FinalizeRecord, _TObject_AfterConstructionFrame, _TThread_Create
//   callers: FUN_0076b808


/* anonymous-named: Constructor for a GUI-area worker thread (class @ PTR_FUN_0076b6f0). Stored at
   owner.+0x3a8 (lazy-init). High priority (4=HIGHEST). One per owner. */

undefined * _TGUIWorkerThread_Create(undefined *param_1,char param_2,undefined4 param_3)

{
  undefined4 extraout_ECX;
  char extraout_DL;
  char cVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  
  cVar1 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)_TObject_AfterConstructionFrame();
    param_3 = extraout_ECX;
    cVar1 = extraout_DL;
  }
  *(undefined4 *)(param_1 + 0x40) = param_3;
  param_1[0xf] = 0;
  _TThread_Create(param_1,0,0);
  FUN_0042e0d4(param_1,4);
  if (cVar1 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_18;
  }
  return param_1;
}


// --- _TGameObject_DoFastFrmAnimProgressChildren  @007c4ea4  body=71  c=1/3 ---
//   callees: FUN_00568ff8, _TGameObject_GetChildByIndex, _TGameObject_GetChildCount
//   callers: GameObjectDoFastFrmAnimProgressChildrenByHandle


/* anonymous-named: Progress animation on go.+0xa4 (primary anim ctx) + all children (via
   FUN_004c9d70/FUN_004c9d90). Called from GameObjectDoFastFrmAnimProgressChildrenByHandle.
   Delegates to FUN_00568ff8 â the actual anim-step function. */

void _TGameObject_DoFastFrmAnimProgressChildren(int param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  
  FUN_00568ff8(*(undefined4 *)(param_1 + 0xa4),param_2);
  iVar1 = _TGameObject_GetChildCount(param_1);
  iVar1 = iVar1 + -1;
  if (0 < iVar1) {
    iVar3 = 1;
    do {
      iVar2 = _TGameObject_GetChildByIndex(param_1,iVar3);
      FUN_00568ff8(*(undefined4 *)(iVar2 + 0xa4),param_2);
      iVar3 = iVar3 + 1;
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
  }
  return;
}


// --- _TGameObject_GetBaseName  @007c7db8  body=59  c=18/3 ---
//   callees: FUN_00846754, _System_LStrAsg, _System_LStrClr
//   callers: FUN_006d5e54, FUN_007456e4, FUN_00768b18, FUN_0078f2f0, ... +14 more


/* anonymous-named: TGameObject.BaseName accessor â race-prefixed base unit name. Called from
   GetGameObjectBaseNameByHandle. */

void _TGameObject_GetBaseName(int param_1,char **param_2)

{
  char cVar1;
  
  cVar1 = FUN_00846754(*(int *)(param_1 + 200),*(undefined4 *)(*(int *)(param_1 + 200) + 8));
  if (cVar1 == '\0') {
    _System_LStrClr(param_2);
  }
  else {
    _System_LStrAsg(param_2,*(char **)(*(int *)(*(int *)(param_1 + 200) + 8) + 0x14));
  }
  return;
}


// --- _TGameObject_GetChildByIndex  @004c9d70  body=31  c=95/1 ---
//   callees: _Collection_GetItem
//   callers: DebugTextClean, DebugTextDelete, DebugTextIndexByID, DebugTextReadByIndex, ... +91 more


/* anonymous-named: Returns child GameObject at index i: if go.+0x60 (children-list) is non-null,
   delegates to _Collection_GetItem. 114+ callers â TGameObject hierarchy traversal. */

undefined * _TGameObject_GetChildByIndex(int param_1,int param_2)

{
  undefined *puVar1;
  
  if (*(TCollection_Internal **)(param_1 + 0x60) == (TCollection_Internal *)0x0) {
    puVar1 = (undefined *)0x0;
  }
  else {
    puVar1 = _Collection_GetItem(*(TCollection_Internal **)(param_1 + 0x60),param_2);
  }
  return puVar1;
}


// --- _TGameObject_GetChildCount  @004c9d90  body=14  c=114/0 ---
//   callers: DebugTextClean, DebugTextCount, DebugTextDelete, DebugTextIndexByID, ... +110 more


/* anonymous-named: Returns child count of TGameObject: if go.+0x60 is non-null, returns its count
   (+0xc); else 0. 114+ callers. */

undefined4 _TGameObject_GetChildCount(int param_1)

{
  if (*(int *)(param_1 + 0x60) != 0) {
    return *(undefined4 *)(*(int *)(param_1 + 0x60) + 0xc);
  }
  return 0;
}


// --- _TGameObject_GetCollisionRadius  @007cdacc  body=41  c=2/2 ---
//   callees: FUN_004ca7dc, FUN_0081f8a4
//   callers: GetGameObjectCollisionRadiusByHandle, GetGameObjectMyCollisionRadius


/* anonymous-named: Polymorphic collision-radius accessor. If go.+0xa0 byte flag is 0, returns
   scalar radius via FUN_004ca7dc. Else, computes bbox radius from go.+0x98 vector via FUN_0081f8a4.
   Called by GetGameObjectCollisionRadiusByHandle and GetGameObjectMyCollisionRadius. */

void _TGameObject_GetCollisionRadius(int param_1,undefined4 param_2,undefined4 param_3)

{
  if (*(char *)(param_1 + 0xa0) == '\0') {
    FUN_004ca7dc();
  }
  else {
    FUN_0081f8a4(*(undefined4 *)(param_1 + 0x98),param_2,param_3,param_3);
  }
  return;
}


// --- _TGameObject_GetCustomName  @007c7d48  body=59  c=26/3 ---
//   callees: FUN_00846754, _System_LStrAsg, _System_LStrClr
//   callers: BreakWallByGOHandle, CreatePlayerGameObject, CreatePlayerGameObject2, FUN_0061ed34, ... +22 more


/* anonymous-named: TGameObject.CustomName accessor â returns custom-name AnsiString. Called
   from GetGameObjectCustomNameByHandle. */

void _TGameObject_GetCustomName(int param_1,char **param_2)

{
  char cVar1;
  
  cVar1 = FUN_00846754(*(int *)(param_1 + 200),*(undefined4 *)(*(int *)(param_1 + 200) + 8));
  if (cVar1 == '\0') {
    _System_LStrClr(param_2);
  }
  else {
    _System_LStrAsg(param_2,*(char **)(*(int *)(*(int *)(param_1 + 200) + 8) + 0xc));
  }
  return;
}


// --- _TGameObject_GetStateName  @007c342c  body=44  c=2/4 ---
//   callees: FUN_00863b2c, _System_LStrClr, _TGameObject_GetSyncContext, _TGameObject_IsSyncContextValid
//   callers: GetGameObjectMyStateName, GetGameObjectStateNameByHandle


/* anonymous-named: TGameObject.StateName accessor â current SM-state name. Called from
   GetGameObjectStateNameByHandle. */

void _TGameObject_GetStateName(undefined4 param_1,char **param_2)

{
  char cVar1;
  undefined4 uVar2;
  
  cVar1 = _TGameObject_IsSyncContextValid(param_1);
  if (cVar1 != '\0') {
    uVar2 = _TGameObject_GetSyncContext(param_1);
    FUN_00863b2c(uVar2,param_2);
    return;
  }
  _System_LStrClr(param_2);
  return;
}


// --- _TGameObject_GetSyncContext  @007c32ec  body=32  c=70/1 ---
//   callees: _TGameObject_IsSyncContextValid
//   callers: FUN_0061804c, FUN_00618f68, FUN_007352b0, FUN_007359f0, ... +66 more


/* anonymous-named: Get sync SM-handle for TGameObject via chain
   go.+0xc8(sync_wrapper).+0x28(inner).+0x10(sm_handle). Returns 0 if context invalid (via
   _TGameObject_IsSyncContextValid). 200+ callers â central to SM-state queries on objects. */

undefined4 _TGameObject_GetSyncContext(int param_1)

{
  char cVar1;
  
  cVar1 = _TGameObject_IsSyncContextValid(param_1);
  if (cVar1 != '\0') {
    return *(undefined4 *)(*(int *)(*(int *)(param_1 + 200) + 0x28) + 0x10);
  }
  return 0;
}


// --- _TGameObject_IsSyncContextValid  @007c330c  body=25  c=19/0 ---
//   callers: FUN_00760e40, FUN_007c37b4, GetGameObjectFloatValueByHandle, GetGameObjectIntValueByHandle, ... +15 more


/* anonymous-named: Check that go.+0xc8.+0x28 is non-null and its +0x8 flag is set. Returns bool.
   Used before _TGameObject_GetSyncContext. */

undefined4 _TGameObject_IsSyncContextValid(int param_1)

{
  int iVar1;
  
  iVar1 = *(int *)(*(int *)(param_1 + 200) + 0x28);
  if ((iVar1 != 0) && (*(char *)(iVar1 + 8) != '\0')) {
    return 1;
  }
  return 0;
}


// --- _THeartbeatThread_Create  @005b2240  body=123  c=1/4 ---
//   callees: FUN_0043c67c, _System_FinalizeRecord, _TObject_AfterConstructionFrame, _TThread_Create
//   callers: FUN_005b2d80


/* anonymous-named: Constructor for a periodic timer/heartbeat thread. Configured by FUN_005b2d80
   with +0x6c = 1000 (poll interval ms), +0x70 = callback. Used for server keep-alive / connection
   liveness. */

undefined * _THeartbeatThread_Create(undefined *param_1,char param_2,undefined4 param_3)

{
  undefined4 uVar1;
  undefined4 extraout_ECX;
  char extraout_DL;
  char cVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 uStack_28;
  
  cVar2 = '\0';
  if (param_2 != '\0') {
    puStack_2c = (undefined1 *)0x5b2255;
    param_1 = (undefined *)_TObject_AfterConstructionFrame();
    param_3 = extraout_ECX;
    cVar2 = extraout_DL;
  }
  param_1[0x49] = (char)param_3;
  puStack_2c = (undefined1 *)0x5b226f;
  uVar1 = FUN_0043c67c(&LAB_0043c530,1);
  *(undefined4 *)(param_1 + 0x44) = uVar1;
  puStack_30 = &LAB_005b2299;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  puStack_2c = &stack0xfffffffc;
  _TThread_Create(param_1,0,param_3);
  *in_FS_OFFSET = uStack_34;
  if (cVar2 != '\0') {
    puStack_2c = (undefined1 *)0x5b22c1;
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_28;
  }
  return param_1;
}


// --- _TList_GetItem  @00424d50  body=39  c=257/1 ---
//   callees: FUN_00424c8c
//   callers: BehaviourClassByName, BehaviourListAppendIndex, BehaviourListClear, BehaviourListFindByClass, ... +253 more


/* anonymous-named: Delphi TList.Items[index] â bounds-checked array access. Layout:
   param_1[0]=vtable, [1]=items_ptr, [2]=count. ~250 callers. */

undefined * _TList_GetItem(undefined *list,int index)

{
  if ((index < 0) || (*(int *)(list + 8) <= index)) {
    FUN_00424c8c(*(undefined4 *)list,PTR_PTR_008fc920,index);
  }
  return *(undefined **)(*(int *)(list + 4) + index * 4);
}


// --- _TObject_AfterConstruction  @00404954  body=15  c=121/0 ---
//   callers: FUN_00404564, FUN_00424b84, FUN_0042566c, FUN_00425a28, ... +117 more


/* anonymous-named: Calls vtable[-0x18] if param>=1 â Delphi 'AfterConstruction' hook
   (analogous to C++ post-ctor). */

int * _TObject_AfterConstruction(int *param_1,char param_2)

{
  if (param_2 < '\x01') {
    return param_1;
  }
  (**(code **)(*param_1 + -0x18))();
  return param_1;
}


// --- _TObject_AfterConstructionFrame  @004048ec  body=41  c=770/0 ---
//   callers: FUN_00410dd4, FUN_00410e10, FUN_00410e90, FUN_00410ecc, ... +766 more


/* anonymous-named: Delphi RTL constructor-prologue SEH frame. If param_2 (init-instance flag) >= 0,
   calls vtable[-0xc] = AfterConstruction. 770+ callers (every TObject-descendant constructor). */

void _TObject_AfterConstructionFrame
               (int param_1,char param_2,undefined4 param_3,undefined4 param_4,undefined4 param_5)

{
  int *in_FS_OFFSET;
  
  if (-1 < param_2) {
    (**(code **)(param_1 + -0xc))();
  }
  *in_FS_OFFSET = (int)&param_4;
  return;
}


// --- _TObject_Construct  @005192f8  body=77  c=1/3 ---
//   callees: FUN_0051ff3c, _System_FinalizeRecord, _TObject_AfterConstructionFrame
//   callers: GetDMScriptRoot


/* anonymous-named: Generic Delphi TObject constructor wrapper with try-finally SEH. Takes
   (vtable_ref, flag, name, init_arg). Used as factory for TdwsUnit, GameManager objects, and
   various engine singletons. ~530 callers. */

undefined *
_TObject_Construct(undefined *param_1,char param_2,undefined4 param_3,undefined4 param_4)

{
  undefined4 extraout_ECX;
  char extraout_DL;
  char cVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  
  cVar1 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)_TObject_AfterConstructionFrame();
    cVar1 = extraout_DL;
    param_3 = extraout_ECX;
  }
  FUN_0051ff3c(param_1,0,param_3,0,0,0,0,param_4,0x182);
  if (cVar1 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_1c;
  }
  return param_1;
}


// --- _TObject_Free  @00404574  body=12  c=629/0 ---
//   callers: AmbientThreadListImportFile, BehaviourListClear, CloseFile, CloseFileStream, ... +625 more


/* anonymous-named: Delphi RTL TObject.Free analog: virtual destructor call via vtable[-4] (the
   Destroy slot). Body: if (obj) (**vtable[-4])(obj, 1). 530+ callers â every TObject lifetime
   termination. */

void _TObject_Free(undefined *obj)

{
  if (obj != (undefined *)0x0) {
    (**(code **)(*(int *)obj + -4))(obj,1);
  }
  return;
}


// --- _TPathDataThreadPool_Create  @005b4fdc  body=400  c=1/15 ---
//   callees: FUN_005a3d98, FUN_005a3da0, FUN_005ad394, FUN_005ad70c, FUN_005ad72c, FUN_005b2650, FUN_005b2bb8, FUN_005b7278, ... +7 more
//   callers: FUN_00736a88


/* anonymous-named: Constructor for the pool owning all _TPathDataWorkerThread instances. Sets up:
   2x TQueues (+0x14, +0x18), 2x processors (+0x0c, +0x10), TopologyEx manager (+0x74). Single
   caller: FUN_00736a88 (PathfindingManager init from script startup). */

void _TPathDataThreadPool_Create(int *param_1,char param_2,int param_3)

{
  int iVar1;
  undefined4 uVar2;
  int extraout_ECX;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  char *local_8;
  
  local_8 = (char *)0x0;
  if (param_2 != '\0') {
    puStack_24 = (undefined1 *)0x5b4fef;
    param_1 = (int *)_TObject_AfterConstructionFrame();
    param_3 = extraout_ECX;
  }
  puStack_28 = &LAB_005b516c;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  param_1[0x1c] = param_3;
  puStack_24 = &stack0xfffffffc;
  iVar1 = (**(code **)(*param_1 + 0x2c))();
  param_1[8] = iVar1;
  iVar1 = (**(code **)(*param_1 + 0x30))();
  param_1[9] = iVar1;
  *(undefined1 *)(param_1 + 7) = 0;
  iVar1 = _Collection_Create(&PTR_FUN_0089d228,1);
  param_1[5] = iVar1;
  iVar1 = _Collection_Create(&PTR_FUN_0089d228,1);
  param_1[6] = iVar1;
  iVar1 = FUN_005b2bb8(&PTR_FUN_005b29e4,1,0);
  param_1[3] = iVar1;
  iVar1 = FUN_005b2650(&PTR_FUN_005b30c4,1,0);
  param_1[4] = iVar1;
  iVar1 = FUN_005ad72c(&PTR_FUN_005aaabc,1,0);
  param_1[1] = iVar1;
  iVar1 = FUN_005ad394(&PTR_FUN_005aa76c,1,0);
  param_1[2] = iVar1;
  FUN_005b7278(param_1,0x7b23);
  FUN_005b7298(param_1,0x7b24);
  iVar1 = param_1[3];
  *(int **)(iVar1 + 0x9c) = param_1;
  *(undefined1 **)(iVar1 + 0x98) = &LAB_005ba80c;
  iVar1 = param_1[2];
  *(int **)(iVar1 + 0x8c) = param_1;
  *(code **)(iVar1 + 0x88) = FUN_005b72ec;
  FUN_005ad70c(param_1[1]);
  uVar2 = FUN_005a3d98();
  *(undefined4 *)(param_1[8] + 0x10) = uVar2;
  uVar2 = FUN_005a3d98();
  *(undefined4 *)(param_1[9] + 0x1c) = uVar2;
  FUN_005a3da0(&local_8);
  _System_LStrAsg((char **)(param_1[9] + 0x10),local_8);
  iVar1 = FUN_008958c4(&PTR_FUN_00894e08,1,0);
  param_1[0x1d] = iVar1;
  iVar1 = _TPathDataWorkerThread_Create(&LAB_005b4c94,1);
  param_1[0x31] = iVar1;
  *(undefined1 *)(param_1 + 0x32) = 1;
  *(undefined1 *)((int)param_1 + 0xc9) = 0;
  param_1[0x33] = 0;
  param_1[0x34] = 0;
  *(undefined1 *)(param_1 + 0x35) = 0;
  param_1[0x36] = 0;
  param_1[0x37] = 0;
  param_1[0x38] = 0;
  *in_FS_OFFSET = uStack_2c;
  puStack_24 = &LAB_005b5173;
  puStack_28 = (undefined1 *)0x5b516b;
  _System_LStrClr(&local_8);
  return;
}


// --- _TPathDataWorkerThread_Create  @005bb228  body=105  c=1/6 ---
//   callees: FUN_0042e0d4, FUN_0042e2ec, _Collection_Create, _System_FinalizeRecord, _TObject_AfterConstructionFrame, _TThread_Create
//   callers: _TPathDataThreadPool_Create


/* anonymous-named: TPathDataWorkerThread constructor (class @ LAB_005b4c94). Worker thread for
   async pathfinding. Owns a TQueue at self.+0x40, sleeps 10ms when idle (self.+0x48 = 10), low
   priority (1=LOWEST), FreeOnTerminate=0 (managed by pool). Pool spawns N â see
   _TPathDataThreadPool_Create. */

undefined * _TPathDataWorkerThread_Create(undefined *param_1,char param_2)

{
  int iVar1;
  char extraout_DL;
  char cVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  
  cVar2 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)_TObject_AfterConstructionFrame();
    cVar2 = extraout_DL;
  }
  _TThread_Create(param_1,0,1);
  iVar1 = _Collection_Create(&PTR_FUN_0089d228,1);
  *(int *)(param_1 + 0x40) = iVar1;
  *(undefined1 *)(iVar1 + 0x18) = 0;
  FUN_0042e0d4(param_1,1);
  param_1[0xf] = 0;
  *(undefined4 *)(param_1 + 0x48) = 10;
  FUN_0042e2ec(param_1);
  if (cVar2 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_1c;
  }
  return param_1;
}


// --- _TPlayerWorkerThread_Create  @007910c0  body=71  c=1/4 ---
//   callees: FUN_0042e0d4, _System_FinalizeRecord, _TObject_AfterConstructionFrame, _TThread_Create
//   callers: FUN_0078fa3c


/* anonymous-named: Constructor for a per-player worker thread (class @ PTR_FUN_00789b38). Stored at
   owner.+0xa8 (lazy-init). High priority (4=HIGHEST). Likely backs per-player AI / network
   processing. */

undefined * _TPlayerWorkerThread_Create(undefined *param_1,char param_2,undefined4 param_3)

{
  undefined4 extraout_ECX;
  char extraout_DL;
  char cVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  
  cVar1 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)_TObject_AfterConstructionFrame();
    param_3 = extraout_ECX;
    cVar1 = extraout_DL;
  }
  *(undefined4 *)(param_1 + 0x40) = param_3;
  param_1[0xf] = 0;
  _TThread_Create(param_1,0,0);
  FUN_0042e0d4(param_1,4);
  if (cVar1 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_18;
  }
  return param_1;
}


// --- _TServerWorkerThread_Create  @005acc64  body=117  c=0/7 ---
//   callees: FUN_0042e0d4, FUN_0042e2ec, FUN_0043c63c, FUN_005acd14, _System_FinalizeRecord, _TObject_AfterConstructionFrame, _TThread_Create


/* anonymous-named: Constructor for a server worker thread base. Sets up a critical section (+0x4c),
   priority HIGHEST. Has its own work queue. FreeOnTerminate=1. */

undefined *
_TServerWorkerThread_Create(undefined *param_1,char param_2,char param_3,undefined4 param_4)

{
  undefined4 uVar1;
  char extraout_CL;
  char extraout_DL;
  char cVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  
  cVar2 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)_TObject_AfterConstructionFrame();
    cVar2 = extraout_DL;
    param_3 = extraout_CL;
  }
  param_1[0xf] = 1;
  uVar1 = FUN_0043c63c(&PTR_LAB_0043c4cc,1);
  *(undefined4 *)(param_1 + 0x4c) = uVar1;
  _TThread_Create(param_1,0,1);
  FUN_0042e0d4(param_1,4);
  FUN_005acd14(param_1,param_4);
  if (param_3 == '\0') {
    FUN_0042e2ec(param_1);
  }
  if (cVar2 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_20;
  }
  return param_1;
}


// --- _TThread_Create  @0042de98  body=170  c=7/9 ---
//   callees: FUN_00410598, FUN_00410ecc, FUN_0042dc38, GetLastError, _System_AssertNotNull, _System_BeginThread, _System_FinallyHandler, _System_LStrClr, ... +1 more
//   callers: _TConnectionWorkerThread_Create, _TDWSScriptEvalThread_Create, _TGUIWorkerThread_Create, _THeartbeatThread_Create, _TPathDataWorkerThread_Create, _TPlayerWorkerThread_Create, _TServerWorkerThread_Create


/* anonymous-named: Delphi RTL TThread.Create(self, suspended_flag). 170-byte body. Calls
   _System_BeginThread with _TThread_ThreadProc + self pointer. 7 callers in cossacks.exe â
   each is a distinct TThread descendant constructor. */

void _TThread_Create(int param_1,char param_2,undefined1 param_3)

{
  int iVar1;
  DWORD DVar2;
  undefined1 extraout_CL;
  undefined1 extraout_DL;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_38;
  undefined1 *puStack_34;
  undefined1 *puStack_30;
  char *local_14;
  char *local_10;
  undefined1 local_c;
  undefined1 local_5;
  
  local_14 = (char *)0x0;
  local_5 = 0;
  if (param_2 != '\0') {
    puStack_30 = (undefined1 *)0x42deb1;
    param_1 = _TObject_AfterConstructionFrame();
    local_5 = extraout_DL;
    param_3 = extraout_CL;
  }
  puStack_34 = &LAB_0042df42;
  uStack_38 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_38;
  puStack_30 = &stack0xfffffffc;
  _System_FinallyHandler(param_1,0);
  FUN_0042dc38();
  *(undefined1 *)(param_1 + 0xe) = param_3;
  *(undefined1 *)(param_1 + 0xc) = param_3;
  iVar1 = _System_BeginThread(0,0,_TThread_ThreadProc,param_1 + 8,4,param_1);
  *(int *)(param_1 + 4) = iVar1;
  if (iVar1 == 0) {
    DVar2 = GetLastError();
    FUN_00410598(DVar2,&local_14);
    local_10 = local_14;
    local_c = 0xb;
    FUN_00410ecc(&DAT_0042322c,1,PTR_PTR_008fcb7c,0,&local_10);
    _System_AssertNotNull();
  }
  *in_FS_OFFSET = uStack_38;
  puStack_30 = &LAB_0042df49;
  puStack_34 = (undefined1 *)0x42df41;
  _System_LStrClr(&local_14);
  return;
}


// --- _TThread_Destroy  @0042df68  body=102  c=1/9 ---
//   callees: CloseHandle, FUN_00404564, FUN_0040493c, FUN_0042dc44, FUN_0042e2ec, FUN_0042e314, FUN_0042e31c, _TObject_AfterConstruction, ... +1 more
//   callers: FUN_005b22d8


/* anonymous-named: Delphi RTL TThread.Destroy. Terminates the thread, resumes it if suspended (so
   it can hit the termination check), closes the thread handle, frees the optional
   Synchronize-context (+0x38). */

void _TThread_Destroy(void)

{
  int iVar1;
  uint extraout_EDX;
  
  iVar1 = _TObject_AfterConstruction();
  if ((*(int *)(iVar1 + 8) != 0) && (*(char *)(iVar1 + 0x10) == '\0')) {
    FUN_0042e314(iVar1);
    if (*(char *)(iVar1 + 0xc) != '\0') {
      FUN_0042e2ec(iVar1);
    }
    FUN_0042e31c(iVar1);
  }
  if (*(HANDLE *)(iVar1 + 4) != (HANDLE)0x0) {
    CloseHandle(*(HANDLE *)(iVar1 + 4));
  }
  FUN_00404564(iVar1,extraout_EDX & 0xfffffffc);
  _TObject_Free(*(undefined **)(iVar1 + 0x38));
  FUN_0042dc44();
  if ('\0' < (char)extraout_EDX) {
    FUN_0040493c(iVar1);
  }
  return;
}


// --- _TThread_ThreadProc  @0042ddf0  body=129  c=0/3 ---
//   callees: FUN_004053f8, FUN_0042dc2c, _TObject_Free


/* anonymous-named: Universal Delphi thread procedure registered with CreateThread for every TThread
   instance. Invokes instance.Execute via vtable[+4]; on return, marks +0x10 = 1 (terminated) and
   frees self if FreeOnTerminate is set. */

void _TThread_ThreadProc(int *param_1)

{
  char cVar1;
  int iVar2;
  undefined1 *puVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  
  puStack_18 = &stack0xfffffffc;
  puStack_1c = &LAB_0042de86;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  puVar3 = &stack0xfffffffc;
  if (*(char *)((int)param_1 + 0xd) == '\0') {
    puStack_28 = &LAB_0042de31;
    uStack_2c = *in_FS_OFFSET;
    *in_FS_OFFSET = &uStack_2c;
    puStack_24 = &stack0xfffffffc;
    (**(code **)(*param_1 + 4))();
    *in_FS_OFFSET = uStack_2c;
    puVar3 = puStack_18;
  }
  puStack_18 = puVar3;
  puVar3 = puStack_18;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_0042de8d;
  cVar1 = *(char *)((int)param_1 + 0xf);
  iVar2 = param_1[5];
  puStack_1c = (undefined1 *)0x42de66;
  (**(code **)*param_1)(param_1,(undefined4 *)*param_1,puVar3);
  *(undefined1 *)(param_1 + 4) = 1;
  puStack_1c = (undefined1 *)0x42de72;
  FUN_0042dc2c();
  if (cVar1 != '\0') {
    puStack_1c = (undefined1 *)0x42de7e;
    _TObject_Free((undefined *)param_1);
  }
  puStack_1c = (undefined1 *)0x42de85;
  FUN_004053f8(iVar2);
  return;
}


// --- _TTransform_CopyPositionTo  @00890d28  body=10  c=102/1 ---
//   callees: _Vector_Copy3
//   callers: FUN_0055ce08, FUN_00598138, FUN_00598860, FUN_00598904, ... +98 more


/* anonymous-named: Copy position vector from a TTransform (+0x1c..+0x24) to an output 3-vector via
   _Vector_Copy3. 95+ callers â every place a transform's world position needs to be extracted.
    */

void _TTransform_CopyPositionTo(int param_1,undefined4 param_2)

{
  _Vector_Copy3(param_2,param_1 + 0x1c);
  return;
}


// --- _Topology_AddPathGameObject  @007dc60c  body=36  c=1/2 ---
//   callees: _Collection_Add, _System_IsClass
//   callers: TopologyAddPathGameObjectByHandle


/* anonymous-named: Add a TGameObject to topology's dynamic-obstacles list (topology.+0x38).
   Type-checked via _System_IsClass with PTR_FUN_007c31ac (TGameObject vtable). Called from script
   via TopologyAddPathGameObjectByHandle when a unit becomes a path obstacle for other units. */

void _Topology_AddPathGameObject(int param_1,undefined *param_2)

{
  bool bVar1;
  
  bVar1 = _System_IsClass(param_2,(undefined *)&PTR_FUN_007c31ac);
  if (bVar1) {
    _Collection_Add(*(TCollection_Internal **)(param_1 + 0x38),param_2);
  }
  return;
}


// --- _Topology_Build  @007dcbc0  body=419  c=3/11 ---
//   callees: FUN_00406d50, _Collection_HighIndex, _Topology_BuildZoneGraph, _Topology_ClassifyTilesIntoZones, _Topology_ComputeBypassMap, _Topology_ComputeConnections, _Topology_ComputeZoneWeights, _Topology_FinalizeZones, ... +3 more
//   callers: FUN_00714940, FUN_007160b8, TopologyBuild


/* anonymous-named: Inner of TopologyBuild. Full rebuild: clears the entire bypass map, runs all 7
   build phases (classify->graph->connections->weights->validate->bypass map->finalize). Expensive;
   called at map load and from script via TopologyBuild(). */

void _Topology_Build(int param_1)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int local_24;
  
  iVar4 = *(int *)(*(int *)(param_1 + 0x14) + 0x54);
  uVar1 = *(undefined4 *)(iVar4 + 0x14);
  *(undefined4 *)(iVar4 + 0x14) = *(undefined4 *)(param_1 + 0x18);
  FUN_00406d50(param_1 + 0x4c,&DAT_007d9ed8,1,0);
  local_24 = *(int *)(param_1 + 4);
  if (-1 < local_24 + -1) {
    iVar4 = 0;
    do {
      iVar2 = *(int *)(param_1 + 8);
      if (-1 < iVar2 + -1) {
        iVar3 = 0;
        do {
          _Topology_SetCellZoneIndex(param_1,iVar4,iVar3,0xffffffff);
          _Topology_SetCellPathIndex(param_1,iVar4,iVar3,0xffffffff);
          *(undefined4 *)(*(int *)(*(int *)(param_1 + 0x50) + iVar4 * 4) + iVar3 * 8) = 0xffffffff;
          *(undefined4 *)(*(int *)(*(int *)(param_1 + 0x50) + iVar4 * 4) + 4 + iVar3 * 8) =
               0xffffffff;
          iVar3 = iVar3 + 1;
          iVar2 = iVar2 + -1;
        } while (iVar2 != 0);
      }
      iVar4 = iVar4 + 1;
      local_24 = local_24 + -1;
    } while (local_24 != 0);
  }
  *(undefined4 *)(param_1 + 0x34) = 0xffffffff;
  _Topology_ClassifyTilesIntoZones
            (param_1,0,0,*(int *)(param_1 + 8) + -1,*(int *)(param_1 + 4) + -1);
  _Topology_BuildZoneGraph(param_1,0,0,*(int *)(param_1 + 8) + -1,*(int *)(param_1 + 4) + -1);
  _Topology_ComputeConnections(param_1);
  _Topology_ComputeZoneWeights(param_1);
  _Topology_FinalizeZones(param_1,1);
  local_24 = _Collection_HighIndex(*(TCollection_Internal **)(param_1 + 0x4c));
  if (-1 < local_24) {
    local_24 = local_24 + 1;
    iVar4 = 0;
    do {
      iVar2 = *(int *)(*(int *)(param_1 + 0x4c) + iVar4 * 4);
      *(undefined4 *)(iVar2 + 0x38) = 0x7fffffff;
      *(undefined4 *)(iVar2 + 0x3c) = 0x80000001;
      *(undefined4 *)(iVar2 + 0x40) = 0x7fffffff;
      *(undefined4 *)(iVar2 + 0x44) = 0x80000001;
      iVar4 = iVar4 + 1;
      local_24 = local_24 + -1;
    } while (local_24 != 0);
  }
  _Topology_ComputeBypassMap(param_1,0,0,*(int *)(param_1 + 8) + -1,*(int *)(param_1 + 4) + -1);
  _Topology_PostBuildFinalize(param_1);
  *(undefined4 *)(*(int *)(*(int *)(param_1 + 0x14) + 0x54) + 0x14) = uVar1;
  return;
}


// --- _Topology_BuildZoneGraph  @007dd27c  body=648  c=2/11 ---
//   callees: FUN_004a6b30, FUN_007db03c, FUN_007db18c, FUN_007db1c4, FUN_007dc5ac, FUN_007dd194, FUN_007dd22c, _Collection_HighIndex, ... +3 more
//   callers: _Topology_Build, _Topology_UpdateRect


/* WARNING: Removing unreachable block (ram,0x007dd4d9) */
/* anonymous-named: Build phase 2: compute zone-to-zone adjacency lists. For each boundary cell
   between two zones, add neighbour links. */

void _Topology_BuildZoneGraph(int param_1,int param_2,int param_3,int param_4,int param_5)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  int local_3c;
  int local_38;
  int local_30;
  int local_2c;
  int local_20;
  int local_1c;
  int local_c;
  
  local_20 = FUN_007dd22c(0xffffffff,param_2,param_3,&stack0xfffffffc);
  if (param_2 <= param_5) {
    local_2c = (param_5 - param_2) + 1;
    local_1c = param_2;
    do {
      if (param_3 <= param_4) {
        local_30 = (param_4 - param_3) + 1;
        iVar5 = param_3;
        do {
          cVar1 = FUN_007db1c4(param_1,local_1c,iVar5);
          if ((cVar1 == '\0') &&
             (iVar2 = _Topology_GetCellZoneIndex(param_1,local_1c,iVar5), iVar2 < 0)) {
            _Collection_HighIndex(*(TCollection_Internal **)(param_1 + 0x4c));
            cVar1 = FUN_004a6b30();
            if (cVar1 == '\0') {
              FUN_007dc5ac(param_1);
              local_c = _Collection_HighIndex(*(TCollection_Internal **)(param_1 + 0x4c));
            }
            else {
              local_c = local_20;
              local_20 = FUN_007dd22c(local_20);
            }
            _Topology_SetCellZoneIndex(param_1,local_1c,iVar5,local_c);
            _Topology_SetCellPathIndex(param_1,local_1c,iVar5,0);
            if (-1 < *(int *)(param_1 + 0x10) + -1) {
              iVar2 = 0;
              local_38 = 1;
              do {
                iVar4 = 0;
                local_3c = 1;
                do {
                  cVar1 = FUN_007db18c(param_1,local_1c + iVar2,iVar4 + iVar5);
                  if (((cVar1 != '\0') &&
                      (iVar3 = _Topology_GetCellZoneIndex(param_1,local_1c + iVar2,iVar4 + iVar5),
                      iVar3 == local_c)) &&
                     (iVar3 = FUN_007db03c(param_1,local_1c + iVar2,iVar4 + iVar5), iVar3 == 0)) {
                    puVar6 = &stack0xfffffffc;
                    FUN_007dd194(local_1c + iVar2 + 1,iVar4 + iVar5);
                    puVar7 = &stack0xfffffffc;
                    FUN_007dd194(local_1c + iVar2 + -1,iVar4 + iVar5,puVar6);
                    puVar6 = &stack0xfffffffc;
                    FUN_007dd194(local_1c + iVar2,iVar4 + iVar5 + 1,puVar7);
                    puVar7 = &stack0xfffffffc;
                    FUN_007dd194(local_1c + iVar2,iVar4 + iVar5 + -1,puVar6);
                    puVar6 = &stack0xfffffffc;
                    FUN_007dd194(local_1c + iVar2 + 1,iVar4 + 1 + iVar5,puVar7);
                    puVar7 = &stack0xfffffffc;
                    FUN_007dd194(local_1c + iVar2 + 1,iVar4 + iVar5 + -1,puVar6);
                    puVar6 = &stack0xfffffffc;
                    FUN_007dd194(local_1c + iVar2 + -1,iVar4 + 1 + iVar5,puVar7);
                    FUN_007dd194(local_1c + iVar2 + -1,iVar4 + iVar5 + -1,puVar6,&stack0xfffffffc);
                  }
                  iVar4 = iVar4 + 1;
                  local_3c = local_3c + -1;
                } while (local_3c != 0);
                iVar2 = iVar2 + 1;
                local_38 = local_38 + -1;
              } while (local_38 != 0);
            }
          }
          iVar5 = iVar5 + 1;
          local_30 = local_30 + -1;
        } while (local_30 != 0);
      }
      local_1c = local_1c + 1;
      local_2c = local_2c + -1;
    } while (local_2c != 0);
  }
  return;
}


// --- _Topology_ClassifyTilesIntoZones  @007dcdf0  body=928  c=2/8 ---
//   callees: FUN_00439fec, FUN_007db1c4, FUN_007dc5ac, FUN_007dcd68, _Collection_HighIndex, _Topology_GetCellZoneIndex, _Topology_SetCellPathIndex, _Topology_SetCellZoneIndex
//   callers: _Topology_Build, _Topology_UpdateRect


/* WARNING: Removing unreachable block (ram,0x007dd139) */
/* WARNING: Removing unreachable block (ram,0x007dd178) */
/* anonymous-named: Build phase 1: place zones on a regular grid (zone_size in topology.+0xc), then
   for each tile NOT yet assigned and NOT blocked (_Topology_IsCellBlocked), flood-fill the 8
   neighbours into the current zone via _Topology_QueueCellForFlood. Each connected walkable region
   becomes ONE zone. */

void _Topology_ClassifyTilesIntoZones(int param_1,int param_2,int param_3,int param_4,int param_5)

{
  uint uVar1;
  undefined4 uVar2;
  char cVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  undefined2 uVar13;
  undefined2 uStack_6a;
  int local_54;
  
  uVar1 = *(uint *)(param_1 + 0xc);
  iVar4 = (int)uVar1 >> 1;
  if (iVar4 < 0) {
    iVar4 = iVar4 + (uint)((uVar1 & 1) != 0);
  }
  iVar5 = (int)*(uint *)(param_1 + 0xc) >> 1;
  if (iVar5 < 0) {
    iVar5 = iVar5 + (uint)((*(uint *)(param_1 + 0xc) & 1) != 0);
  }
  iVar6 = *(int *)(param_1 + 4) / (int)uVar1;
  iVar7 = *(int *)(param_1 + 8) / (int)uVar1;
  local_54 = _Collection_HighIndex(*(TCollection_Internal **)(param_1 + 0x4c));
  if (-1 < local_54) {
    local_54 = local_54 + 1;
    iVar11 = 0;
    do {
      iVar12 = *(int *)(*(int *)(param_1 + 0x4c) + iVar11 * 4);
      if (*(char *)(iVar12 + 0x32) != '\0') {
        iVar8 = FUN_00439fec();
        iVar9 = FUN_00439fec();
        if ((((param_2 <= iVar8) && (iVar8 <= param_5)) && (param_3 <= iVar9)) &&
           (((iVar9 <= param_4 && (cVar3 = FUN_007db1c4(param_1,iVar8,iVar9), cVar3 == '\0')) &&
            (iVar10 = _Topology_GetCellZoneIndex(param_1,iVar8,iVar9), iVar10 < 0)))) {
          _Topology_SetCellZoneIndex(param_1,iVar8,iVar9,(short)iVar11);
          _Topology_SetCellPathIndex(param_1,iVar8,iVar9,0);
          *(undefined4 *)(iVar12 + 0x14) = *(undefined4 *)(iVar12 + 0xc);
          *(undefined4 *)(iVar12 + 0x18) = *(undefined4 *)(iVar12 + 0x10);
        }
      }
      iVar11 = iVar11 + 1;
      local_54 = local_54 + -1;
    } while (local_54 != 0);
  }
  if (-1 < iVar7) {
    local_54 = iVar7 + 1;
    iVar7 = 0;
    do {
      if (-1 < iVar6) {
        iVar12 = iVar6 + 1;
        iVar11 = 0;
        do {
          iVar9 = *(int *)(param_1 + 0xc) * iVar11 + iVar4;
          iVar8 = *(int *)(param_1 + 0xc) * iVar7 + iVar5;
          if (((param_2 <= iVar9) && (iVar9 <= param_5)) &&
             ((param_3 <= iVar8 &&
              (((iVar8 <= param_4 && (cVar3 = FUN_007db1c4(param_1,iVar9,iVar8), cVar3 == '\0')) &&
               (iVar10 = _Topology_GetCellZoneIndex(param_1,iVar9,iVar8), iVar10 < 0)))))) {
            iVar10 = FUN_007dc5ac(param_1,(int)((ulonglong)
                                                ((longlong)*(int *)(param_1 + 0xc) * (longlong)iVar7
                                                ) >> 0x20));
            *(undefined1 *)(iVar10 + 0x32) = 1;
            iVar10 = _Collection_HighIndex(*(TCollection_Internal **)(param_1 + 0x4c));
            _Topology_SetCellZoneIndex(param_1,iVar9,iVar8,(short)iVar10);
            _Topology_SetCellPathIndex(param_1,iVar9,iVar8,0);
          }
          iVar11 = iVar11 + 1;
          iVar12 = iVar12 + -1;
        } while (iVar12 != 0);
      }
      iVar7 = iVar7 + 1;
      local_54 = local_54 + -1;
    } while (local_54 != 0);
  }
  if (param_2 <= param_5) {
    local_54 = (param_5 - param_2) + 1;
    do {
      if (param_3 <= param_4) {
        iVar5 = (param_4 - param_3) + 1;
        iVar4 = param_3;
        do {
          iVar6 = _Topology_GetCellZoneIndex(param_1,param_2,iVar4);
          if ((iVar6 < 0) && (cVar3 = FUN_007db1c4(param_1,param_2,iVar4), cVar3 == '\0')) {
            uVar13 = SUB42(&stack0xfffffffc,0);
            uStack_6a = (undefined2)((uint)&stack0xfffffffc >> 0x10);
            FUN_007dcd68(param_2 + -1,iVar4);
            uVar2 = CONCAT22(uStack_6a,uVar13);
            uVar13 = SUB42(&stack0xfffffffc,0);
            uStack_6a = (undefined2)((uint)&stack0xfffffffc >> 0x10);
            FUN_007dcd68(param_2 + 1,iVar4,uVar2);
            uVar2 = CONCAT22(uStack_6a,uVar13);
            uVar13 = SUB42(&stack0xfffffffc,0);
            uStack_6a = (undefined2)((uint)&stack0xfffffffc >> 0x10);
            FUN_007dcd68(param_2,iVar4 + -1,uVar2);
            uVar2 = CONCAT22(uStack_6a,uVar13);
            uVar13 = SUB42(&stack0xfffffffc,0);
            uStack_6a = (undefined2)((uint)&stack0xfffffffc >> 0x10);
            FUN_007dcd68(param_2,iVar4 + 1,uVar2);
            uVar2 = CONCAT22(uStack_6a,uVar13);
            uVar13 = SUB42(&stack0xfffffffc,0);
            uStack_6a = (undefined2)((uint)&stack0xfffffffc >> 0x10);
            FUN_007dcd68(param_2 + -1,iVar4 + -1,uVar2);
            uVar2 = CONCAT22(uStack_6a,uVar13);
            uVar13 = SUB42(&stack0xfffffffc,0);
            uStack_6a = (undefined2)((uint)&stack0xfffffffc >> 0x10);
            FUN_007dcd68(param_2 + -1,iVar4 + 1,uVar2);
            uVar2 = CONCAT22(uStack_6a,uVar13);
            uVar13 = SUB42(&stack0xfffffffc,0);
            uStack_6a = (undefined2)((uint)&stack0xfffffffc >> 0x10);
            FUN_007dcd68(param_2 + 1,iVar4 + -1,uVar2);
            FUN_007dcd68(param_2 + 1,iVar4 + 1,CONCAT22(uStack_6a,uVar13),(short)&stack0xfffffffc);
          }
          iVar4 = iVar4 + 1;
          iVar5 = iVar5 + -1;
        } while (iVar5 != 0);
      }
      param_2 = param_2 + 1;
      local_54 = local_54 + -1;
    } while (local_54 != 0);
  }
  return;
}


// --- _Topology_ComputeBypassMap  @007dc66c  body=163  c=2/1 ---
//   callees: _Topology_GetCellZoneIndex
//   callers: _Topology_Build, _Topology_UpdateRect


/* anonymous-named: Build phase 6: compute the low-level bypass map (topology.+0x50) from the zone
   graph. The bypass map is a 2D array of (zone_index, path_index) entries used for fine-grained
   navigation within a zone or between adjacent zones. */

void _Topology_ComputeBypassMap(int param_1,int param_2,int param_3,int param_4,int param_5)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  
  if (param_2 <= param_5) {
    local_10 = (param_5 - param_2) + 1;
    local_c = param_2;
    do {
      if (param_3 <= param_4) {
        local_14 = (param_4 - param_3) + 1;
        iVar3 = param_3;
        do {
          iVar1 = _Topology_GetCellZoneIndex(param_1,local_c,iVar3);
          if (-1 < iVar1) {
            iVar2 = _Topology_GetCellZoneIndex(param_1,local_c,iVar3);
            iVar1 = *(int *)(*(int *)(param_1 + 0x4c) + iVar2 * 4);
            if (local_c < *(int *)(iVar1 + 0x38)) {
              *(int *)(iVar1 + 0x38) = local_c;
            }
            iVar1 = *(int *)(*(int *)(param_1 + 0x4c) + iVar2 * 4);
            if (*(int *)(iVar1 + 0x3c) < local_c) {
              *(int *)(iVar1 + 0x3c) = local_c;
            }
            iVar1 = *(int *)(*(int *)(param_1 + 0x4c) + iVar2 * 4);
            if (iVar3 < *(int *)(iVar1 + 0x40)) {
              *(int *)(iVar1 + 0x40) = iVar3;
            }
            iVar1 = *(int *)(*(int *)(param_1 + 0x4c) + iVar2 * 4);
            if (*(int *)(iVar1 + 0x44) < iVar3) {
              *(int *)(iVar1 + 0x44) = iVar3;
            }
          }
          iVar3 = iVar3 + 1;
          local_14 = local_14 + -1;
        } while (local_14 != 0);
      }
      local_c = local_c + 1;
      local_10 = local_10 + -1;
    } while (local_10 != 0);
  }
  return;
}


// --- _Topology_ComputeConnections  @007dd574  body=1465  c=2/10 ---
//   callees: FUN_00439fbc, FUN_00439fec, FUN_004a6e54, FUN_007db03c, FUN_007db18c, FUN_007db1c4, FUN_007dd50c, _Collection_HighIndex, ... +2 more
//   callers: _Topology_Build, _Topology_UpdateRect


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* anonymous-named: Build phase 3: compute zone connection records (the actual paths between
   adjacent zones along their shared boundary). */

void _Topology_ComputeConnections
               (int param_1,undefined4 param_2,undefined4 param_3,float param_4,float param_5,
               float param_6,float param_7)

{
  char cVar1;
  byte bVar2;
  byte bVar3;
  byte bVar4;
  byte bVar5;
  byte bVar6;
  byte bVar7;
  byte bVar8;
  byte bVar9;
  undefined4 uVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  undefined4 uVar16;
  byte bVar17;
  int iVar18;
  undefined4 local_30;
  undefined4 local_2c;
  undefined4 local_28;
  undefined4 local_10;
  undefined4 local_c;
  
  uVar10 = FUN_00439fec();
  iVar11 = FUN_004a6e54(uVar10,0,*(int *)(param_1 + 4) + -1);
  uVar10 = FUN_00439fbc();
  iVar12 = FUN_004a6e54(uVar10,0,*(int *)(param_1 + 4) + -1);
  uVar10 = FUN_00439fec();
  iVar13 = FUN_004a6e54(uVar10,0,*(int *)(param_1 + 8) + -1);
  uVar10 = FUN_00439fbc();
  iVar14 = FUN_004a6e54(uVar10,0,*(int *)(param_1 + 8) + -1);
  local_28 = _Collection_HighIndex(*(TCollection_Internal **)(param_1 + 0x4c));
  if (-1 < local_28) {
    local_28 = local_28 + 1;
    local_c = 0;
    do {
      *(undefined1 *)(*(int *)(*(int *)(param_1 + 0x4c) + local_c * 4) + 0x2f) = 0;
      local_c = local_c + 1;
      local_28 = local_28 + -1;
    } while (local_28 != 0);
  }
  local_28 = _Collection_HighIndex(*(TCollection_Internal **)(param_1 + 0x4c));
  if (-1 < local_28) {
    local_28 = local_28 + 1;
    local_c = 0;
    do {
      iVar18 = *(int *)(*(int *)(param_1 + 0x4c) + local_c * 4);
      if ((((param_7 <= *(float *)(iVar18 + 0xc)) && (*(float *)(iVar18 + 0xc) <= param_5)) &&
          (param_6 <= *(float *)(iVar18 + 0x10))) && (*(float *)(iVar18 + 0x10) <= param_4)) {
        *(undefined4 *)(iVar18 + 8) = 0;
        *(undefined4 *)(iVar18 + 0x14) = 0;
        *(undefined4 *)(iVar18 + 0x18) = 0;
        *(undefined1 *)(iVar18 + 0x2f) = 1;
      }
      local_c = local_c + 1;
      local_28 = local_28 + -1;
    } while (local_28 != 0);
  }
  if (iVar11 <= iVar12) {
    local_28 = (iVar12 - iVar11) + 1;
    local_c = iVar11;
    do {
      if (iVar13 <= iVar14) {
        local_2c = (iVar14 - iVar13) + 1;
        iVar18 = iVar13;
        do {
          iVar15 = _Topology_GetCellZoneIndex(param_1,local_c,iVar18);
          if ((-1 < iVar15) &&
             (*(char *)(*(int *)(*(int *)(param_1 + 0x4c) + iVar15 * 4) + 0x2f) != '\0')) {
            iVar15 = *(int *)(*(int *)(param_1 + 0x4c) + iVar15 * 4);
            *(float *)(iVar15 + 0x14) = (float)local_c + *(float *)(iVar15 + 0x14);
            *(float *)(iVar15 + 0x18) = (float)iVar18 + *(float *)(iVar15 + 0x18);
            *(int *)(iVar15 + 8) = *(int *)(iVar15 + 8) + 1;
          }
          iVar18 = iVar18 + 1;
          local_2c = local_2c + -1;
        } while (local_2c != 0);
      }
      local_c = local_c + 1;
      local_28 = local_28 + -1;
    } while (local_28 != 0);
  }
  local_28 = _Collection_HighIndex(*(TCollection_Internal **)(param_1 + 0x4c));
  if (-1 < local_28) {
    local_28 = local_28 + 1;
    local_c = 0;
    do {
      iVar18 = *(int *)(*(int *)(param_1 + 0x4c) + local_c * 4);
      if ((*(char *)(iVar18 + 0x2f) != '\0') && (0 < *(int *)(iVar18 + 8))) {
        *(float *)(iVar18 + 0x14) = *(float *)(iVar18 + 0x14) / (float)*(int *)(iVar18 + 8);
        *(float *)(iVar18 + 0x18) = *(float *)(iVar18 + 0x18) / (float)*(int *)(iVar18 + 8);
        *(float *)(iVar18 + 0x14) =
             (*(float *)(iVar18 + 0x14) - (float)*(int *)(param_1 + 4) / 2.0) / 2.0;
        *(float *)(iVar18 + 0x18) =
             (*(float *)(iVar18 + 0x18) - (float)*(int *)(param_1 + 8) / 2.0) / 2.0;
        iVar15 = FUN_00439fec();
        if (ABS((float10)2.0 * (float10)*(float *)(iVar18 + 0x14) - (float10)iVar15) < _DAT_007ddb34
           ) {
          *(float *)(iVar18 + 0x14) = *(float *)(iVar18 + 0x14) + 0.25;
        }
        iVar15 = FUN_00439fec();
        if (ABS((float10)2.0 * (float10)*(float *)(iVar18 + 0x18) - (float10)iVar15) < _DAT_007ddb34
           ) {
          *(float *)(iVar18 + 0x18) = *(float *)(iVar18 + 0x18) + 0.25;
        }
        uVar10 = FUN_00439fec();
        uVar16 = FUN_00439fec();
        cVar1 = FUN_007db1c4(param_1,uVar10,uVar16);
        if (cVar1 != '\0') {
          *(undefined4 *)(iVar18 + 0x14) = *(undefined4 *)(iVar18 + 0xc);
          *(undefined4 *)(iVar18 + 0x18) = *(undefined4 *)(iVar18 + 0x10);
        }
      }
      local_c = local_c + 1;
      local_28 = local_28 + -1;
    } while (local_28 != 0);
  }
  if (iVar11 <= iVar12) {
    local_28 = (iVar12 - iVar11) + 1;
    local_c = iVar11;
    do {
      if (iVar13 <= iVar14) {
        local_2c = (iVar14 - iVar13) + 1;
        iVar11 = iVar13;
        do {
          iVar12 = _Topology_GetCellZoneIndex(param_1,local_c,iVar11);
          if ((-1 < iVar12) &&
             (*(char *)(*(int *)(*(int *)(param_1 + 0x4c) + iVar12 * 4) + 0x2f) != '\0')) {
            _Topology_SetCellPathIndex(param_1,local_c,iVar11,0xffff);
          }
          iVar11 = iVar11 + 1;
          local_2c = local_2c + -1;
        } while (local_2c != 0);
      }
      local_c = local_c + 1;
      local_28 = local_28 + -1;
    } while (local_28 != 0);
  }
  local_28 = _Collection_HighIndex(*(TCollection_Internal **)(param_1 + 0x4c));
  if (-1 < local_28) {
    local_28 = local_28 + 1;
    local_c = 0;
    do {
      iVar11 = *(int *)(*(int *)(param_1 + 0x4c) + local_c * 4);
      if ((*(char *)(iVar11 + 0x2f) != '\0') && (0 < *(int *)(iVar11 + 8))) {
        iVar11 = FUN_00439fec();
        iVar12 = FUN_00439fec();
        _Topology_SetCellPathIndex(param_1,iVar11,iVar12,0);
        local_10 = 0;
        do {
          bVar17 = 0;
          iVar13 = iVar11 - local_10;
          if (iVar13 <= iVar11 + local_10) {
            local_2c = ((iVar11 + local_10) - iVar13) + 1;
            do {
              iVar14 = iVar12 - local_10;
              if (iVar14 <= iVar12 + local_10) {
                local_30 = ((iVar12 + local_10) - iVar14) + 1;
                do {
                  cVar1 = FUN_007db18c(param_1,iVar13,iVar14);
                  if (cVar1 != '\0') {
                    iVar18 = FUN_007db03c(param_1,iVar13,iVar14);
                    if (iVar18 == local_10) {
                      iVar18 = _Topology_GetCellZoneIndex(param_1,iVar13,iVar14);
                      if (iVar18 == local_c) {
                        bVar2 = FUN_007dd50c(iVar13,iVar14 + -1,local_c,local_10 + 1);
                        bVar3 = FUN_007dd50c(iVar13,iVar14 + 1,local_c,local_10 + 1);
                        bVar4 = FUN_007dd50c(iVar13 + -1,iVar14,local_c,local_10 + 1);
                        bVar5 = FUN_007dd50c(iVar13 + 1,iVar14,local_c,local_10 + 1);
                        bVar6 = FUN_007dd50c(iVar13 + -1,iVar14 + -1,local_c,local_10 + 1);
                        bVar7 = FUN_007dd50c(iVar13 + -1,iVar14 + 1,local_c,local_10 + 1);
                        bVar8 = FUN_007dd50c(iVar13 + 1,iVar14 + -1,local_c,local_10 + 1);
                        bVar9 = FUN_007dd50c(iVar13 + 1,iVar14 + 1,local_c,local_10 + 1);
                        bVar17 = bVar17 | bVar2 | bVar3 | bVar4 | bVar5 | bVar6 | bVar7 | bVar8 |
                                 bVar9;
                      }
                    }
                  }
                  iVar14 = iVar14 + 1;
                  local_30 = local_30 + -1;
                } while (local_30 != 0);
              }
              iVar13 = iVar13 + 1;
              local_2c = local_2c + -1;
            } while (local_2c != 0);
          }
          local_10 = local_10 + 1;
        } while (bVar17 != 0);
      }
      local_c = local_c + 1;
      local_28 = local_28 + -1;
    } while (local_28 != 0);
  }
  return;
}


// --- _Topology_ComputeZoneWeights  @007ddd78  body=81  c=1/3 ---
//   callees: FUN_00406d50, FUN_007ddbf0, _Collection_HighIndex
//   callers: _Topology_Build


/* anonymous-named: Build phase 4: compute weight/cost for each zone (based on size, internal
   obstacles, etc.) for use in A* over the zone graph. */

void _Topology_ComputeZoneWeights(int param_1)

{
  int iVar1;
  int iVar2;
  
  iVar1 = _Collection_HighIndex(*(TCollection_Internal **)(param_1 + 0x4c));
  if (-1 < iVar1) {
    iVar1 = iVar1 + 1;
    iVar2 = 0;
    do {
      FUN_00406d50(*(int *)(*(int *)(param_1 + 0x4c) + iVar2 * 4) + 0x54,&DAT_007d9d58,1,0);
      iVar2 = iVar2 + 1;
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
  }
  FUN_007ddbf0(param_1,0,0,*(int *)(param_1 + 8) + -1,*(int *)(param_1 + 4) + -1);
  return;
}


// --- _Topology_FinalizeZones  @007dde58  body=469  c=3/3 ---
//   callees: FUN_00406d50, FUN_007dddcc, _Collection_HighIndex
//   callers: FUN_007db17c, _Topology_Build, _Topology_UpdateRect


/* WARNING: Removing unreachable block (ram,0x007ddf2e) */
/* WARNING: Removing unreachable block (ram,0x007ddf31) */
/* WARNING: Removing unreachable block (ram,0x007ddf5e) */
/* WARNING: Removing unreachable block (ram,0x007ddf83) */
/* WARNING: Removing unreachable block (ram,0x007ddf92) */
/* WARNING: Removing unreachable block (ram,0x007ddf98) */
/* anonymous-named: Build phase 5: validate / optimise zone structures. Takes a boolean (1 = full
   validation, 0 = incremental from TopologyUpdate). */

void _Topology_FinalizeZones(int param_1,char param_2)

{
  int iVar1;
  int local_20;
  int local_1c;
  int local_14;
  
  local_14 = _Collection_HighIndex(*(TCollection_Internal **)(param_1 + 0x4c));
  if (-1 < local_14) {
    do {
      *(undefined1 *)(*(int *)(*(int *)(param_1 + 0x4c) + local_14 * 4) + 0x2f) = 0;
      local_14 = local_14 + -1;
    } while (local_14 != -1);
  }
  local_1c = _Collection_HighIndex(*(TCollection_Internal **)(param_1 + 0x4c));
  if (-1 < local_1c) {
    do {
      if ((param_2 != '\0') ||
         (iVar1 = _Collection_HighIndex
                            (*(TCollection_Internal **)
                              (*(int *)(*(int *)(param_1 + 0x4c) + local_1c * 4) + 0x58)), iVar1 < 0
         )) {
        iVar1 = *(int *)(param_1 + 0x30) * 2 + 1;
        FUN_00406d50(*(int *)(*(int *)(param_1 + 0x4c) + local_1c * 4) + 0x58,&DAT_007d9d7c,1,
                     iVar1 * iVar1);
        FUN_007dddcc(local_1c,local_1c,0,&stack0xfffffffc);
        local_20 = *(int *)(param_1 + 0x30);
        if (0 < local_20) {
          do {
            local_20 = local_20 + -1;
          } while (local_20 != 0);
        }
        FUN_00406d50(*(int *)(*(int *)(param_1 + 0x4c) + local_1c * 4) + 0x58,&DAT_007d9d7c,1,0);
        local_14 = _Collection_HighIndex
                             (*(TCollection_Internal **)
                               (*(int *)(*(int *)(param_1 + 0x4c) + local_1c * 4) + 0x58));
        if (-1 < local_14) {
          do {
            *(undefined1 *)
             (*(int *)(*(int *)(param_1 + 0x4c) +
                      *(int *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_1c * 4) + 0x58) +
                              local_14 * 8) * 4) + 0x2f) = 0;
            local_14 = local_14 + -1;
          } while (local_14 != -1);
        }
      }
      local_1c = local_1c + -1;
    } while (local_1c != -1);
  }
  return;
}


// --- _Topology_FindPathAroundCollision  @007dfe14  body=1049  c=2/12 ---
//   callees: FUN_00406d50, FUN_00439fec, FUN_004a3910, FUN_004a6b30, FUN_0050fba0, FUN_007d93cc, FUN_007df0f4, FUN_007df278, ... +4 more
//   callers: FUN_007db9c8, TopologyGetPathAroundCollision


/* anonymous-named: Inner of TopologyGetPathAroundCollision(xS,yS,xE,yE). Walks a 3x3 neighbourhood
   of the start/end tiles to find walkable seed; then runs a flood-search (FUN_007df9d0) until
   reaching the end. If end unreachable directly, splits along a midpoint and recurses. The 3x3
   fallback is what makes units 'creep' into water tiles when all dry neighbours are occupied by
   other units/buildings. */

undefined1 _Topology_FindPathAroundCollision(int param_1,undefined4 param_2)

{
  undefined4 uVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  float10 in_ST0;
  float10 in_ST1;
  undefined2 uVar8;
  undefined2 uStack_8a;
  undefined4 local_74;
  undefined4 local_70;
  undefined4 local_6c;
  int local_68;
  int local_64;
  undefined1 local_5d;
  undefined1 local_5c [12];
  undefined1 local_50 [20];
  undefined1 local_3c [4];
  undefined1 local_38 [8];
  int local_30;
  int local_2c [2];
  int local_24;
  int local_20;
  undefined1 local_1c [12];
  int local_10;
  undefined4 local_8;
  
  local_10 = param_1;
  local_8 = param_2;
  FUN_00406d50(param_2,&DAT_007d9d04,1,0);
  local_5d = 0;
  _Vector_Init3Reversed(local_1c);
  _Vector_Init3Reversed(local_5c);
  iVar7 = *(int *)(local_10 + 0x14);
  cVar2 = FUN_004a6b30();
  if ((((cVar2 != '\0') && (cVar2 = FUN_004a6b30(), cVar2 != '\0')) &&
      (cVar2 = FUN_004a6b30(), cVar2 != '\0')) && (cVar2 = FUN_004a6b30(), cVar2 != '\0')) {
    local_2c[0] = FUN_00439fec();
    iVar4 = (int)*(uint *)(iVar7 + 4) >> 1;
    if (iVar4 < 0) {
      iVar4 = iVar4 + (uint)((*(uint *)(iVar7 + 4) & 1) != 0);
    }
    local_2c[0] = local_2c[0] + iVar4;
    local_30 = FUN_00439fec();
    iVar4 = (int)*(uint *)(iVar7 + 8) >> 1;
    if (iVar4 < 0) {
      iVar4 = iVar4 + (uint)((*(uint *)(iVar7 + 8) & 1) != 0);
    }
    local_30 = local_30 + iVar4;
    local_20 = FUN_00439fec();
    iVar4 = (int)*(uint *)(iVar7 + 4) >> 1;
    if (iVar4 < 0) {
      iVar4 = iVar4 + (uint)((*(uint *)(iVar7 + 4) & 1) != 0);
    }
    local_20 = local_20 + iVar4;
    local_24 = FUN_00439fec();
    iVar4 = (int)*(uint *)(iVar7 + 8) >> 1;
    if (iVar4 < 0) {
      iVar4 = iVar4 + (uint)((*(uint *)(iVar7 + 8) & 1) != 0);
    }
    local_24 = local_24 + iVar4;
    local_64 = -1;
    local_68 = -1;
    iVar4 = -1;
    do {
      iVar6 = -1;
      do {
        if (((iVar4 != 0) || (iVar6 != 0)) &&
           ((cVar2 = FUN_0050fba0(local_2c[0] + iVar4,0,*(int *)(local_10 + 4) + -1), cVar2 != '\0'
            && ((cVar2 = FUN_0050fba0(local_30 + iVar6,0,*(int *)(local_10 + 8) + -1), cVar2 != '\0'
                && (cVar2 = _World_IsCellWalkable
                                      (*(undefined4 *)(iVar7 + 0x54),local_2c[0] + iVar4,
                                       local_30 + iVar6), cVar2 == '\0')))))) {
          local_64 = local_2c[0] + iVar4;
          local_68 = local_30 + iVar6;
        }
        iVar6 = iVar6 + 1;
      } while (iVar6 != 2);
      iVar4 = iVar4 + 1;
    } while (iVar4 != 2);
    if ((-1 < local_64) && (-1 < local_68)) {
      local_74 = 0xffffffff;
      iVar4 = FUN_007df278(local_2c,&local_30,&local_74,(short)&stack0xfffffffc);
      iVar6 = FUN_007df278(&local_20,&local_24,&local_74,(short)&stack0xfffffffc);
      if ((iVar4 < 0) || (iVar6 < 0)) {
        *(int *)(local_10 + 0x34) = *(int *)(local_10 + 0x34) + 1;
        uVar1 = *(undefined4 *)(local_10 + 0x34);
        cVar2 = _Topology_FloodSearch(local_2c[0],local_30,uVar1,&local_70,&local_6c);
        if (cVar2 == '\0') {
          _Topology_FloodSearch(local_6c,local_70,uVar1,local_3c,local_38);
        }
      }
      local_74 = 0xffffffff;
      iVar4 = FUN_007df278(local_2c,&local_30,&local_74,(short)&stack0xfffffffc);
      uVar8 = SUB42(&stack0xfffffffc,0);
      uStack_8a = (undefined2)((uint)&stack0xfffffffc >> 0x10);
      iVar6 = FUN_007df278(&local_20,&local_24,&local_74);
      if ((iVar4 < 0) || (iVar6 < 0)) {
        FUN_007df0f4();
        FUN_007df0f4();
      }
      else {
        uVar5 = local_2c[0] - local_20 >> 0x1f;
        if (((int)((local_2c[0] - local_20 ^ uVar5) - uVar5) < 2) &&
           (uVar5 = local_30 - local_24 >> 0x1f, (int)((local_30 - local_24 ^ uVar5) - uVar5) < 2))
        {
          FUN_007df0f4();
          FUN_007d93cc(iVar7,local_30,local_2c[0],(short)local_50);
          FUN_004a3910(local_1c,local_50);
          if ((float10)0.0 < in_ST0) {
            FUN_007df0f4();
          }
          FUN_007d93cc(iVar7,local_24,local_20,(short)local_50);
          FUN_004a3910(local_5c,local_50);
          if ((float10)0.0 < in_ST1) {
            FUN_007df0f4();
          }
          FUN_007df0f4();
          return 1;
        }
        if (iVar4 < iVar6) {
          iVar7 = -1;
        }
        else {
          iVar7 = 1;
        }
        iVar3 = FUN_007df3fc(iVar7,local_74,CONCAT22(uStack_8a,uVar8),(short)&stack0xfffffffc);
        if ((iVar3 == 0) ||
           (uVar5 = iVar6 - iVar4 >> 0x1f, (int)((iVar6 - iVar4 ^ uVar5) - uVar5) < iVar3)) {
          iVar3 = FUN_007df3fc(-iVar7,local_74,iVar3,(short)&stack0xfffffffc);
        }
        local_5d = 0 < iVar3;
      }
    }
  }
  return local_5d;
}


// --- _Topology_FloodSearch  @007df9d0  body=1089  c=1/6 ---
//   callees: FUN_004a6d10, FUN_004a6d18, FUN_0050fba0, FUN_007df160, _Topology_GetWorld, _World_IsCellWalkable
//   callers: _Topology_FindPathAroundCollision


/* anonymous-named: Greedy BFS-like flood from (start_x, start_y) toward (end_x, end_y) marking the
   bypass map cells. For each step, scans the 3x3 neighbourhood, picks the cell that maximises
   Chebyshev distance toward the goal AND passes _World_IsCellWalkable + line test FUN_007df160.
   Returns the next cell to step into. */

undefined1
_Topology_FloodSearch(int param_1,int param_2,int param_3,int *param_4,int *param_5,int param_6)

{
  bool bVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined4 uVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  int local_44;
  int local_34;
  int local_30;
  int local_2c;
  int local_28;
  int local_24;
  int local_20;
  int local_1c;
  int local_18;
  undefined1 local_11;
  
  cVar2 = FUN_0050fba0(param_1,0,*(int *)(*(int *)(param_6 + -0xc) + 4) + -1);
  if ((cVar2 == '\0') ||
     (cVar2 = FUN_0050fba0(param_2,0,*(int *)(*(int *)(param_6 + -0xc) + 8) + -1), cVar2 == '\0')) {
    local_11 = 0;
    *param_5 = local_20;
    *param_4 = local_24;
  }
  else {
    local_28 = -1;
    local_2c = -1;
    *param_5 = -1;
    *param_4 = -1;
    local_1c = 0;
    local_11 = 1;
    local_24 = param_2;
    local_20 = param_1;
    while (*(int *)(*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + local_20 * 4) + 4 +
                   local_24 * 8) < 0) {
      *(int *)(*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + local_20 * 4) + 4 + local_24 * 8
              ) = local_1c;
      *(int *)(*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + local_20 * 4) + local_24 * 8) =
           param_3;
      local_1c = local_1c + 1;
      bVar1 = false;
      local_30 = -1;
      local_34 = -1;
      local_18 = 0;
      iVar3 = FUN_004a6d18(local_20 + -1,0);
      iVar4 = FUN_004a6d10(local_20 + 1,*(int *)(*(int *)(param_6 + -0xc) + 4) + -1);
      iVar5 = FUN_004a6d18(local_24 + -1,0);
      iVar6 = FUN_004a6d10(local_24 + 1,*(int *)(*(int *)(param_6 + -0xc) + 8) + -1);
      if (iVar3 <= iVar4) {
        local_44 = (iVar4 - iVar3) + 1;
        do {
          if (iVar5 <= iVar6) {
            iVar10 = (iVar6 - iVar5) + 1;
            iVar4 = iVar5;
            do {
              if (((iVar3 != local_20) || (iVar4 != local_24)) &&
                 (uVar8 = iVar3 - local_28 >> 0x1f, uVar9 = iVar4 - local_2c >> 0x1f,
                 1 < (int)(((iVar3 - local_28 ^ uVar8) - uVar8) +
                          ((iVar4 - local_2c ^ uVar9) - uVar9)))) {
                uVar7 = _Topology_GetWorld(*(undefined4 *)(param_6 + -0xc));
                cVar2 = _World_IsCellWalkable(uVar7,iVar3,iVar4);
                if (((cVar2 != '\0') &&
                    (uVar8 = iVar3 - local_20 >> 0x1f, uVar9 = iVar4 - local_24 >> 0x1f,
                    local_18 <
                    (int)(((iVar3 - local_20 ^ uVar8) - uVar8) +
                         ((iVar4 - local_24 ^ uVar9) - uVar9)))) &&
                   (cVar2 = FUN_007df160(local_20,local_24,iVar3,iVar4), cVar2 != '\0')) {
                  uVar8 = iVar3 - local_20 >> 0x1f;
                  uVar9 = iVar4 - local_24 >> 0x1f;
                  local_18 = ((iVar3 - local_20 ^ uVar8) - uVar8) +
                             ((iVar4 - local_24 ^ uVar9) - uVar9);
                  bVar1 = true;
                  local_34 = iVar4;
                  local_30 = iVar3;
                }
              }
              iVar4 = iVar4 + 1;
              iVar10 = iVar10 + -1;
            } while (iVar10 != 0);
          }
          iVar3 = iVar3 + 1;
          local_44 = local_44 + -1;
        } while (local_44 != 0);
      }
      if (((!bVar1) ||
          (0 < *(int *)(*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + local_30 * 4) + 4 +
                       local_34 * 8))) ||
         ((iVar3 = *(int *)(*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + local_30 * 4) +
                           local_34 * 8), -1 < iVar3 && (iVar3 != param_3)))) {
        cVar2 = FUN_0050fba0(param_1,1,*(int *)(*(int *)(param_6 + -0xc) + 4) + -2);
        if ((cVar2 == '\0') ||
           (cVar2 = FUN_0050fba0(param_2,1,*(int *)(*(int *)(param_6 + -0xc) + 8) + -2),
           cVar2 == '\0')) {
          cVar2 = FUN_0050fba0(local_30,1,*(int *)(*(int *)(param_6 + -0xc) + 4) + -2);
          if (cVar2 == '\0') {
            return 1;
          }
          cVar2 = FUN_0050fba0(local_34,1,*(int *)(*(int *)(param_6 + -0xc) + 8) + -2);
          if (cVar2 == '\0') {
            return 1;
          }
        }
        *param_5 = local_20;
        *param_4 = local_24;
        local_1c = *(int *)(*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + *param_5 * 4) + 4 +
                           *param_4 * 8);
        *(undefined4 *)
         (*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + *param_5 * 4) + *param_4 * 8) =
             0xffffffff;
        *(undefined4 *)
         (*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + *param_5 * 4) + 4 + *param_4 * 8) =
             0xffffffff;
        local_20 = *param_5;
        local_24 = *param_4;
        local_1c = local_1c + -1;
        if (local_1c < 0) {
          return 0;
        }
        do {
          iVar3 = FUN_004a6d18(local_20 + -1,0);
          iVar4 = FUN_004a6d10(local_20 + 1,*(int *)(*(int *)(param_6 + -0xc) + 4) + -1);
          iVar5 = FUN_004a6d18(local_24 + -1,0);
          iVar6 = FUN_004a6d10(local_24 + 1,*(int *)(*(int *)(param_6 + -0xc) + 8) + -1);
          if (iVar3 <= iVar4) {
            local_44 = (iVar4 - iVar3) + 1;
            do {
              if (iVar5 <= iVar6) {
                iVar10 = (iVar6 - iVar5) + 1;
                iVar4 = iVar5;
                do {
                  if (*(int *)(*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + iVar3 * 4) + 4 +
                              iVar4 * 8) == local_1c) {
                    *(undefined4 *)
                     (*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + iVar3 * 4) + iVar4 * 8) =
                         0xffffffff;
                    *(undefined4 *)
                     (*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + iVar3 * 4) + 4 +
                     iVar4 * 8) = 0xffffffff;
                    local_24 = iVar4;
                    local_20 = iVar3;
                  }
                  iVar4 = iVar4 + 1;
                  iVar10 = iVar10 + -1;
                } while (iVar10 != 0);
              }
              iVar3 = iVar3 + 1;
              local_44 = local_44 + -1;
            } while (local_44 != 0);
          }
          local_1c = local_1c + -1;
        } while (local_1c != -1);
        return 0;
      }
      local_28 = local_20;
      local_2c = local_24;
      local_20 = local_30;
      local_24 = local_34;
    }
  }
  return local_11;
}


// --- _Topology_GetCellZoneIndex  @007dafb8  body=62  c=21/1 ---
//   callees: _Collection_HighIndex
//   callers: FUN_00776850, FUN_007d6460, FUN_007dc87c, FUN_007dc8e0, ... +17 more


/* anonymous-named: Returns the zone index of cell (x, y), or -1 if cell has no zone (blocked /
   outside). */

undefined4 _Topology_GetCellZoneIndex(int param_1,int param_2,int param_3)

{
  int iVar1;
  
  if ((((-1 < param_2) &&
       (iVar1 = _Collection_HighIndex(*(TCollection_Internal **)(param_1 + 0x44)), param_2 <= iVar1)
       ) && (-1 < param_3)) &&
     (iVar1 = _Collection_HighIndex
                        (*(TCollection_Internal **)(*(int *)(param_1 + 0x44) + param_2 * 4)),
     param_3 <= iVar1)) {
    return *(undefined4 *)(*(int *)(*(int *)(param_1 + 0x44) + param_2 * 4) + param_3 * 4);
  }
  return 0xffffffff;
}


// --- _Topology_GetWorld  @007db0c0  body=14  c=6/0 ---
//   callers: FUN_007df160, FUN_007e0d8c, FUN_007e3680, TopologyGetPathExt, _Topology_FloodSearch, _Topology_UpdateRect


/* anonymous-named: Returns topology.+0x14, the TWorldGrid* that the walkability predicate operates
   on. */

undefined4 _Topology_GetWorld(int param_1)

{
  if (*(int *)(param_1 + 0x14) != 0) {
    return *(undefined4 *)(*(int *)(param_1 + 0x14) + 0x54);
  }
  return 0;
}


// --- _Topology_PostBuildFinalize  @007dc710  body=362  c=2/4 ---
//   callees: FUN_004a96c4, FUN_004aa56c, FUN_004aa618, _Collection_HighIndex
//   callers: _Topology_Build, _Topology_UpdateRect


/* anonymous-named: Build phase 7: final pass after bypass map is computed. Likely reconnects
   floating zones or marks complete-ness flag. */

void _Topology_PostBuildFinalize(int param_1)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined4 local_24;
  undefined4 uStack_20;
  undefined4 uStack_18;
  undefined4 local_14;
  undefined4 uStack_10;
  
  iVar3 = _Collection_HighIndex(*(TCollection_Internal **)(param_1 + 0x4c));
  iVar5 = iVar3 + 1;
  if (-1 < iVar3) {
    local_24 = 0;
    local_14 = iVar5;
    do {
      iVar4 = *(int *)(*(int *)(param_1 + 0x4c) + local_24 * 4);
      *(undefined4 *)(iVar4 + 0x4c) = 0xffffffff;
      *(undefined1 *)(iVar4 + 0x2f) = 0;
      local_24 = local_24 + 1;
      local_14 = local_14 + -1;
    } while (local_14 != 0);
  }
  (**(code **)(**(int **)(param_1 + 0x40) + 0x40))(*(int **)(param_1 + 0x40),iVar5);
  uStack_18 = 0;
  if (-1 < iVar3) {
    local_24 = 0;
    local_14 = iVar5;
    do {
      iVar3 = *(int *)(*(int *)(param_1 + 0x4c) + local_24 * 4);
      if ((0 < *(int *)(iVar3 + 8)) && (*(int *)(iVar3 + 0x4c) < 0)) {
        *(int *)(iVar3 + 0x4c) = uStack_18;
        *(undefined1 *)(iVar3 + 0x2f) = 1;
        FUN_004a96c4(*(undefined4 *)(param_1 + 0x40));
        FUN_004aa56c(*(undefined4 *)(param_1 + 0x40),local_24);
        iVar3 = 0;
        uStack_20 = 0;
        do {
          iVar5 = *(int *)(*(int *)(param_1 + 0x40) + 8);
          if (uStack_20 <= iVar3) {
            uStack_10 = (iVar3 - uStack_20) + 1;
            do {
              iVar3 = FUN_004aa618(*(undefined4 *)(param_1 + 0x40),uStack_20);
              iVar4 = _Collection_HighIndex
                                (*(TCollection_Internal **)
                                  (*(int *)(*(int *)(param_1 + 0x4c) + iVar3 * 4) + 0x54));
              if (-1 < iVar4) {
                do {
                  iVar1 = *(int *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) + iVar3 * 4) + 0x54) +
                                  iVar4 * 0x1c);
                  iVar2 = *(int *)(*(int *)(param_1 + 0x4c) + iVar1 * 4);
                  if (*(char *)(iVar2 + 0x2f) == '\0') {
                    *(int *)(iVar2 + 0x4c) = uStack_18;
                    *(undefined1 *)(iVar2 + 0x2f) = 1;
                    FUN_004aa56c(*(undefined4 *)(param_1 + 0x40),iVar1);
                  }
                  iVar4 = iVar4 + -1;
                } while (iVar4 != -1);
              }
              uStack_20 = uStack_20 + 1;
              uStack_10 = uStack_10 + -1;
            } while (uStack_10 != 0);
          }
          iVar3 = *(int *)(*(int *)(param_1 + 0x40) + 8) + -1;
          uStack_20 = iVar5;
        } while (iVar5 <= iVar3);
        uStack_18 = uStack_18 + 1;
      }
      local_24 = local_24 + 1;
      local_14 = local_14 + -1;
    } while (local_14 != 0);
  }
  FUN_004a96c4(*(undefined4 *)(param_1 + 0x40));
  (**(code **)(**(int **)(param_1 + 0x40) + 0x40))(*(int **)(param_1 + 0x40),0);
  return;
}


// --- _Topology_SetCellPathIndex  @007db07c  body=66  c=7/1 ---
//   callees: _Collection_HighIndex
//   callers: FUN_007dd194, FUN_007dd50c, _Topology_Build, _Topology_BuildZoneGraph, _Topology_ClassifyTilesIntoZones, _Topology_ComputeConnections, _Topology_UpdateRect


/* anonymous-named: Sets the bypass map path-index for cell (x, y) (second half of the bypass map
   entry). */

void _Topology_SetCellPathIndex(int param_1,int param_2,int param_3,undefined4 param_4)

{
  int iVar1;
  
  if (-1 < param_2) {
    iVar1 = _Collection_HighIndex(*(TCollection_Internal **)(param_1 + 0x48));
    if ((param_2 <= iVar1) && (-1 < param_3)) {
      iVar1 = _Collection_HighIndex
                        (*(TCollection_Internal **)(*(int *)(param_1 + 0x48) + param_2 * 4));
      if (param_3 <= iVar1) {
        *(undefined4 *)(*(int *)(*(int *)(param_1 + 0x48) + param_2 * 4) + param_3 * 4) = param_4;
      }
    }
  }
  return;
}


// --- _Topology_SetCellZoneIndex  @007daff8  body=66  c=5/1 ---
//   callees: _Collection_HighIndex
//   callers: FUN_007dd194, _Topology_Build, _Topology_BuildZoneGraph, _Topology_ClassifyTilesIntoZones, _Topology_UpdateRect


/* anonymous-named: Sets the zone index for cell (x, y) in topology's tile->zone lookup. Used during
   build/update phases. */

void _Topology_SetCellZoneIndex(int param_1,int param_2,int param_3,undefined4 param_4)

{
  int iVar1;
  
  if (-1 < param_2) {
    iVar1 = _Collection_HighIndex(*(TCollection_Internal **)(param_1 + 0x44));
    if ((param_2 <= iVar1) && (-1 < param_3)) {
      iVar1 = _Collection_HighIndex
                        (*(TCollection_Internal **)(*(int *)(param_1 + 0x44) + param_2 * 4));
      if (param_3 <= iVar1) {
        *(undefined4 *)(*(int *)(*(int *)(param_1 + 0x44) + param_2 * 4) + param_3 * 4) = param_4;
      }
    }
  }
  return;
}


// --- _Topology_UpdateRect  @007de2c0  body=2237  c=1/20 ---
//   callees: FUN_00406488, FUN_00406d50, FUN_004a6d10, FUN_004a6d18, FUN_004a6e54, FUN_007d9bf4, FUN_007da3b4, FUN_007ddbf0, ... +12 more
//   callers: TopologyUpdate


/* anonymous-named: Inner of TopologyUpdate(minx,miny,maxx,maxy). Re-runs the build phases on the
   dirty rectangle: re-classify tiles, rebuild zone graph for affected zones, recompute weights and
   bypass map. Critical for keeping pathfind correct after wall/palisade placement. */

void _Topology_UpdateRect
               (int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
               undefined4 param_5)

{
  undefined4 uVar1;
  undefined4 uVar2;
  bool bVar3;
  char cVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int local_98;
  int local_74;
  int local_70;
  int local_6c;
  int local_68;
  undefined4 local_44;
  undefined4 local_40;
  int local_3c;
  int local_38;
  int local_34;
  int local_30;
  int local_2c;
  int local_28;
  int local_24;
  int local_20;
  int local_1c;
  int local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  local_10 = param_3;
  local_c = param_2;
  local_8 = param_1;
  local_c = FUN_004a6e54(param_2,0,*(int *)(param_1 + 4) + -1);
  local_10 = FUN_004a6e54(local_10,0,*(int *)(local_8 + 8) + -1);
  iVar5 = FUN_004a6e54(param_5,0,*(int *)(local_8 + 4) + -1);
  iVar6 = FUN_004a6e54(param_4,0,*(int *)(local_8 + 8) + -1);
  if ((local_c <= iVar5) && (local_10 <= iVar6)) {
    iVar11 = *(int *)(*(int *)(local_8 + 0x14) + 0x54);
    uVar1 = *(undefined4 *)(iVar11 + 0x14);
    *(undefined4 *)(iVar11 + 0x14) = *(undefined4 *)(local_8 + 0x18);
    if (*(char *)(*(int *)(local_8 + 0x14) + 100) != '\0') {
      FUN_007d9bf4(*(int *)(local_8 + 0x14));
    }
    local_98 = _Collection_HighIndex(*(TCollection_Internal **)(local_8 + 0x4c));
    if (-1 < local_98) {
      local_98 = local_98 + 1;
      iVar11 = 0;
      do {
        iVar9 = *(int *)(*(int *)(local_8 + 0x4c) + iVar11 * 4);
        *(undefined1 *)(iVar9 + 0x31) = 0;
        *(bool *)(iVar9 + 0x2f) = *(int *)(iVar9 + 8) == 0;
        iVar11 = iVar11 + 1;
        local_98 = local_98 + -1;
      } while (local_98 != 0);
    }
    local_70 = _Collection_HighIndex(*(TCollection_Internal **)(local_8 + 0x4c));
    local_70 = local_70 + 1;
    local_74 = -1;
    if (local_c <= iVar5) {
      local_98 = (iVar5 - local_c) + 1;
      iVar11 = local_c;
      do {
        if (local_10 <= iVar6) {
          iVar10 = (iVar6 - local_10) + 1;
          iVar9 = local_10;
          do {
            iVar7 = _Topology_GetCellZoneIndex(local_8,iVar11,iVar9);
            if (-1 < iVar7) {
              iVar8 = *(int *)(*(int *)(local_8 + 0x4c) + iVar7 * 4);
              *(undefined1 *)(iVar8 + 0x31) = 1;
              *(undefined1 *)(iVar8 + 0x2f) = 1;
              if (iVar7 < local_70) {
                local_70 = iVar7;
              }
              if (local_74 < iVar7) {
                local_74 = iVar7;
              }
            }
            iVar9 = iVar9 + 1;
            iVar10 = iVar10 + -1;
          } while (iVar10 != 0);
        }
        iVar11 = iVar11 + 1;
        local_98 = local_98 + -1;
      } while (local_98 != 0);
    }
    local_28 = *(int *)(local_8 + 4) + -1;
    local_30 = 0;
    local_2c = *(int *)(local_8 + 8) + -1;
    local_34 = 0;
    local_98 = *(int *)(local_8 + 4);
    if (-1 < local_98 + -1) {
      iVar11 = 0;
      do {
        iVar9 = *(int *)(local_8 + 8);
        if (-1 < iVar9 + -1) {
          iVar10 = 0;
          do {
            iVar7 = _Topology_GetCellZoneIndex(local_8,iVar11,iVar10);
            iVar8 = _Collection_HighIndex(*(TCollection_Internal **)(local_8 + 0x4c));
            if ((iVar8 < iVar7) ||
               ((-1 < iVar7 &&
                (*(char *)(*(int *)(*(int *)(local_8 + 0x4c) + iVar7 * 4) + 0x31) != '\0')))) {
              _Topology_SetCellZoneIndex(local_8,iVar11,iVar10,0xffffffff);
              _Topology_SetCellPathIndex(local_8,iVar11,iVar10,0xffffffff);
              if (iVar11 < local_28) {
                local_28 = iVar11;
              }
              if (local_30 < iVar11) {
                local_30 = iVar11;
              }
              if (iVar10 < local_2c) {
                local_2c = iVar10;
              }
              if (local_34 < iVar10) {
                local_34 = iVar10;
              }
            }
            iVar10 = iVar10 + 1;
            iVar9 = iVar9 + -1;
          } while (iVar9 != 0);
        }
        iVar11 = iVar11 + 1;
        local_98 = local_98 + -1;
      } while (local_98 != 0);
    }
    local_38 = *(int *)(local_8 + 4) + -1;
    local_40 = 0;
    local_3c = *(int *)(local_8 + 8) + -1;
    local_44 = 0;
    if (local_70 <= local_74) {
      local_98 = (local_74 - local_70) + 1;
      do {
        iVar11 = *(int *)(*(int *)(local_8 + 0x4c) + local_70 * 4);
        if (*(char *)(iVar11 + 0x31) != '\0') {
          FUN_007da3b4(iVar11,&local_38,&local_3c,&local_44,&local_40);
          iVar9 = _Collection_HighIndex
                            (*(TCollection_Internal **)
                              (*(int *)(*(int *)(local_8 + 0x4c) + local_70 * 4) + 0x54));
          if (-1 < iVar9) {
            do {
              FUN_007da3b4(*(undefined4 *)
                            (*(int *)(local_8 + 0x4c) +
                            *(int *)(*(int *)(iVar11 + 0x54) + iVar9 * 0x1c) * 4),&local_38,
                           &local_3c,&local_44,&local_40);
              iVar9 = iVar9 + -1;
            } while (iVar9 != -1);
          }
        }
        local_70 = local_70 + 1;
        local_98 = local_98 + -1;
      } while (local_98 != 0);
    }
    _Topology_ClassifyTilesIntoZones(local_8,local_28,local_2c,local_34,local_30);
    _Topology_BuildZoneGraph(local_8,local_28,local_2c,local_34,local_30);
    _Topology_ComputeConnections(local_8);
    local_98 = _Collection_HighIndex(*(TCollection_Internal **)(local_8 + 0x4c));
    if (-1 < local_98) {
      local_98 = local_98 + 1;
      iVar11 = 0;
      do {
        iVar9 = *(int *)(*(int *)(local_8 + 0x4c) + iVar11 * 4);
        *(undefined1 *)(iVar9 + 0x2c) = 0;
        bVar3 = false;
        if (*(char *)(iVar9 + 0x31) == '\0') {
          iVar10 = _Collection_HighIndex(*(TCollection_Internal **)(iVar9 + 0x54));
          if (-1 < iVar10) {
            iVar10 = iVar10 + 1;
            iVar7 = 0;
            do {
              if (*(char *)(*(int *)(*(int *)(local_8 + 0x4c) +
                                    *(int *)(*(int *)(iVar9 + 0x54) + iVar7 * 0x1c) * 4) + 0x31) !=
                  '\0') {
                *(undefined1 *)(iVar9 + 0x2c) = 1;
                break;
              }
              iVar7 = iVar7 + 1;
              iVar10 = iVar10 + -1;
            } while (iVar10 != 0);
          }
          iVar10 = _Collection_HighIndex(*(TCollection_Internal **)(iVar9 + 0x58));
          if (-1 < iVar10) {
            iVar10 = iVar10 + 1;
            iVar7 = 0;
            do {
              if (*(char *)(*(int *)(*(int *)(local_8 + 0x4c) +
                                    *(int *)(*(int *)(iVar9 + 0x58) + iVar7 * 8) * 4) + 0x31) !=
                  '\0') {
                bVar3 = true;
                break;
              }
              iVar7 = iVar7 + 1;
              iVar10 = iVar10 + -1;
            } while (iVar10 != 0);
          }
        }
        else {
          *(undefined1 *)(iVar9 + 0x2c) = 1;
          bVar3 = true;
        }
        if (*(char *)(iVar9 + 0x2c) != '\0') {
          FUN_00406d50(iVar9 + 0x54,&DAT_007d9d58,1,0);
        }
        if (bVar3) {
          FUN_00406d50(iVar9 + 0x58,&DAT_007d9d7c,1,0);
        }
        iVar11 = iVar11 + 1;
        local_98 = local_98 + -1;
      } while (local_98 != 0);
    }
    local_98 = _Collection_HighIndex(*(TCollection_Internal **)(local_8 + 0x4c));
    if (-1 < local_98) {
      local_98 = local_98 + 1;
      iVar11 = 0;
      do {
        iVar9 = *(int *)(*(int *)(local_8 + 0x4c) + iVar11 * 4);
        iVar10 = _Collection_HighIndex(*(TCollection_Internal **)(iVar9 + 0x54));
        if (-1 < iVar10) {
          do {
            if (*(char *)(*(int *)(*(int *)(local_8 + 0x4c) +
                                  *(int *)(*(int *)(iVar9 + 0x54) + iVar10 * 0x1c) * 4) + 0x2c) !=
                '\0') {
              iVar7 = _Collection_HighIndex(*(TCollection_Internal **)(iVar9 + 0x54));
              *(int *)(iVar9 + 8) = iVar7 + 1;
              if (iVar10 <= iVar7 + -1) {
                iVar7 = ((iVar7 + -1) - iVar10) + 1;
                local_14 = iVar10;
                do {
                  FUN_00406488(*(int *)(iVar9 + 0x54) + local_14 * 0x1c,
                               *(int *)(iVar9 + 0x54) + 0x1c + local_14 * 0x1c,&DAT_007d9d34);
                  local_14 = local_14 + 1;
                  iVar7 = iVar7 + -1;
                } while (iVar7 != 0);
              }
              FUN_00406d50(iVar9 + 0x54,&DAT_007d9d58,1,*(int *)(iVar9 + 8) + -1);
            }
            iVar10 = iVar10 + -1;
          } while (iVar10 != -1);
        }
        iVar11 = iVar11 + 1;
        local_98 = local_98 + -1;
      } while (local_98 != 0);
    }
    local_28 = *(int *)(local_8 + 4) + -1;
    local_30 = 0;
    local_2c = *(int *)(local_8 + 8) + -1;
    local_34 = 0;
    local_98 = *(int *)(local_8 + 4);
    if (-1 < local_98 + -1) {
      iVar11 = 0;
      do {
        iVar9 = *(int *)(local_8 + 8);
        if (-1 < iVar9 + -1) {
          iVar10 = 0;
          do {
            iVar7 = _Topology_GetCellZoneIndex(local_8,iVar11,iVar10);
            if ((-1 < iVar7) &&
               (*(char *)(*(int *)(*(int *)(local_8 + 0x4c) + iVar7 * 4) + 0x2c) != '\0')) {
              if (iVar11 < local_28) {
                local_28 = iVar11;
              }
              if (local_30 < iVar11) {
                local_30 = iVar11;
              }
              if (iVar10 < local_2c) {
                local_2c = iVar10;
              }
              if (local_34 < iVar10) {
                local_34 = iVar10;
              }
            }
            iVar10 = iVar10 + 1;
            iVar9 = iVar9 + -1;
          } while (iVar9 != 0);
        }
        iVar11 = iVar11 + 1;
        local_98 = local_98 + -1;
      } while (local_98 != 0);
    }
    FUN_007ddbf0(local_8,local_28,local_2c,local_34,local_30);
    _Topology_FinalizeZones(local_8,0);
    iVar11 = _Topology_GetWorld(local_8);
    *(undefined4 *)(iVar11 + 0x14) = *(undefined4 *)(local_8 + 0x1c);
    iVar11 = FUN_004a6d18(local_c + -1,0);
    iVar5 = FUN_004a6d10(iVar5 + 1,*(int *)(local_8 + 4) + -1);
    iVar9 = FUN_004a6d18(local_10 + -1,0);
    iVar6 = FUN_004a6d10(iVar6 + 1,*(int *)(local_8 + 8) + -1);
    if (iVar11 <= iVar5) {
      local_98 = (iVar5 - iVar11) + 1;
      do {
        if (iVar9 <= iVar6) {
          iVar10 = (iVar6 - iVar9) + 1;
          iVar5 = iVar9;
          do {
            iVar7 = *(int *)(*(int *)(*(int *)(local_8 + 0x50) + iVar11 * 4) + 4 + iVar5 * 8);
            if (-1 < iVar7) {
              uVar2 = *(undefined4 *)(*(int *)(*(int *)(local_8 + 0x50) + iVar11 * 4) + iVar5 * 8);
              *(undefined4 *)(*(int *)(*(int *)(local_8 + 0x50) + iVar11 * 4) + iVar5 * 8) =
                   0xffffffff;
              *(undefined4 *)(*(int *)(*(int *)(local_8 + 0x50) + iVar11 * 4) + 4 + iVar5 * 8) =
                   0xffffffff;
              local_68 = iVar7 + 1;
              local_6c = 1;
              local_1c = iVar5;
              local_18 = iVar11;
              while (local_68 != iVar7) {
                local_20 = -1;
                local_24 = -1;
                cVar4 = FUN_007de200(local_18,local_1c,uVar2,&local_24,&local_20,local_68);
                if (cVar4 == '\0') {
                  if (iVar7 == 0) break;
                  cVar4 = FUN_007de200(local_18,local_1c,uVar2,&local_24,&local_20,0);
                  if (cVar4 == '\0') {
                    if ((iVar7 < 1) ||
                       (cVar4 = FUN_007de200(iVar11,iVar5,uVar2,&local_24,&local_20,iVar7 + -1),
                       cVar4 == '\0')) break;
                    local_68 = iVar7 + -1;
                    local_6c = -local_6c;
                  }
                  else {
                    local_68 = 0;
                  }
                }
                if ((-1 < local_20) && (-1 < local_24)) {
                  *(undefined4 *)(*(int *)(*(int *)(local_8 + 0x50) + local_20 * 4) + local_24 * 8)
                       = 0xffffffff;
                  *(undefined4 *)
                   (*(int *)(*(int *)(local_8 + 0x50) + local_20 * 4) + 4 + local_24 * 8) =
                       0xffffffff;
                  local_68 = local_68 + local_6c;
                  local_1c = local_24;
                  local_18 = local_20;
                }
              }
            }
            iVar5 = iVar5 + 1;
            iVar10 = iVar10 + -1;
          } while (iVar10 != 0);
        }
        iVar11 = iVar11 + 1;
        local_98 = local_98 + -1;
      } while (local_98 != 0);
    }
    _Topology_ComputeBypassMap(local_8,local_38,local_3c,local_44,local_40);
    _Topology_PostBuildFinalize(local_8);
    *(undefined4 *)(*(int *)(*(int *)(local_8 + 0x14) + 0x54) + 0x14) = uVar1;
  }
  return;
}


// --- _Vector_Add3  @004a2338  body=25  c=119/0 ---
//   callers: FUN_004a597c, FUN_004a5a20, FUN_004a5b0c, FUN_004a8448, ... +115 more


/* anonymous-named: 3D vector addition: dst[i] = a[i] + b[i]. 119+ callers. */

void _Vector_Add3(float *param_1,float *param_2,float *param_3)

{
  *param_3 = *param_1 + *param_2;
  param_3[1] = param_1[1] + param_2[1];
  param_3[2] = param_1[2] + param_2[2];
  return;
}


// --- _Vector_Copy3  @004a21a0  body=17  c=44/0 ---
//   callers: FUN_004a5218, FUN_004c5304, FUN_00553f4c, FUN_0055dcac, ... +40 more


/* anonymous-named: 3D vector copy: dst[i] = src[i] for i=0..2. 43+ callers. */

void _Vector_Copy3(undefined4 *param_1,undefined4 *param_2)

{
  *param_1 = *param_2;
  param_1[1] = param_2[1];
  param_1[2] = param_2[2];
  return;
}


// --- _Vector_Init3Reversed  @004a2144  body=24  c=154/0 ---
//   callers: AddNewDecalByLibName, ArrayAffineVectorPush, ArrayAffineVectorSetValueByIndex, DebugDrawAxis, ... +150 more


/* anonymous-named: Initialise 3D vector from 3 floats passed in REVERSE order on stack (Delphi
   convention): dst[0]=p6, dst[1]=p5, dst[2]=p4. 154+ callers. */

void _Vector_Init3Reversed
               (undefined4 *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
               undefined4 param_5,undefined4 param_6)

{
  *param_1 = param_6;
  param_1[1] = param_5;
  param_1[2] = param_4;
  return;
}


// --- _Vector_Init3Reversed_Alt  @004a2188  body=24  c=95/0 ---
//   callers: CameraInfoLoadWithProperties, CameraInfoSaveWithProperties, FUN_004d1aa0, FUN_004d1ddc, ... +91 more


/* anonymous-named: Identical body to _Vector_Init3Reversed (0x004a2144) â duplicate function
   not merged by linker. dst[0]=p6, dst[1]=p5, dst[2]=p4. 95+ callers prefer this address. */

void _Vector_Init3Reversed_Alt
               (undefined4 *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
               undefined4 param_5,undefined4 param_6)

{
  *param_1 = param_6;
  param_1[1] = param_5;
  param_1[2] = param_4;
  return;
}


// --- _Vector_Init4Reversed  @004a21e8  body=30  c=91/0 ---
//   callers: AddGUIListBoxTabProperty, BehaviourInertiaApplyForce, BehaviourInertiaApplyTranslationAcceleration, BehaviourInertiaSurfaceBounce, ... +87 more


/* anonymous-named: Initialise 4D vector dst from 4 floats passed in REVERSE order: dst[0]=p7,
   dst[1]=p6, dst[2]=p5, dst[3]=p4. Used for RGBA colours, 4-component uniforms. 91+ callers. */

void _Vector_Init4Reversed
               (undefined4 *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
               undefined4 param_5,undefined4 param_6,undefined4 param_7)

{
  *param_1 = param_7;
  param_1[1] = param_6;
  param_1[2] = param_5;
  param_1[3] = param_4;
  return;
}


// --- _Vector_Scale3  @004a368c  body=32  c=124/0 ---
//   callers: FUN_004a5218, FUN_004a597c, FUN_004a5a20, FUN_004a5b0c, ... +120 more


/* anonymous-named: 3D vector scale: dst[i] = src[i] * scalar. 124+ callers. */

void _Vector_Scale3(float *param_1,float *param_2,undefined4 param_3,float param_4)

{
  *param_2 = *param_1 * param_4;
  param_2[1] = param_1[1] * param_4;
  param_2[2] = param_1[2] * param_4;
  return;
}


// --- _Vector_Subtract3  @004a2504  body=25  c=174/0 ---
//   callers: CameraInfoLoadWithProperties, CameraInfoSaveWithProperties, FUN_004a597c, FUN_004a5a20, ... +170 more


/* anonymous-named: 3D vector subtraction: dst[i] = a[i] - b[i] for i=0..2. 174+ callers. */

void _Vector_Subtract3(float *param_1,float *param_2,float *param_3)

{
  *param_3 = *param_1 - *param_2;
  param_3[1] = param_1[1] - param_2[1];
  param_3[2] = param_1[2] - param_2[2];
  return;
}


// --- _World_IsCellWalkable  @0084a7d8  body=280  c=21/0 ---
//   callers: FUN_007a13a0, FUN_007b5434, FUN_007b55d0, FUN_007b59f8, ... +17 more


/* anonymous-named: Walkability predicate. Signature (world: TWorldGrid*, x, y: int) -> bool.
   Returns 1 if cell at (x,y) is walkable for the query class encoded in world.+0x14 (cmp_val) +
   world.+0x28 (cmp_mode: 0/1 = always walkable, 2 = blocked if cell_class<=cmp, 3 = <, 4 = !=, 5 =
   > only, 6 = >=, 7 = =). cell+0x1c = tile_class; if ==1 always walkable. cell+0x8/+0xc = occupier
   list; checked the same way. */

undefined4 _World_IsCellWalkable(int param_1,int param_2,int param_3)

{
  int iVar1;
  int iVar2;
  
  if (param_2 < 0) {
    return 0;
  }
  if (*(int *)(*(int *)(param_1 + 4) + 4) <= param_2) {
    return 0;
  }
  if (param_3 < 0) {
    return 0;
  }
  if (param_3 < *(int *)(*(int *)(param_1 + 4) + 8)) {
    iVar2 = *(int *)(*(int *)(*(int *)(*(int *)(param_1 + 4) + 0xc) + param_3 * 4) + param_2 * 4);
    iVar1 = *(int *)(iVar2 + 0x1c);
    if (iVar1 != 1) {
      switch(*(undefined1 *)(param_1 + 0x28)) {
      case 2:
        if (iVar1 <= *(int *)(param_1 + 0x14)) {
          return 0;
        }
        break;
      case 3:
        if (iVar1 < *(int *)(param_1 + 0x14)) {
          return 0;
        }
        break;
      case 4:
        if (iVar1 != *(int *)(param_1 + 0x14)) {
          return 0;
        }
        break;
      case 5:
        if (*(int *)(param_1 + 0x14) < iVar1) {
          return 0;
        }
        break;
      case 6:
        if (*(int *)(param_1 + 0x14) <= iVar1) {
          return 0;
        }
        break;
      case 7:
        if (iVar1 == *(int *)(param_1 + 0x14)) {
          return 0;
        }
      }
      iVar1 = *(int *)(iVar2 + 8);
      iVar2 = *(int *)(iVar2 + 0xc) + -1;
      if (-1 < iVar2) {
        do {
          if (param_1 != *(int *)(iVar1 + iVar2 * 4)) {
            switch(*(undefined1 *)(param_1 + 0x28)) {
            case 2:
              if (*(int *)(*(int *)(iVar1 + iVar2 * 4) + 0x14) <= *(int *)(param_1 + 0x14)) {
                return 0;
              }
              break;
            case 3:
              if (*(int *)(*(int *)(iVar1 + iVar2 * 4) + 0x14) < *(int *)(param_1 + 0x14)) {
                return 0;
              }
              break;
            case 4:
              if (*(int *)(*(int *)(iVar1 + iVar2 * 4) + 0x14) != *(int *)(param_1 + 0x14)) {
                return 0;
              }
              break;
            case 5:
              if (*(int *)(param_1 + 0x14) < *(int *)(*(int *)(iVar1 + iVar2 * 4) + 0x14)) {
                return 0;
              }
              break;
            case 6:
              if (*(int *)(param_1 + 0x14) <= *(int *)(*(int *)(iVar1 + iVar2 * 4) + 0x14)) {
                return 0;
              }
              break;
            case 7:
              if (*(int *)(*(int *)(iVar1 + iVar2 * 4) + 0x14) == *(int *)(param_1 + 0x14)) {
                return 0;
              }
            }
          }
          iVar2 = iVar2 + -1;
        } while (iVar2 != -1);
      }
    }
    return 1;
  }
  return 0;
}


// --- accept  @005a2f48  body=6  c=1/0 ---
//   callers: FUN_005ac690


SOCKET __stdcall accept(SOCKET s,sockaddr *addr,int *addrlen)

{
  SOCKET SVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f48. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SVar1 = accept(s,addr,addrlen);
  return SVar1;
}


// --- bind  @005a2f50  body=6  c=1/0 ---
//   callers: FUN_005ab51c


int __stdcall bind(SOCKET s,sockaddr *addr,int namelen)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f50. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = bind(s,addr,namelen);
  return iVar1;
}


// --- closesocket  @005a2f58  body=6  c=1/0 ---
//   callers: FUN_005aba6c


int __stdcall closesocket(SOCKET s)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f58. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = closesocket(s);
  return iVar1;
}


// --- connect  @005a2f60  body=6  c=1/0 ---
//   callers: FUN_005ab59c


int __stdcall connect(SOCKET s,sockaddr *name,int namelen)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f60. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = connect(s,name,namelen);
  return iVar1;
}


// --- entry  @0096c310  body=5  c=0/0 ---


/* WARNING: Unable to track spacebase fully for stack */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

undefined4 entry(undefined4 param_1)

{
  FUN_0096c3a0();
  return param_1;
}


// --- gethostbyname  @005a2fd8  body=6  c=1/0 ---
//   callers: FUN_005ab73c


hostent * __stdcall gethostbyname(char *name)

{
  hostent *phVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fd8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  phVar1 = gethostbyname(name);
  return phVar1;
}


// --- gethostname  @005a2fe8  body=6  c=0/0 ---


int __stdcall gethostname(char *name,int namelen)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fe8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = gethostname(name,namelen);
  return iVar1;
}


// --- getpeername  @005a2f68  body=6  c=1/0 ---
//   callers: FUN_005ab6b0


int __stdcall getpeername(SOCKET s,sockaddr *name,int *namelen)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f68. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = getpeername(s,name,namelen);
  return iVar1;
}


// --- getservbyname  @005a2fe0  body=6  c=1/0 ---
//   callers: FUN_005ab798


servent * __stdcall getservbyname(char *name,char *proto)

{
  servent *psVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fe0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  psVar1 = getservbyname(name,proto);
  return psVar1;
}


// --- getsockname  @005a2f70  body=6  c=1/0 ---
//   callers: FUN_005ab624


int __stdcall getsockname(SOCKET s,sockaddr *name,int *namelen)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f70. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = getsockname(s,name,namelen);
  return iVar1;
}


// --- getsockopt  @005a2f78  body=6  c=1/0 ---
//   callers: FUN_005ac690


int __stdcall getsockopt(SOCKET s,int level,int optname,char *optval,int *optlen)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f78. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = getsockopt(s,level,optname,optval,optlen);
  return iVar1;
}


// --- glAlphaFunc  @004afc64  body=6  c=1/0 ---
//   callers: FUN_0088fb34


void glAlphaFunc(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glAlphaFunc();
  return;
}


// --- glBegin  @004afc6c  body=6  c=72/0 ---
//   callers: FUN_004c94a8, FUN_004fc528, FUN_004fcab0, FUN_004fd314, ... +68 more


void glBegin(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glBegin();
  return;
}


// --- glBindTexture  @004afb0c  body=6  c=8/0 ---
//   callers: FUN_004ed0d8, FUN_0055f5b0, FUN_0081c04c, FUN_0081e438, FUN_0082f5cc, FUN_00855dc4, FUN_0088d04c, FUN_0088f8a8


void glBindTexture(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glBindTexture();
  return;
}


// --- glBitmap  @004afc74  body=6  c=1/0 ---
//   callers: FUN_0053f830


void glBitmap(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glBitmap();
  return;
}


// --- glBlendFunc  @004afb14  body=6  c=1/0 ---
//   callers: FUN_0088fb78


void glBlendFunc(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glBlendFunc();
  return;
}


// --- glCallList  @004afc7c  body=6  c=24/0 ---
//   callers: FUN_004cbf58, FUN_004cd11c, FUN_004ceb38, FUN_004cec00, ... +20 more


void glCallList(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glCallList();
  return;
}


// --- glClear  @004afb1c  body=6  c=6/0 ---
//   callers: FUN_004d1fbc, FUN_0055f5b0, FUN_005d1c60, FUN_0077c264, FUN_0081e438, FUN_008575d4


void glClear(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glClear();
  return;
}


// --- glClearColor  @004afb24  body=6  c=4/0 ---
//   callers: FUN_004d02b4, FUN_004d10c8, FUN_004d24d8, FUN_0055f5b0


void glClearColor(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glClearColor();
  return;
}


// --- glClipPlane  @004afc84  body=6  c=1/0 ---
//   callers: FUN_008575d4


void glClipPlane(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glClipPlane();
  return;
}


// --- glColor3f  @004afc8c  body=6  c=2/0 ---
//   callers: FUN_004c94a8, FUN_004f862c


void glColor3f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc8c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glColor3f();
  return;
}


// --- glColor3fv  @004afc94  body=6  c=3/0 ---
//   callers: FUN_008145e4, FUN_00814770, FUN_00877478


void glColor3fv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc94. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glColor3fv();
  return;
}


// --- glColor4f  @004afc9c  body=6  c=11/0 ---
//   callers: FUN_004f8814, FUN_00581c48, FUN_0058b4a8, FUN_005bb7bc, ... +7 more


void glColor4f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc9c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glColor4f();
  return;
}


// --- glColor4fv  @004afca4  body=6  c=52/0 ---
//   callers: FUN_004e9dcc, FUN_004f862c, FUN_005084a8, FUN_0053d3b8, ... +48 more


void glColor4fv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afca4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glColor4fv();
  return;
}


// --- glColorMask  @004afb34  body=6  c=6/0 ---
//   callers: FUN_004cffdc, FUN_004d02b4, FUN_005811ec, FUN_00582914, FUN_005db3fc, FUN_0081e438


void glColorMask(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glColorMask();
  return;
}


// --- glColorMaterial  @004afcac  body=6  c=1/0 ---
//   callers: FUN_0088fc8c


void glColorMaterial(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afcac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glColorMaterial();
  return;
}


// --- glColorPointer  @004afcb4  body=6  c=2/0 ---
//   callers: FUN_004fa3e4, FUN_00566e78


void glColorPointer(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afcb4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glColorPointer();
  return;
}


// --- glCopyTexImage2D  @004afb3c  body=6  c=1/0 ---
//   callers: FUN_004ed38c


void glCopyTexImage2D(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glCopyTexImage2D();
  return;
}


// --- glCopyTexSubImage2D  @004afb44  body=6  c=3/0 ---
//   callers: FUN_004d1608, FUN_0055f5b0, FUN_0081e438


void glCopyTexSubImage2D(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glCopyTexSubImage2D();
  return;
}


// --- glCullFace  @004afb4c  body=6  c=1/0 ---
//   callers: FUN_0088fc28


void glCullFace(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glCullFace();
  return;
}


// --- glDeleteLists  @004afcbc  body=6  c=2/0 ---
//   callers: FUN_004c0854, FUN_00886cf0


void glDeleteLists(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afcbc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glDeleteLists();
  return;
}


// --- glDeleteTextures  @004afb54  body=6  c=0/0 ---


void glDeleteTextures(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glDeleteTextures();
  return;
}


// --- glDepthFunc  @004afb5c  body=6  c=1/0 ---
//   callers: FUN_0088fb14


void glDepthFunc(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glDepthFunc();
  return;
}


// --- glDepthMask  @004afb64  body=6  c=1/0 ---
//   callers: FUN_0088faf8


void glDepthMask(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glDepthMask();
  return;
}


// --- glDisable  @004afb6c  body=6  c=20/0 ---
//   callers: FUN_004be150, FUN_004be42c, FUN_004be720, FUN_004d08bc, ... +16 more


void glDisable(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glDisable();
  return;
}


// --- glDisableClientState  @004afcc4  body=6  c=22/0 ---
//   callers: FUN_004be234, FUN_004be4bc, FUN_004be7d4, FUN_004f2cf4, ... +18 more


void glDisableClientState(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afcc4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glDisableClientState();
  return;
}


// --- glDrawArrays  @004afb74  body=6  c=16/0 ---
//   callers: FUN_004fae10, FUN_004fc528, FUN_004fcab0, FUN_004fd314, ... +12 more


void glDrawArrays(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glDrawArrays();
  return;
}


// --- glDrawBuffer  @004afb7c  body=6  c=1/0 ---
//   callers: FUN_004c159c


void glDrawBuffer(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glDrawBuffer();
  return;
}


// --- glDrawElements  @004afb84  body=6  c=13/0 ---
//   callers: FUN_004fae10, FUN_004fc528, FUN_004fcab0, FUN_004fd314, ... +9 more


void glDrawElements(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glDrawElements();
  return;
}


// --- glEnable  @004afb8c  body=6  c=19/0 ---
//   callers: FUN_004be108, FUN_004be400, FUN_004d08bc, FUN_004d139c, ... +15 more


void glEnable(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb8c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glEnable();
  return;
}


// --- glEnableClientState  @004afccc  body=6  c=19/0 ---
//   callers: FUN_004be490, FUN_004f2cc0, FUN_004fa3e4, FUN_004fae10, ... +15 more


void glEnableClientState(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afccc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glEnableClientState();
  return;
}


// --- glEnd  @004afcd4  body=6  c=72/0 ---
//   callers: FUN_004c94a8, FUN_004fc528, FUN_004fcab0, FUN_004fd314, ... +68 more


void glEnd(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afcd4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glEnd();
  return;
}


// --- glEndList  @004afcdc  body=6  c=19/0 ---
//   callers: FUN_004c98b8, FUN_004fd314, FUN_004fe168, FUN_00501420, ... +15 more


void glEndList(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afcdc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glEndList();
  return;
}


// --- glEvalCoord1f  @004afce4  body=6  c=0/0 ---


void glEvalCoord1f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afce4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glEvalCoord1f();
  return;
}


// --- glFinish  @004afb94  body=6  c=1/0 ---
//   callers: FUN_004d224c


void glFinish(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb94. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glFinish();
  return;
}


// --- glFogf  @004afcec  body=6  c=3/0 ---
//   callers: FUN_004d0cb4, FUN_00590ed8, FUN_00590f18


void glFogf(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afcec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glFogf();
  return;
}


// --- glFogfv  @004afcf4  body=6  c=2/0 ---
//   callers: FUN_004d0cb4, FUN_00590ed8


void glFogfv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afcf4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glFogfv();
  return;
}


// --- glFogi  @004afcfc  body=6  c=2/0 ---
//   callers: FUN_004d0cb4, FUN_00590ed8


void glFogi(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afcfc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glFogi();
  return;
}


// --- glFrontFace  @004afb9c  body=6  c=4/0 ---
//   callers: FUN_0088f970, FUN_0088f99c, FUN_0088f9b4, FUN_0088f9d4


void glFrontFace(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afb9c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glFrontFace();
  return;
}


// --- glFrustum  @004afd04  body=6  c=4/0 ---
//   callers: FUN_004cd334, FUN_004cd798, FUN_004cdd9c, FUN_005922d4


void glFrustum(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd04. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glFrustum();
  return;
}


// --- glGenLists  @004afd0c  body=6  c=2/0 ---
//   callers: FUN_005406d8, FUN_00886cf0


void glGenLists(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glGenLists();
  return;
}


// --- glGenTextures  @004afba4  body=6  c=0/0 ---


void glGenTextures(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afba4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glGenTextures();
  return;
}


// --- glGetBooleanv  @004afbac  body=6  c=2/0 ---
//   callers: FUN_005811ec, FUN_00582914


void glGetBooleanv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glGetBooleanv();
  return;
}


// --- glGetClipPlane  @004afd14  body=6  c=1/0 ---
//   callers: FUN_008575d4


void glGetClipPlane(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glGetClipPlane();
  return;
}


// --- glGetError  @004afbb4  body=6  c=7/0 ---
//   callers: FUN_004b0304, FUN_004b03b8, FUN_004c116c, FUN_004c14d8, FUN_004ed38c, FUN_005406d8, FUN_00540df0


void glGetError(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbb4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glGetError();
  return;
}


// --- glGetFloatv  @004afbbc  body=6  c=31/0 ---
//   callers: FUN_004baab8, FUN_004ce23c, FUN_004cec00, FUN_004cffa4, ... +27 more


void glGetFloatv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbbc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glGetFloatv();
  return;
}


// --- glGetIntegerv  @004afbc4  body=6  c=13/0 ---
//   callers: FUN_004c11d8, FUN_004c29a4, FUN_004d02b4, FUN_004d0cb4, ... +9 more


void glGetIntegerv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbc4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glGetIntegerv();
  return;
}


// --- glGetString  @004afbcc  body=6  c=6/0 ---
//   callers: FUN_004b004c, FUN_004b016c, FUN_004b0234, FUN_004baab8, FUN_00577e14, FUN_008d2618


void glGetString(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbcc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glGetString();
  return;
}


// --- glGetTexLevelParameteriv  @004afbd4  body=6  c=1/0 ---
//   callers: FUN_004ed38c


void glGetTexLevelParameteriv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbd4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glGetTexLevelParameteriv();
  return;
}


// --- glHint  @004afbdc  body=6  c=6/0 ---
//   callers: FUN_004d13d4, FUN_004ed28c, FUN_0055e024, FUN_0057853c, FUN_0088d04c, FUN_0088e474


void glHint(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbdc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glHint();
  return;
}


// --- glInterleavedArrays  @004afd1c  body=6  c=0/0 ---


void glInterleavedArrays(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glInterleavedArrays();
  return;
}


// --- glIsEnabled  @004afbe4  body=6  c=1/0 ---
//   callers: FUN_008564a0


void glIsEnabled(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbe4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glIsEnabled();
  return;
}


// --- glLightModelfv  @004afd24  body=6  c=2/0 ---
//   callers: FUN_004d13d4, FUN_0055f5b0


void glLightModelfv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glLightModelfv();
  return;
}


// --- glLightModeli  @004afd2c  body=6  c=1/0 ---
//   callers: FUN_004d13d4


void glLightModeli(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glLightModeli();
  return;
}


// --- glLightf  @004afd34  body=6  c=1/0 ---
//   callers: FUN_004d08bc


void glLightf(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glLightf();
  return;
}


// --- glLightfv  @004afd3c  body=6  c=1/0 ---
//   callers: FUN_004d08bc


void glLightfv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glLightfv();
  return;
}


// --- glLineStipple  @004afd44  body=6  c=2/0 ---
//   callers: FUN_0088fbe8, FUN_0088fc08


void glLineStipple(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glLineStipple();
  return;
}


// --- glLineWidth  @004afbec  body=6  c=1/0 ---
//   callers: FUN_0088fbc0


void glLineWidth(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glLineWidth();
  return;
}


// --- glLoadIdentity  @004afd4c  body=6  c=23/0 ---
//   callers: FUN_004ce23c, FUN_004cec00, FUN_004d200c, FUN_004ecb24, ... +19 more


void glLoadIdentity(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glLoadIdentity();
  return;
}


// --- glLoadMatrixf  @004afd54  body=6  c=24/0 ---
//   callers: FUN_004ce23c, FUN_004cec00, FUN_004ec794, FUN_004ecbd8, ... +20 more


void glLoadMatrixf(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glLoadMatrixf();
  return;
}


// --- glLogicOp  @004afbf4  body=6  c=1/0 ---
//   callers: FUN_0088fd14


void glLogicOp(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbf4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glLogicOp();
  return;
}


// --- glMap1f  @004afd5c  body=6  c=0/0 ---


void glMap1f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glMap1f();
  return;
}


// --- glMaterialfv  @004afd64  body=6  c=8/0 ---
//   callers: FUN_0088f3e8, FUN_0088f4ec, FUN_0088f5c0, FUN_0088f608, FUN_0088f650, FUN_0088f698, FUN_0088f6e0, FUN_0088f7bc


void glMaterialfv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glMaterialfv();
  return;
}


// --- glMateriali  @004afd6c  body=6  c=4/0 ---
//   callers: FUN_0088f3e8, FUN_0088f4ec, FUN_0088f720, FUN_0088f7bc


void glMateriali(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glMateriali();
  return;
}


// --- glMatrixMode  @004afd74  body=6  c=43/0 ---
//   callers: FUN_004ce23c, FUN_004d200c, FUN_004ec794, FUN_004ecb24, ... +39 more


void glMatrixMode(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glMatrixMode();
  return;
}


// --- glMultMatrixf  @004afd7c  body=6  c=28/0 ---
//   callers: FUN_004cbd38, FUN_004cd334, FUN_004cd798, FUN_004cdd9c, ... +24 more


void glMultMatrixf(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glMultMatrixf();
  return;
}


// --- glNewList  @004afd84  body=6  c=19/0 ---
//   callers: FUN_004c98b8, FUN_004fd314, FUN_004fe168, FUN_00501420, ... +15 more


void glNewList(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glNewList();
  return;
}


// --- glNormal3f  @004afd8c  body=6  c=1/0 ---
//   callers: FUN_00878740


void glNormal3f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd8c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glNormal3f();
  return;
}


// --- glNormal3fv  @004afd94  body=6  c=33/0 ---
//   callers: FUN_004fc528, FUN_004fcab0, FUN_004fd314, FUN_004fe168, ... +29 more


void glNormal3fv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd94. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glNormal3fv();
  return;
}


// --- glNormalPointer  @004afd9c  body=6  c=15/0 ---
//   callers: FUN_004fa3e4, FUN_004fc528, FUN_004fcab0, FUN_004fd314, ... +11 more


void glNormalPointer(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afd9c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glNormalPointer();
  return;
}


// --- glOrtho  @004afda4  body=6  c=6/0 ---
//   callers: FUN_004cd334, FUN_004cd798, FUN_004cdd9c, FUN_0055f5b0, FUN_005922d4, FUN_0081d88c


void glOrtho(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afda4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glOrtho();
  return;
}


// --- glPixelStorei  @004afbfc  body=6  c=1/0 ---
//   callers: FUN_0088d04c


void glPixelStorei(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afbfc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glPixelStorei();
  return;
}


// --- glPixelTransferf  @004afdac  body=6  c=1/0 ---
//   callers: FUN_0055f5b0


void glPixelTransferf(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afdac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glPixelTransferf();
  return;
}


// --- glPointSize  @004afc04  body=6  c=1/0 ---
//   callers: FUN_0088fcec


void glPointSize(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc04. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glPointSize();
  return;
}


// --- glPolygonMode  @004afc0c  body=6  c=2/0 ---
//   callers: FUN_0088f35c, FUN_0088f3c4


void glPolygonMode(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glPolygonMode();
  return;
}


// --- glPolygonOffset  @004afc14  body=6  c=1/0 ---
//   callers: FUN_0088fc48


void glPolygonOffset(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glPolygonOffset();
  return;
}


// --- glPopAttrib  @004afdb4  body=6  c=1/0 ---
//   callers: FUN_0088ef88


void glPopAttrib(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afdb4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glPopAttrib();
  return;
}


// --- glPopMatrix  @004afdbc  body=6  c=43/0 ---
//   callers: FUN_004cbd38, FUN_004ce23c, FUN_004d08bc, FUN_004ee52c, ... +39 more


void glPopMatrix(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afdbc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glPopMatrix();
  return;
}


// --- glPushAttrib  @004afdc4  body=6  c=1/0 ---
//   callers: FUN_0088ef80


void glPushAttrib(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afdc4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glPushAttrib();
  return;
}


// --- glPushMatrix  @004afdcc  body=6  c=46/0 ---
//   callers: FUN_004cbd38, FUN_004ce23c, FUN_004cec00, FUN_004d08bc, ... +42 more


void glPushMatrix(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afdcc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glPushMatrix();
  return;
}


// --- glRasterPos2f  @004afdd4  body=6  c=1/0 ---
//   callers: FUN_0053f830


void glRasterPos2f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afdd4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glRasterPos2f();
  return;
}


// --- glReadBuffer  @004afc1c  body=6  c=1/0 ---
//   callers: FUN_004c15b0


void glReadBuffer(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glReadBuffer();
  return;
}


// --- glReadPixels  @004afc24  body=6  c=5/0 ---
//   callers: FUN_004c2b68, FUN_004d1608, FUN_005811ec, FUN_00581c48, FUN_00582914


void glReadPixels(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glReadPixels();
  return;
}


// --- glRotated  @004afddc  body=6  c=0/0 ---


void glRotated(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afddc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glRotated();
  return;
}


// --- glRotatef  @004afde4  body=6  c=2/0 ---
//   callers: FUN_0053f830, FUN_005a5aa0


void glRotatef(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afde4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glRotatef();
  return;
}


// --- glScalef  @004afdec  body=6  c=13/0 ---
//   callers: FUN_004cec00, FUN_005116d8, FUN_0053f830, FUN_005a5aa0, ... +9 more


void glScalef(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afdec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glScalef();
  return;
}


// --- glScissor  @004afc2c  body=6  c=1/0 ---
//   callers: FUN_0088fcb0


void glScissor(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glScissor();
  return;
}


// --- glShadeModel  @004afdf4  body=6  c=1/0 ---
//   callers: FUN_004d13d4


void glShadeModel(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afdf4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glShadeModel();
  return;
}


// --- glTexCoord2f  @004afdfc  body=6  c=14/0 ---
//   callers: FUN_004be4e8, FUN_0053d3b8, FUN_0055cbd0, FUN_00582700, ... +10 more


void glTexCoord2f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afdfc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexCoord2f();
  return;
}


// --- glTexCoord2fv  @004afe04  body=6  c=5/0 ---
//   callers: FUN_0053d3b8, FUN_00558d90, FUN_0087aa58, FUN_0088d3c8, FUN_0088d440


void glTexCoord2fv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe04. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexCoord2fv();
  return;
}


// --- glTexCoord3f  @004afe0c  body=6  c=0/0 ---


void glTexCoord3f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexCoord3f();
  return;
}


// --- glTexCoord3fv  @004afe14  body=6  c=1/0 ---
//   callers: FUN_004be560


void glTexCoord3fv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexCoord3fv();
  return;
}


// --- glTexCoord4f  @004afe1c  body=6  c=0/0 ---


void glTexCoord4f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexCoord4f();
  return;
}


// --- glTexCoord4fv  @004afe24  body=6  c=0/0 ---


void glTexCoord4fv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexCoord4fv();
  return;
}


// --- glTexCoordPointer  @004afe2c  body=6  c=13/0 ---
//   callers: FUN_004be198, FUN_004be458, FUN_004be754, FUN_004fa3e4, ... +9 more


void glTexCoordPointer(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexCoordPointer();
  return;
}


// --- glTexEnvf  @004afe34  body=6  c=1/0 ---
//   callers: FUN_00544be8


void glTexEnvf(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexEnvf();
  return;
}


// --- glTexEnvfv  @004afe3c  body=6  c=2/0 ---
//   callers: FUN_004ec794, FUN_004ecbd8


void glTexEnvfv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexEnvfv();
  return;
}


// --- glTexEnvi  @004afe44  body=6  c=6/0 ---
//   callers: FUN_004ec794, FUN_004ecbd8, FUN_00506204, FUN_00545148, FUN_0055d070, FUN_0081c04c


void glTexEnvi(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexEnvi();
  return;
}


// --- glTexGenf  @004afe4c  body=6  c=1/0 ---
//   callers: FUN_004bdfc8


void glTexGenf(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexGenf();
  return;
}


// --- glTexGenfv  @004afe54  body=6  c=3/0 ---
//   callers: FUN_004be364, FUN_004ec3f0, FUN_0081e7ec


void glTexGenfv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexGenfv();
  return;
}


// --- glTexGeni  @004afe5c  body=6  c=5/0 ---
//   callers: FUN_004be068, FUN_004be398, FUN_004ec3f0, FUN_0081c04c, FUN_0081e7ec


void glTexGeni(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexGeni();
  return;
}


// --- glTexGeniv  @004afe64  body=6  c=2/0 ---
//   callers: FUN_004be0b8, FUN_004be3cc


void glTexGeniv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexGeniv();
  return;
}


// --- glTexImage2D  @004afc34  body=6  c=18/0 ---
//   callers: FUN_004c29a4, FUN_004d02b4, FUN_004d1608, FUN_0055e240, ... +14 more


void glTexImage2D(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexImage2D();
  return;
}


// --- glTexParameterf  @004afc3c  body=6  c=4/0 ---
//   callers: FUN_004eb910, FUN_0081c04c, FUN_0081e7ec, FUN_00826df0


void glTexParameterf(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexParameterf();
  return;
}


// --- glTexParameterfv  @004afc44  body=6  c=1/0 ---
//   callers: FUN_0081c04c


void glTexParameterfv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexParameterfv();
  return;
}


// --- glTexParameteri  @004afc4c  body=6  c=14/0 ---
//   callers: FUN_004c29a4, FUN_004d1608, FUN_004eb910, FUN_0055d070, ... +10 more


void glTexParameteri(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexParameteri();
  return;
}


// --- glTexSubImage2D  @004afc54  body=6  c=1/0 ---
//   callers: FUN_0082f5cc


void glTexSubImage2D(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTexSubImage2D();
  return;
}


// --- glTranslated  @004afe6c  body=6  c=0/0 ---


void glTranslated(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTranslated();
  return;
}


// --- glTranslatef  @004afe74  body=6  c=18/0 ---
//   callers: FUN_004cec00, FUN_005116d8, FUN_0053f830, FUN_00541270, ... +14 more


void glTranslatef(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glTranslatef();
  return;
}


// --- glVertex2f  @004afe7c  body=6  c=18/0 ---
//   callers: FUN_0053d3b8, FUN_00580c40, FUN_00580d18, FUN_00580e18, ... +14 more


void glVertex2f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glVertex2f();
  return;
}


// --- glVertex2fv  @004afe84  body=6  c=1/0 ---
//   callers: FUN_005116d8


void glVertex2fv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glVertex2fv();
  return;
}


// --- glVertex3f  @004afe94  body=6  c=22/0 ---
//   callers: FUN_004c94a8, FUN_005811ec, FUN_00582700, FUN_005827f0, ... +18 more


void glVertex3f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe94. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glVertex3f();
  return;
}


// --- glVertex3fv  @004afe9c  body=6  c=35/0 ---
//   callers: FUN_004fc528, FUN_004fcab0, FUN_004fd314, FUN_004fe168, ... +31 more


void glVertex3fv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afe9c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glVertex3fv();
  return;
}


// --- glVertex4f  @004afea4  body=6  c=5/0 ---
//   callers: FUN_00542170, FUN_0081831c, FUN_00818428, FUN_00818920, FUN_00819e58


void glVertex4f(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afea4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glVertex4f();
  return;
}


// --- glVertex4fv  @004afeac  body=6  c=4/0 ---
//   callers: FUN_0053d3b8, FUN_0058c2dc, FUN_0058c610, FUN_0058c964


void glVertex4fv(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afeac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glVertex4fv();
  return;
}


// --- glVertexPointer  @004afeb4  body=6  c=17/0 ---
//   callers: FUN_004fa3e4, FUN_004fae10, FUN_004fc528, FUN_004fcab0, ... +13 more


void glVertexPointer(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afeb4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glVertexPointer();
  return;
}


// --- glViewport  @004afc5c  body=6  c=13/0 ---
//   callers: FUN_004ce23c, FUN_004d02b4, FUN_004d10c8, FUN_004d1310, ... +9 more


void glViewport(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afc5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  glViewport();
  return;
}


// --- gluBeginCurve  @004aff1c  body=6  c=0/0 ---


void gluBeginCurve(void)

{
                    /* WARNING: Could not recover jumptable at 0x004aff1c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluBeginCurve();
  return;
}


// --- gluBuild2DMipmaps  @004aff04  body=6  c=3/0 ---
//   callers: FUN_004c29a4, FUN_004d1608, FUN_0055e240


void gluBuild2DMipmaps(void)

{
                    /* WARNING: Could not recover jumptable at 0x004aff04. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluBuild2DMipmaps();
  return;
}


// --- gluDeleteNurbsRenderer  @004aff14  body=6  c=0/0 ---


void gluDeleteNurbsRenderer(void)

{
                    /* WARNING: Could not recover jumptable at 0x004aff14. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluDeleteNurbsRenderer();
  return;
}


// --- gluEndCurve  @004aff24  body=6  c=0/0 ---


void gluEndCurve(void)

{
                    /* WARNING: Could not recover jumptable at 0x004aff24. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluEndCurve();
  return;
}


// --- gluErrorString  @004afebc  body=6  c=1/0 ---
//   callers: FUN_004b0304


void gluErrorString(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afebc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluErrorString();
  return;
}


// --- gluGetString  @004afec4  body=6  c=1/0 ---
//   callers: FUN_004baab8


void gluGetString(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afec4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluGetString();
  return;
}


// --- gluLookAt  @004afee4  body=6  c=3/0 ---
//   callers: FUN_004cdbdc, FUN_0055f5b0, FUN_0081d88c


void gluLookAt(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afee4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluLookAt();
  return;
}


// --- gluNewNurbsRenderer  @004aff0c  body=6  c=0/0 ---


void gluNewNurbsRenderer(void)

{
                    /* WARNING: Could not recover jumptable at 0x004aff0c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluNewNurbsRenderer();
  return;
}


// --- gluNurbsCurve  @004aff2c  body=6  c=0/0 ---


void gluNurbsCurve(void)

{
                    /* WARNING: Could not recover jumptable at 0x004aff2c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluNurbsCurve();
  return;
}


// --- gluNurbsProperty  @004aff34  body=6  c=0/0 ---


void gluNurbsProperty(void)

{
                    /* WARNING: Could not recover jumptable at 0x004aff34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluNurbsProperty();
  return;
}


// --- gluOrtho2D  @004afecc  body=6  c=5/0 ---
//   callers: FUN_004cd334, FUN_004cd798, FUN_004cdd9c, FUN_00581c48, FUN_005922d4


void gluOrtho2D(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afecc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluOrtho2D();
  return;
}


// --- gluPickMatrix  @004afedc  body=6  c=1/0 ---
//   callers: FUN_004d200c


void gluPickMatrix(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afedc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluPickMatrix();
  return;
}


// --- gluProject  @004afeec  body=6  c=3/0 ---
//   callers: FUN_004d1ddc, FUN_005811ec, FUN_00582914


void gluProject(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afeec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluProject();
  return;
}


// --- gluScaleImage  @004afefc  body=6  c=1/0 ---
//   callers: FUN_004c29a4


void gluScaleImage(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afefc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluScaleImage();
  return;
}


// --- gluUnProject  @004afef4  body=6  c=1/0 ---
//   callers: FUN_004d1aa0


void gluUnProject(void)

{
                    /* WARNING: Could not recover jumptable at 0x004afef4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  gluUnProject();
  return;
}


// --- htons  @005a2f80  body=6  c=2/0 ---
//   callers: FUN_005ab07c, FUN_005ab7cc


u_short __stdcall htons(u_short hostshort)

{
  u_short uVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f80. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar1 = htons(hostshort);
  return uVar1;
}


// --- inet_addr  @005a2f88  body=6  c=3/0 ---
//   callers: FUN_005ab07c, FUN_005ab7cc, FUN_005b4cb0


ulong __stdcall inet_addr(char *cp)

{
  ulong uVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f88. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar1 = inet_addr(cp);
  return uVar1;
}


// --- inet_ntoa  @005a2f90  body=6  c=2/0 ---
//   callers: FUN_005ab624, FUN_005b4cc4


char * __stdcall inet_ntoa(in_addr in)

{
  char *pcVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f90. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pcVar1 = inet_ntoa(in);
  return pcVar1;
}


// --- ioctlsocket  @005a2f98  body=6  c=2/0 ---
//   callers: FUN_005ab4c0, FUN_005abf38


int __stdcall ioctlsocket(SOCKET s,long cmd,u_long *argp)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2f98. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = ioctlsocket(s,cmd,argp);
  return iVar1;
}


// --- keybd_event  @00408ef4  body=6  c=2/0 ---
//   callers: EditorExecuteShortCut, FUN_005f9b94


void __stdcall keybd_event(BYTE bVk,BYTE bScan,DWORD dwFlags,ULONG_PTR dwExtraInfo)

{
                    /* WARNING: Could not recover jumptable at 0x00408ef4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  keybd_event(bVk,bScan,dwFlags,dwExtraInfo);
  return;
}


// --- listen  @005a2fa0  body=6  c=1/0 ---
//   callers: FUN_005ab51c


int __stdcall listen(SOCKET s,int backlog)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fa0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = listen(s,backlog);
  return iVar1;
}


// --- lstrcmpA  @00408484  body=6  c=0/0 ---


int __stdcall lstrcmpA(LPCSTR lpString1,LPCSTR lpString2)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00408484. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = lstrcmpA(lpString1,lpString2);
  return iVar1;
}


// --- lstrcpyA  @0040848c  body=6  c=0/0 ---


LPSTR __stdcall lstrcpyA(LPSTR lpString1,LPCSTR lpString2)

{
  LPSTR pCVar1;
  
                    /* WARNING: Could not recover jumptable at 0x0040848c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pCVar1 = lstrcpyA(lpString1,lpString2);
  return pCVar1;
}


// --- lstrcpynA  @004013d8  body=6  c=2/0 ---
//   callers: FUN_00406fd8, FUN_004071b0


LPSTR __stdcall lstrcpynA(LPSTR lpString1,LPCSTR lpString2,int iMaxLength)

{
  LPSTR pCVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013d8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pCVar1 = lstrcpynA(lpString1,lpString2,iMaxLength);
  return pCVar1;
}


// --- lstrlenA  @004013e0  body=6  c=2/0 ---
//   callers: FUN_00406fd8, FUN_004071b0


int __stdcall lstrlenA(LPCSTR lpString)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013e0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = lstrlenA(lpString);
  return iVar1;
}


// --- mmioStringToFOURCCA  @00512960  body=6  c=0/0 ---


FOURCC __stdcall mmioStringToFOURCCA(LPCSTR sz,UINT uFlags)

{
  FOURCC FVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00512960. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  FVar1 = mmioStringToFOURCCA(sz,uFlags);
  return FVar1;
}


// --- mouse_event  @00408efc  body=6  c=3/0 ---
//   callers: EditorMouseMove, EditorMousePress, GUIMouseMove


void __stdcall mouse_event(DWORD dwFlags,DWORD dx,DWORD dy,DWORD dwData,ULONG_PTR dwExtraInfo)

{
                    /* WARNING: Could not recover jumptable at 0x00408efc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  mouse_event(dwFlags,dx,dy,dwData,dwExtraInfo);
  return;
}


// --- ntohs  @005a2fa8  body=6  c=1/0 ---
//   callers: FUN_005ab798


u_short __stdcall ntohs(u_short netshort)

{
  u_short uVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fa8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar1 = ntohs(netshort);
  return uVar1;
}


// --- recv  @005a2fb0  body=6  c=1/0 ---
//   callers: FUN_005abf38


int __stdcall recv(SOCKET s,char *buf,int len,int flags)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fb0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = recv(s,buf,len,flags);
  return iVar1;
}


// --- select  @005a2fb8  body=6  c=0/0 ---


int __stdcall select(int nfds,fd_set *readfds,fd_set *writefds,fd_set *exceptfds,timeval *timeout)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fb8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = select(nfds,readfds,writefds,exceptfds,timeout);
  return iVar1;
}


// --- send  @005a2fc0  body=6  c=2/0 ---
//   callers: FUN_005abc28, FUN_005abdb0


int __stdcall send(SOCKET s,char *buf,int len,int flags)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fc0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = send(s,buf,len,flags);
  return iVar1;
}


// --- setsockopt  @005a2fc8  body=6  c=2/0 ---
//   callers: FUN_005ac690, FUN_005ba0ac


int __stdcall setsockopt(SOCKET s,int level,int optname,char *optval,int optlen)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fc8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = setsockopt(s,level,optname,optval,optlen);
  return iVar1;
}


// --- socket  @005a2fd0  body=6  c=2/0 ---
//   callers: FUN_005ab864, FUN_005ab96c


SOCKET __stdcall socket(int af,int type,int protocol)

{
  SOCKET SVar1;
  
                    /* WARNING: Could not recover jumptable at 0x005a2fd0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  SVar1 = socket(af,type,protocol);
  return SVar1;
}


// --- thunk_FUN_00403064  @004044b0  body=7  c=6/1 ---
//   callees: FUN_00403064
//   callers: FUN_0041a80c, FUN_0041ac5c, FUN_0041ad0c, FUN_0041adb4, FUN_0041aeac, FUN_0041af84


void thunk_FUN_00403064(void)

{
  FUN_00403064(4);
  return;
}


// --- thunk_FUN_00403490  @00422b84  body=5  c=0/0 ---


void thunk_FUN_00403490(void)

{
  if (DAT_008fd02c != (code *)0x0) {
    (*DAT_008fd02c)();
  }
  FUN_00405350(0xd2);
  return;
}


// --- thunk_FUN_00403490  @00422b84  body=5  c=0/0 ---


void thunk_FUN_00403490(void)

{
  if (DAT_008fd02c != (code *)0x0) {
    (*DAT_008fd02c)();
  }
  FUN_00405350(0xd2);
  return;
}


// --- thunk_FUN_004040c4  @004040bc  body=5  c=2/0 ---
//   callers: FUN_0040e75d, FUN_0040e95c


void thunk_FUN_004040c4(void)

{
  return;
}


// --- thunk_FUN_004047b0  @004047ac  body=2  c=33/0 ---
//   callers: BaseObjectBehaviourCreate, BaseObjectBehaviourCreateWithKey, BaseObjectEffectCreate, BaseObjectEffectCreateWithKey, ... +29 more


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


// --- thunk_FUN_004058cc  @00405910  body=5  c=3/0 ---
//   callers: FUN_00405960, FUN_0040d310, FUN_00411674


int thunk_FUN_004058cc(int *param_1)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  
  iVar3 = *param_1;
  if ((iVar3 != 0) && (*(int *)(iVar3 + -8) != 1)) {
    iVar2 = _System_LStrAlloc(*(undefined4 *)(iVar3 + -4));
    iVar3 = *param_1;
    *param_1 = iVar2;
    _System_MoveMem(iVar3,iVar2,*(undefined4 *)(iVar3 + -4));
    if (0 < *(int *)(iVar3 + -8)) {
      LOCK();
      piVar1 = (int *)(iVar3 + -8);
      *piVar1 = *piVar1 + -1;
      UNLOCK();
      if (*piVar1 == 0) {
        _System_FreeMem(iVar3 + -8);
      }
    }
    iVar3 = *param_1;
  }
  return iVar3;
}


// --- thunk_FUN_004058cc  @00405910  body=5  c=3/0 ---
//   callers: FUN_00405960, FUN_0040d310, FUN_00411674


int thunk_FUN_004058cc(int *param_1)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  
  iVar3 = *param_1;
  if ((iVar3 != 0) && (*(int *)(iVar3 + -8) != 1)) {
    iVar2 = _System_LStrAlloc(*(undefined4 *)(iVar3 + -4));
    iVar3 = *param_1;
    *param_1 = iVar2;
    _System_MoveMem(iVar3,iVar2,*(undefined4 *)(iVar3 + -4));
    if (0 < *(int *)(iVar3 + -8)) {
      LOCK();
      piVar1 = (int *)(iVar3 + -8);
      *piVar1 = *piVar1 + -1;
      UNLOCK();
      if (*piVar1 == 0) {
        _System_FreeMem(iVar3 + -8);
      }
    }
    iVar3 = *param_1;
  }
  return iVar3;
}


// --- thunk_FUN_00405b84  @00405ba8  body=5  c=4/0 ---
//   callers: FUN_0053e138, FUN_0053eedc, FUN_008df6c4, FUN_008e1ff0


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


// --- thunk_FUN_00406270  @00406b94  body=5  c=1/0 ---
//   callers: FUN_00406ba4


char ** thunk_FUN_00406270(char **param_1,char *param_2,int param_3)

{
  char cVar1;
  bool bVar2;
  char **ppcVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  
  if (param_3 != 0) {
    cVar1 = *param_2;
    uVar4 = (uint)(byte)param_2[1];
    if (cVar1 == '\n') {
      if (param_3 < 2) {
        _System_LStrClr(param_1);
      }
      else {
        _System_LStrArrayClr(param_1,param_3);
      }
    }
    else if (cVar1 == '\v') {
      if (param_3 < 2) {
        _System_WStrClr();
      }
      else {
        FUN_00405b60(param_1,param_3);
      }
    }
    else {
      ppcVar3 = param_1;
      if (cVar1 == '\f') {
        do {
          FUN_00406258(ppcVar3);
          iVar6 = param_3 + -1;
          bVar2 = 0 < param_3;
          ppcVar3 = ppcVar3 + 4;
          param_3 = iVar6;
        } while (iVar6 != 0 && bVar2);
      }
      else if (cVar1 == '\r') {
        do {
          iVar6 = *(int *)(param_2 + uVar4 + 2);
          FUN_00406270(ppcVar3,**(undefined4 **)(param_2 + uVar4 + 10),
                       *(undefined4 *)(param_2 + uVar4 + 6));
          iVar5 = param_3 + -1;
          bVar2 = 0 < param_3;
          ppcVar3 = (char **)((int)ppcVar3 + iVar6);
          param_3 = iVar5;
        } while (iVar5 != 0 && bVar2);
      }
      else if (cVar1 == '\x0e') {
        do {
          iVar6 = *(int *)(param_2 + uVar4 + 2);
          FUN_00406224(ppcVar3,param_2);
          iVar5 = param_3 + -1;
          bVar2 = 0 < param_3;
          ppcVar3 = (char **)((int)ppcVar3 + iVar6);
          param_3 = iVar5;
        } while (iVar5 != 0 && bVar2);
      }
      else if (cVar1 == '\x0f') {
        do {
          FUN_0040761c(ppcVar3);
          iVar6 = param_3 + -1;
          bVar2 = 0 < param_3;
          ppcVar3 = ppcVar3 + 1;
          param_3 = iVar6;
        } while (iVar6 != 0 && bVar2);
      }
      else {
        if (cVar1 != '\x11') {
          ppcVar3 = (char **)FUN_00403064(2);
          return ppcVar3;
        }
        do {
          FUN_00406e7c(ppcVar3,param_2);
          iVar6 = param_3 + -1;
          bVar2 = 0 < param_3;
          ppcVar3 = ppcVar3 + 1;
          param_3 = iVar6;
        } while (iVar6 != 0 && bVar2);
      }
    }
  }
  return param_1;
}


// --- thunk_FUN_0047af3d  @0047af38  body=2  c=2/0 ---
//   callers: FUN_0047d44c, FUN_0047d894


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


// --- thunk_FUN_004839c0  @004839bc  body=2  c=11/0 ---
//   callers: FUN_0045e434, FUN_0045e8fc, FUN_00481444, FUN_004819e4, ... +7 more


undefined4 thunk_FUN_004839c0(int param_1)

{
  int iVar1;
  
  do {
    iVar1 = param_1;
    param_1 = *(int *)(iVar1 + 100);
  } while (param_1 != 0);
  return *(undefined4 *)(iVar1 + 0x70);
}


// --- thunk_FUN_00484a1e  @00484a18  body=2  c=1/0 ---
//   callers: FUN_00484a28


void thunk_FUN_00484a1e(int param_1,int param_2)

{
  for (; (0 < param_2 && (param_1 != 0)); param_1 = *(int *)(param_1 + 100)) {
    param_2 = param_2 + -1;
  }
  return;
}


// --- thunk_FUN_0048ee05  @0048ee00  body=2  c=2/0 ---
//   callers: FUN_004528b4, FUN_004776dc


bool thunk_FUN_0048ee05(int param_1,int param_2)

{
  for (; (param_2 != 0 && (param_1 != param_2)); param_2 = *(int *)(param_2 + 0x30)) {
  }
  return param_2 != 0;
}


// --- thunk_FUN_0052f280  @0052f26c  body=2  c=1/0 ---
//   callers: FUN_0052fbac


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


// --- thunk_FUN_008d3f0d  @008d3f08  body=2  c=1/0 ---
//   callers: FUN_008d3ef0


void thunk_FUN_008d3f0d(short *param_1)

{
  for (; *param_1 != 0; param_1 = param_1 + 1) {
  }
  return;
}


// --- thunk_FUN_008d3f59  @008d3f4c  body=2  c=1/0 ---
//   callers: FUN_008d3960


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


// --- waveOutClose  @00512970  body=6  c=0/0 ---


MMRESULT __stdcall waveOutClose(HWAVEOUT hwo)

{
  MMRESULT MVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00512970. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  MVar1 = waveOutClose(hwo);
  return MVar1;
}


// --- waveOutOpen  @00512978  body=6  c=1/0 ---
//   callers: FUN_00512fe8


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


// --- waveOutPrepareHeader  @00512980  body=6  c=1/0 ---
//   callers: FUN_00512fe8


MMRESULT __stdcall waveOutPrepareHeader(HWAVEOUT hwo,LPWAVEHDR pwh,UINT cbwh)

{
  MMRESULT MVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00512980. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  MVar1 = waveOutPrepareHeader(hwo,pwh,cbwh);
  return MVar1;
}


// --- waveOutWrite  @00512988  body=6  c=1/0 ---
//   callers: FUN_00512fe8


MMRESULT __stdcall waveOutWrite(HWAVEOUT hwo,LPWAVEHDR pwh,UINT cbwh)

{
  MMRESULT MVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00512988. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  MVar1 = waveOutWrite(hwo,pwh,cbwh);
  return MVar1;
}


// --- wglCreateContext  @004aff44  body=6  c=2/0 ---
//   callers: FUN_0057853c, FUN_00578c78


HGLRC __stdcall wglCreateContext(HDC param_1)

{
  HGLRC pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004aff44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = wglCreateContext(param_1);
  return pHVar1;
}


// --- wglDeleteContext  @004aff4c  body=6  c=0/0 ---


BOOL __stdcall wglDeleteContext(HGLRC param_1)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004aff4c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = wglDeleteContext(param_1);
  return BVar1;
}


// --- wglGetCurrentDC  @004aff54  body=6  c=1/0 ---
//   callers: FUN_004bd754


HDC __stdcall wglGetCurrentDC(void)

{
  HDC pHVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004aff54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pHVar1 = wglGetCurrentDC();
  return pHVar1;
}


// --- wglGetProcAddress  @004aff3c  body=6  c=1/0 ---
//   callers: FUN_004b02fc


PROC __stdcall wglGetProcAddress(LPCSTR param_1)

{
  PROC pPVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004aff3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  pPVar1 = wglGetProcAddress(param_1);
  return pPVar1;
}


// --- wglMakeCurrent  @004aff5c  body=6  c=1/0 ---
//   callers: FUN_0057853c


BOOL __stdcall wglMakeCurrent(HDC param_1,HGLRC param_2)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004aff5c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = wglMakeCurrent(param_1,param_2);
  return BVar1;
}


// --- wglShareLists  @004aff64  body=6  c=1/0 ---
//   callers: FUN_0057853c


BOOL __stdcall wglShareLists(HGLRC param_1,HGLRC param_2)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004aff64. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = wglShareLists(param_1,param_2);
  return BVar1;
}


// --- wglUseFontBitmapsA  @004aff7c  body=6  c=1/0 ---
//   callers: FUN_005406d8


BOOL __stdcall wglUseFontBitmapsA(HDC param_1,DWORD param_2,DWORD param_3,DWORD param_4)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004aff7c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = wglUseFontBitmapsA(param_1,param_2,param_3,param_4);
  return BVar1;
}


// --- wglUseFontBitmapsW  @004aff6c  body=6  c=1/0 ---
//   callers: FUN_00540df0


BOOL __stdcall wglUseFontBitmapsW(HDC param_1,DWORD param_2,DWORD param_3,DWORD param_4)

{
  BOOL BVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004aff6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  BVar1 = wglUseFontBitmapsW(param_1,param_2,param_3,param_4);
  return BVar1;
}


// --- wglUseFontOutlinesA  @004aff84  body=6  c=1/0 ---
//   callers: FUN_005406d8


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


// --- wglUseFontOutlinesW  @004aff74  body=6  c=1/0 ---
//   callers: FUN_00540df0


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


