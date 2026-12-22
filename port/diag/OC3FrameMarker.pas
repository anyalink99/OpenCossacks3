unit OC3FrameMarker;

{ PORT: what a development build paints over each frame just before SwapBuffers.

  The frame marker of the test stand (tools/port/stand.py): with the environment variable OC3_FRAME_MARKER=1, a
  development build (OC3DEVBUILD) paints an 8x8 square in the top left corner of the game window in the colour
  of the frame's number: red the low byte, green the next one, blue full. A copy of the screen at that square
  tells which frame the screen shows, and so how many frames reach it each second: the game's own counters only
  count the frames it hands over, and its own screenshots read the back buffer, so neither shows a screen that
  does not change.

  The overlay: one line of small text at the top left of the window, below the resource bar of the game screen
  (the top 40 pixels) and right of the column of buttons on its left edge (50 pixels wide); the main menu (its
  logo begins 390 pixels from the right edge), the editor and a game keep their controls out of that place from
  1280x720 up to 1920x1080. Worked out twice a second:
     532 FPS   1.9/   4.1 MS CPU  98% MEM  812M VA 1.6/4.0G GDI  140
  each value in a field of a fixed width (the box and the values do not move as they change): the frames handed
  to SwapBuffers per second, the average and the longest frame time of the period in
  milliseconds, the processor time of the game (100% = one processor busy), its private memory, the address
  space it uses of what it has (a 32-bit program: running out of it fails allocations), its GDI objects (a leak
  shows as a number that keeps growing). On by default in development builds;
  cossacks.ini Diagnostics.ShowFPS turns it on or off (WinMain).

  The line is drawn into a framebuffer object of its own when it changes (twice a second, scissored clears of the
  pixels of a 5x7 font) and copied into each frame with one glBlitFramebuffer, so that the overlay costs the
  frame rate it shows next to nothing. Without framebuffer objects it falls back to the scissored clears straight
  into the frame. Only the scissor, the clear colour, the colour write mask and the framebuffer and renderbuffer
  bindings are touched, and they are put back.

  The unit stands alone (its own OpenGL and Windows imports, no game unit), so that the stand can put it into
  older builds of the port as well. }

interface

uses
  Windows;

type
  { frames per second and frame times worked out over periods of FpsPeriodUs }
  TFpsMeter = record
    Frames: LongWord;                            { frames of the running period }
    PeriodStart: Int64;                          { microseconds; 0 before the first frame }
    LastFrame: Int64;
    LongestGap: Int64;                           { the longest frame of the running period }
    Value: Integer;                              { frames per second of the last period; -1 before one ended }
    AverageUs: Int64;                            { the average and the longest frame of the last period }
    LongestUs: Int64;
  end;

  { what the overlay shows; -1 where a value is not known }
  TOverlayStats = record
    Fps: Integer;
    AverageUs, LongestUs: Int64;
    CpuPercent: Integer;                         { of one processor }
    PrivateMB: Integer;
    AddressUsedMB, AddressTotalMB: Integer;
    GdiObjects: Integer;
  end;

  { a rectangle from the top left }
  TOverlayRect = record
    X, Y, W, H: Integer;
  end;
  TOverlayRects = array of TOverlayRect;

const
  FpsPeriodUs = 500000;
  GlyphW = 5;
  GlyphH = 7;
  CellW = GlyphW + 1;                            { a column between the characters }
  OverlayTop = 46;                               { below the resource bar of the game screen }
  OverlayLeft = 60;                              { right of the buttons on the left edge }

var
  { the overlay (cossacks.ini Diagnostics.ShowFPS) }
  FpsCounterOn: Boolean = {$IFDEF OC3DEVBUILD} True {$ELSE} False {$ENDIF};
  { nothing is painted while this is set (the picture taken for a save, XProject 0x712E88) }
  OverlayHeld: Boolean = False;
  { False: no framebuffer object, the scissored clears straight into the frame (the fallback; tests) }
  OverlayUseFbo: Boolean = True;

{ the marker's colour for a frame number, as a GDI COLORREF (0x00BBGGRR) }
function FrameMarkerColour(Frame: LongWord): LongWord;

{ paint the overlay and the marker into the current OpenGL context's back buffer, for the window of DC; each only
  when it is on }
procedure FrameMarkerPaint(DC: HDC);

{ the OpenGL context RC is about to be deleted: forget the overlay's framebuffer object in it }
procedure FrameMarkerContextGone(RC: THandle);

{ OC3_FRAME_MARKER=1 in a development build }
function FrameMarkerOn: Boolean;

{ one frame at the time NowUs (microseconds); True when a period ended (the values changed) }
function FpsMeterFrame(var M: TFpsMeter; NowUs: Int64): Boolean;

{ the overlay's line }
function OverlayText(const S: TOverlayStats): AnsiString;

{ a row (0 the top) of the 5x7 picture of a character, the leftmost pixel in bit 4; 0 for a character the font
  does not have; small letters as capitals but 'x' }
function GlyphRow(C: AnsiChar; Row: Integer): Byte;

{ the lit pixels of a text as rectangles (runs of a row, grown down while the rows below have the same run), in
  pixels of Scale x Scale from the top left of the text }
function TextRects(const S: AnsiString; Scale: Integer): TOverlayRects;

{ the size of the overlay's pixels: 2 in a drawing area at least 1280 wide, 1 below }
function OverlayScale(ClientW: Integer): Integer;

{ where the overlay with this text goes in a drawing area of ClientW x ClientH }
function OverlayBox(const S: AnsiString; ClientW, ClientH: Integer): TOverlayRect;

{ paint the overlay with this text into the framebuffer Target (0 the window's) of the current OpenGL context,
  ClientW x ClientH; the OpenGL state it touches is put back }
procedure OverlayPaint(const Text: AnsiString; ClientW, ClientH: Integer; Target: LongWord);

{ True when the overlay in the current OpenGL context goes through its framebuffer object (not the fallback) }
function OverlayThroughFbo: Boolean;

implementation

const
  opengl32 = 'opengl32.dll';
  GL_COLOR_BUFFER_BIT = $00004000;
  GL_SCISSOR_BOX = $0C10;
  GL_SCISSOR_TEST = $0C11;
  GL_COLOR_CLEAR_VALUE = $0C22;
  GL_COLOR_WRITEMASK = $0C23;
  GL_NEAREST = $2600;
  GL_RGBA8 = $8058;
  GL_DRAW_FRAMEBUFFER_BINDING = $8CA6;
  GL_RENDERBUFFER_BINDING = $8CA7;
  GL_READ_FRAMEBUFFER = $8CA8;
  GL_DRAW_FRAMEBUFFER = $8CA9;
  GL_READ_FRAMEBUFFER_BINDING = $8CAA;
  GL_FRAMEBUFFER_COMPLETE = $8CD5;
  GL_COLOR_ATTACHMENT0 = $8CE0;
  GL_RENDERBUFFER = $8D41;
  MarkerSize = 8;
  FboW = 2048;                                   { the framebuffer object of the overlay }
  FboH = 32;
  TextR = 1.0; TextG = 0.9; TextB = 0.55;        { pale yellow on black }
  { the 5x7 font: the characters, and each one's rows from the top, the leftmost pixel in bit 4 }
  GlyphChars: AnsiString = '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ./%-:()x';
  Glyphs: array[0..43, 0..6] of Byte = (
    ($0E, $11, $13, $15, $19, $11, $0E)  { 0 },
    ($04, $0C, $04, $04, $04, $04, $0E)  { 1 },
    ($0E, $11, $01, $02, $04, $08, $1F)  { 2 },
    ($1F, $02, $04, $02, $01, $11, $0E)  { 3 },
    ($02, $06, $0A, $12, $1F, $02, $02)  { 4 },
    ($1F, $10, $1E, $01, $01, $11, $0E)  { 5 },
    ($06, $08, $10, $1E, $11, $11, $0E)  { 6 },
    ($1F, $01, $02, $04, $08, $08, $08)  { 7 },
    ($0E, $11, $11, $0E, $11, $11, $0E)  { 8 },
    ($0E, $11, $11, $0F, $01, $02, $0C)  { 9 },
    ($0E, $11, $11, $1F, $11, $11, $11)  { A },
    ($1E, $11, $11, $1E, $11, $11, $1E)  { B },
    ($0E, $11, $10, $10, $10, $11, $0E)  { C },
    ($1C, $12, $11, $11, $11, $12, $1C)  { D },
    ($1F, $10, $10, $1E, $10, $10, $1F)  { E },
    ($1F, $10, $10, $1E, $10, $10, $10)  { F },
    ($0E, $11, $10, $17, $11, $11, $0F)  { G },
    ($11, $11, $11, $1F, $11, $11, $11)  { H },
    ($0E, $04, $04, $04, $04, $04, $0E)  { I },
    ($07, $02, $02, $02, $02, $12, $0C)  { J },
    ($11, $12, $14, $18, $14, $12, $11)  { K },
    ($10, $10, $10, $10, $10, $10, $1F)  { L },
    ($11, $1B, $15, $15, $11, $11, $11)  { M },
    ($11, $11, $19, $15, $13, $11, $11)  { N },
    ($0E, $11, $11, $11, $11, $11, $0E)  { O },
    ($1E, $11, $11, $1E, $10, $10, $10)  { P },
    ($0E, $11, $11, $11, $15, $12, $0D)  { Q },
    ($1E, $11, $11, $1E, $14, $12, $11)  { R },
    ($0F, $10, $10, $0E, $01, $01, $1E)  { S },
    ($1F, $04, $04, $04, $04, $04, $04)  { T },
    ($11, $11, $11, $11, $11, $11, $0E)  { U },
    ($11, $11, $11, $11, $11, $0A, $04)  { V },
    ($11, $11, $11, $15, $15, $15, $0A)  { W },
    ($11, $11, $0A, $04, $0A, $11, $11)  { X },
    ($11, $11, $0A, $04, $04, $04, $04)  { Y },
    ($1F, $01, $02, $04, $08, $10, $1F)  { Z },
    ($00, $00, $00, $00, $00, $0C, $0C)  { . },
    ($00, $01, $02, $04, $08, $10, $00)  { / },
    ($18, $19, $02, $04, $08, $13, $03)  { % },
    ($00, $00, $00, $1F, $00, $00, $00)  { - },
    ($00, $0C, $0C, $00, $0C, $0C, $00)  { : },
    ($02, $04, $08, $08, $08, $04, $02)  { ( },
    ($08, $04, $02, $02, $02, $04, $08)  { ) },
    ($00, $00, $11, $0A, $04, $0A, $11)  { x });

type
  TGenObjects = procedure(N: LongInt; Ids: PLongWord); stdcall;
  TBindObject = procedure(Target, Id: LongWord); stdcall;
  TRenderbufferStorage = procedure(Target, Format: LongWord; W, H: LongInt); stdcall;
  TFramebufferRenderbuffer = procedure(Target, Attachment, RbTarget, Rb: LongWord); stdcall;
  TCheckFramebufferStatus = function(Target: LongWord): LongWord; stdcall;
  TBlitFramebuffer = procedure(SX0, SY0, SX1, SY1, DX0, DY0, DX1, DY1: LongInt; Mask, Filter: LongWord); stdcall;

  { the overlay's framebuffer object in one OpenGL context (framebuffer objects are not shared between contexts) }
  TOverlayTarget = record
    Context: THandle;
    State: Integer;                              { 0 free, 1 the framebuffer object is there, 2 none: fallback }
    Fbo, Rb: LongWord;
    Drawn: AnsiString;                           { the text in it }
    DrawnScale: Integer;
  end;

  TProcessMemoryCounters = record
    cb, PageFaultCount, PeakWorkingSetSize, WorkingSetSize, QuotaPeakPagedPoolUsage, QuotaPagedPoolUsage,
    QuotaPeakNonPagedPoolUsage, QuotaNonPagedPoolUsage, PagefileUsage, PeakPagefileUsage, PrivateUsage: PtrUInt;
  end;
  TMemoryStatusEx = packed record
    dwLength, dwMemoryLoad: LongWord;
    TotalPhys, AvailPhys, TotalPageFile, AvailPageFile, TotalVirtual, AvailVirtual, AvailExtendedVirtual: QWord;
  end;
  TGetProcessMemoryInfo = function(Process: THandle; var C: TProcessMemoryCounters; Size: LongWord): BOOL; stdcall;
  TGlobalMemoryStatusEx = function(var M: TMemoryStatusEx): BOOL; stdcall;

procedure glClear(mask: LongWord); stdcall; external opengl32;
procedure glClearColor(red, green, blue, alpha: Single); stdcall; external opengl32;
procedure glColorMask(red, green, blue, alpha: ByteBool); stdcall; external opengl32;
procedure glDisable(cap: LongWord); stdcall; external opengl32;
procedure glEnable(cap: LongWord); stdcall; external opengl32;
procedure glGetBooleanv(pname: LongWord; params: PByteBool); stdcall; external opengl32;
procedure glGetFloatv(pname: LongWord; params: PSingle); stdcall; external opengl32;
procedure glGetIntegerv(pname: LongWord; params: PLongInt); stdcall; external opengl32;
function glIsEnabled(cap: LongWord): ByteBool; stdcall; external opengl32;
procedure glScissor(x, y, width, height: LongInt); stdcall; external opengl32;
function wglGetProcAddress(Name: PAnsiChar): Pointer; stdcall; external opengl32;
function wglGetCurrentContext: THandle; stdcall; external opengl32;
function GetGuiResources(Process: THandle; Flags: LongWord): LongWord; stdcall; external 'user32.dll';

var
  MarkerState: Integer = -1;                     { -1 not read yet, 0 off, 1 on }
  MarkerFrame: LongWord = 0;
  Meter: TFpsMeter;
  Line: AnsiString;                              { the overlay's line }
  SurfaceH: Integer;                             { the height of the framebuffer being painted }
  Targets: array[0..3] of TOverlayTarget;
  NextTarget: Integer;
  LastCpu, LastCpuAt: Int64;
  glGenFramebuffers, glGenRenderbuffers: TGenObjects;
  glBindFramebuffer, glBindRenderbuffer: TBindObject;
  glRenderbufferStorage: TRenderbufferStorage;
  glFramebufferRenderbuffer: TFramebufferRenderbuffer;
  glCheckFramebufferStatus: TCheckFramebufferStatus;
  glBlitFramebuffer: TBlitFramebuffer;

function FrameMarkerColour(Frame: LongWord): LongWord;
begin
  Result := (Frame and $FF) or (Frame and $FF00) or $FF0000;
end;

function FrameMarkerOn: Boolean;
{$IFDEF OC3DEVBUILD}
var
  Buf: array[0..7] of AnsiChar;
{$ENDIF}
begin
  if MarkerState < 0 then
  begin
    MarkerState := 0;
    {$IFDEF OC3DEVBUILD}
    if (GetEnvironmentVariableA('OC3_FRAME_MARKER', @Buf[0], SizeOf(Buf)) = 1) and (Buf[0] = '1') then
      MarkerState := 1;
    {$ENDIF}
  end;
  Result := MarkerState = 1;
end;

function FpsMeterFrame(var M: TFpsMeter; NowUs: Int64): Boolean;
begin
  Result := False;
  if M.PeriodStart = 0 then
  begin
    M.PeriodStart := NowUs;
    M.LastFrame := NowUs;
    M.Frames := 0;
    M.LongestGap := 0;
    M.Value := -1;
    M.AverageUs := -1;
    M.LongestUs := -1;
    Exit;
  end;
  if NowUs - M.LastFrame > M.LongestGap then
    M.LongestGap := NowUs - M.LastFrame;
  M.LastFrame := NowUs;
  Inc(M.Frames);
  if NowUs - M.PeriodStart >= FpsPeriodUs then
  begin
    M.Value := Round(M.Frames * 1000000.0 / (NowUs - M.PeriodStart));
    M.AverageUs := (NowUs - M.PeriodStart) div M.Frames;
    M.LongestUs := M.LongestGap;
    M.Frames := 0;
    M.LongestGap := 0;
    M.PeriodStart := NowUs;
    Result := True;
  end;
end;

function Num(V: Int64): AnsiString;
begin
  if V < 0 then
    Result := '--'
  else
    Str(V, Result);
end;

{ tenths as 'a.b' }
function Tenths(V: Int64): AnsiString;
begin
  if V < 0 then
    Result := '--'
  else
    Result := Num(V div 10) + '.' + Num(V mod 10);
end;

{ right aligned in a field of N characters }
function Field(const S: AnsiString; N: Integer): AnsiString;
begin
  Result := S;
  while Length(Result) < N do
    Result := ' ' + Result;
end;

{ a value capped at Max, in a field of its width ('--' when not known) }
function Whole(V, Max: Int64): AnsiString;
begin
  if V > Max then
    V := Max;
  Result := Field(Num(V), Length(Num(Max)));
end;

{ tenths of a unit capped at Max tenths, in a field of its width }
function Tenth(V, Max: Int64): AnsiString;
begin
  if V > Max then
    V := Max;
  Result := Field(Tenths(V), Length(Tenths(Max)));
end;

function OverlayText(const S: TOverlayStats): AnsiString;
var
  Avg, Long, Used, Total: Int64;
begin
  { every value in a field of a fixed width, so that neither the box nor the values beside it move }
  Avg := -1; Long := -1; Used := -1; Total := -1;
  if S.AverageUs >= 0 then Avg := (S.AverageUs + 50) div 100;
  if S.LongestUs >= 0 then Long := (S.LongestUs + 50) div 100;
  if S.AddressUsedMB >= 0 then Used := (Int64(S.AddressUsedMB) * 10 + 512) div 1024;
  if S.AddressTotalMB >= 0 then Total := (Int64(S.AddressTotalMB) * 10 + 512) div 1024;
  Result := Whole(S.Fps, 9999) + ' FPS ' + Tenth(Avg, 9999) + '/' + Tenth(Long, 99999) + ' MS CPU ' +
    Whole(S.CpuPercent, 999) + '% MEM ' + Whole(S.PrivateMB, 9999) + 'M VA ' + Tenth(Used, 99) + '/' +
    Tenth(Total, 99) + 'G GDI ' + Whole(S.GdiObjects, 9999);
end;

function GlyphRow(C: AnsiChar; Row: Integer): Byte;
var
  I: Integer;
begin
  Result := 0;
  if (Row < 0) or (Row >= GlyphH) then
    Exit;
  if (C >= 'a') and (C <= 'z') and (C <> 'x') then
    C := AnsiChar(Ord(C) - 32);
  I := Pos(C, GlyphChars);
  if I > 0 then
    Result := Glyphs[I - 1, Row];
end;

function TextRects(const S: AnsiString; Scale: Integer): TOverlayRects;
var
  N, Row, X, X0, Width, J: Integer;
  Rows: array[0..GlyphH - 1] of AnsiString;      { each character's row bits, one byte a character }
  Grown: Boolean;

  function Lit(X: Integer): Boolean;
  begin
    Result := (X mod CellW < GlyphW) and (Ord(Rows[Row][X div CellW + 1]) and ($10 shr (X mod CellW)) <> 0);
  end;

begin
  Result := nil;
  N := 0;
  Width := Length(S) * CellW;
  for Row := 0 to GlyphH - 1 do
  begin
    SetLength(Rows[Row], Length(S));
    for J := 1 to Length(S) do
      Rows[Row][J] := AnsiChar(GlyphRow(S[J], Row));
  end;
  for Row := 0 to GlyphH - 1 do
  begin
    X := 0;
    while X < Width do
    begin
      if not Lit(X) then
      begin
        Inc(X);
        Continue;
      end;
      X0 := X;
      while (X < Width) and Lit(X) do
        Inc(X);
      Grown := False;
      for J := 0 to N - 1 do
        if (Result[J].Y + Result[J].H = Row) and (Result[J].X = X0) and (Result[J].W = X - X0) then
        begin
          Inc(Result[J].H);
          Grown := True;
          Break;
        end;
      if not Grown then
      begin
        if N = Length(Result) then
          SetLength(Result, N * 2 + 16);
        Result[N].X := X0;
        Result[N].Y := Row;
        Result[N].W := X - X0;
        Result[N].H := 1;
        Inc(N);
      end;
    end;
  end;
  SetLength(Result, N);
  for J := 0 to N - 1 do
  begin
    Result[J].X := Result[J].X * Scale;
    Result[J].Y := Result[J].Y * Scale;
    Result[J].W := Result[J].W * Scale;
    Result[J].H := Result[J].H * Scale;
  end;
end;

function OverlayScale(ClientW: Integer): Integer;
begin
  if ClientW >= 1280 then
    Result := 2
  else
    Result := 1;
end;

function OverlayBox(const S: AnsiString; ClientW, ClientH: Integer): TOverlayRect;
var
  Scale: Integer;
begin
  Scale := OverlayScale(ClientW);
  Result.W := (Length(S) * CellW - 1) * Scale + 6 * Scale;
  Result.H := GlyphH * Scale + 4 * Scale;
  Result.X := OverlayLeft;
  if Result.X + Result.W > ClientW then
    Result.X := (ClientW - Result.W) div 2;      { a narrow window: in the middle, or from the left edge }
  if Result.X < 0 then
    Result.X := 0;
  Result.Y := OverlayTop;
  if Result.Y + Result.H > ClientH then
    Result.Y := 0;
end;

function NowUs: Int64;
var
  C, F: Int64;
begin
  if QueryPerformanceFrequency(F) and (F > 0) and QueryPerformanceCounter(C) then
    Result := (C div F) * 1000000 + (C mod F) * 1000000 div F
  else
    Result := Int64(GetTickCount) * 1000;
end;

function Stats: TOverlayStats;
var
  Create, Exit_, Kernel, User: TFileTime;
  Cpu, At: Int64;
  PMI: TProcessMemoryCounters;
  MS: TMemoryStatusEx;
  GetMemoryInfo: TGetProcessMemoryInfo;
  GetStatus: TGlobalMemoryStatusEx;
begin
  Result.Fps := Meter.Value;
  Result.AverageUs := Meter.AverageUs;
  Result.LongestUs := Meter.LongestUs;
  Result.CpuPercent := -1;
  Result.PrivateMB := -1;
  Result.AddressUsedMB := -1;
  Result.AddressTotalMB := -1;
  Result.GdiObjects := GetGuiResources(GetCurrentProcess, 0);  { GR_GDIOBJECTS }
  At := NowUs;
  if GetProcessTimes(GetCurrentProcess, Create, Exit_, Kernel, User) then
  begin
    Cpu := (Int64(Kernel.dwHighDateTime) shl 32 or Kernel.dwLowDateTime) +
      (Int64(User.dwHighDateTime) shl 32 or User.dwLowDateTime);      { 100 ns }
    if (LastCpuAt > 0) and (At > LastCpuAt) then
      Result.CpuPercent := Round((Cpu - LastCpu) * 10.0 / (At - LastCpuAt));
    LastCpu := Cpu;
    LastCpuAt := At;
  end;
  GetMemoryInfo := TGetProcessMemoryInfo(GetProcAddress(GetModuleHandle(kernel32), 'K32GetProcessMemoryInfo'));
  FillChar(PMI, SizeOf(PMI), 0);
  PMI.cb := SizeOf(PMI);
  if Assigned(GetMemoryInfo) and GetMemoryInfo(GetCurrentProcess, PMI, SizeOf(PMI)) then
    Result.PrivateMB := PMI.PrivateUsage shr 20;
  GetStatus := TGlobalMemoryStatusEx(GetProcAddress(GetModuleHandle(kernel32), 'GlobalMemoryStatusEx'));
  FillChar(MS, SizeOf(MS), 0);
  MS.dwLength := SizeOf(MS);
  if Assigned(GetStatus) and GetStatus(MS) then
  begin
    Result.AddressUsedMB := (MS.TotalVirtual - MS.AvailVirtual) shr 20;
    Result.AddressTotalMB := MS.TotalVirtual shr 20;
  end;
end;

{ a rectangle from the top left of the framebuffer being painted, in a colour }
procedure Fill(X, Y, W, H: Integer; R, G, B: Single);
begin
  glScissor(X, SurfaceH - Y - H, W, H);          { OpenGL counts rows from the bottom }
  glClearColor(R, G, B, 1);
  glClear(GL_COLOR_BUFFER_BIT);
end;

{ the overlay's box at X, Y: black, the text in it }
procedure PaintText(const Text: AnsiString; Scale, X, Y, W, H: Integer);
var
  Rects: TOverlayRects;
  I: Integer;
begin
  Fill(X, Y, W, H, 0, 0, 0);
  Rects := TextRects(Text, Scale);
  glClearColor(TextR, TextG, TextB, 1);
  for I := 0 to High(Rects) do
  begin
    glScissor(X + 3 * Scale + Rects[I].X, SurfaceH - (Y + 2 * Scale + Rects[I].Y) - Rects[I].H, Rects[I].W,
      Rects[I].H);
    glClear(GL_COLOR_BUFFER_BIT);
  end;
end;

function GLProc(const Name: AnsiString): Pointer;
begin
  Result := wglGetProcAddress(PAnsiChar(Name));
  if (PtrUInt(Result) <= 3) or (PtrInt(Result) = -1) then        { some drivers answer 1, 2, 3 or -1 for none }
    Result := wglGetProcAddress(PAnsiChar(Name + 'EXT'));
  if (PtrUInt(Result) <= 3) or (PtrInt(Result) = -1) then
    Result := nil;
end;

function LoadFramebufferProcs: Boolean;
begin
  @glGenFramebuffers := GLProc('glGenFramebuffers');
  @glGenRenderbuffers := GLProc('glGenRenderbuffers');
  @glBindFramebuffer := GLProc('glBindFramebuffer');
  @glBindRenderbuffer := GLProc('glBindRenderbuffer');
  @glRenderbufferStorage := GLProc('glRenderbufferStorage');
  @glFramebufferRenderbuffer := GLProc('glFramebufferRenderbuffer');
  @glCheckFramebufferStatus := GLProc('glCheckFramebufferStatus');
  @glBlitFramebuffer := GLProc('glBlitFramebuffer');
  Result := Assigned(glGenFramebuffers) and Assigned(glGenRenderbuffers) and Assigned(glBindFramebuffer) and
    Assigned(glBindRenderbuffer) and Assigned(glRenderbufferStorage) and Assigned(glFramebufferRenderbuffer) and
    Assigned(glCheckFramebufferStatus) and Assigned(glBlitFramebuffer);
end;

{ the overlay's target in the current context, made on first use }
function TargetFor(Context: THandle): Integer;
var
  Draw, Rb: LongInt;
  I: Integer;
begin
  for I := 0 to High(Targets) do
    if (Targets[I].State <> 0) and (Targets[I].Context = Context) then
      Exit(I);
  Result := NextTarget;                          { a context that was not reported gone is forgotten }
  NextTarget := (NextTarget + 1) mod Length(Targets);
  Targets[Result].Context := Context;
  Targets[Result].State := 2;
  Targets[Result].Fbo := 0;
  Targets[Result].Rb := 0;
  Targets[Result].Drawn := '';
  Targets[Result].DrawnScale := 0;
  if not LoadFramebufferProcs then
    Exit;
  glGetIntegerv(GL_DRAW_FRAMEBUFFER_BINDING, @Draw);
  glGetIntegerv(GL_RENDERBUFFER_BINDING, @Rb);
  glGenRenderbuffers(1, @Targets[Result].Rb);
  glBindRenderbuffer(GL_RENDERBUFFER, Targets[Result].Rb);
  glRenderbufferStorage(GL_RENDERBUFFER, GL_RGBA8, FboW, FboH);
  glGenFramebuffers(1, @Targets[Result].Fbo);
  glBindFramebuffer(GL_DRAW_FRAMEBUFFER, Targets[Result].Fbo);
  glFramebufferRenderbuffer(GL_DRAW_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_RENDERBUFFER, Targets[Result].Rb);
  if glCheckFramebufferStatus(GL_DRAW_FRAMEBUFFER) = GL_FRAMEBUFFER_COMPLETE then
    Targets[Result].State := 1;
  glBindFramebuffer(GL_DRAW_FRAMEBUFFER, Draw);
  glBindRenderbuffer(GL_RENDERBUFFER, Rb);
end;

function OverlayThroughFbo: Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to High(Targets) do
    if (Targets[I].State = 1) and (Targets[I].Context = wglGetCurrentContext) then
      Result := True;
end;

procedure FrameMarkerContextGone(RC: THandle);
var
  I: Integer;
begin
  for I := 0 to High(Targets) do
    if Targets[I].Context = RC then
    begin
      Targets[I].State := 0;                     { its objects go with the context }
      Targets[I].Context := 0;
      Targets[I].Drawn := '';
    end;
end;

{ the overlay into Target; the scissor test is on at the start and may be left on or off }
procedure DrawOverlay(const Text: AnsiString; ClientW, ClientH: Integer; Target: LongWord);
var
  B: TOverlayRect;
  Scale, I: Integer;
  Draw, Read: LongInt;
begin
  B := OverlayBox(Text, ClientW, ClientH);
  Scale := OverlayScale(ClientW);
  I := -1;
  if OverlayUseFbo and (B.W <= FboW) and (B.H <= FboH) then
    I := TargetFor(wglGetCurrentContext);
  if (I >= 0) and (Targets[I].State = 1) then
  begin
    glGetIntegerv(GL_DRAW_FRAMEBUFFER_BINDING, @Draw);
    glGetIntegerv(GL_READ_FRAMEBUFFER_BINDING, @Read);
    if (Targets[I].Drawn <> Text) or (Targets[I].DrawnScale <> Scale) then
    begin
      glBindFramebuffer(GL_DRAW_FRAMEBUFFER, Targets[I].Fbo);
      SurfaceH := FboH;
      PaintText(Text, Scale, 0, 0, B.W, B.H);
      Targets[I].Drawn := Text;
      Targets[I].DrawnScale := Scale;
    end;
    glDisable(GL_SCISSOR_TEST);                  { the blit is scissored as well }
    glBindFramebuffer(GL_READ_FRAMEBUFFER, Targets[I].Fbo);
    glBindFramebuffer(GL_DRAW_FRAMEBUFFER, Target);
    glBlitFramebuffer(0, FboH - B.H, B.W, FboH, B.X, ClientH - B.Y - B.H, B.X + B.W, ClientH - B.Y,
      GL_COLOR_BUFFER_BIT, GL_NEAREST);
    glBindFramebuffer(GL_READ_FRAMEBUFFER, Read);
    glBindFramebuffer(GL_DRAW_FRAMEBUFFER, Draw);
    glEnable(GL_SCISSOR_TEST);
  end
  else
  begin
    { the fallback: the scissored clears straight into the frame (Target is bound already) }
    SurfaceH := ClientH;
    PaintText(Text, Scale, B.X, B.Y, B.W, B.H);
  end;
end;

type
  TSavedState = record
    Box: array[0..3] of LongInt;
    Clear: array[0..3] of Single;
    Mask: array[0..3] of ByteBool;
    Scissor: ByteBool;
  end;

procedure SaveState(out S: TSavedState);
begin
  S.Scissor := glIsEnabled(GL_SCISSOR_TEST);
  glGetIntegerv(GL_SCISSOR_BOX, @S.Box[0]);
  glGetFloatv(GL_COLOR_CLEAR_VALUE, @S.Clear[0]);
  glGetBooleanv(GL_COLOR_WRITEMASK, @S.Mask[0]);
  glEnable(GL_SCISSOR_TEST);
  glColorMask(True, True, True, True);
end;

procedure RestoreState(const S: TSavedState);
begin
  glClearColor(S.Clear[0], S.Clear[1], S.Clear[2], S.Clear[3]);
  glColorMask(S.Mask[0], S.Mask[1], S.Mask[2], S.Mask[3]);
  glScissor(S.Box[0], S.Box[1], S.Box[2], S.Box[3]);
  if S.Scissor then
    glEnable(GL_SCISSOR_TEST)
  else
    glDisable(GL_SCISSOR_TEST);
end;

procedure OverlayPaint(const Text: AnsiString; ClientW, ClientH: Integer; Target: LongWord);
var
  S: TSavedState;
  Draw: LongInt;
  Bound: Boolean;
begin
  SaveState(S);
  Draw := 0;
  Bound := LoadFramebufferProcs;
  if Bound then
  begin
    glGetIntegerv(GL_DRAW_FRAMEBUFFER_BINDING, @Draw);
    glBindFramebuffer(GL_DRAW_FRAMEBUFFER, Target);
  end;
  DrawOverlay(Text, ClientW, ClientH, Target);
  if Bound then
    glBindFramebuffer(GL_DRAW_FRAMEBUFFER, Draw);
  RestoreState(S);
end;

procedure FrameMarkerPaint(DC: HDC);
var
  S: TSavedState;
  C: LongWord;
  R: TRect;
  Marker: Boolean;
begin
  Marker := FrameMarkerOn;
  if Marker then
    Inc(MarkerFrame);
  if OverlayHeld or not (Marker or FpsCounterOn) then
    Exit;
  if not GetClientRect(WindowFromDC(DC), R) then
    Exit;
  if FpsCounterOn and (FpsMeterFrame(Meter, NowUs) or (Line = '')) then
    Line := OverlayText(Stats);
  SaveState(S);
  if FpsCounterOn then
    DrawOverlay(Line, R.Right, R.Bottom, 0);
  if Marker then
  begin
    glEnable(GL_SCISSOR_TEST);
    SurfaceH := R.Bottom;
    C := FrameMarkerColour(MarkerFrame);
    Fill(0, 0, MarkerSize, MarkerSize, (C and $FF) / 255, ((C shr 8) and $FF) / 255, ((C shr 16) and $FF) / 255);
  end;
  RestoreState(S);
end;

end.
