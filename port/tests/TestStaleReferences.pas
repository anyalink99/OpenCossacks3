unit TestStaleReferences;
{ References to game objects and groups kept past a frame and read later (the class of the editor's OpenGL failure,
  see TestEditorGLFailure): the original keeps them when the object is destroyed and reads freed memory; the port
  forgets them.
  - TXGroupDataViewer: the groups of the blinking/fading quads, the zones and the selections (drawn at every render)
    leave the viewer when the group is destroyed (XGroup.PortGroupDestroyed).
  - TXRotationBehaviour 0x61DD68: the target object (its position read at every progress) and the reached object.
  - TOSWBThorFX 0x87E704: the target object of the lightning (its position read at every render).
  - TXCamera 0x7A6E28: the elastic target object (its state and position read at every frame). }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry;

type
  TTestStaleReferences = class(TTestCase)
  published
    procedure TestDestroyedGroupLeavesTheViewer;
    procedure TestOtherGroupsStay;
    procedure TestRotationForgetsDestroyedTarget;
    procedure TestThorForgetsDestroyedTarget;
    procedure TestCameraForgetsDestroyedElasticTarget;
  end;

implementation

uses
  OSWScene, OSWThorFX, XCamera, XGroup, XGroupDataViewer, XGameObject, XPlayer, XBehaviours;

procedure TTestStaleReferences.TestDestroyedGroupLeavesTheViewer;
var
  V: TXGroupDataViewer;
  G: TObject;
  S: TXGroupSelectionViewer;
begin
  V := TXGroupDataViewer.Create(nil);
  G := TObject.Create;                               { stands for a group: only the reference is compared }
  try
    V.GroupDataViewerCollection.Sub_005D7064.FGroup := TXGroup(G);
    V.FRenderCollection.Sub_005D7064.FGroup := TXGroup(G);
    V.GroupDataViewerCollectionRenderFix.Sub_005D7064.FGroup := TXGroup(G);
    V.GroupZonesCollection.Sub_005D77D0(TXGroup(G));
    S := V.Sub_005D84B4(TXPlayer(G));
    S.FGroups.Sub_0089DD90(G);
    AssertTrue('hook installed', Assigned(XGroup.PortGroupDestroyed));
    XGroup.PortGroupDestroyed(G);                    { as TXGroup.Destroy does }
    AssertEquals('items', 0, V.GroupDataViewerCollection.Count);
    AssertEquals('render items', 0, V.FRenderCollection.Count);
    AssertEquals('render fix items', 0, V.GroupDataViewerCollectionRenderFix.Count);
    AssertEquals('zones', 0, V.GroupZonesCollection.Count);
    AssertEquals('selection', 0, S.FGroups.FCount);
  finally
    V.Free;                                          { frees the selection viewer as well (Clean) }
    G.Free;
  end;
end;

procedure TTestStaleReferences.TestOtherGroupsStay;
var
  V: TXGroupDataViewer;
  A, B: TObject;
begin
  V := TXGroupDataViewer.Create(nil);
  A := TObject.Create;
  B := TObject.Create;
  try
    V.GroupDataViewerCollection.Sub_005D7064.FGroup := TXGroup(A);
    V.GroupDataViewerCollection.Sub_005D7064.FGroup := TXGroup(B);
    V.GroupZonesCollection.Sub_005D77D0(TXGroup(B));
    V.PortForgetGroup(B);
    AssertEquals('one left', 1, V.GroupDataViewerCollection.Count);
    AssertTrue('the other group', V.GroupDataViewerCollection.Sub_005D70EC(0).FGroup = TXGroup(A));
    AssertEquals('zones', 0, V.GroupZonesCollection.Count);
  finally
    V.Free;
    B.Free;
    A.Free;
  end;
end;

procedure TTestStaleReferences.TestRotationForgetsDestroyedTarget;
var
  R: TXRotationBehaviour;
  T, K: TXGameObject;
begin
  R := TXRotationBehaviour.Create(nil);
  T := TXGameObject.Create(nil);
  K := TXGameObject.Create(nil);
  try
    R.Sub_004CC790('TargetObj', PtrInt(T));
    R.Sub_004CC790('ReachedObj', PtrInt(K));
    AssertTrue('target set', R.Sub_004CC738('TargetObj') = PtrInt(T));
    AssertTrue('reached set', R.Sub_004CC738('ReachedObj') = PtrInt(K));
    FreeAndNil(T);
    AssertTrue('target forgotten', R.Sub_004CC738('TargetObj') = 0);
    AssertTrue('reached kept', R.Sub_004CC738('ReachedObj') = PtrInt(K));
    FreeAndNil(K);
    AssertTrue('reached forgotten', R.Sub_004CC738('ReachedObj') = 0);
  finally
    T.Free;
    K.Free;
    R.Free;
  end;
end;

procedure TTestStaleReferences.TestThorForgetsDestroyedTarget;
var
  L: TOSWBThorFX;
  T: TOSWBaseSceneObject;
begin
  L := TOSWBThorFX.Create(nil);
  T := TOSWBaseSceneObject.Create(nil);
  try
    L.Sub_004CC790('TargetObject', PtrInt(T));
    AssertTrue('target set', L.FTargetObject = T);
    FreeAndNil(T);
    AssertTrue('target forgotten', L.FTargetObject = nil);
  finally
    T.Free;
    L.Free;
  end;
end;

procedure TTestStaleReferences.TestCameraForgetsDestroyedElasticTarget;
var
  C: TXCamera;
  T: TXGameObject;
begin
  C := TXCamera.Create(nil);
  T := TXGameObject.Create(nil);
  try
    C.FElasticTargetObject := T;                     { as 0x7AEF44 stores it }
    FreeAndNil(T);
    AssertTrue('target forgotten', C.ScriptElasticTargetObject = nil);
  finally
    T.Free;
    C.Free;
  end;
end;

initialization
  RegisterTest(TTestStaleReferences);
end.
