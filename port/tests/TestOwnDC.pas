unit TestOwnDC;
{ The scene viewer's window has a private DC (CS_OWNDC), as the original (0x579FC8): the LCL creates every control
  with its shared class 'Window' and ignored the style, so the OpenGL context held a common cache DC for the life of
  the window and wglMakeCurrent failed for good after many new models in the editor. }

{$I oc3.inc}

interface

uses
  Windows, Classes, SysUtils, Controls, Forms, fpcunit, testregistry;

type
  TTestOwnDC = class(TTestCase)
  published
    procedure TestControlOfTheClassKeepsItsDC;
    procedure TestOtherControlsKeepTheLCLClass;
    procedure TestSceneViewerUsesTheClass;
  end;

implementation

uses
  WSLCLClasses, OSWWin32Viewer;

type
  TOwnDCControl = class(TWinControl);

{ the LCL registers its window class 'Window' in Application.Initialize }
procedure NeedWidgetset;
begin
  if not (AppInitialized in Application.Flags) then
    Application.Initialize;
end;

{ a private DC keeps what was set on it after ReleaseDC; a common cache DC comes back with the defaults }
function KeepsTextColor(H: HWND): Boolean;
var
  DC: HDC;
begin
  DC := GetDC(H);
  SetTextColor(DC, $00123456);
  ReleaseDC(H, DC);
  DC := GetDC(H);
  Result := GetTextColor(DC) = $00123456;
  SetTextColor(DC, 0);
  ReleaseDC(H, DC);
end;

function ClassNameOf(H: HWND): string;
var
  N: array[0..63] of AnsiChar;
begin
  SetString(Result, PAnsiChar(@N[0]), GetClassNameA(H, N, Length(N)));
end;

function NewChild(F: TForm; C: TWinControlClass): TWinControl;
begin
  Result := C.Create(F);
  Result.ParentWindow := F.Handle;
  Result.HandleNeeded;
end;

procedure TTestOwnDC.TestControlOfTheClassKeepsItsDC;
var
  F: TForm;
  C: TWinControl;
begin
  NeedWidgetset;
  PortUseOwnDCWindowClass(TOwnDCControl);
  F := TForm.CreateNew(nil);
  try
    F.HandleNeeded;
    C := NewChild(F, TOwnDCControl);
    AssertEquals('window class', 'OSWSceneViewer', ClassNameOf(C.Handle));
    AssertTrue('private DC', KeepsTextColor(C.Handle));
  finally
    F.Free;
  end;
end;

procedure TTestOwnDC.TestOtherControlsKeepTheLCLClass;
var
  F: TForm;
  C: TWinControl;
begin
  NeedWidgetset;
  F := TForm.CreateNew(nil);
  try
    F.HandleNeeded;
    C := NewChild(F, TWinControl);
    AssertEquals('window class', 'Window', ClassNameOf(C.Handle));
    AssertFalse('common DC', KeepsTextColor(C.Handle));
    AssertFalse('the form: common DC', KeepsTextColor(F.Handle));
  finally
    F.Free;
  end;
end;

procedure TTestOwnDC.TestSceneViewerUsesTheClass;
begin
  NeedWidgetset;
  AssertTrue('widgetset class of the viewer', FindWSComponentClass(TOSWSceneViewer) <> FindWSComponentClass(TWinControl));
end;

initialization
  RegisterTest(TTestOwnDC);
end.
