unit OSWCrossPlatform;
{$I oc3.inc}

{ Platform helpers of the engine (native unit OSWCrossPlatform): dialogs and message boxes, colour helpers, device
  capabilities, precision timers, file version, the save directory and ini file name of the application.
  Ported from this repository's decomp/ recovery and the disassembly of decomp/game-g/cossacks.exe; the routine
  meanings (comments) are the names of the Linux build of the game. Routines are Sub_<VA8>.

  Unit globals (native addresses): 0x8FB27C, 0x8FB28C, 0x9052FC strings and 0x8FB290 25 strings (not used by this
  unit's code, finalised by it), 0x8FB280 performance frequency known, 0x8FB284 save directory name, 0x8FB288 ini
  file name, 0x9052F4 seconds per performance counter tick, 0x905300 program start time (ms of the day),
  0x905308 / 0x905310 last time / sub-millisecond step of Sub_008916C4. }

interface

uses
  Windows, SysUtils, Classes, Graphics;

type
  TDeviceCapabilities = record
    Xdpi, Ydpi: LongInt;
    Depth: LongInt;
    NumColors: LongInt;
  end;

var
  G008FB27C: AnsiString;
  G008FB28C: AnsiString;
  G008FB290: array[0..24] of AnsiString;
  G009052FC: AnsiString;
  G008FB280: Boolean = False;              { performance frequency read }
  G008FB284: AnsiString;                   { save directory name ('GameSaveDirectoryPath' of the ini) }
  G008FB288: AnsiString;                   { ini file name }
  G009052F4: Double;                       { 1 / performance frequency }
  G00905300: Double;                       { vProgStartSecond: start time of the program, ms of the day }
  G00905308: Double;
  G00905310: Double;

function Sub_008911AC(const Path: AnsiString): Boolean;                  { DeleteDirectory }
function Sub_00891280(const Text, Caption: AnsiString): LongInt;         { OSWOkMessageBox }
function Sub_008912AC(R, G, B: LongInt): LongInt;                        { RGB }
function Sub_008912CC(R, G, B: Single): LongInt;                         { RGB of 0..1 components }
function Sub_00891314(Color: LongInt): LongInt;                          { ColorToRGB }
procedure Sub_00891324;                                                  { empty }
function Sub_00891328(Color: LongWord): Byte;                            { GetGValue }
function Sub_0089132C(Color: LongWord): Byte;                            { GetBValue }
function Sub_00891330(Color: LongWord): Byte;                            { GetAValue }
procedure Sub_00891338(const Msg: AnsiString);                           { InformationDlg }
function Sub_00891340(const ACaption, APrompt, ADefault: AnsiString): AnsiString;  { InputDlg }
function Sub_00891364(var FileName: AnsiString; const Title: AnsiString): Boolean; { save dialog }
function Sub_00891440(var FileName: AnsiString; const Title: AnsiString): Boolean; { OpenDialog }
procedure Sub_0089151C(var Obj);                                         { FreeAndNil }
function Sub_0089152C: TDeviceCapabilities;                              { GetDeviceCapabilities }
function Sub_008915A8: LongInt;                                          { GetCurrentColorDepth }
function Sub_008915BC(PixelFormat: TPixelFormat): LongInt;               { PixelFormatToColorBits }
function Sub_00891620(ABitmap: TBitmap; ARow: LongInt): Pointer;         { BitmapScanLine }
procedure Sub_00891628(Ms: LongWord);                                    { Sleep }
procedure Sub_00891630(var Q: Int64);                                    { QueryPerformanceCounter }
function Sub_00891638(var Q: Int64): Boolean;                            { QueryPerformanceFrequency }
function Sub_0089164C: Int64;                                            { StartPrecisionTimer }
function Sub_00891660(StartTime: Int64): Double;                         { PrecisionTimerLap }
function Sub_008916C4: Double;                                           { OSWTime }
function Sub_00891784: Int64;                                            { RDTSC }
procedure Sub_008919C4;                                                  { InitWinColors }
function Sub_00891CF0(const FileName: AnsiString; var Major, Minor, Release, Build: LongInt): Boolean; { OSWGetFileVersion }
function Sub_00891E10(const FileName: AnsiString; var Version: AnsiString): Boolean;                   { OSWGetFileVersion }
function Sub_00891EE0: AnsiString;                                       { OSWGetAppSaveDirectoryPath }
function Sub_0089208C: AnsiString;                                       { OSWGetAppIniFileName }
{ PORT: another copy of the game may start although one runs (the start-up mutex exists): the command line has
  -secondcopy, or the ini of the exe (OpenCossacks3.ini) has AllowSecondCopy = true }
function PortSecondCopyAllowed: Boolean;
function Sub_008921B4: LongWord;                                         { MemoryUsed }

implementation

uses
  Forms, Dialogs, OSWApplicationFileIO, OSWSerializer, OSWTexture;

type
  { SHFILEOPSTRUCTA (1-byte packed on 32-bit Windows) }
  TQ17FileOp = {$IFDEF CPU32}packed{$ENDIF} record
    Wnd: HWND;
    wFunc: UINT;
    pFrom: PAnsiChar;
    pTo: PAnsiChar;
    fFlags: Word;
    fAnyOperationsAborted: BOOL;
    hNameMappings: Pointer;
    lpszProgressTitle: PAnsiChar;
  end;

  TQ17ProcessMemoryCounters = record
    cb: DWORD;
    PageFaultCount: DWORD;
    PeakWorkingSetSize: PtrUInt;
    WorkingSetSize: PtrUInt;
    QuotaPeakPagedPoolUsage: PtrUInt;
    QuotaPagedPoolUsage: PtrUInt;
    QuotaPeakNonPagedPoolUsage: PtrUInt;
    QuotaNonPagedPoolUsage: PtrUInt;
    PagefileUsage: PtrUInt;
    PeakPagefileUsage: PtrUInt;
  end;

function Q17SHFileOperation(var Op: TQ17FileOp): LongInt; stdcall; external 'shell32.dll' name 'SHFileOperationA';
function Q17SHGetSpecialFolderPath(Wnd: HWND; Path: PAnsiChar; Folder: LongInt; Create: BOOL): BOOL; stdcall;
  external 'shell32.dll' name 'SHGetSpecialFolderPathA';
function Q17GetProcessMemoryInfo(Process: THandle; Counters: Pointer; cb: DWORD): BOOL; stdcall;
  external 'psapi.dll' name 'GetProcessMemoryInfo';

function Sub_008911AC(const Path: AnsiString): Boolean;
var
  Op: TQ17FileOp;
  From: AnsiString;
begin
  try
    FillChar(Op, SizeOf(Op), 0);
    Op.wFunc := 3;                                   { FO_DELETE }
    From := ExcludeTrailingPathDelimiter(Path);
    From := From + #0;
    Op.pFrom := PAnsiChar(From);
    Op.fFlags := $414;                               { FOF_SILENT or FOF_NOCONFIRMATION or FOF_ALLOWUNDO }
    Result := Q17SHFileOperation(Op) = 0;
  except
    Result := False;
  end;
end;

function Sub_00891280(const Text, Caption: AnsiString): LongInt;
begin
  Result := Application.MessageBox(PChar(Text), PChar(Caption), 0);
end;

function Sub_008912AC(R, G, B: LongInt): LongInt;
begin
  Result := ((B and $FF) shl 16) or ((G and $FF) shl 8) or (R and $FF);
end;

function Sub_008912CC(R, G, B: Single): LongInt;
begin
  Result := (Round(B * 255) shl 16) or (Round(G * 255) shl 8) or Round(R * 255);
end;

function Sub_00891314(Color: LongInt): LongInt;
begin
  if Color < 0 then
    Result := LongInt(GetSysColor(Color and $FF))
  else
    Result := Color;
end;

procedure Sub_00891324;
begin
end;

function Sub_00891328(Color: LongWord): Byte;
begin
  Result := Byte(Color shr 8);
end;

function Sub_0089132C(Color: LongWord): Byte;
begin
  Result := Byte(Color shr 16);
end;

function Sub_00891330(Color: LongWord): Byte;
begin
  Result := Byte(Color shr 24);
end;

procedure Sub_00891338(const Msg: AnsiString);
begin
  ShowMessage(Msg);
end;

function Sub_00891340(const ACaption, APrompt, ADefault: AnsiString): AnsiString;
begin
  Result := InputBox(ACaption, APrompt, ADefault);
end;

function Sub_00891364(var FileName: AnsiString; const Title: AnsiString): Boolean;
var
  Dlg: TSaveDialog;
begin
  Dlg := TSaveDialog.Create(Application);
  try
    Dlg.Options := [ofHideReadOnly, ofNoChangeDir, ofNoReadOnlyReturn];   { $100C }
    if Title <> '' then
      Dlg.Title := Title;
    Dlg.FileName := FileName;
    Result := Dlg.Execute;
    if Result then
      FileName := Dlg.FileName;
  finally
    Dlg.Free;
  end;
end;

function Sub_00891440(var FileName: AnsiString; const Title: AnsiString): Boolean;
var
  Dlg: TOpenDialog;
begin
  Dlg := TOpenDialog.Create(Application);
  try
    Dlg.Options := [ofHideReadOnly, ofNoChangeDir, ofNoReadOnlyReturn];   { $100C }
    if Title <> '' then
      Dlg.Title := Title;
    Dlg.FileName := FileName;
    Result := Dlg.Execute;
    if Result then
      FileName := Dlg.FileName;
  finally
    Dlg.Free;
  end;
end;

procedure Sub_0089151C(var Obj);
var
  Temp: TObject;
begin
  Temp := TObject(Obj);
  Pointer(Obj) := nil;
  Temp.Free;
end;

function Sub_0089152C: TDeviceCapabilities;
var
  DC: HDC;
begin
  DC := GetDC(0);
  try
    Result.Xdpi := GetDeviceCaps(DC, LOGPIXELSX);
    Result.Ydpi := GetDeviceCaps(DC, LOGPIXELSY);
    Result.Depth := GetDeviceCaps(DC, BITSPIXEL);
    Result.NumColors := GetDeviceCaps(DC, NUMCOLORS);
  finally
    ReleaseDC(0, DC);
  end;
end;

function Sub_008915A8: LongInt;
begin
  Result := Sub_0089152C.Depth;
end;

function Sub_008915BC(PixelFormat: TPixelFormat): LongInt;
begin
  case Ord(PixelFormat) and $7F of
    0, 8: Result := Sub_008915A8;                    { pfDevice, pfCustom }
    1: Result := 1;
    2: Result := 4;
    3: Result := 8;
    4: Result := 15;
    5: Result := 16;
    7: Result := 32;
  else
    Result := 24;
  end;
end;

function Sub_00891620(ABitmap: TBitmap; ARow: LongInt): Pointer;
begin
  Result := ABitmap.ScanLine[ARow];
end;

procedure Sub_00891628(Ms: LongWord);
begin
  Windows.Sleep(Ms);
end;

procedure Sub_00891630(var Q: Int64);
begin
  Windows.QueryPerformanceCounter(Q);
end;

function Sub_00891638(var Q: Int64): Boolean;
begin
  Result := Windows.QueryPerformanceFrequency(Q);
end;

function Sub_0089164C: Int64;
begin
  Sub_00891630(Result);
end;

function Sub_00891660(StartTime: Int64): Double;
var
  Counter, Freq: Int64;
begin
  Sub_00891630(Counter);
  if not G008FB280 then
  begin
    Sub_00891638(Freq);
    G009052F4 := 1.0 / Freq;
    G008FB280 := True;
  end;
  Result := (Counter - StartTime) * G009052F4;
end;

function Sub_008916C4: Double;
var
  ST: TSystemTime;
  Ms: LongInt;
begin
  GetLocalTime(ST);
  Ms := ST.wHour * 3600000 + ST.wMinute * 60000 + ST.wSecond * 1000 + ST.wMilliseconds;
  Result := Ms - G00905300;
  if Result - G00905308 = 0 then
  begin
    Result := Result + G00905310;
    G00905310 := 0.1 + G00905310;
  end
  else
  begin
    G00905308 := Result;
    G00905310 := 0.1;
  end;
end;

function Sub_00891784: Int64; assembler; nostackframe;
// PORT: the time-stamp counter has no Pascal equivalent; kept as rdtsc
asm
  rdtsc
{$IFDEF CPUX86_64}
  shl rdx, 32
  or rax, rdx
{$ENDIF}
end;

procedure Sub_008919C4;
begin
  clrScrollBar := Sub_004F20C4(TColor($FF000000), 1);
  clrBackground := Sub_004F20C4(TColor($FF000001), 1);
  clrActiveCaption := Sub_004F20C4(TColor($FF000002), 1);
  clrInactiveCaption := Sub_004F20C4(TColor($FF000003), 1);
  clrMenu := Sub_004F20C4(TColor($FF000004), 1);
  clrWindow := Sub_004F20C4(TColor($FF000005), 1);
  clrWindowFrame := Sub_004F20C4(TColor($FF000006), 1);
  clrMenuText := Sub_004F20C4(TColor($FF000007), 1);
  clrWindowText := Sub_004F20C4(TColor($FF000008), 1);
  clrCaptionText := Sub_004F20C4(TColor($FF000009), 1);
  clrActiveBorder := Sub_004F20C4(TColor($FF00000A), 1);
  clrInactiveBorder := Sub_004F20C4(TColor($FF00000B), 1);
  clrAppWorkSpace := Sub_004F20C4(TColor($FF00000C), 1);
  clrHighlight := Sub_004F20C4(TColor($FF00000D), 1);
  clrHighlightText := Sub_004F20C4(TColor($FF00000E), 1);
  clrBtnFace := Sub_004F20C4(TColor($FF00000F), 1);
  clrBtnShadow := Sub_004F20C4(TColor($FF000010), 1);
  clrGrayText := Sub_004F20C4(TColor($FF000011), 1);
  clrBtnText := Sub_004F20C4(TColor($FF000012), 1);
  clrInactiveCaptionText := Sub_004F20C4(TColor($FF000013), 1);
  clrBtnHighlight := Sub_004F20C4(TColor($FF000014), 1);
  clr3DDkShadow := Sub_004F20C4(TColor($FF000015), 1);
  clr3DLight := Sub_004F20C4(TColor($FF000016), 1);
  clrInfoText := Sub_004F20C4(TColor($FF000017), 1);
  clrInfoBk := Sub_004F20C4(TColor($FF000018), 1);
end;

function Sub_00891CF0(const FileName: AnsiString; var Major, Minor, Release, Build: LongInt): Boolean;
var
  InfoSize: DWORD;
  Info: Pointer;
  Fixed: PVSFixedFileInfo;
  FixedSize: UINT;
  Handle: DWORD;
begin
  Result := False;
  InfoSize := GetFileVersionInfoSizeA(PAnsiChar(FileName), Handle);
  if InfoSize = 0 then
  begin
    Major := 0;
    Minor := 0;
    Release := 0;
    Build := 0;
    Exit;
  end;
  GetMem(Info, InfoSize);
  try
    GetFileVersionInfoA(PAnsiChar(FileName), 0, InfoSize, Info);
    VerQueryValueA(Info, '\', Pointer(Fixed), FixedSize);
    Major := Fixed^.dwFileVersionMS shr 16;
    Minor := Fixed^.dwFileVersionMS and $FFFF;
    Release := Fixed^.dwFileVersionLS shr 16;
    Build := Fixed^.dwFileVersionLS and $FFFF;
    Result := True;
  finally
    FreeMem(Info);                                   { the game passes FixedSize as the size; ignored }
  end;
end;

function Sub_00891E10(const FileName: AnsiString; var Version: AnsiString): Boolean;
var
  Major, Minor, Release, Build: LongInt;
begin
  Result := Sub_00891CF0(FileName, Major, Minor, Release, Build);
  if Result then
    Version := Format('%d.%d.%d.%d', [Major, Minor, Release, Build]);
end;

function Sub_00891EE0: AnsiString;
var
  Parser: TOSWParserEx;
begin
  SetLength(Result, 256);
  Q17SHGetSpecialFolderPath(0, PAnsiChar(Result), 5, False);    { CSIDL_PERSONAL }
  SetLength(Result, StrLen(PAnsiChar(Result)));
  if not Sub_004C3188(Result) then
  begin
    Result := ExtractFilePath(Application.ExeName);
    Delete(Result, Length(Result), 1);
  end;
  if G008FB284 = '' then
  begin
    G008FB284 := 'cossacks';
    Parser := TOSWParserEx.Create;
    if Parser.Sub_008990CC(Sub_0089208C) and (Parser.Sub_0089909C > 0) then
      G008FB284 := Trim(Parser.Sub_008990A4(0).Sub_00896BAC('GameSaveDirectoryPath', ''));
    Parser.Free;
    if G008FB284 = '' then
      G008FB284 := 'cossacks';
  end;
  Result := Result + '\' + G008FB284 + '\';
end;

function Sub_0089208C: AnsiString;
var
  I: Integer;
begin
  if G008FB288 = '' then
  begin
    if Application <> nil then
    begin
      G008FB288 := ExtractFileName(Application.ExeName);
      for I := Length(G008FB288) downto 1 do
      begin
        if G008FB288[I] in ['/', ':', '\'] then
          Exit;                                      // PORT: as in the game: leaves without the '.ini' and the result
        if G008FB288[I] = '.' then
        begin
          Delete(G008FB288, I, Length(G008FB288));
          Break;
        end;
      end;
      G008FB288 := G008FB288 + '.ini';
    end
    else
      G008FB288 := 'cossacks.ini';
  end;
  Result := G008FB288;
end;

function PortSecondCopyAllowed: Boolean;
var
  I: Integer;
  Parser: TOSWParserEx;
begin
  for I := 1 to ParamCount do
    if SameText(ParamStr(I), '-secondcopy') then
      Exit(True);
  Result := False;
  Parser := TOSWParserEx.Create;
  try
    if Parser.Sub_008990CC(Sub_0089208C) and (Parser.Sub_0089909C > 0) then
      Result := Parser.Sub_008990A4(0).Sub_008967B4('AllowSecondCopy', False);
  finally
    Parser.Free;
  end;
end;

function Sub_008921B4: LongWord;
var
  P: ^TQ17ProcessMemoryCounters;
begin
  GetMem(P, SizeOf(TQ17ProcessMemoryCounters));     { $28 on 32-bit }
  P^.cb := SizeOf(TQ17ProcessMemoryCounters);
  if Q17GetProcessMemoryInfo(GetCurrentProcess, P, SizeOf(TQ17ProcessMemoryCounters)) then
    Result := LongWord(P^.WorkingSetSize)
  else
    Result := 0;
  FreeMem(P);
end;

initialization
  G00905300 := Sub_008916C4;

end.
