unit OSWScreen;

interface

uses Classes, Types, {$IFDEF LINUX}XLib, XF86VMode{$ELSE}Windows{$ENDIF};

const
  MaxVideoModes = 1024;

type
  TResolution = 0..MaxVideoModes;
  TWindowAttribute = (woDesktop, woStayOnTop, woTransparent); // @size $01
  TWindowAttributes = set of TWindowAttribute; // @size $01
  TWindowFitting = (wfDefault, wfFitWindowToScreen, wfFitScreenToWindow); // @size $01

  TDisplayOptions = class(TPersistent) // @size $0C
  private
    FScreenResolution: TResolution; // @offset $04
    FFullScreen: Boolean; // @offset $06
    FWindowAttributes: TWindowAttributes; // @offset $07
    FWindowFitting: TWindowFitting; // @offset $08
  public
    procedure Assign(Source: TPersistent); override; // @unbound
  published
    property FullScreen: Boolean read FFullScreen write FFullScreen default False;
    property ScreenResolution: TResolution read FScreenResolution write FScreenResolution default 0;
    property WindowAttributes: TWindowAttributes read FWindowAttributes write FWindowAttributes default [];
    property WindowFitting: TWindowFitting read FWindowFitting write FWindowFitting default wfDefault;
  end;

  TVideoMode = packed record // @size $0A
    Width: Word; // @offset $00
    Height: Word; // @offset $02
    ColorDepth: Byte; // @offset $04
    MaxFrequency: Byte; // @offset $05
    Description: AnsiString; // @offset $06
  end;

  PVideoMode = ^TVideoMode;

  {$IFDEF LINUX}
  TDisplayVideoMode = PXF86VidModeModeInfo;
  {$ELSE}
  TDisplayVideoMode = TVideoMode;
  TLowResMode = packed record // @size $05
    Width: Word; // @offset $00
    Height: Word; // @offset $02
    ColorDepth: Byte; // @offset $04
  end;

  {$ENDIF}

var
  vNumberVideoModes: Integer = 0; // @addr $8F701C @indirect $8FBBFC
  vCurrentVideoMode: Integer = 0; // @addr $8F7020
  {$IFDEF LINUX}
  vDisplay: PDisplay;
  vScreenModeChanged: Boolean;
  {$ENDIF}
  vVideoModes: array of TDisplayVideoMode; // @addr $903874 @indirect $8FBA08
  {$IFDEF LINUX}
  vDesktop: TXF86VidModeModeInfo;
  {$ENDIF}

function GetIndexFromResolution(RequestedWidth, RequestedHeight, BitDepth, Frequency: Integer): TResolution; // @addr $57A4BC

procedure OSWSetCursorPos(X, Y: Integer); // @addr $57A978

procedure OSWGetCursorPos(var Position: TPoint); // @addr $57A980

{$IFNDEF LINUX}
procedure TryToAddToList(DeviceMode: TDevMode); // @addr $57A5A4
{$ENDIF}

procedure ReadVideoModes; // @addr $57A700

function SetFullscreenMode(ModeIndex: TResolution; DisplayFrequency: Integer): Boolean; // @addr $57A890

procedure RestoreDefaultMode; // @addr $57A958

procedure OSWShowCursor(Show: Boolean); // @addr $57A96C

function OSWGetScreenWidth: Integer; // @addr $57A988

function OSWGetScreenHeight: Integer; // @addr $57A998

implementation

// @unit-initialization $57A9F8
// @unit-finalization $57A9A8

uses SysUtils, Forms{$IFDEF LINUX}, X{$ENDIF};

{$IFNDEF LINUX}

const
  LowResModes: array[0..14] of TLowResMode = (
    (Width: 320; Height: 200; ColorDepth: 8),
    (Width: 320; Height: 200; ColorDepth: 15),
    (Width: 320; Height: 200; ColorDepth: 16),
    (Width: 320; Height: 200; ColorDepth: 24),
    (Width: 320; Height: 200; ColorDepth: 32),
    (Width: 400; Height: 300; ColorDepth: 8),
    (Width: 400; Height: 300; ColorDepth: 15),
    (Width: 400; Height: 300; ColorDepth: 16),
    (Width: 400; Height: 300; ColorDepth: 24),
    (Width: 400; Height: 300; ColorDepth: 32),
    (Width: 512; Height: 384; ColorDepth: 8),
    (Width: 512; Height: 384; ColorDepth: 15),
    (Width: 512; Height: 384; ColorDepth: 16),
    (Width: 512; Height: 384; ColorDepth: 24),
    (Width: 512; Height: 384; ColorDepth: 32)); // @addr $8F7024

{$ENDIF}

procedure TDisplayOptions.Assign(Source: TPersistent);
begin
  if Source is TDisplayOptions then
  begin
    FFullScreen := TDisplayOptions(Source).FFullScreen;
    FScreenResolution := TDisplayOptions(Source).FScreenResolution;
    FWindowAttributes := TDisplayOptions(Source).FWindowAttributes;
    FWindowFitting := TDisplayOptions(Source).FWindowFitting;
  end
  else
    inherited Assign(Source);
end;

{$IFDEF LINUX}
type
  PXModeList = ^TXModeList;
  TXModeList = array[0..MaxInt div SizeOf(Pointer) - 1] of PXF86VidModeModeInfo;

var
  ModeList: PPXF86VidModeModeInfo;

function GetIndexFromResolution(RequestedWidth, RequestedHeight, BitDepth, Frequency: Integer): TResolution;
var
  I, WidthDiff, HeightDiff: Integer;
begin
  ReadVideoModes;
  Result := 0;
  WidthDiff := 9999;
  HeightDiff := 9999;
  for I := 0 to vNumberVideoModes - 1 do
    if vVideoModes[I] <> nil then
      with vVideoModes[I]^ do
        if (hdisplay >= RequestedWidth) and (hdisplay - RequestedWidth <= WidthDiff) and
           (vdisplay >= RequestedHeight) and (vdisplay - RequestedHeight <= HeightDiff) then
        begin
          WidthDiff := hdisplay - RequestedWidth;
          HeightDiff := vdisplay - RequestedHeight;
          Result := I;
        end;
end;

procedure TryToAddToList;
var
  I: Integer;
begin
  if ModeList <> nil then XFree(ModeList);
  ModeList := nil;
  vNumberVideoModes := 0;
  SetLength(vVideoModes, 0);
  if not XF86VidModeGetAllModeLines(vDisplay, vCurrentVideoMode, @vNumberVideoModes, @ModeList) then Exit;
  SetLength(vVideoModes, vNumberVideoModes);
  for I := 0 to vNumberVideoModes - 1 do
    vVideoModes[I] := PXModeList(ModeList)^[I];
end;

procedure ReadVideoModes;
var
  EventBase, ErrorBase: Integer;
begin
  if vScreenModeChanged then Exit;
  vDisplay := XOpenDisplay(nil);
  if vDisplay = nil then Exit;
  try
    vCurrentVideoMode := DefaultScreen(vDisplay);
    if not XF86VidModeQueryExtension(vDisplay, @EventBase, @ErrorBase) then Exit;
    if vDesktop.c_private <> nil then
    begin
      XFree(vDesktop.c_private);
      vDesktop.c_private := nil;
    end;
    if not XF86VidModeGetModeLine(vDisplay, vCurrentVideoMode, @vDesktop.dotclock,
      PXF86VidModeModeLine(@vDesktop.hdisplay)) then Exit;
    TryToAddToList;
  finally
    XCloseDisplay(vDisplay);
    vDisplay := nil;
  end;
end;

function SetFullscreenMode(ModeIndex: TResolution; DisplayFrequency: Integer): Boolean;
var
  Display: PDisplay;
  Mode: PXF86VidModeModeInfo;
  Root: TWindow;
begin
  Result := False;
  ReadVideoModes;
  if ModeIndex >= vNumberVideoModes then Exit;
  Mode := vVideoModes[ModeIndex];
  if Mode = nil then Exit;
  Display := XOpenDisplay(nil);
  if Display = nil then Exit;
  try
    if (Mode^.hdisplay <> vDesktop.hdisplay) and (Mode^.vdisplay <> vDesktop.vdisplay) then
    begin
      if not XF86VidModeSwitchToMode(Display, vCurrentVideoMode, Mode) then Exit;
      XF86VidModeSetViewPort(Display, vCurrentVideoMode, 0, 0);
      Root := XDefaultRootWindow(Display);
      XGrabPointer(Display, Root, True, ButtonReleaseMask or PointerMotionMask,
        GrabModeAsync, GrabModeAsync, Root, None, CurrentTime);
      vScreenModeChanged := True;
    end
    else
    begin
      XF86VidModeSwitchToMode(Display, vCurrentVideoMode, @vDesktop);
      vScreenModeChanged := False;
    end;
    Result := vScreenModeChanged;
  finally
    XCloseDisplay(Display);
  end;
end;

procedure RestoreDefaultMode;
var
  Display: PDisplay;
begin
  if not vScreenModeChanged then Exit;
  Display := XOpenDisplay(nil);
  if Display = nil then Exit;
  try
    XF86VidModeSwitchToMode(Display, vCurrentVideoMode, @vDesktop);
    vScreenModeChanged := False;
    vCurrentVideoMode := 0;
  finally
    XCloseDisplay(Display);
  end;
end;

procedure OSWShowCursor(Show: Boolean);
begin
  // The Linux viewer lets its widget control the cursor.
end;

procedure OSWSetCursorPos(X, Y: Integer);
var
  Display: PDisplay;
begin
  Display := XOpenDisplay(nil);
  if Display = nil then Exit;
  try
    XWarpPointer(Display, None, RootWindow(Display, DefaultScreen(Display)), 0, 0, 0, 0, X, Y);
  finally
    XCloseDisplay(Display);
  end;
end;

procedure OSWGetCursorPos(var Position: TPoint);
var
  Display: PDisplay;
  Root, Child: TWindow;
  RootX, RootY, WindowX, WindowY: Integer;
  Mask: Cardinal;
begin
  Position := Point(0, 0);
  Display := XOpenDisplay(nil);
  if Display = nil then Exit;
  try
    if XQueryPointer(Display, XDefaultRootWindow(Display), @Root, @Child,
      @RootX, @RootY, @WindowX, @WindowY, @Mask) then
      Position := Point(RootX, RootY);
  finally
    XCloseDisplay(Display);
  end;
end;

{$ELSE}
{ @routine $57A4BC GetIndexFromResolution }
function GetIndexFromResolution(RequestedWidth, RequestedHeight, BitDepth, Frequency: Integer): TResolution;
var
  I, WidthDiff, HeightDiff, DepthDiff: Integer;
begin
  ReadVideoModes;
  Result := 0;
  WidthDiff := 9999;
  HeightDiff := 9999;
  DepthDiff := 99;
  for I := 1 to vNumberVideoModes - 1 do
    with vVideoModes[I] do
      if (Width >= RequestedWidth) and
         (Width - RequestedWidth <= WidthDiff) and
         (Height >= RequestedHeight) and
         (Height - RequestedHeight <= HeightDiff) and
         (ColorDepth >= BitDepth) and (ColorDepth - BitDepth <= DepthDiff) then
      begin
        WidthDiff := Width - RequestedWidth;
        HeightDiff := Height - RequestedHeight;
        DepthDiff := ColorDepth - BitDepth;
        Result := I;
        if (Frequency <> 0) and (MaxFrequency = Frequency) and
           (WidthDiff = 0) and (HeightDiff = 0) and (DepthDiff = 0) then
          Break;
      end;
end;
{ @end $57A4BC }

{ @routine $57A5A4 TryToAddToList }
procedure TryToAddToList(DeviceMode: TDevMode);
var
  I: Integer;
  Mode: PVideoMode;
begin
  for I := 1 to vNumberVideoModes - 1 do
    with DeviceMode do
    begin
      Mode := @vVideoModes[I];
      if (dmBitsPerPel = Mode.ColorDepth) and (dmPelsWidth = Mode.Width) and
         (dmPelsHeight = Mode.Height) and (dmDisplayFrequency = Mode.MaxFrequency) then
        Exit;
    end;
  if ChangeDisplaySettings(DeviceMode, CDS_TEST or CDS_FULLSCREEN) <> DISP_CHANGE_SUCCESSFUL then
    Exit;
  Mode := @vVideoModes[vNumberVideoModes];
  with DeviceMode do
  begin
    Mode.ColorDepth := dmBitsPerPel;
    Mode.Width := dmPelsWidth;
    Mode.Height := dmPelsHeight;
    Mode.MaxFrequency := dmDisplayFrequency;
    Mode.Description := Format('%d x %d, %d bpp', [dmPelsWidth, dmPelsHeight, dmBitsPerPel]);
  end;
  Inc(vNumberVideoModes);
end;
{ @end $57A5A4 }

{ @routine $57A700 ReadVideoModes }
procedure ReadVideoModes;
var
  I, ModeNumber: Integer;
  Done: Boolean;
  DeviceMode: TDevMode;
  DeskDC: Windows.HDC;
begin
  if vNumberVideoModes > 0 then Exit;
  SetLength(vVideoModes, MaxVideoModes);
  vNumberVideoModes := 1;
  DeskDC := GetDC(0);
  with vVideoModes[0] do
    try
      ColorDepth := GetDeviceCaps(DeskDC, BITSPIXEL) * GetDeviceCaps(DeskDC, PLANES);
      Width := Screen.Width;
      Height := Screen.Height;
      Description := 'default';
    finally
      ReleaseDC(0, DeskDC);
    end;
  ModeNumber := 0;
  repeat
    Done := not EnumDisplaySettings(nil, ModeNumber, DeviceMode);
    TryToAddToList(DeviceMode);
    Inc(ModeNumber);
  until Done or (vNumberVideoModes >= MaxVideoModes);
  with DeviceMode do
  begin
    dmBitsPerPel := 8;
    dmPelsWidth := 42;
    dmPelsHeight := 37;
    dmFields := DM_BITSPERPEL or DM_PELSWIDTH or DM_PELSHEIGHT;
    if ChangeDisplaySettings(DeviceMode, CDS_TEST or CDS_FULLSCREEN) <> DISP_CHANGE_SUCCESSFUL then
    begin
      I := 0;
      while (I < High(LowResModes)) and (vNumberVideoModes < MaxVideoModes) do
      begin
        dmSize := SizeOf(DeviceMode);
        with LowResModes[I] do
        begin
          dmBitsPerPel := ColorDepth;
          dmPelsWidth := Width;
          dmPelsHeight := Height;
        end;
        dmFields := DM_BITSPERPEL or DM_PELSWIDTH or DM_PELSHEIGHT;
        TryToAddToList(DeviceMode);
        Inc(I);
      end;
    end;
  end;
end;
{ @end $57A700 }

{ @routine $57A890 SetFullscreenMode }
function SetFullscreenMode(ModeIndex: TResolution; DisplayFrequency: Integer): Boolean;
var
  DeviceMode: TDevMode;
begin
  ReadVideoModes;
  FillChar(DeviceMode, SizeOf(DeviceMode), 0);
  with DeviceMode do
  begin
    dmSize := SizeOf(DeviceMode);
    dmBitsPerPel := vVideoModes[ModeIndex].ColorDepth;
    dmPelsWidth := vVideoModes[ModeIndex].Width;
    dmPelsHeight := vVideoModes[ModeIndex].Height;
    dmFields := DM_BITSPERPEL or DM_PELSWIDTH or DM_PELSHEIGHT;
    if DisplayFrequency <= 0 then
      DisplayFrequency := vVideoModes[ModeIndex].MaxFrequency;
    if DisplayFrequency > 0 then
    begin
      dmFields := dmFields or DM_DISPLAYFREQUENCY;
      if DisplayFrequency > vVideoModes[ModeIndex].MaxFrequency then
        DisplayFrequency := vVideoModes[ModeIndex].MaxFrequency;
      dmDisplayFrequency := DisplayFrequency;
    end;
  end;
  Result := ChangeDisplaySettings(DeviceMode, CDS_FULLSCREEN) = DISP_CHANGE_SUCCESSFUL;
  if Result then vCurrentVideoMode := ModeIndex;
end;
{ @end $57A890 }

{ @routine $57A958 RestoreDefaultMode }
procedure RestoreDefaultMode;
var
  Mode: PDevMode;
begin
  Mode := nil;
  ChangeDisplaySettings(Mode^, CDS_FULLSCREEN);
  vCurrentVideoMode := 0;
end;
{ @end $57A958 }

{ @routine $57A96C OSWShowCursor }
procedure OSWShowCursor(Show: Boolean);
begin
  Windows.ShowCursor(Show);
end;
{ @end $57A96C }

{ @routine $57A978 OSWSetCursorPos }
procedure OSWSetCursorPos(X, Y: Integer);
begin
  Windows.SetCursorPos(X, Y);
end;
{ @end $57A978 }

{ @routine $57A980 OSWGetCursorPos }
procedure OSWGetCursorPos(var Position: TPoint);
begin
  Windows.GetCursorPos(Position);
end;
{ @end $57A980 }
{$ENDIF}

{ @routine $57A988 OSWGetScreenWidth }
function OSWGetScreenWidth: Integer;
begin
  Result := Screen.Width;
end;
{ @end $57A988 }

{ @routine $57A998 OSWGetScreenHeight }
function OSWGetScreenHeight: Integer;
begin
  Result := Screen.Height;
end;
{ @end $57A998 }

initialization
finalization
  {$IFDEF LINUX}
  if vScreenModeChanged then RestoreDefaultMode;
  if vDesktop.c_private <> nil then XFree(vDesktop.c_private);
  if ModeList <> nil then XFree(ModeList);
  {$ELSE}
  if vCurrentVideoMode <> 0 then RestoreDefaultMode;
  {$ENDIF}
end.
