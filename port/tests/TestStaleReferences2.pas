unit TestStaleReferences2;
{ More references to game objects kept past a tick and read later (see TestStaleReferences): the original keeps them
  when the object is destroyed and reads freed memory; the port forgets them.
  - TXTLFAnimationBehaviour 0x6223E4 / TXTLFAnimationChildrenBehaviour 0x6250A4: the TLF object (its actor read at
    every progress) and the added objects (moved at every progress).
  - TXLifeColorEffect 0x6CD560: the reached object (+64, its states set when the colour index changes).
  - TXTrackPoint: the turn target (+78, its position read while turning). }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry;

type
  TTestStaleReferences2 = class(TTestCase)
  published
    procedure TestTLFForgetsDestroyedTLFObject;
    procedure TestTLFDestroyedObjectLeavesTheList;
    procedure TestTLFCleanObjectsWithTheHook;
    procedure TestTLFChildrenForgetsDestroyedObjects;
    procedure TestLifeColorForgetsDestroyedReachObject;
    procedure TestTrackPointForgetsDestroyedTurnTarget;
    procedure TestDestroyedTrackPointLeavesTheWatchList;
  end;

implementation

uses
  OSWScene, XGameObject, XBehaviours, XObjectEffect, XTrackPoint;

procedure TTestStaleReferences2.TestTLFForgetsDestroyedTLFObject;
var
  B: TXTLFAnimationBehaviour;
  T: TXGameObject;
begin
  B := TXTLFAnimationBehaviour.Create(nil);
  T := TXGameObject.Create(nil);
  try
    B.Sub_004CC790('SetTLFObject', PtrInt(T));
    AssertTrue('set', B.FTLFObject = T);
    FreeAndNil(T);
    AssertTrue('forgotten', B.FTLFObject = nil);
  finally
    T.Free;
    B.Free;
  end;
end;

procedure TTestStaleReferences2.TestTLFDestroyedObjectLeavesTheList;
var
  B: TXTLFAnimationBehaviour;
  O1, O2, O3: TXGameObject;
begin
  B := TXTLFAnimationBehaviour.Create(nil);
  O1 := TXGameObject.Create(nil);
  O2 := TXGameObject.Create(nil);
  O3 := TXGameObject.Create(nil);
  try
    B.Sub_004CC790('AddObject', PtrInt(O1));
    B.Sub_004CC790('AddObject', PtrInt(O2));
    B.Sub_004CC790('AddObject', PtrInt(O3));
    AssertEquals('three', 3, B.Sub_004CC738('GetCount'));
    FreeAndNil(O2);
    AssertEquals('two', 2, B.Sub_004CC738('GetCount'));
    AssertEquals('matrices follow', 2, B.FMatrices.Count);
    AssertTrue('first stays', B.Sub_00622818(0) = O1);
    AssertTrue('third stays', B.Sub_00622818(1) = O3);
  finally
    O1.Free;
    O2.Free;
    O3.Free;
    B.Free;
  end;
end;

procedure TTestStaleReferences2.TestTLFCleanObjectsWithTheHook;
var
  B: TXTLFAnimationBehaviour;
begin
  B := TXTLFAnimationBehaviour.Create(nil);
  try
    B.Sub_004CC790('AddObject', PtrInt(TXGameObject.Create(nil)));
    B.Sub_004CC790('AddObject', PtrInt(TXGameObject.Create(nil)));
    B.Sub_004CC790('AddObject', PtrInt(TXGameObject.Create(nil)));
    B.Sub_004CC790('CleanObjects', 0);              { destroys them: each leaves the list while it is cleaned }
    AssertEquals('empty', 0, B.Sub_004CC738('GetCount'));
    AssertEquals('no matrices', 0, B.FMatrices.Count);
  finally
    B.Free;
  end;
end;

procedure TTestStaleReferences2.TestTLFChildrenForgetsDestroyedObjects;
var
  B: TXTLFAnimationChildrenBehaviour;
  T, O: TXGameObject;
begin
  B := TXTLFAnimationChildrenBehaviour.Create(nil);
  T := TXGameObject.Create(nil);
  O := TXGameObject.Create(nil);
  try
    B.Sub_004CC790('SetTLFObject', PtrInt(T));
    B.Sub_004CC790('AddObject', PtrInt(O));
    AssertTrue('set', B.FTLFObject = T);
    AssertEquals('one', 1, B.FObjects.Count);
    FreeAndNil(O);
    AssertEquals('object forgotten', 0, B.FObjects.Count);
    AssertTrue('TLF object kept', B.FTLFObject = T);
    FreeAndNil(T);
    AssertTrue('TLF object forgotten', B.FTLFObject = nil);
  finally
    T.Free;
    O.Free;
    B.Free;
  end;
end;

procedure TTestStaleReferences2.TestLifeColorForgetsDestroyedReachObject;
var
  E: TXLifeColorEffect;
  T, K: TXGameObject;
begin
  E := TXLifeColorEffect.Create(nil);
  T := TXGameObject.Create(nil);
  K := TXGameObject.Create(nil);
  try
    E.Sub_004CC790('OnReachedObject', Integer(PtrInt(T)));
    AssertTrue('set', E.Sub_004CC738('OnReachedObject') = Integer(PtrInt(T)));
    FreeAndNil(K);                                   { another object: the reached object stays }
    AssertTrue('kept', E.Sub_004CC738('OnReachedObject') = Integer(PtrInt(T)));
    FreeAndNil(T);
    AssertEquals('forgotten', 0, E.Sub_004CC738('OnReachedObject'));
  finally
    T.Free;
    K.Free;
    E.Free;
  end;
end;

procedure TTestStaleReferences2.TestTrackPointForgetsDestroyedTurnTarget;
var
  TP: TXTrackPoint;
  T, K: TXGameObject;
begin
  TP := TXTrackPoint.Create(nil);
  T := TXGameObject.Create(nil);
  K := TXGameObject.Create(nil);
  try
    TP.F78 := T;                                     { as SetGameObjectTargetObjectByHandle does }
    PortWatchTurnTarget(TP);
    FreeAndNil(K);
    AssertTrue('kept', TP.F78 = T);
    FreeAndNil(T);
    AssertTrue('forgotten', TP.F78 = nil);
  finally
    T.Free;
    K.Free;
    TP.Free;
  end;
end;

procedure TTestStaleReferences2.TestDestroyedTrackPointLeavesTheWatchList;
var
  TP: TXTrackPoint;
  T: TXGameObject;
begin
  TP := TXTrackPoint.Create(nil);
  T := TXGameObject.Create(nil);
  try
    TP.F78 := T;
    PortWatchTurnTarget(TP);
    FreeAndNil(TP);                                  { the hook must not touch the freed track point }
    FreeAndNil(T);
    AssertTrue('no access to the freed track point', True);
  finally
    TP.Free;
    T.Free;
  end;
end;

initialization
  RegisterTest(TTestStaleReferences2);
end.
