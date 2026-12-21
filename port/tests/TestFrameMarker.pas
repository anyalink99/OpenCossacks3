unit TestFrameMarker;

{ The frame marker of the test stand (OC3FrameMarker): the colour carries the frame number (red the low byte,
  green the next one) with blue full, so that the stand can tell a marker from the picture; the marker is off
  without OC3_FRAME_MARKER=1 and then touches no OpenGL state. }

{$I oc3.inc}

interface

uses
  Windows, SysUtils, fpcunit, testregistry, OC3FrameMarker;

type
  TTestFrameMarker = class(TTestCase)
  published
    procedure TestColourCarriesTheFrame;
    procedure TestOffWithoutTheVariable;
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
begin
  { the test runner is started without OC3_FRAME_MARKER; no OpenGL context exists here, so a paint that went
    on would leave the scissor calls without a context (they do nothing) but count; it must return at once }
  AssertEquals('off', False, FrameMarkerOn);
  FrameMarkerPaint(0);
end;

initialization
  RegisterTest(TTestFrameMarker);
end.
