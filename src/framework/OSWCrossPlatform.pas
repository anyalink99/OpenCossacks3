unit OSWCrossPlatform;

interface

uses Graphics{$IFNDEF FPC}, Consts{$ENDIF}, Classes, Types, SysUtils;

type
  TOSWPoint = TPoint;
  POSWPoint = ^TOSWPoint;
  TOSWRect = TRect;
  POSWRect = ^TOSWRect;
  TGraphicsBitmap = TBitmap;
  TGraphicClass = class of TGraphic;
  TOSWTextLayout = (tlTop, tlCenter, tlBottom); // @size $01
  TPlatformInfo = record // @size $24
    MajorVersion: Cardinal; // @offset $00
    MinorVersion: Cardinal; // @offset $04
    BuildNumber: Cardinal; // @offset $08
    Release: AnsiString; // @offset $0C
    PlatformID: Cardinal; // @offset $10
    Distribution: AnsiString; // @offset $14
    CodeName: AnsiString; // @offset $18
    Description: AnsiString; // @offset $1C
    Unknown20: AnsiString; // @offset $20
  end;
  TPlatformVersion = (pvUnknown, pvWin95, pvWin98, pvWinME, pvWinNT3, pvWinNT4, pvWin2000, pvWinXP,
    pvWin2003, pvWinVista, pvWinSeven, pvWin2008, pvWinNew, pvLinuxArc, pvLinuxDebian, pvLinuxopenSUSE,
    pvLinuxFedora, pvLinuxGentoo, pvLinuxMandriva, pvLinuxRedHat, pvLinuxTurboLinux, pvLinuxUbuntu,
    pvLinuxXandros, pvLinuxOracle, pvAppleMacOSX); // @size $01
  TOSWComponent = class(TComponent);
  PPoint = ^TPoint;
  PRect = ^TRect;
  TProjectTargetNameFunc = function: AnsiString;
  THalfFloat = type Word;
  PHalfFloat = ^THalfFloat;
  {$IFDEF LINUX}
  _sysInfo = record
    uptime: LongInt;
    loads: array[0..2] of Cardinal;
    totalram, freeram, sharedram, bufferram: Cardinal;
    totalswap, freeswap: Cardinal;
    procs: Word;
    totalhigh, freehigh, mem_unit: Cardinal;
    _f: array[0..9] of Char;
  end;
  psysInfo = ^_sysInfo;
  p_sysInfo = ^_sysInfo;
  {$ENDIF}
{$IFDEF LINUX}
function GetPlatformInfo: TPlatformInfo;
function GetPlatformVersion: TPlatformVersion;
function GetPlatformVersionStr: AnsiString;
function IsDirectoryWriteable(const Directory: AnsiString): Boolean;
function ProcessMemory: Integer;
procedure ProcExecute(Executable, Parameters: AnsiString; Delay: Cardinal);
{$ENDIF}
procedure ShowHTMLURL(URL: AnsiString); // @unbound
function OSWOKMessageBox(const Text, Caption: AnsiString): Integer; // @addr $891280
function RGB(R, G, B: Byte): TColor; overload; // @addr $8912AC
function RGB(R, G, B: Single): TColor; overload; // @addr $8912CC @identity RGBFloats
function ColorToRGB(Color: TColor): TColor; // @addr $891314
function GetRValue(Color: Cardinal): Byte; // @addr $891324
function GetGValue(Color: Cardinal): Byte; // @addr $891328
function GetBValue(Color: Cardinal): Byte; // @addr $89132C
function GetAValue(Color: Cardinal): Byte; // @addr $891330
procedure InformationDlg(const Text: AnsiString); // @addr $891338
function InputDlg(const Caption, Prompt, Default: AnsiString): AnsiString; // @addr $891340
function SaveDialog(var FileName: AnsiString; const DialogTitle: AnsiString): Boolean; // @addr $891364
function OpenDialog(var FileName: AnsiString; const DialogTitle: AnsiString): Boolean; // @addr $891440
procedure FreeAndNil(var Value); // @addr $89151C
function GetCurrentColorDepth: Integer; // @addr $8915A8
function PixelFormatToColorBits(PixelFormat: TPixelFormat): Integer; // @addr $8915BC
function BitmapScanline(Bitmap: TGraphicsBitmap; Index: Integer): Pointer; // @addr $891620
procedure Sleep(Milliseconds: Cardinal); // @addr $891628
procedure QueryPerformanceCounter(out Counter: Int64); // @addr $891630
function QueryPerformanceFrequency(out Frequency: Int64): Boolean; // @addr $891638
function StartPrecisionTimer: Int64; // @addr $89164C
function StopPrecisionTimer(const StartTime: Int64): Double; // @addr $891660
procedure InitWinColors; // @addr $8919C4
function RDTSC: Int64; // @addr $891784
function OSWTime: Double; // @addr $8916C4
function OSWGetFileVersion(FileName: AnsiString; var Major, Minor, Build, Revision: Integer): Boolean; overload; // @addr $891CF0
function OSWGetFileVersion(FileName: AnsiString; var Version: AnsiString): Boolean; overload; // @addr $891E10 @identity OSWGetFileVersionText
function OSWGetAppSaveDirectoryPath: AnsiString; // @addr $891EE0
function OSWGetAppIniFileName: AnsiString; // @addr $89208C
function QuestionDlg(const Text: AnsiString): Boolean; // @unbound
function SavePictureDialog(var FileName: AnsiString; const DialogTitle: AnsiString): Boolean; // @unbound
function GetDeviceLogicalPixelsX(Device: {$IFDEF CPUX86_64}PtrUInt{$ELSE}Cardinal{$ENDIF}): Integer; // @unbound
function OSWPoint(const X, Y: Integer): TPoint; // @unbound
function OSWRect(const Left, Top, Right, Bottom: Integer): TRect; // @unbound
procedure InflateOSWRect(var R: TRect; DX, DY: Integer); // @unbound
procedure IntersectOSWRect(var R: TRect; const Other: TRect); // @unbound
function PtInRect(const R: TRect; const P: TPoint): Boolean; // @unbound
function RGBA(R, G, B, A: Byte): TColor; overload; // @unbound
function RGBA(R, G, B, A: Single): TColor; overload; // @unbound
function ColorToRGBA(Color: TColor): TColor; // @unbound
function IsSubComponent(Component: TComponent): Boolean; // @unbound
procedure MakeSubComponent(Component: TComponent; SubComponent: Boolean); // @unbound
function AnsiStartsText(const Prefix, Text: AnsiString): Boolean; // @unbound
function OSWGetTickCount: Int64; // @unbound
function PrecisionTimerLap(const StartTime: Int64): Double; // @unbound
function ApplicationTerminated: Boolean; // @unbound
procedure RaiseLastOSError; // @unbound
procedure FixPathDelimiter(var Path: AnsiString); // @unbound
function CharInSet(C: Char; const Values: TSysCharSet): Boolean; overload; // @unbound
function CharInSet(C: WideChar; const Values: TSysCharSet): Boolean; overload; // @unbound
function GetDecimalSeparator: Char; // @unbound
procedure SetDecimalSeparator(Value: Char); // @unbound
function GetValueFromStringsIndex(Strings: TStrings; Index: Integer): AnsiString; // @unbound
function CardinalToStringFormatted(Value: Cardinal): AnsiString; // @unbound
function Int64ToStringFormatted(Value: Int64): AnsiString; // @unbound
function CardinalToKStringFormatted(Value: Cardinal): AnsiString; // @unbound
function Int64ToKStringFormatted(Value: Int64): AnsiString; // @unbound
function OpenPictureDialog(var FileName: AnsiString; const DialogTitle: AnsiString): Boolean; // @unbound
function RelativePath(const Path: AnsiString): AnsiString; // @unbound
function FloatToHalf(Value: Single): THalfFloat; // @unbound
function HalfToFloat(Value: THalfFloat): Single; // @unbound
function GetShortName(FileName: AnsiString): AnsiString; // @unbound
function GetLongName(FileName: AnsiString): AnsiString; // @unbound
procedure OSWLoadBitmapFromInstance(Instance: {$IFDEF CPUX86_64}PtrUInt{$ELSE}Integer{$ENDIF}; Bitmap: TGraphicsBitmap; Name: AnsiString); // @unbound
procedure SetExeDirectory; // @unbound
function OSWGetAppExeFileName: AnsiString; // @unbound
function CharToWideChar(C: Char): WideChar; // @unbound
function IsValidObject(Value: Pointer): Boolean; // @unbound
function MemoryUsed: Cardinal; // @addr $8921B4

var
  OSWAllFilter: AnsiString = {$IFDEF FPC}'All'{$ELSE}Consts.sAllFilter{$ENDIF}; // @addr $8FB27C
  IsDesignTime: Boolean = False; // @unbound
  vProjectTargetName: TProjectTargetNameFunc; // @unbound

function DeleteDirectory(Path: AnsiString): Boolean; // @addr $8911AC

implementation

{$IFDEF LINUX}
uses Dialogs, ExtDlgs, StrUtils, Controls, Forms, OSWTexture, OSWApplicationFileIO, OSWSerializer, Unix, BaseUnix, XLib, Process, LazFileUtils, FileUtil, LazUTF8;
{$ELSE}
uses Dialogs, ExtDlgs, StrUtils, Controls, OSWTexture, Windows, PsAPI, Forms, ShlObj, OSWApplicationFileIO, OSWSerializer, OSWProduct, ShellAPI;
{$ENDIF}

// @unit-initialization $892270
// @unit-finalization $8921F8

var
  PrecisionTimerInitialized: Boolean = False; // @addr $8FB280
  PrecisionTimerScale: Double; // @addr $9052F4
  LastProjectTargetName: AnsiString; // @addr $9052FC
  {$IFDEF LINUX}
  ProgramStartSecond: Int64;
  {$ENDIF}
  TimeBase: Double; // @addr $905300
  {$IFNDEF LINUX}
  LastTime: Double; // @addr $905308
  RepeatTimeIncrement: Double; // @addr $905310
  {$ENDIF}
  SaveFolderName: AnsiString = ''; // @addr $8FB284
  IniFileName: AnsiString = ''; // @addr $8FB288
  AppExeFileName: AnsiString = ''; // @addr $8FB28C

function GetShortName(FileName: AnsiString): AnsiString;
var
  UnusedPath: array[0..3] of Char;
begin
  Result := {$IFDEF LINUX}FileUtil.ExtractShortPathNameUTF8{$ELSE}ExtractShortPathName{$ENDIF}(FileName);
end;

function __GetLongName(FileName: AnsiString; var Failed: Boolean): AnsiString;
var
  Search: TSearchRec;
  N: Integer;
  TrailingDelimiter: Boolean;
begin
  Failed := False;
  Result := FileName;
  N := Length(FileName);
  if N = 0 then Exit;
  TrailingDelimiter := False;
  if FileName[N] = PathDelim then
  begin
    TrailingDelimiter := True;
    SetLength(FileName, N - 1);
    Dec(N);
  end;
  if N - Length(ExtractFileDrive(FileName)) <= 0 then Exit;
  if OSWFindFirst(FileName, faAnyFile, Search) = 0 then
  begin
    Result := ExtractFilePath(FileName) + Search.Name;
    if TrailingDelimiter then Result := Result + PathDelim;
  end
  else
    Failed := True;
  OSWFindClose(Search);
end;

function GetLongName(FileName: AnsiString): AnsiString;
var
  Prefix: AnsiString;
  Delimiter: Integer;
  Failed: Boolean;
begin
  Result := FileName;
  Prefix := '';
  Delimiter := Pos(PathDelim, FileName);
  while Delimiter > 0 do
  begin
    Prefix := __GetLongName(Prefix + Copy(FileName, 1, Delimiter), Failed);
    Delete(FileName, 1, Delimiter);
    Delimiter := Pos(PathDelim, FileName);
    if Failed then Exit;
  end;
  if FileName <> '' then
  begin
    Prefix := __GetLongName(Prefix + FileName, Failed);
    if Failed then Exit;
  end;
  Result := Prefix;
end;

{ @routine $8911AC DeleteDirectory }
function DeleteDirectory(Path: AnsiString): Boolean;
{$IFDEF LINUX}
begin
  Result := LazFileUtils.RemoveDirUTF8(Path);
{$ELSE}
var
  Operation: TSHFileOpStruct;
begin
  try
    FillChar(Operation, SizeOf(Operation), 0);
    Operation.wFunc := FO_DELETE;
    Operation.pFrom := PChar(ExcludeTrailingPathDelimiter(Path) + #0);
    Operation.fFlags := FOF_SILENT or FOF_NOCONFIRMATION or FOF_NOERRORUI;
    Result := SHFileOperation(Operation) = 0;
  except
    Result := False;
  end;
{$ENDIF}
end;
{ @end $8911AC }

function IsSubComponent(Component: TComponent): Boolean;
begin
  Result := csSubComponent in Component.ComponentStyle;
end;

procedure MakeSubComponent(Component: TComponent; SubComponent: Boolean);
begin
  Component.SetSubComponent(SubComponent);
end;

function AnsiStartsText(const Prefix, Text: AnsiString): Boolean;
begin
  Result := StrUtils.AnsiStartsText(Prefix, Text);
end;

procedure OSWLoadBitmapFromInstance(Instance: {$IFDEF CPUX86_64}PtrUInt{$ELSE}Integer{$ENDIF}; Bitmap: TGraphicsBitmap; Name: AnsiString);
begin
  {$IFDEF LINUX}
  Bitmap.LoadFromResourceName(Instance, PChar(Name));
  {$ELSE}
  Bitmap.Handle := LoadBitmap(Instance, PChar(Name));
  {$ENDIF}
end;

{ @routine $891280 OSWOKMessageBox }
function OSWOKMessageBox(const Text, Caption: AnsiString): Integer;
begin
  Result := Application.MessageBox(PChar(Text), PChar(Caption), 0);
end;
{ @end $891280 }

function OSWGetTickCount: Int64;
begin
  QueryPerformanceCounter(Result);
end;

procedure ShowHTMLURL(URL: AnsiString);
begin
  {$IFDEF LINUX}
  ExecuteProcess('/usr/bin/env', ['xdg-open', URL]);
  {$ELSE}
  ShellExecute(0, 'open', PChar(URL), nil, nil, SW_SHOW);
  {$ENDIF}
end;

{$IFDEF LINUX}
procedure ProcExecute(Executable, Parameters: AnsiString; Delay: Cardinal);
var
  I: Integer;
  Child: TProcess;
begin
  Child := TProcess.Create(nil);
  try
    Child.InheritHandles := False;
    Child.Options := [];
    Child.ShowWindow := swoShow;
    for I := 1 to GetEnvironmentVariableCount do
      Child.Environment.Add(GetEnvironmentString(I));
    Child.Executable := Executable;
    Child.Parameters.Text := Parameters;
    Child.Execute;
    if Delay > 0 then Sleep(Delay);
  finally
    Child.Free;
  end;
end;
{$ENDIF}

function OSWPoint(const X, Y: Integer): TPoint;
begin
  Result.X := X;
  Result.Y := Y;
end;

{ @routine $8912AC RGB }
function RGB(R, G, B: Byte): TColor;
begin
  Result := (((Integer(B) * 65536) or (Integer(G) * 256)) or Integer(R));
end;
{ @end $8912AC }

{ @routine $8912CC RGBFloats }
function RGB(R, G, B: Single): TColor; // @identity RGBFloats
begin
  Result := (Round(B * 255) shl 16) or
    (Round(G * 255) shl 8) or Round(R * 255);
end;
{ @end $8912CC }

function RGBA(R, G, B, A: Byte): TColor;
begin
  Result := (Cardinal(A) shl 24) or (Cardinal(B) shl 16) or (Cardinal(G) shl 8) or R;
end;

function RGBA(R, G, B, A: Single): TColor;
begin
  Result := (Round(A * 255) shl 24) or (Round(B * 255) shl 16) or
    (Round(G * 255) shl 8) or Round(R * 255);
end;

{ @routine $891314 ColorToRGB }
function ColorToRGB(Color: TColor): TColor;
begin
  {$IFDEF LINUX}
  Result := Graphics.ColorToRGB(Color);
  {$ELSE}
  if Color < 0 then
    Result := GetSysColor(Color and $FF)
  else
    Result := Color;
  {$ENDIF}
end;
{ @end $891314 }

function ColorToRGBA(Color: TColor): TColor;
begin
  Result := Color;
end;

{ @routine $891324 GetRValue }
function GetRValue(Color: Cardinal): Byte;
begin
  Result := Byte(Color);
end;
{ @end $891324 }

{ @routine $891328 GetGValue }
function GetGValue(Color: Cardinal): Byte;
begin
  Result := Byte(Color shr 8);
end;
{ @end $891328 }

{ @routine $89132C GetBValue }
function GetBValue(Color: Cardinal): Byte;
begin
  Result := Byte(Color shr 16);
end;
{ @end $89132C }

{ @routine $891330 GetAValue }
function GetAValue(Color: Cardinal): Byte;
begin
  Result := (Color shr 24) and $FF;
end;
{ @end $891330 }

function OSWRect(const Left, Top, Right, Bottom: Integer): TRect;
begin
  Result.Left := Left;
  Result.Top := Top;
  Result.Right := Right;
  Result.Bottom := Bottom;
end;

procedure InflateOSWRect(var R: TRect; DX, DY: Integer);
begin
  R.Left := R.Left - DX;
  R.Right := R.Right + DX;
  if R.Right < R.Left then R.Right := R.Left;
  R.Top := R.Top - DY;
  R.Bottom := R.Bottom + DY;
  if R.Bottom < R.Top then R.Bottom := R.Top;
end;

procedure IntersectOSWRect(var R: TRect; const Other: TRect);
var
  Empty: Integer;
begin
  if (R.Left > Other.Right) or (R.Right < Other.Left) or
     (R.Top > Other.Bottom) or (R.Bottom < Other.Top) then
  begin
    Empty := 0;
    R.Left := Empty;
    R.Right := Empty;
    R.Top := Empty;
    R.Bottom := Empty;
  end
  else
  begin
    if R.Left < Other.Left then R.Left := Other.Left;
    if R.Right > Other.Right then R.Right := Other.Right;
    if R.Top < Other.Top then R.Top := Other.Top;
    if R.Bottom > Other.Bottom then R.Bottom := Other.Bottom;
  end;
end;

{ @routine $891338 InformationDlg }
procedure InformationDlg(const Text: AnsiString);
begin
  ShowMessage(Text);
end;
{ @end $891338 }

function QuestionDlg(const Text: AnsiString): Boolean;
begin
  Result := MessageDlg(Text, mtConfirmation, [mbYes, mbNo], 0) = mrYes;
end;

{ @routine $891340 InputDlg }
function InputDlg(const Caption, Prompt, Default: AnsiString): AnsiString;
begin
  Result := InputBox(Caption, Prompt, Default);
end;
{ @end $891340 }

{ @routine $891364 SaveDialog }
function SaveDialog(var FileName: AnsiString; const DialogTitle: AnsiString): Boolean;
var
  Dialog: TSaveDialog;
begin
  Dialog := TSaveDialog.Create(Application);
  try
    Dialog.Options := [ofHideReadOnly, ofNoChangeDir, ofNoReadOnlyReturn];
    if DialogTitle <> '' then Dialog.Title := DialogTitle;
    Dialog.FileName := FileName;
    Result := Dialog.Execute;
    if Result then FileName := Dialog.FileName;
  finally
    Dialog.Free;
  end;
end;
{ @end $891364 }

{ @routine $891440 OpenDialog }
function OpenDialog(var FileName: AnsiString; const DialogTitle: AnsiString): Boolean;
var
  Dialog: TOpenDialog;
begin
  Dialog := TOpenDialog.Create(Application);
  try
    Dialog.Options := [ofHideReadOnly, ofNoChangeDir, ofNoReadOnlyReturn];
    if DialogTitle <> '' then Dialog.Title := DialogTitle;
    Dialog.FileName := FileName;
    Result := Dialog.Execute;
    if Result then FileName := Dialog.FileName;
  finally
    Dialog.Free;
  end;
end;
{ @end $891440 }

function SavePictureDialog(var FileName: AnsiString; const DialogTitle: AnsiString): Boolean;
var
  Dialog: TSavePictureDialog;
begin
  Dialog := TSavePictureDialog.Create(Application);
  try
    Dialog.Options := [ofHideReadOnly, ofNoChangeDir, ofNoReadOnlyReturn];
    if DialogTitle <> '' then Dialog.Title := DialogTitle;
    Dialog.FileName := FileName;
    Result := Dialog.Execute;
    if Result then FileName := Dialog.FileName;
  finally
    Dialog.Free;
  end;
end;

function OpenPictureDialog(var FileName: AnsiString; const DialogTitle: AnsiString): Boolean;
var
  Dialog: TOpenPictureDialog;
begin
  Dialog := TOpenPictureDialog.Create(Application);
  try
    Dialog.Options := [ofHideReadOnly, ofNoChangeDir, ofNoReadOnlyReturn];
    if DialogTitle <> '' then Dialog.Title := DialogTitle;
    Dialog.FileName := FileName;
    Result := Dialog.Execute;
    if Result then FileName := Dialog.FileName;
  finally
    Dialog.Free;
  end;
end;

function ApplicationTerminated: Boolean;
begin
  Result := Application.Terminated;
end;

procedure RaiseLastOSError;
begin
  SysUtils.RaiseLastOSError;
end;

{ @routine $89151C FreeAndNil }
procedure FreeAndNil(var Value);
var
  Instance: TObject;
begin
  Instance := TObject(Value);
  TObject(Value) := nil;
  Instance.Free;
end;
{ @end $89151C }

type
  TDeviceCapabilities = record // @size $10
    DpiX: Integer; // @offset $00
    DpiY: Integer; // @offset $04
    BitsPerPixel: Integer; // @offset $08
    ColorCount: Integer; // @offset $0C
  end;

{ @routine $89152C GetDeviceCapabilities }
function GetDeviceCapabilities: TDeviceCapabilities; // @addr $89152C @ida "void __usercall $name(TDeviceCapabilities *Result@<eax>);"
{$IFDEF LINUX}
var
  Display: PDisplay;
begin
  Display := XOpenDisplay(nil);
  Result.BitsPerPixel := DefaultDepth(Display, DefaultScreen(Display));
  XCloseDisplay(Display);
  Result.DpiX := 96;
  Result.DpiY := 96;
  Result.ColorCount := 1;
{$ELSE}
var
  DC: HDC;
begin
  DC := GetDC(0);
  try
    Result.DpiX := GetDeviceCaps(DC, LOGPIXELSX);
    Result.DpiY := GetDeviceCaps(DC, LOGPIXELSY);
    Result.BitsPerPixel := GetDeviceCaps(DC, BITSPIXEL);
    Result.ColorCount := GetDeviceCaps(DC, NUMCOLORS);
  finally
    ReleaseDC(0, DC);
  end;
{$ENDIF}
end;
{ @end $89152C }

function GetDeviceLogicalPixelsX(Device: {$IFDEF CPUX86_64}PtrUInt{$ELSE}Cardinal{$ENDIF}): Integer;
begin
  Result := GetDeviceCapabilities.DpiX;
end;

{ @routine $8915A8 GetCurrentColorDepth }
function GetCurrentColorDepth: Integer;
begin
  Result := GetDeviceCapabilities.BitsPerPixel;
end;
{ @end $8915A8 }

{ @routine $8915BC PixelFormatToColorBits }
function PixelFormatToColorBits(PixelFormat: TPixelFormat): Integer;
begin
  case PixelFormat of
    {$IFNDEF LINUX}pfDevice, {$ENDIF}pfCustom: Result := GetCurrentColorDepth;
    pf1bit: Result := 1;
    {$IFNDEF LINUX}
    pf4bit: Result := 4;
    pf15bit: Result := 15;
    {$ENDIF}
    pf8bit: Result := 8;
    pf16bit: Result := 16;
    pf32bit: Result := 32;
  else
    Result := 24;
  end;
end;
{ @end $8915BC }

{ @routine $891620 BitmapScanline }
function BitmapScanline(Bitmap: TGraphicsBitmap; Index: Integer): Pointer;
begin
  {$IFDEF LINUX}Result := nil;{$ELSE}Result := Bitmap.ScanLine[Index];{$ENDIF}
end;
{ @end $891620 }

{ @routine $891628 Sleep }
procedure Sleep(Milliseconds: Cardinal);
begin
  {$IFDEF LINUX}SysUtils{$ELSE}Windows{$ENDIF}.Sleep(Milliseconds);
end;
{ @end $891628 }

procedure FixPathDelimiter(var Path: AnsiString);
var
  I: Integer;
begin
  for I := Length(Path) downto 1 do
    if (Path[I] = '/') or (Path[I] = '\') then Path[I] := PathDelim;
end;

function RelativePath(const Path: AnsiString): AnsiString;
var
  Directory: {$IFDEF LINUX}UTF8String{$ELSE}AnsiString{$ENDIF};
begin
  Result := Path;
  if IsDesignTime then
  begin
    if not Assigned(vProjectTargetName) then Exit;
    Directory := vProjectTargetName();
    if Length(Directory) = 0 then
      Directory := LastProjectTargetName
    else
      LastProjectTargetName := Directory;
    Directory := IncludeTrailingPathDelimiter(ExtractFilePath(Directory));
  end
  else
  begin
    Directory := ExtractFilePath({$IFDEF LINUX}FileUtil.ParamStrUTF8{$ELSE}ParamStr{$ENDIF}(0));
    Directory := IncludeTrailingPathDelimiter(Directory);
  end;
  if Pos(Directory, Path) = 1 then
    Delete(Result, 1, Length(Directory));
end;

{$IFDEF LINUX}
procedure Init_vProgStartSecond;
var
  TV: TTimeVal;
begin
  fpGetTimeOfDay(@TV, nil);
  ProgramStartSecond := TV.tv_sec;
end;
{$ENDIF}

{ @routine $891630 QueryPerformanceCounter }
procedure QueryPerformanceCounter(out Counter: Int64);
{$IFDEF LINUX}
var
  TV: TTimeVal;
begin
  fpGetTimeOfDay(@TV, nil);
  Counter := TV.tv_sec - ProgramStartSecond;
  Counter := Counter * 1000000;
  Counter := Counter + TV.tv_usec;
{$ELSE}
begin
  Windows.QueryPerformanceCounter(Counter);
{$ENDIF}
end;
{ @end $891630 }

{ @routine $891638 QueryPerformanceFrequency }
function QueryPerformanceFrequency(out Frequency: Int64): Boolean;
begin
  {$IFDEF LINUX}
  Frequency := 1000000;
  Result := True;
  {$ELSE}
  Result := Windows.QueryPerformanceFrequency(Frequency);
  {$ENDIF}
end;
{ @end $891638 }

{ @routine $89164C StartPrecisionTimer }
function StartPrecisionTimer: Int64;
begin
  QueryPerformanceCounter(Result);
end;
{ @end $89164C }

function PrecisionTimerLap(const StartTime: Int64): Double;
begin
  Result := StopPrecisionTimer(StartTime);
end;

{ @routine $891660 StopPrecisionTimer }
function StopPrecisionTimer(const StartTime: Int64): Double;
var
  Counter, Frequency: Int64;
begin
  QueryPerformanceCounter(Counter);
  if not PrecisionTimerInitialized then
  begin
    QueryPerformanceFrequency(Frequency);
    PrecisionTimerScale := 1 / Frequency;
    PrecisionTimerInitialized := True;
  end;
  Result := (Counter - StartTime) * PrecisionTimerScale;
end;
{ @end $891660 }

{ @routine $8916C4 OSWTime }
function OSWTime: Double;
{$IFDEF LINUX}
var
  TV: TTimeVal;
begin
  fpGetTimeOfDay(@TV, nil);
  Result := TV.tv_sec - TimeBase;
  Result := Result * 1000000;
  Result := Result + TV.tv_usec;
{$ELSE}
var
  LocalTime: TSystemTime;
begin
  GetLocalTime(LocalTime);
  Result := ((LocalTime.wHour * 3600000 + LocalTime.wMinute * 60000) +
    LocalTime.wSecond * 1000 + LocalTime.wMilliseconds) - TimeBase;
  if Result - LastTime = 0 then
  begin
    Result := Result + RepeatTimeIncrement;
    RepeatTimeIncrement := 0.1 + RepeatTimeIncrement;
  end
  else
  begin
    LastTime := Result;
    RepeatTimeIncrement := 0.1;
  end;
{$ENDIF}
end;
{ @end $8916C4 }

{ @routine $891784 RDTSC }
function RDTSC: Int64;
{$IFDEF CPUX86_64}
begin
  QueryPerformanceCounter(Result);
end;
{$ELSE}
asm
  RDTSC
end;
{$ENDIF}
{ @end $891784 }

function CharInSet(C: Char; const Values: TSysCharSet): Boolean;
begin
  Result := C in Values;
end;

function CharInSet(C: WideChar; const Values: TSysCharSet): Boolean;
begin
  Result := (Ord(C) < 256) and (Char(C) in Values);
end;

procedure SetExeDirectory;
var
  Directory: {$IFDEF LINUX}UTF8String{$ELSE}AnsiString{$ENDIF};
begin
  if IsDesignTime then
  begin
    if not Assigned(vProjectTargetName) then Exit;
    Directory := vProjectTargetName();
    if Length(Directory) = 0 then
      Directory := LastProjectTargetName
    else
      LastProjectTargetName := Directory;
    Directory := IncludeTrailingPathDelimiter(ExtractFilePath(Directory));
    {$IFDEF LINUX}FileUtil.SetCurrentDirUTF8{$ELSE}SetCurrentDir{$ENDIF}(Directory);
  end
  else
  begin
    Directory := ExtractFilePath({$IFDEF LINUX}FileUtil.ParamStrUTF8{$ELSE}ParamStr{$ENDIF}(0));
    Directory := IncludeTrailingPathDelimiter(Directory);
    {$IFDEF LINUX}FileUtil.SetCurrentDirUTF8{$ELSE}SetCurrentDir{$ENDIF}(Directory);
  end;
end;

function GetDecimalSeparator: Char;
begin
  Result := DecimalSeparator;
end;

procedure SetDecimalSeparator(Value: Char);
begin
  DecimalSeparator := Value;
end;

function HalfToFloat(Value: THalfFloat): Single;
var
  SignBit, Exponent, Mantissa, Bits: Integer;
begin
  SignBit := Value shr 15;
  Exponent := (Value and $7C00) shr 10;
  Mantissa := Value and $03FF;
  if (Exponent > 0) and (Exponent < 31) then begin
    Exponent := Exponent + 112;
    Mantissa := Mantissa shl 13;
    Bits := (SignBit shl 31) or (Exponent shl 23) or Mantissa;
  end else if (Exponent = 0) and (Mantissa = 0) then
    Bits := SignBit shl 31
  else if (Exponent = 0) and (Mantissa <> 0) then begin
    while (Mantissa and $0400) = 0 do begin
      Mantissa := Mantissa shl 1;
      Dec(Exponent);
    end;
    Inc(Exponent);
    Mantissa := Mantissa and not $0400;
    Exponent := Exponent + 112;
    Mantissa := Mantissa shl 13;
    Bits := (SignBit shl 31) or (Exponent shl 23) or Mantissa;
  end else if (Exponent = 31) and (Mantissa = 0) then
    Bits := (SignBit shl 31) or $7F800000
  else
    Bits := (SignBit shl 31) or $7F800000 or (Mantissa shl 13);
  Result := PSingle(@Bits)^;
end;

function FloatToHalf(Value: Single): THalfFloat;
var
  Bits, SignBit, Exponent, Mantissa: Integer;
begin
  Bits := PInteger(@Value)^;
  SignBit := Bits shr 31;
  Exponent := ((Bits and $7F800000) shr 23) - 127 + 15;
  Mantissa := Bits and $007FFFFF;
  if (Exponent > 0) and (Exponent < 30) then
    Result := (SignBit shl 15) or (Exponent shl 10) or ((Mantissa + $1000) shr 13)
  else if Bits = 0 then
    Result := 0
  else if Exponent <= 0 then begin
    if Exponent < -10 then
      Result := 0
    else begin
      Mantissa := (Mantissa or $00800000) shr (1 - Exponent);
      if (Mantissa and $1000) > 0 then Mantissa := Mantissa + $2000;
      Result := (SignBit shl 15) or (Mantissa shr 13);
    end;
  end else if Exponent = 143 then begin
    if Mantissa = 0 then
      Result := (SignBit shl 15) or $7C00
    else
      Result := (SignBit shl 15) or $7C00 or (Mantissa shr 13);
  end else begin
    if (Mantissa and $1000) > 0 then begin
      Mantissa := Mantissa + $2000;
      if (Mantissa and $00800000) > 0 then begin
        Mantissa := 0;
        Exponent := Exponent + 1;
      end;
    end;
    if Exponent > 30 then
      Result := (SignBit shl 15) or $7C00
    else
      Result := (SignBit shl 15) or (Exponent shl 10) or (Mantissa shr 13);
  end;
end;

function GetValueFromStringsIndex(Strings: TStrings; Index: Integer): AnsiString;
begin
  Result := Strings.ValueFromIndex[Index];
end;

{$IFDEF LINUX}
function GetPlatformInfo: TPlatformInfo;
const
  ReleaseFile = '/etc/lsb-release';
var
  Lines: TStringList;
  Version: AnsiString;
begin
  if not FileExists(ReleaseFile) then Exit;
  Lines := TStringList.Create;
  try
    Lines.LoadFromFile(ReleaseFile);
    Result.Distribution := Lines.Values['DISTRIB_ID'];
    Result.Release := Lines.Values['DISTRIB_RELEASE'];
    Result.CodeName := Lines.Values['DISTRIB_CODENAME'];
    Result.Description := Lines.Values['DISTRIB_DESCRIPTION'];
  finally
    Lines.Free;
  end;
  Version := Result.Release;
  if Version = '' then Exit;
  Result.MajorVersion := StrToInt(UTF8Copy(Version, 1, UTF8Pos('.', Version) - 1));
  UTF8Delete(Version, 1, UTF8Pos('.', Version));
  if UTF8Pos('.', Version) = 0 then
  begin
    Result.MinorVersion := StrToInt(UTF8Copy(Version, 1, UTF8Length(Version)));
    Result.BuildNumber := 0;
  end
  else
  begin
    Result.MinorVersion := StrToInt(UTF8Copy(Version, 1, UTF8Pos('.', Version) - 1));
    UTF8Delete(Version, 1, UTF8Pos('.', Version));
    Result.BuildNumber := StrToInt(UTF8Copy(Version, 1, UTF8Length(Version)));
  end;
end;

function GetPlatformVersion: TPlatformVersion;
const
  Identifiers: array[TPlatformVersion] of AnsiString = (
    '', '', '', '', '', '', '', '', '', '', '', '', '',
    'Arc', 'Debian', 'openSUSE', 'Fedora', 'Gentoo', 'Mandriva', 'RedHat',
    'TurboLinux', 'Ubuntu', 'Xandros', 'Oracle', 'Mac OS X');
var
  Index: Integer;
begin
  Result := pvUnknown;
  with GetPlatformInfo do
    if Release <> '' then
      for Index := Ord(pvLinuxArc) to Ord(pvAppleMacOSX) do
        if Distribution = Identifiers[TPlatformVersion(Index)] then
          Result := TPlatformVersion(Index);
end;
{$ENDIF}

var
  PlatformVersionNames: array[TPlatformVersion] of AnsiString = (
    'Unknown', 'Windows 95', 'Windows 98', 'Windows ME', 'Windows NT 3',
    'Windows NT 4', 'Windows 2000', 'Windows XP', 'Windows 2003', 'Windows Vista',
    'Windows Seven', 'Windows 2008', 'Windows New', 'Linux Arc', 'Linux Debian',
    'Linux openSUSE', 'Linux Fedora', 'Linux Gentoo', 'Linux Mandriva', 'Linux RedHat',
    'Linux TurboLinux', 'Linux Ubuntu', 'Linux Xandros', 'Linux Oracle', 'Apple MacOSX'); // @addr $8FB290

{$IFDEF LINUX}
function GetPlatformVersionStr: AnsiString;
begin
  Result := PlatformVersionNames[GetPlatformVersion];
end;

function IsDirectoryWriteable(const Directory: AnsiString): Boolean;
var
  FileName: AnsiString;
begin
  FileName := IncludeTrailingPathDelimiter(Directory) + 'chk.tmp';
  // The original reports true when the probe file is missing or inaccessible.
  Result := fpAccess(PChar(FileName), W_OK) <> 0;
end;
{$ENDIF}

function CharToWideChar(C: Char): WideChar;
{$IFDEF LINUX}
var
  UTF8: RawByteString;
  UTF16: UnicodeString;
begin
  UTF8 := UTF8Encode(AnsiString(C));
  UTF16 := UTF8ToUTF16(UTF8);
  Result := UTF16[1];
{$ELSE}
begin
  Result := WideString(C)[1];
{$ENDIF}
end;

function PtInRect(const R: TRect; const P: TPoint): Boolean;
begin
  Result := (R.Left <= P.X) and (R.Right > P.X) and
    (R.Top <= P.Y) and (R.Bottom > P.Y);
end;

{ @routine $8919C4 InitWinColors }
procedure InitWinColors;
begin
  clrScrollBar := ConvertWinColor(Graphics.clScrollBar, 1);
  clrBackground := ConvertWinColor(Graphics.clBackground, 1);
  clrActiveCaption := ConvertWinColor(Graphics.clActiveCaption, 1);
  clrInactiveCaption := ConvertWinColor(Graphics.clInactiveCaption, 1);
  clrMenu := ConvertWinColor(Graphics.clMenu, 1);
  clrWindow := ConvertWinColor(Graphics.clWindow, 1);
  clrWindowFrame := ConvertWinColor(Graphics.clWindowFrame, 1);
  clrMenuText := ConvertWinColor(Graphics.clMenuText, 1);
  clrWindowText := ConvertWinColor(Graphics.clWindowText, 1);
  clrCaptionText := ConvertWinColor(Graphics.clCaptionText, 1);
  clrActiveBorder := ConvertWinColor(Graphics.clActiveBorder, 1);
  clrInactiveBorder := ConvertWinColor(Graphics.clInactiveBorder, 1);
  clrAppWorkspace := ConvertWinColor(Graphics.clAppWorkspace, 1);
  clrHighlight := ConvertWinColor(Graphics.clHighlight, 1);
  clrHighlightText := ConvertWinColor(Graphics.clHighlightText, 1);
  clrBtnFace := ConvertWinColor(Graphics.clBtnFace, 1);
  clrBtnShadow := ConvertWinColor(Graphics.clBtnShadow, 1);
  clrGrayText := ConvertWinColor(Graphics.clGrayText, 1);
  clrBtnText := ConvertWinColor(Graphics.clBtnText, 1);
  clrInactiveCaptionText := ConvertWinColor(Graphics.clInactiveCaptionText, 1);
  clrBtnHighlight := ConvertWinColor(Graphics.clBtnHighlight, 1);
  clr3DDkShadow := ConvertWinColor(Graphics.cl3DDkShadow, 1);
  clr3DLight := ConvertWinColor(Graphics.cl3DLight, 1);
  clrInfoText := ConvertWinColor(Graphics.clInfoText, 1);
  clrInfoBk := ConvertWinColor(Graphics.clInfoBk, 1);
end;
{ @end $8919C4 }

{ @routine $891CF0 OSWGetFileVersion }
function OSWGetFileVersion(FileName: AnsiString; var Major, Minor, Build, Revision: Integer): Boolean;
{$IFDEF LINUX}
begin
  Result := True;
{$ELSE}
var
  Data, ValuePtr: Pointer;
  Value: PVSFixedFileInfo;
  ValueLength, Handle, Length: Cardinal;
begin
  Result := False;
  Length := GetFileVersionInfoSize(PChar(FileName), Handle);
  if Length = 0 then
  begin
    Major := 0;
    Minor := 0;
    Build := 0;
    Revision := 0;
    Exit;
  end;
  GetMem(Data, Length);
  try
    GetFileVersionInfo(PChar(FileName), 0, Length, Data);
    ValuePtr := nil;
    VerQueryValue(Data, '', ValuePtr, ValueLength);
    Value := PVSFixedFileInfo(ValuePtr);
    Major := Value.dwFileVersionMS shr 16;
    Minor := Value.dwFileVersionMS and $FFFF;
    Build := Value.dwFileVersionLS shr 16;
    Revision := Value.dwFileVersionLS and $FFFF;
    Result := True;
  finally
    FreeMem(Data, ValueLength);
  end;
{$ENDIF}
end;
{ @end $891CF0 }

{ @routine $891E10 OSWGetFileVersionText }
function OSWGetFileVersion(FileName: AnsiString; var Version: AnsiString): Boolean; // @identity OSWGetFileVersionText
var
  Major, Minor, Build, Revision: Integer;
begin
  Result := OSWGetFileVersion(FileName, Major, Minor, Build, Revision);
  if Result then
    Version := Format('%d.%d.%d.%d', [Major, Minor, Build, Revision]);
end;
{ @end $891E10 }

{ @routine $891EE0 OSWGetAppSaveDirectoryPath }
function OSWGetAppSaveDirectoryPath: AnsiString;
var
  Parser: TOSWParserEx;
  {$IFDEF FPC}{$IFNDEF LINUX}
  WBuf: array[0..MAX_PATH] of WideChar;
  {$ENDIF}{$ENDIF}
begin
  {$IFDEF LINUX}
  Result := GetUserDir;
  {$ELSE}
  {$IFDEF FPC}
  FillChar(WBuf, SizeOf(WBuf), 0);
  if SHGetSpecialFolderPathW(0, @WBuf[0], CSIDL_PERSONAL, False) then
    Result := OSWUtf8ToAcp(AnsiString(UnicodeString(PWideChar(@WBuf[0]))))
  else
  begin
    SetLength(Result, 256);
    SHGetSpecialFolderPath(0, PChar(Result), CSIDL_PERSONAL, False);
    SetLength(Result, StrLen(PChar(Result)));
  end;
  {$ELSE}
  SetLength(Result, 256);
  SHGetSpecialFolderPath(0, PChar(Result), CSIDL_PERSONAL, False);
  SetLength(Result, StrLen(PChar(Result)));
  {$ENDIF}
  if not OSWDirectoryExists(Result) then
  begin
    Result := ExtractFilePath(Application.ExeName);
    Delete(Result, Length(Result), 1);
  end;
  {$ENDIF}
  if SaveFolderName = '' then
  begin
    SaveFolderName := 'cossacks';
    Parser := TOSWParserEx.Create;
    if (Parser.LoadFromFile(OSWGetAppIniFileName) or Parser.LoadFromFile('cossacks.ini')) and (Parser.GetCount > 0) then
      SaveFolderName := Trim(Parser.GetSection(0).ReadAsString('GameSaveDirectoryPath', ''));
    Parser.Free;
    if SaveFolderName = '' then SaveFolderName := 'cossacks';
  end;
  {$IFDEF LINUX}
  Result := Result + SaveFolderName + '/';
  {$ELSE}
  Result := Result + '\' + SaveFolderName + '\';
  {$ENDIF}
end;
{ @end $891EE0 }

{ @routine $89208C OSWGetAppIniFileName }
function OSWGetAppIniFileName: AnsiString;
var
  I: Integer;
begin
  if IniFileName = '' then
  begin
    if Assigned(Application) then
    begin
      IniFileName := ExtractFileName(Application.ExeName);
      for I := Length(IniFileName) downto 1 do
      begin
        if IniFileName[I] in ['/', ':', '\'] then Exit;
        if IniFileName[I] = '.' then
        begin
          Delete(IniFileName, I, Length(IniFileName));
          Break;
        end;
      end;
      IniFileName := IniFileName + '.ini';
    end
    else
      IniFileName := 'cossacks.ini';
  end;
  Result := IniFileName;
end;
{ @end $89208C }

function OSWGetAppExeFileName: AnsiString;
begin
  if AppExeFileName = '' then
    if Assigned(Application) then
      AppExeFileName := ExtractFileName(Application.ExeName)
    else
      AppExeFileName := {$IFDEF LINUX}'cossacks'{$ELSE}'cossacks.exe'{$ENDIF};
  Result := AppExeFileName;
end;

function CardinalToStringFormatted(Value: Cardinal): AnsiString;
begin
  Result := FormatFloat('#,##0', Value);
end;

function Int64ToStringFormatted(Value: Int64): AnsiString;
begin
  Result := FormatFloat('#,##0', Value);
end;

function CardinalToKStringFormatted(Value: Cardinal): AnsiString;
begin
  Result := FormatFloat('#,##0', Value div 1024) + 'K';
end;

function Int64ToKStringFormatted(Value: Int64): AnsiString;
begin
  Result := FormatFloat('#,##0', Value div 1024) + 'K';
end;

{ @routine $8921B4 MemoryUsed }
function MemoryUsed: Cardinal;
{$IFDEF LINUX}
begin
  Result := GetFPCHeapStatus.CurrHeapUsed;
{$ELSE}
var
  Counters: PPROCESS_MEMORY_COUNTERS;
  CounterSize: Cardinal;
begin
  CounterSize := SizeOf(TProcessMemoryCounters);
  GetMem(Counters, CounterSize);
  Counters.cb := CounterSize;
  if GetProcessMemoryInfo(GetCurrentProcess, Counters, CounterSize) then
    Result := Counters.WorkingSetSize
  else
    Result := 0;
  FreeMem(Counters);
{$ENDIF}
end;
{ @end $8921B4 }

{$IFDEF LINUX}
function ProcessMemory: Integer;
begin
  // This optional process counter is unavailable in the Linux release.
  Result := 0;
end;
{$ENDIF}

function IsValidObject(Value: Pointer): Boolean;
var
  VMT: {$IFDEF FPC}PVmt{$ELSE}Pointer{$ENDIF};
begin
  Result := False;
  if Value = nil then Exit;
  VMT := PPointer(Value)^;
  if VMT = nil then Exit;
  {$IFDEF FPC}
  Result := VMT^.vInstanceSize = -VMT^.vInstanceSize2;
  {$ELSE}
  Result := PPointer(PChar(VMT) + vmtSelfPtr)^ = VMT;
  {$ENDIF}
end;

initialization
  TimeBase := OSWTime;
  {$IFDEF LINUX}
  Init_vProgStartSecond;
  {$ENDIF}
end.
