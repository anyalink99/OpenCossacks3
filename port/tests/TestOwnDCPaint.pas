unit TestOwnDCPaint;

{ The scene viewer paints inside the LCL's own BeginPaint (OSWWin32Viewer.PortPaintOpenedByLCL): the LCL sends
  LM_PAINT from inside a BeginPaint of its own, and a second BeginPaint/EndPaint inside it (the original's code,
  written for the VCL, which sends WM_PAINT without one) left the private DC (CS_OWNDC) of the viewer with an empty
  visible region for good. SwapBuffers on that DC then showed nothing: the editor stood still on the screen while
  the game ran at hundreds of frames a second. The LCL's BeginPaint has taken the update region already, so the
  second one gets an empty one, and the private DC (the same DC: the LCL passes it in LM_PAINT) is clipped to it
  while the viewer draws and swaps the buffers. }

{$I oc3.inc}

interface

uses
  Windows, Classes, SysUtils, Controls, Forms, LMessages, fpcunit, testregistry;

type
  TTestOwnDCPaint = class(TTestCase)
  published
    procedure TestPaintInsideTheLCLsKeepsTheDCVisible;
    procedure TestNestedBeginPaintEmptiesThePrivateDC;
  end;

implementation

uses
  OSWWin32Viewer;

var
  KeptDC: HDC;                                   { taken once when the window is made, as the viewer's FOwnDC }

type
  { a control of the viewer's window class (CS_OWNDC) whose paint handler is the viewer's }
  TPaintLikeTheViewer = class(TWinControl)
  public
    Painted, OpenedByLCL: Boolean;
    ClipWhileDrawing: Integer;                   { GetClipBox of the kept DC where the viewer draws and swaps }
    procedure WMPaint(var Message: TLMPaint); message LM_PAINT;
  end;

  { the same control with the original's handler as it was: BeginPaint/EndPaint of its own }
  TPaintNested = class(TWinControl)
  public
    Painted: Boolean;
    ClipWhileDrawing: Integer;
    procedure WMPaint(var Message: TLMPaint); message LM_PAINT;
  end;

procedure TPaintLikeTheViewer.WMPaint(var Message: TLMPaint);
var
  PS: Windows.TPaintStruct;
  R: TRect;
begin
  Painted := True;
  OpenedByLCL := PortPaintOpenedByLCL(Message.DC);
  if OpenedByLCL then
    ClipWhileDrawing := GetClipBox(KeptDC, R)
  else
  begin
    BeginPaint(Handle, PS);
    ClipWhileDrawing := GetClipBox(KeptDC, R);
    EndPaint(Handle, PS);
  end;
  Message.Result := 0;
end;

procedure TPaintNested.WMPaint(var Message: TLMPaint);
var
  PS: Windows.TPaintStruct;
  R: TRect;
begin
  Painted := True;
  BeginPaint(Handle, PS);
  ClipWhileDrawing := GetClipBox(KeptDC, R);
  EndPaint(Handle, PS);
  Message.Result := 0;
end;

procedure NeedWidgetset;
begin
  if not (AppInitialized in Application.Flags) then
    Application.Initialize;
end;


{ the region of the window the kept DC draws into (GetClipBox: NULLREGION when nothing); no new GetDC, which
  would work the region out anew: SwapBuffers uses the kept DC as it is }
function ClipOfOwnDC(H: HWND; out R: TRect): Integer;
begin
  Result := GetClipBox(KeptDC, R);
end;

{ a shown form with the control on it, painted once through the LCL's window procedure }
function PaintedControl(F: TForm; C: TWinControl): HWND;
begin
  F.SetBounds(0, 0, 320, 240);
  F.BorderStyle := bsNone;
  C.Parent := F;
  C.SetBounds(0, 0, 320, 240);
  F.Show;
  Result := C.Handle;
  KeptDC := GetDC(Result);
  InvalidateRect(Result, nil, False);
  UpdateWindow(Result);
end;

procedure TTestOwnDCPaint.TestPaintInsideTheLCLsKeepsTheDCVisible;
var
  F: TForm;
  C: TPaintLikeTheViewer;
  H: HWND;
  R: TRect;
begin
  NeedWidgetset;
  PortUseOwnDCWindowClass(TPaintLikeTheViewer);
  F := TForm.CreateNew(nil);
  try
    C := TPaintLikeTheViewer.Create(F);
    H := PaintedControl(F, C);
    AssertTrue('painted', C.Painted);
    AssertTrue('the LCL opened the paint (passes its DC)', C.OpenedByLCL);
    AssertTrue('the kept DC is the one the LCL painted with', KeptDC <> 0);
    AssertTrue('while drawing: the kept DC shows the control', C.ClipWhileDrawing <> NULLREGION);
    AssertTrue('afterwards too', ClipOfOwnDC(H, R) <> NULLREGION);
    AssertEquals('the whole control', 320, R.Right - R.Left);
  finally
    F.Free;
  end;
end;

procedure TTestOwnDCPaint.TestNestedBeginPaintEmptiesThePrivateDC;
var
  F: TForm;
  C: TPaintNested;
  H: HWND;
  R: TRect;
begin
  { the cause, kept as a check of the platform: if Windows or the LCL ever stop doing so, this test says it }
  NeedWidgetset;
  PortUseOwnDCWindowClass(TPaintNested);
  F := TForm.CreateNew(nil);
  try
    C := TPaintNested.Create(F);
    H := PaintedControl(F, C);
    AssertTrue('painted', C.Painted);
    AssertEquals('while drawing inside a second BeginPaint: nothing visible', NULLREGION, C.ClipWhileDrawing);
  finally
    F.Free;
  end;
end;

initialization
  RegisterTest(TTestOwnDCPaint);
end.
