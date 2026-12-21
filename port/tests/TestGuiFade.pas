unit TestGuiFade;
{ Fading of interface elements: the script sets the times with SetGUIElementFadingTimes (XDScriptGui) and the
  element fades in and out smoothly. The "not enough houses" icon of the resource panel fades in 0.85 s; when the
  times did not reach the element (a `with` statement took the parameter for the element's property FadeTime),
  every progress step went through a whole fade phase and the icon blinked. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, OSWMisc, OSWGui, XDScriptGui;

type
  TTestGuiFade = class(TTestCase)
  private
    FImg: TOSWImageGuiControl;
    procedure Step(Dt: Double);
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestScriptSetsFadingTimes;
    procedure TestNegativeTimesAreIgnored;
    procedure TestFadeIsSmooth;
  end;

implementation

var
  Clock: Double = 0;

procedure TTestGuiFade.SetUp;
begin
  FImg := TOSWImageGuiControl.Create(nil);
end;

procedure TTestGuiFade.TearDown;
begin
  FreeAndNil(FImg);
end;

procedure TTestGuiFade.Step(Dt: Double);
var
  T: TProgressTimes;
begin
  Clock := Clock + Dt;
  T.deltaTime := Dt;
  T.newTime := Clock;
  FImg.Sub_00890850(T);                                       { DoProgress }
end;

procedure TTestGuiFade.TestScriptSetsFadingTimes;
begin
  SetGUIElementFadingTimes(Integer(PtrInt(FImg)), 0.85, 0.25);
  AssertEquals('fade time', 0.85, FImg.FFadeTime, 1e-6);
  AssertEquals('freeze time', 0.25, FImg.FFadeFreezeTime, 1e-6);
end;

procedure TTestGuiFade.TestNegativeTimesAreIgnored;
begin
  SetGUIElementFadingTimes(Integer(PtrInt(FImg)), 0.85, 0.25);
  SetGUIElementFadingTimes(Integer(PtrInt(FImg)), -1, -1);
  AssertEquals('fade time', 0.85, FImg.FFadeTime, 1e-6);
  AssertEquals('freeze time', 0.25, FImg.FFadeFreezeTime, 1e-6);
end;

procedure TTestGuiFade.TestFadeIsSmooth;
var
  I: Integer;
begin
  { as the resource panel does it: in, freeze 0, out, again and again }
  FImg.FFadeOptions := [foIn, foFreeze, foOut];
  FImg.FFadeCount := -1;
  SetGUIElementFadingTimes(Integer(PtrInt(FImg)), 0.85, 0);
  FImg.FadeStarted := True;
  for I := 1 to 10 do
    Step(0.01);                                               { 0.1 s of a 0.85 s fade in }
  AssertEquals('still fading in', Ord(foIn), Ord(FImg.FFadePhase));
  AssertEquals('alpha after 0.1 s', 0.1 / 0.85, FImg.FFadeAlpha, 1e-3);
  for I := 1 to 80 do
    Step(0.01);                                               { past the end of the fade in }
  AssertEquals('fading out after the fade in', Ord(foOut), Ord(FImg.FFadePhase));
  AssertTrue('still bright at the start of the fade out', FImg.FFadeAlpha > 0.8);
  AssertTrue('still running', FImg.FadeStarted);
end;

initialization
  RegisterTest(TTestGuiFade);
end.
