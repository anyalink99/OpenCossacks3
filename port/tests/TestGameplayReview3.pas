unit TestGameplayReview3;
{ Third review of the translation against the native routines (network units, interface units): every test checks
  one routine that did not behave like the game. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, OSWGui, XGuiScroll, XGuiComboBox, XGui, XStateMachine, OSWScene;

type
  TTestGameplayReview3 = class(TTestCase)
  published
    { TXGuiListBox.Create (0x5F4874) creates its scroll bar from the class reference of TXGuiVScroll }
    procedure TestListBoxScrollBarIsVertical;
    { TXBaseControl.Sub_0076E724 (0x76E724) only handles a sender of the scroll bar class (0x5A7CC0) }
    procedure TestScrollEventNeedsScrollSender;
  end;

implementation

procedure TTestGameplayReview3.TestListBoxScrollBarIsVertical;
var
  L: TXGuiListBox;
begin
  L := TXGuiListBox.Create(nil);
  try
    AssertNotNull('scroll bar', L.FScrollBar);
    AssertEquals('class', 'TXGuiVScroll', L.FScrollBar.ClassName);
    AssertTrue('is TXGuiVScroll', L.FScrollBar is TXGuiVScroll);
    AssertFalse('hidden', L.FScrollBar.Visible);
  finally
    L.Free;
  end;
end;

procedure TTestGameplayReview3.TestScrollEventNeedsScrollSender;
var
  B: TXBaseControl;
  SM: TXStateMachine;
  G: TOSWBaseGuiControl;
  S: TXGuiScroll;
  Scn: TOSWScene;
begin
  Scn := TOSWScene.Create(nil);
  B := TXBaseControl.Create(nil);
  { the destructor locks the scene, as in the game }
  B.FScene := Scn;
  SM := TXStateMachine.Create;
  G := TOSWBaseGuiControl.Create(nil);
  S := TXGuiScroll.Create(nil);
  try
    B.FStateMachine := SM;
    B.FKeyDoubleDelay := 5;
    B.FDoubleTime := 0;
    B.Sub_0076E724(G);
    AssertEquals('plain control is ignored', 0.0, B.FDoubleTime, 0);
    B.Sub_0076E724(S);
    AssertEquals('scroll bar is handled', 5.0, B.FDoubleTime, 0);
  finally
    B.FStateMachine := nil;
    S.Free;
    G.Free;
    SM.Free;
    B.Free;
    Scn.Free;
  end;
end;

initialization
  RegisterTest(TTestGameplayReview3);
end.
