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
    procedure TestRegistrationBeforeTheAncestorsKeepsTheHeap;
  end;

implementation

uses
  WSLCLClasses, Win32WSControls, OSWWin32Viewer;

type
  TOwnDCControl = class(TWinControl);
  TViewerRegistration = class(TOSWSceneViewer);   { WSRegisterClass is protected }
  TOwnDCMiddle = class(TWinControl);
  TOwnDCLeaf = class(TOwnDCMiddle);
  TSentinel = class(TObject)
    A, B, C, D, E, F, G, H: Pointer;
  end;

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

{ the viewer registers its widgetset class when the LCL registers the viewer's class (first instance), not in a
  unit's initialization before the LCL's own classes: the LCL then wrote into a block it had freed }
procedure TTestOwnDC.TestSceneViewerUsesTheClass;
begin
  NeedWidgetset;
  TViewerRegistration.WSRegisterClass;
  AssertTrue('widgetset class of the viewer', FindWSComponentClass(TOSWSceneViewer) <> FindWSComponentClass(TWinControl));
  AssertTrue('a win32 control class', IsWSComponentInheritsFrom(TOSWSceneViewer, TWin32WSWinControl));
end;

procedure TTestOwnDC.TestRegistrationBeforeTheAncestorsKeepsTheHeap;
var
  Sentinels: array[0..63] of TSentinel;
  I: Integer;
  F: TForm;
begin
  NeedWidgetset;
  PortUseOwnDCWindowClass(TOwnDCLeaf);           { before the LCL knows TOwnDCMiddle }
  for I := 0 to High(Sentinels) do
    Sentinels[I] := TSentinel.Create;
  F := TForm.CreateNew(nil);
  try
    F.HandleNeeded;
    NewChild(F, TOwnDCMiddle);                   { now the LCL registers the ancestor }
    AssertEquals('window class of the leaf', 'OSWSceneViewer', ClassNameOf(NewChild(F, TOwnDCLeaf).Handle));
  finally
    F.Free;
  end;
  for I := 0 to High(Sentinels) do
  begin
    AssertTrue('the method table of a later object', PPointer(Sentinels[I])^ = Pointer(TSentinel));
    Sentinels[I].Free;
  end;
end;

initialization
  RegisterTest(TTestOwnDC);
end.
