unit OC3FrameMarker;

{ PORT: the frame marker of the development test stand (tools/port/stand.py).

  With the environment variable OC3_FRAME_MARKER=1, a development build (OC3DEVBUILD) paints an 8x8 square in
  the top left corner of the game window into each frame just before SwapBuffers, in the colour of the frame's
  number: red the low byte, green the next one, blue full. A copy of the screen at that square tells which frame
  the screen shows, and so how many frames reach it each second: the game's own counters only count the frames
  it hands over, and its own screenshots read the back buffer, so neither shows a screen that does not change.

  The unit stands alone (its own OpenGL imports, no game unit), so that the stand can put it into older builds
  of the port as well. }

interface

uses
  Windows;

{ the marker's colour for a frame number, as a GDI COLORREF (0x00BBGGRR) }
function FrameMarkerColour(Frame: LongWord): LongWord;

{ paint the marker into the current OpenGL context's back buffer, for the window of DC; nothing unless the
  marker is on. The scissor, clear colour and colour write mask are put back. }
procedure FrameMarkerPaint(DC: HDC);

{ OC3_FRAME_MARKER=1 in a development build }
function FrameMarkerOn: Boolean;

implementation

const
  opengl32 = 'opengl32.dll';
  GL_COLOR_BUFFER_BIT = $00004000;
  GL_SCISSOR_BOX = $0C10;
  GL_SCISSOR_TEST = $0C11;
  GL_COLOR_CLEAR_VALUE = $0C22;
  GL_COLOR_WRITEMASK = $0C23;
  MarkerSize = 8;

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

var
  MarkerState: Integer = -1;                     { -1 not read yet, 0 off, 1 on }
  MarkerFrame: LongWord = 0;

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

procedure FrameMarkerPaint(DC: HDC);
var
  Box: array[0..3] of LongInt;
  Clear: array[0..3] of Single;
  Mask: array[0..3] of ByteBool;
  Scissor: ByteBool;
  C: LongWord;
  R: TRect;
begin
  if not FrameMarkerOn then
    Exit;
  Inc(MarkerFrame);
  if not GetClientRect(WindowFromDC(DC), R) then
    Exit;
  Scissor := glIsEnabled(GL_SCISSOR_TEST);
  glGetIntegerv(GL_SCISSOR_BOX, @Box[0]);
  glGetFloatv(GL_COLOR_CLEAR_VALUE, @Clear[0]);
  glGetBooleanv(GL_COLOR_WRITEMASK, @Mask[0]);
  C := FrameMarkerColour(MarkerFrame);
  glEnable(GL_SCISSOR_TEST);
  { OpenGL counts rows from the bottom: the top left corner of the window }
  glScissor(0, R.Bottom - MarkerSize, MarkerSize, MarkerSize);
  glColorMask(True, True, True, True);
  glClearColor((C and $FF) / 255, ((C shr 8) and $FF) / 255, ((C shr 16) and $FF) / 255, 1);
  glClear(GL_COLOR_BUFFER_BIT);
  glClearColor(Clear[0], Clear[1], Clear[2], Clear[3]);
  glColorMask(Mask[0], Mask[1], Mask[2], Mask[3]);
  glScissor(Box[0], Box[1], Box[2], Box[3]);
  if not Scissor then
    glDisable(GL_SCISSOR_TEST);
end;

end.
