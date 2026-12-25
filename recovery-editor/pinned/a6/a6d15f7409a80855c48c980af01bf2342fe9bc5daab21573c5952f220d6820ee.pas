unit OSWCrossPlatform;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes;

type
  POSWRect = ^TRect;
  PRect = ^TRect;
  TGraphicClass = class of TGraphic;
  TOSWTextLayout = (tlTop, tlCenter, tlBottom);
  THalfFloat = 0..65535;

var
  OSWAllFilter: string; // @00A27694

function ProcessMemory: Integer; // @00A14048
function Int64ToKStringFormatted(const AValue: Int64): string; // @00A13FAC
function DeleteDirectory(Path: string): Boolean; // @00A12D8C
function OSWOkMessageBox(const Text, Caption: string): Integer; // @00A12E60
procedure ShowHtmlURL(S: string); // @00A12E8C
function RGB(AValue, AValue2, AValue3: Byte): TColor; overload; // @00A12EEC
function RGB(Value, Value2, Value3: Single): TColor; overload; // @00A12F0C
function ColorToRGB(Color: TColor): TColor; // @00A12F54
function GetrValue(AValue: Cardinal): Byte; // @00A12F64
function GetGValue(Color: Cardinal): Byte; // @00A12F68
function GetBValue(Color: Cardinal): Byte; // @00A12F6C
function GetAValue(Color: Cardinal): Byte; // @00A12F70
procedure InformationDlg(const Msg: string); // @00A12F78
function InputDlg(const ACaption, APrompt, ADefault: string): string; // @00A12F80
function SaveDialog(var FileName: string; const Title: string): Boolean; // @00A12FA4
function OpenDialog(var FileName: string; const Title: string): Boolean; // @00A13080
function SavePictureDialog(var S: string; const S2: string): Boolean; // @00A1315C
function OpenPictureDialog(var S: string; const S2: string): Boolean; // @00A13238
procedure FreeAndNil(var P0); // @00A13314
function GetCurrentColorDepth: Integer; // @00A133A0
function BitmapScanLine(ABitmap: TBitmap; ARow: Integer): Pointer; // @00A13418
procedure Sleep(Ms: Cardinal); // @00A13420
procedure QueryPerformanceCounter(var AValue: Int64); // @00A13428
function QueryPerformanceFrequency(var AValue: Int64): Boolean; // @00A13430
function StartPrecisionTimer: Int64; // @00A13444
function StopPrecisionTimer(StartTime: Int64): Double; // @00A13458
function HalfToFloat(AValue: THalfFloat): Single; // @00A134BC
function Rdtsc: Int64; // @00A1357C
procedure InitWinColors; // @00A137BC
function OSWGetFileVersion(S: string; var Index, Index2, Index3, Index4: Integer): Boolean; overload;
function OSWGetFileVersion(S: string; var S2: string): Boolean; overload;
function OSWGetAppSaveDirectoryPath: string; // @00A13CD8
function OSWGetAppIniFileName: string; // @00A13E84

implementation

uses
  ExtDlgs, ShellAPI;


function DeleteDirectory(Path: string): Boolean; {@00A12D8C}
begin
end;

function OSWOkMessageBox(const Text, Caption: string): Integer; {@00A12E60}
begin
end;

procedure ShowHtmlURL(S: string);
begin
  ShellExecute(0, 'open', PChar(S), nil, nil, SW_SHOW);
end;

function RGB(AValue, AValue2, AValue3: Byte): TColor; {@00A12EEC}
begin
end;

function RGB(Value, Value2, Value3: Single): TColor; {@00A12F0C}
begin
end;

function ColorToRGB(Color: TColor): TColor; {@00A12F54}
begin
end;

function GetrValue(AValue: Cardinal): Byte; {@00A12F64}
begin
end;

function GetGValue(Color: Cardinal): Byte; {@00A12F68}
begin
end;

function GetBValue(Color: Cardinal): Byte; {@00A12F6C}
begin
end;

function GetAValue(Color: Cardinal): Byte; {@00A12F70}
begin
end;

procedure InformationDlg(const Msg: string); {@00A12F78}
begin
end;

function InputDlg(const ACaption, APrompt, ADefault: string): string; {@00A12F80}
begin
end;

function SaveDialog(var FileName: string; const Title: string): Boolean; {@00A12FA4}
begin
end;

function OpenDialog(var FileName: string; const Title: string): Boolean; {@00A13080}
begin
end;

function SavePictureDialog(var S: string; const S2: string): Boolean;
var
  Dialog: TSavePictureDialog;
begin
  Dialog := TSavePictureDialog.Create(Application);
  try
    Dialog.Options := [ofHideReadOnly, ofNoChangeDir, ofNoReadOnlyReturn];
    if S2 <> '' then
      Dialog.Title := S2;
    Dialog.FileName := S;
    Result := Dialog.Execute;
    if Result then
      S := Dialog.FileName;
  finally
    Dialog.Free;
  end;
end;

function OpenPictureDialog(var S: string; const S2: string): Boolean;
var
  Dialog: TOpenPictureDialog;
begin
  Dialog := TOpenPictureDialog.Create(Application);
  try
    Dialog.Options := [ofHideReadOnly, ofNoChangeDir, ofNoReadOnlyReturn];
    if S2 <> '' then
      Dialog.Title := S2;
    Dialog.FileName := S;
    Result := Dialog.Execute;
    if Result then
      S := Dialog.FileName;
  finally
    Dialog.Free;
  end;
end;

procedure FreeAndNil(var P0); {@00A13314}
begin
end;

function GetCurrentColorDepth: Integer; {@00A133A0}
begin
end;

function BitmapScanLine(ABitmap: TBitmap; ARow: Integer): Pointer; {@00A13418}
begin
end;

procedure Sleep(Ms: Cardinal); {@00A13420}
begin
end;

procedure QueryPerformanceCounter(var AValue: Int64); {@00A13428}
begin
end;

function QueryPerformanceFrequency(var AValue: Int64): Boolean; {@00A13430}
begin
end;

function StartPrecisionTimer: Int64; {@00A13444}
begin
end;

function StopPrecisionTimer(StartTime: Int64): Double; {@00A13458}
begin
end;

function HalfToFloat(AValue: THalfFloat): Single; {@00A134BC}
begin
end;

function Rdtsc: Int64; {@00A1357C}
begin
end;

procedure InitWinColors; {@00A137BC}
begin
end;

function OSWGetFileVersion(S: string; var Index, Index2, Index3, Index4: Integer): Boolean;
var
  Info: Pointer;
  FileInfo: PVSFixedFileInfo;
  InfoLen, Handle: Cardinal;
  InfoSize: Integer;
begin
  Result := False;
  InfoSize := GetFileVersionInfoSize(PChar(S), Handle);
  if InfoSize = 0 then
  begin
    Index := 0;
    Index2 := 0;
    Index3 := 0;
    Index4 := 0;
    Exit;
  end;
  GetMem(Info, InfoSize);
  try
    GetFileVersionInfo(PChar(S), 0, InfoSize, Info);
    VerQueryValue(Info, '', Pointer(FileInfo), InfoLen);
    Index := FileInfo.dwFileVersionMS shr 16;
    Index2 := FileInfo.dwFileVersionMS and $FFFF;
    Index3 := FileInfo.dwFileVersionLS shr 16;
    Index4 := FileInfo.dwFileVersionLS and $FFFF;
    Result := True;
  finally
    FreeMem(Info, InfoLen);
  end;
end;

function OSWGetFileVersion(S: string; var S2: string): Boolean;
begin
end;

function OSWGetAppSaveDirectoryPath: string; {@00A13CD8}
begin
end;

function OSWGetAppIniFileName: string; {@00A13E84}
begin
end;

function Int64ToKStringFormatted(const AValue: Int64): string;
begin
  Result := FormatFloat('#,##0', AValue div 1024) + 'K';
end;

function ProcessMemory: Integer; {@00A14048}
begin
end;

end.
