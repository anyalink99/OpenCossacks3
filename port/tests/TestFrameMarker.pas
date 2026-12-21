unit TestFrameMarker;

{ The frame marker of the test stand (OC3FrameMarker): the colour carries the frame number (red the low byte,
  green the next one) with blue full, so that the stand can tell a marker from the picture; the marker is off
  without OC3_FRAME_MARKER=1 and then touches no OpenGL state.

  The overlay: frames per second and frame times over half a second periods, its line of text, the 5x7 font and
  the rectangles of its lit pixels, its place below the resource bar, and the painting itself in a real OpenGL
  context, through the framebuffer object and through the fallback, with the OpenGL state it touches put back. }

{$I oc3.inc}

interface

uses
  Windows, SysUtils, fpcunit, testregistry, OC3FrameMarker;

type
  TTestFrameMarker = class(TTestCase)
  published
    procedure TestColourCarriesTheFrame;
    procedure TestOffWithoutTheVariable;
    procedure TestMeterCountsFramesPerSecond;
    procedure TestMeterKeepsTheLongestFrame;
    procedure TestOverlayText;
    procedure TestGlyphs;
    procedure TestTextRectsCoverTheLitPixels;
    procedure TestOverlayBelowTheResourceBar;
    procedure TestOverlayPaintsTheFrame;
  end;

implementation

procedure TTestFrameMarker.TestColourCarriesTheFrame;
begin
  AssertEquals('frame 0x1234', LongWord($FF1234), FrameMarkerColour($1234));
  AssertEquals('frame 0', LongWord($FF0000), FrameMarkerColour(0));
  { only the two low bytes: frame 0x10203 looks as frame 0x203 }
  AssertEquals('wraps at 65536', FrameMarkerColour($203), FrameMarkerColour($10203));
  AssertEquals('next frame differs', True, FrameMarkerColour(7) <> FrameMarkerColour(8));
end;

procedure TTestFrameMarker.TestOffWithoutTheVariable;
var
  Was: Boolean;
begin
  { the test runner is started without OC3_FRAME_MARKER; no OpenGL context exists here, so a paint that went
    on would leave the OpenGL calls without a context (they do nothing); it must return at once }
  AssertEquals('off', False, FrameMarkerOn);
  Was := FpsCounterOn;
  FpsCounterOn := False;
  FrameMarkerPaint(0);
  FpsCounterOn := Was;
end;

procedure TTestFrameMarker.TestMeterCountsFramesPerSecond;
var
  M: TFpsMeter;
  I: Integer;
  T: Int64;
begin
  M.PeriodStart := 0;
  T := 1000000;
  AssertFalse('the first frame starts the period', FpsMeterFrame(M, T));
  AssertEquals('no value yet', -1, M.Value);
  AssertEquals('no frame time yet', -1, M.AverageUs);
  { 60 frames a second: one every 16.67 ms, for half a second }
  for I := 1 to 29 do
    AssertFalse('within the period', FpsMeterFrame(M, T + Int64(I) * 1000000 div 60));
  AssertTrue('the period ends', FpsMeterFrame(M, T + 500000));
  AssertEquals('60 frames/s', 60, M.Value);
  AssertEquals('16.7 ms a frame', 16666, M.AverageUs);
  { then 2 frames in the next half second: 4 frames/s, 250 ms each }
  AssertFalse('within the next period', FpsMeterFrame(M, T + 750000));
  AssertTrue('the next period ends', FpsMeterFrame(M, T + 1000000));
  AssertEquals('2 frames in 0.5 s', 4, M.Value);
  AssertEquals('250 ms a frame', 250000, M.AverageUs);
end;

procedure TTestFrameMarker.TestMeterKeepsTheLongestFrame;
var
  M: TFpsMeter;
  I: Integer;
  T: Int64;
begin
  M.PeriodStart := 0;
  T := 5000000;
  FpsMeterFrame(M, T);
  { frames of 2 ms, one of 40 ms among them }
  for I := 1 to 1000 do
  begin
    if I = 50 then
      Inc(T, 40000)
    else
      Inc(T, 2000);
    if FpsMeterFrame(M, T) then
      Break;
  end;
  AssertEquals('the longest frame of the period', 40000, M.LongestUs);
  AssertTrue('the average below it', M.AverageUs < 3000);
  { the next period starts over: its longest frame is its own }
  for I := 1 to 300 do
    if FpsMeterFrame(M, T + Int64(I) * 2000) then
      Break;
  AssertEquals('the longest frame of the next period', 2000, M.LongestUs);
end;

procedure TTestFrameMarker.TestOverlayText;
var
  S: TOverlayStats;
begin
  S.Fps := 532;
  S.AverageUs := 1880;
  S.LongestUs := 4149;
  S.CpuPercent := 98;
  S.PrivateMB := 812;
  S.AddressUsedMB := 1640;
  S.AddressTotalMB := 4095;
  S.GdiObjects := 140;
  AssertEquals(' 532 FPS   1.9/   4.1 MS CPU  98% MEM  812M VA 1.6/4.0G GDI  140', OverlayText(S));
  S.Fps := -1;
  S.AverageUs := -1;
  S.LongestUs := -1;
  S.CpuPercent := -1;
  S.PrivateMB := -1;
  S.AddressUsedMB := -1;
  S.AddressTotalMB := -1;
  AssertEquals('  -- FPS    --/    -- MS CPU  --% MEM   --M VA  --/ --G GDI  140', OverlayText(S));
  S.LongestUs := 1234567;
  AssertEquals('a long frame in milliseconds and a tenth', '1234.6 MS', Copy(OverlayText(S), 16, 9));
  S.LongestUs := 123456789;
  AssertEquals('capped at its field', '9999.9 MS', Copy(OverlayText(S), 16, 9));
  { the line keeps its length whatever the values }
  S.Fps := 7;
  S.AverageUs := 1;
  S.CpuPercent := 2500;
  S.PrivateMB := 12;
  S.AddressUsedMB := 0;
  S.AddressTotalMB := 4096;
  S.GdiObjects := 123456;
  AssertEquals('the same length', 64, Length(OverlayText(S)));
  AssertEquals('the FPS label stays', ' FPS ', Copy(OverlayText(S), 5, 5));
  AssertEquals('capped values', '   7 FPS   0.0/9999.9 MS CPU 999% MEM   12M VA 0.0/4.0G GDI 9999',
    OverlayText(S));
end;

procedure TTestFrameMarker.TestGlyphs;
var
  I: Integer;
  C: AnsiChar;
  Any: Boolean;
begin
  AssertEquals('1, top row: the middle pixel', $04, GlyphRow('1', 0));
  AssertEquals('1, bottom row', $0E, GlyphRow('1', 6));
  AssertEquals('small letters as capitals', GlyphRow('F', 3), GlyphRow('f', 3));
  AssertTrue('x has a small picture of its own', GlyphRow('x', 0) <> GlyphRow('X', 0));
  AssertEquals('a character the font does not have', 0, GlyphRow('#', 3));
  AssertEquals('space', 0, GlyphRow(' ', 3));
  AssertEquals('no row 7', 0, GlyphRow('8', 7));
  { every character of the line has a picture }
  for C in AnsiString('0123456789FPSMAXCUEVGDI./%-x') do
  begin
    Any := False;
    for I := 0 to GlyphH - 1 do
      Any := Any or (GlyphRow(C, I) <> 0);
    AssertTrue(C + ' has pixels', Any);
    for I := 0 to GlyphH - 1 do
      AssertEquals(C + ': five pixels wide', 0, GlyphRow(C, I) and not $1F);
  end;
end;

procedure TTestFrameMarker.TestTextRectsCoverTheLitPixels;
const
  Text = '532 FPS  1.9 MS';
var
  R: TOverlayRects;
  Grid: array of array of Integer;
  I, X, Y, Scale, Lit: Integer;
begin
  { '1': the top pixel, the two of the second row, the stem and the foot }
  R := TextRects('1', 1);
  AssertEquals('1: four rectangles', 4, Length(R));
  AssertEquals('the stem from row 2', 2, R[2].Y);
  AssertEquals('the stem four rows high', 4, R[2].H);
  for Scale := 1 to 2 do
  begin
    R := TextRects(Text, Scale);
    SetLength(Grid, Length(Text) * CellW * Scale, GlyphH * Scale);
    for X := 0 to High(Grid) do
      for Y := 0 to High(Grid[X]) do
        Grid[X][Y] := 0;
    for I := 0 to High(R) do
      for X := R[I].X to R[I].X + R[I].W - 1 do
        for Y := R[I].Y to R[I].Y + R[I].H - 1 do
          Inc(Grid[X][Y]);
    Lit := 0;
    for X := 0 to High(Grid) do
      for Y := 0 to High(Grid[X]) do
      begin
        AssertEquals(Format('pixel %d,%d at scale %d', [X, Y, Scale]),
          Ord(((X div Scale) mod CellW < GlyphW) and
            (GlyphRow(Text[(X div Scale) div CellW + 1], Y div Scale) and ($10 shr ((X div Scale) mod CellW)) <> 0)),
          Grid[X][Y]);
        Inc(Lit, Grid[X][Y]);
      end;
    AssertTrue('something lit', Lit > 0);
  end;
  AssertTrue('fewer rectangles than pixels', Length(TextRects(Text, 1)) < Lit div 4);
  AssertEquals('nothing for spaces', 0, Length(TextRects('   ', 2)));
end;

procedure TTestFrameMarker.TestOverlayBelowTheResourceBar;
const
  Line = ' 532 FPS   1.9/   4.1 MS CPU  98% MEM  812M VA 1.6/4.0G GDI  140';
var
  B: TOverlayRect;
begin
  { the full window of a Full HD screen, the 1366x768 window, 1280x720, a small one }
  B := OverlayBox(Line, 1920, 1080);
  AssertEquals('scale 2', 2, OverlayScale(1920));
  AssertEquals('below the resource bar', OverlayTop, B.Y);
  AssertEquals('14 pixels of text and 4 above and below', 22, B.H);
  AssertEquals('right of the buttons on the left edge', OverlayLeft, B.X);
  B := OverlayBox(Line, 1366, 768);
  AssertEquals('scale 2 at 1366', 2, OverlayScale(1366));
  AssertEquals('right of the buttons at 1366', OverlayLeft, B.X);
  AssertTrue('clear of the logo of the main menu (390 pixels from the right edge)', B.X + B.W < 1366 - 390);
  AssertEquals('below the resource bar at 1366', OverlayTop, B.Y);
  B := OverlayBox(Line, 1280, 720);
  AssertTrue('clear of the logo at 1280', B.X + B.W < 1280 - 390);
  B := OverlayBox(Line, 1024, 768);
  AssertEquals('scale 1 at 1024', 1, OverlayScale(1024));
  AssertTrue('inside', (B.X >= 0) and (B.X + B.W <= 1024));
  B := OverlayBox(Line, 300, 40);
  AssertEquals('at the top when the window is lower than the bar and the line', 0, B.Y);
  AssertEquals('from the left edge when the window is narrower', 0, B.X);
  B := OverlayBox('1', 300, 400);
  AssertEquals('a short line right of the buttons', OverlayLeft, B.X);
end;

{ ------------------------------------------------------------------------------------------ OpenGL }

const
  opengl32 = 'opengl32.dll';
  GL_COLOR_BUFFER_BIT = $4000;
  GL_SCISSOR_BOX = $0C10;
  GL_SCISSOR_TEST = $0C11;
  GL_COLOR_CLEAR_VALUE = $0C22;
  GL_RGBA = $1908;
  GL_UNSIGNED_BYTE = $1401;
  GL_RGBA8 = $8058;
  GL_DRAW_FRAMEBUFFER_BINDING = $8CA6;
  GL_READ_FRAMEBUFFER_BINDING = $8CAA;
  GL_FRAMEBUFFER = $8D40;
  GL_RENDERBUFFER = $8D41;
  GL_COLOR_ATTACHMENT0 = $8CE0;
  W = 640;
  H = 200;

type
  TGen = procedure(N: LongInt; Ids: PLongWord); stdcall;
  TBind = procedure(Target, Id: LongWord); stdcall;
  TStorage = procedure(Target, Format: LongWord; W, H: LongInt); stdcall;
  TAttach = procedure(Target, Attachment, RbTarget, Rb: LongWord); stdcall;

function wglCreateContext(DC: HDC): THandle; stdcall; external opengl32;
function wglMakeCurrent(DC: HDC; RC: THandle): BOOL; stdcall; external opengl32;
function wglDeleteContext(RC: THandle): BOOL; stdcall; external opengl32;
function wglGetProcAddress(Name: PAnsiChar): Pointer; stdcall; external opengl32;
procedure glClear(mask: LongWord); stdcall; external opengl32;
procedure glClearColor(red, green, blue, alpha: Single); stdcall; external opengl32;
procedure glEnable(cap: LongWord); stdcall; external opengl32;
procedure glDisable(cap: LongWord); stdcall; external opengl32;
procedure glScissor(x, y, width, height: LongInt); stdcall; external opengl32;
function glIsEnabled(cap: LongWord): ByteBool; stdcall; external opengl32;
procedure glGetIntegerv(pname: LongWord; params: PLongInt); stdcall; external opengl32;
procedure glGetFloatv(pname: LongWord; params: PSingle); stdcall; external opengl32;
function glGetError: LongWord; stdcall; external opengl32;
procedure glReadPixels(x, y, width, height: LongInt; format, typ: LongWord; pixels: Pointer); stdcall;
  external opengl32;
procedure glFinish; stdcall; external opengl32;

function Pixel(X, Y: Integer): LongWord;
begin
  { from the top left, as the overlay counts; RGBA bytes, red the low one }
  glReadPixels(X, H - 1 - Y, 1, 1, GL_RGBA, GL_UNSIGNED_BYTE, @Result);
  Result := Result and $FFFFFF;
end;

procedure TTestFrameMarker.TestOverlayPaintsTheFrame;
const
  Blue = $FF0000;
  Black = $000000;
var
  Wnd: HWND;
  DC: HDC;
  RC: THandle;
  PFD: TPixelFormatDescriptor;
  Fbo, Rb, Other: LongWord;
  GenF, GenR: TGen;
  BindF, BindR: TBind;
  Storage: TStorage;
  Attach: TAttach;
  B: TOverlayRect;
  Box: array[0..3] of LongInt;
  Clear: array[0..3] of Single;
  Bound: LongInt;
  Pass: Integer;
  Stem, Back: LongWord;
begin
  Wnd := CreateWindowEx(0, 'STATIC', 'overlay test', WS_POPUP, 0, 0, W, H, 0, 0, HInstance, nil);
  AssertTrue('a window', Wnd <> 0);
  DC := GetDC(Wnd);
  FillChar(PFD, SizeOf(PFD), 0);
  PFD.nSize := SizeOf(PFD);
  PFD.nVersion := 1;
  PFD.dwFlags := PFD_DRAW_TO_WINDOW or PFD_SUPPORT_OPENGL or PFD_DOUBLEBUFFER;
  PFD.iPixelType := PFD_TYPE_RGBA;
  PFD.cColorBits := 32;
  AssertTrue('a pixel format', SetPixelFormat(DC, ChoosePixelFormat(DC, @PFD), @PFD));
  RC := wglCreateContext(DC);
  AssertTrue('an OpenGL context', RC <> 0);
  try
    AssertTrue('made current', wglMakeCurrent(DC, RC));
    @GenF := wglGetProcAddress('glGenFramebuffers');
    @GenR := wglGetProcAddress('glGenRenderbuffers');
    @BindF := wglGetProcAddress('glBindFramebuffer');
    @BindR := wglGetProcAddress('glBindRenderbuffer');
    @Storage := wglGetProcAddress('glRenderbufferStorage');
    @Attach := wglGetProcAddress('glFramebufferRenderbuffer');
    AssertTrue('framebuffer objects', Assigned(GenF) and Assigned(BindF) and Assigned(Attach));
    { the frame: a framebuffer object of its own (a hidden window's pixels are not its own to read) }
    GenR(1, @Rb);
    BindR(GL_RENDERBUFFER, Rb);
    Storage(GL_RENDERBUFFER, GL_RGBA8, W, H);
    GenF(1, @Fbo);
    BindF(GL_FRAMEBUFFER, Fbo);
    Attach(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_RENDERBUFFER, Rb);
    { and another one bound, as a game may leave one bound at the end of its frame }
    GenF(1, @Other);
    BindF(GL_FRAMEBUFFER, Other);
    for Pass := 1 to 3 do
    begin
      { 1: through the overlay's framebuffer object; 2: again, its text drawn already; 3: the fallback }
      OverlayUseFbo := Pass < 3;
      BindF(GL_FRAMEBUFFER, Fbo);
      glDisable(GL_SCISSOR_TEST);
      glClearColor(0, 0, 1, 1);
      glClear(GL_COLOR_BUFFER_BIT);
      BindF(GL_FRAMEBUFFER, Other);
      { the game's state: a scissor box, the scissor test on, a clear colour }
      glScissor(1, 2, 3, 4);
      glEnable(GL_SCISSOR_TEST);
      glClearColor(0.25, 0.5, 0.75, 1);
      while glGetError <> 0 do ;
      OverlayPaint('1', W, H, Fbo);
      AssertEquals('no OpenGL error', 0, glGetError);
      if Pass < 3 then
        AssertTrue(Format('pass %d: through the framebuffer object', [Pass]), OverlayThroughFbo);
      glGetIntegerv(GL_SCISSOR_BOX, @Box[0]);
      glGetFloatv(GL_COLOR_CLEAR_VALUE, @Clear[0]);
      AssertTrue('the scissor box put back', (Box[0] = 1) and (Box[1] = 2) and (Box[2] = 3) and (Box[3] = 4));
      AssertTrue('the scissor test still on', glIsEnabled(GL_SCISSOR_TEST));
      AssertTrue('the clear colour put back', (Clear[0] = 0.25) and (Clear[1] = 0.5) and (Clear[2] = 0.75));
      glGetIntegerv(GL_DRAW_FRAMEBUFFER_BINDING, @Bound);
      AssertEquals('the draw framebuffer put back', LongInt(Other), Bound);
      glGetIntegerv(GL_READ_FRAMEBUFFER_BINDING, @Bound);
      AssertEquals('the read framebuffer put back', LongInt(Other), Bound);
      { what the frame got: scale 1 below 1280; the box 11x11 in the middle at OverlayTop, the stem of '1' in
        column 2 of the glyph, from 3 pixels of margin on the left and 2 above }
      BindF(GL_FRAMEBUFFER, Fbo);
      glFinish;
      B := OverlayBox('1', W, H);
      AssertEquals('box', 11, B.W);
      Stem := Pixel(B.X + 3 + 2, B.Y + 2 + 3);
      Back := Pixel(B.X, B.Y);
      AssertEquals(Format('pass %d: the stem of the 1 in the text colour (%x)', [Pass, Stem]), True,
        (Stem and $FF > $F0) and ((Stem shr 8) and $FF > $D0) and ((Stem shr 16) and $FF < $A0));
      AssertEquals(Format('pass %d: the box black', [Pass]), Black, Back);
      AssertEquals(Format('pass %d: beside the box the frame', [Pass]), Blue, Pixel(B.X - 1, B.Y));
      AssertEquals(Format('pass %d: under the box the frame', [Pass]), Blue, Pixel(B.X, B.Y + B.H));
      AssertEquals(Format('pass %d: the corner the frame', [Pass]), Blue, Pixel(0, 0));
      BindF(GL_FRAMEBUFFER, Other);
    end;
  finally
    OverlayUseFbo := True;
    FrameMarkerContextGone(RC);
    wglMakeCurrent(0, 0);
    wglDeleteContext(RC);
    ReleaseDC(Wnd, DC);
    DestroyWindow(Wnd);
  end;
end;

initialization
  RegisterTest(TTestFrameMarker);
end.
