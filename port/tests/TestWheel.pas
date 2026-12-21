unit TestWheel;
{ The camera zooms with the mouse wheel through the main form's OnMouseWheel (WinMain). The wheel reaches the
  scene viewer under the cursor; as in the VCL, a turn it does not handle goes up to its parents, the form. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, Types, Controls, Forms, fpcunit, testregistry, OSWWin32Viewer;

type
  TTestWheel = class(TTestCase)
  private
    FDelta, FCalls: Integer;
    procedure FormWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
      var Handled: Boolean);
  published
    procedure TestWheelOnTheViewerReachesTheForm;
  end;

implementation

type
  TViewerAccess = class(TOSWSceneViewer);

procedure TTestWheel.FormWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
begin
  Inc(FCalls);
  FDelta := WheelDelta;
  Handled := True;
end;

procedure TTestWheel.TestWheelOnTheViewerReachesTheForm;
var
  F: TForm;
  V: TOSWSceneViewer;
begin
  F := TForm.CreateNew(nil);
  try
    F.OnMouseWheel := FormWheel;
    V := TOSWSceneViewer.Create(F);
    V.Parent := F;
    FCalls := 0;
    {$PUSH}{$OBJECTCHECKS OFF} { access class: unchecked cast as in the original (-CR) }
    AssertTrue('handled', TViewerAccess(V).DoMouseWheel([], -120, Point(10, 10)));
    {$POP}
    AssertEquals('the form''s handler ran once', 1, FCalls);
    AssertEquals('wheel delta', -120, FDelta);
  finally
    F.Free;
  end;
end;

initialization
  RegisterTest(TTestWheel);
end.
