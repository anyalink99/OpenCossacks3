unit OSWScreen;
{$I oc3.inc}

{ Video modes, display mode switching and cursor helpers (native 0x57A4BC..0x57AA26), translated from this
  repository's decomp/ recovery and checked against the disassembly of the game binary (r19). }

interface

uses
  Windows, SysUtils, Forms;

type
  { native record of 10 bytes (TypeInfo 0x57A498) }
  TVideoMode = packed record
    Width: Word;              { 0 }
    Height: Word;             { 2 }
    ColorDepth: Byte;         { 4 }
    MaxFrequency: Byte;       { 5 }
    Description: AnsiString;  { 6 }
  end;
  PVideoMode = ^TVideoMode;

  TLowResMode = packed record
    Width: Word;
    Height: Word;
    ColorDepth: Byte;
  end;

const
  MaxVideoModes = $400;
  { 0x8F7024, 5-byte entries; ReadVideoModes uses the first 14 }
  LowResModes: array[0..14] of TLowResMode = (
    (Width: 320; Height: 200; ColorDepth: 8), (Width: 320; Height: 200; ColorDepth: 15),
    (Width: 320; Height: 200; ColorDepth: 16), (Width: 320; Height: 200; ColorDepth: 24),
    (Width: 320; Height: 200; ColorDepth: 32), (Width: 400; Height: 300; ColorDepth: 8),
    (Width: 400; Height: 300; ColorDepth: 15), (Width: 400; Height: 300; ColorDepth: 16),
    (Width: 400; Height: 300; ColorDepth: 24), (Width: 400; Height: 300; ColorDepth: 32),
    (Width: 512; Height: 384; ColorDepth: 8), (Width: 512; Height: 384; ColorDepth: 15),
    (Width: 512; Height: 384; ColorDepth: 16), (Width: 512; Height: 384; ColorDepth: 24),
    (Width: 512; Height: 384; ColorDepth: 32));

var
  vNumberVideoModes: Integer = 0;          { 0x8F701C }
  vCurrentVideoMode: Integer = 0;          { 0x8F7020 }
  vVideoModes: array of TVideoMode;        { 0x903874 }

function Sub_0057A4BC(Width, Height, Depth, MatchFreq: Integer): Word;   { GetIndexFromResolution }
procedure Sub_0057A5A4(const DeviceMode: TDevModeA);                     { TryToAddToList }
procedure Sub_0057A700;                                                  { ReadVideoModes }
function Sub_0057A890(Mode: Word; Freq: Integer): Boolean;               { SetFullscreenMode }
procedure Sub_0057A958;                                                  { RestoreDefaultMode }
procedure Sub_0057A96C(Show: Boolean);                                   { ShowCursor }
procedure Sub_0057A978(X, Y: Integer);                                   { SetCursorPos }
procedure Sub_0057A980(var P: TPoint);                                   { GetCursorPos }

var
  { PORT: a cursor position for automated test runs (WinMain, logs\diagtest.txt "click:x,y" in development
    builds), so that the game's interface can be driven without moving the user's mouse }
  OC3TestCursor: Boolean = False;
  OC3TestCursorPos: TPoint;
function Sub_0057A988: Integer;                                          { screen width }
function Sub_0057A998: Integer;                                          { screen height }

implementation

function Sub_0057A4BC(Width, Height, Depth, MatchFreq: Integer): Word;
var
  I, BX, BY, BZ, W, H, C: Integer;
begin
  Sub_0057A700;
  Result := 0;
  BX := 9999;
  BY := 9999;
  BZ := 99;
  for I := 1 to vNumberVideoModes - 1 do
  begin
    W := vVideoModes[I].Width;
    H := vVideoModes[I].Height;
    C := vVideoModes[I].ColorDepth;
    if (Width <= W) and (W - Width <= BX) and (Height <= H) and (H - Height <= BY) and
       (Depth <= C) and (C - Depth <= BZ) then
    begin
      BX := W - Width;
      BY := H - Height;
      BZ := C - Depth;
      Result := I;
      if (MatchFreq <> 0) and (Integer(vVideoModes[I].MaxFrequency) = MatchFreq) and (BX = 0) and (BY = 0) and
         (BZ = 0) then
        Break;
    end;
  end;
end;

procedure Sub_0057A5A4(const DeviceMode: TDevModeA);
var
  DM: TDevModeA;
  I: Integer;
  P: PVideoMode;
begin
  DM := DeviceMode;
  for I := 1 to vNumberVideoModes - 1 do
  begin
    P := @vVideoModes[I];
    if (Cardinal(P^.ColorDepth) = DM.dmBitsPerPel) and (Cardinal(P^.Width) = DM.dmPelsWidth) and
       (Cardinal(P^.Height) = DM.dmPelsHeight) and (Cardinal(P^.MaxFrequency) = DM.dmDisplayFrequency) then
      Exit;
  end;
  if ChangeDisplaySettingsA(@DM, CDS_TEST or CDS_FULLSCREEN) <> DISP_CHANGE_SUCCESSFUL then
    Exit;
  P := @vVideoModes[vNumberVideoModes];
  P^.ColorDepth := Byte(DM.dmBitsPerPel);
  P^.Width := Word(DM.dmPelsWidth);
  P^.Height := Word(DM.dmPelsHeight);
  P^.MaxFrequency := Byte(DM.dmDisplayFrequency);
  P^.Description := Format('%d x %d, %d bpp', [DM.dmPelsWidth, DM.dmPelsHeight, DM.dmBitsPerPel]);
  Inc(vNumberVideoModes);
end;

procedure Sub_0057A700;
var
  DeskDC: HDC;
  DeviceMode: TDevModeA;
  ModeNumber: Cardinal;
  Done: Boolean;
  I: Integer;
begin
  if vNumberVideoModes > 0 then Exit;
  SetLength(vVideoModes, MaxVideoModes);
  vNumberVideoModes := 1;
  DeskDC := GetDC(0);
  try
    vVideoModes[0].ColorDepth := Byte(GetDeviceCaps(DeskDC, BITSPIXEL) * GetDeviceCaps(DeskDC, PLANES));
    vVideoModes[0].Width := Word(Screen.Width);
    vVideoModes[0].Height := Word(Screen.Height);
    vVideoModes[0].Description := 'default';
  finally
    ReleaseDC(0, DeskDC);
  end;
  ModeNumber := 0;
  repeat
    Done := not EnumDisplaySettingsA(nil, ModeNumber, @DeviceMode);
    Sub_0057A5A4(DeviceMode);
    Inc(ModeNumber);
  until Done or (vNumberVideoModes >= MaxVideoModes);
  DeviceMode.dmBitsPerPel := 8;
  DeviceMode.dmPelsWidth := 42;
  DeviceMode.dmPelsHeight := 37;
  DeviceMode.dmFields := DM_BITSPERPEL or DM_PELSWIDTH or DM_PELSHEIGHT;
  if ChangeDisplaySettingsA(@DeviceMode, CDS_TEST or CDS_FULLSCREEN) <> DISP_CHANGE_SUCCESSFUL then
  begin
    I := 0;
    while vNumberVideoModes < MaxVideoModes do
    begin
      DeviceMode.dmSize := $9C;
      DeviceMode.dmBitsPerPel := LowResModes[I].ColorDepth;
      DeviceMode.dmPelsWidth := LowResModes[I].Width;
      DeviceMode.dmPelsHeight := LowResModes[I].Height;
      DeviceMode.dmFields := DM_BITSPERPEL or DM_PELSWIDTH or DM_PELSHEIGHT;
      Sub_0057A5A4(DeviceMode);
      Inc(I);
      if I >= 14 then Break;
    end;
  end;
end;

function Sub_0057A890(Mode: Word; Freq: Integer): Boolean;
var
  DM: TDevModeA;
begin
  // PORT: from the recovered body (0x57A890, 197 bytes); return value as the native Ok flag
  Sub_0057A700;
  FillChar(DM, SizeOf(DM), 0);
  DM.dmSize := SizeOf(DM);
  DM.dmBitsPerPel := vVideoModes[Mode].ColorDepth;
  DM.dmPelsWidth := vVideoModes[Mode].Width;
  DM.dmPelsHeight := vVideoModes[Mode].Height;
  DM.dmFields := DM_BITSPERPEL or DM_PELSWIDTH or DM_PELSHEIGHT;
  if Freq <= 0 then Freq := vVideoModes[Mode].MaxFrequency;
  if Freq > 0 then
  begin
    DM.dmFields := DM.dmFields or DM_DISPLAYFREQUENCY;
    if Freq > vVideoModes[Mode].MaxFrequency then Freq := vVideoModes[Mode].MaxFrequency;
    DM.dmDisplayFrequency := Freq;
  end;
  Result := ChangeDisplaySettingsA(@DM, CDS_FULLSCREEN) = DISP_CHANGE_SUCCESSFUL;
  if Result then vCurrentVideoMode := Mode;
end;

procedure Sub_0057A958;
begin
  ChangeDisplaySettingsA(nil, CDS_FULLSCREEN);
  vCurrentVideoMode := 0;
end;

procedure Sub_0057A96C(Show: Boolean);
begin
  { cmp al, 1; cmc; sbb eax, eax: -1 when Show, else 0 }
  if Show then
    Windows.ShowCursor(LongBool(-1))
  else
    Windows.ShowCursor(False);
end;

procedure Sub_0057A978(X, Y: Integer);
begin
  Windows.SetCursorPos(X, Y);
end;

procedure Sub_0057A980(var P: TPoint);
begin
  if OC3TestCursor then                          { PORT: test runs }
    P := OC3TestCursorPos
  else
    Windows.GetCursorPos(P);
end;

function Sub_0057A988: Integer;
begin
  Result := Screen.Width;
end;

function Sub_0057A998: Integer;
begin
  Result := Screen.Height;
end;

initialization

finalization
  if vCurrentVideoMode <> 0 then
    Sub_0057A958;
  vVideoModes := nil;
end.
