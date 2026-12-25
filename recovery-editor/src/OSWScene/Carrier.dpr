library Carrier;

uses
  OSWScene;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TOSWBaseSceneObject;
    1: Result := TOSWBaseBehaviour;
    2: Result := TOSWBehaviour;
    3: Result := TOSWBehaviours;
    4: Result := TOSWObjectEffect;
    5: Result := TOSWObjectPostEffect;
    6: Result := TOSWObjectPrePostEffect;
    7: Result := TOSWObjectEffects;
    8: Result := TOSWCustomSceneObject;
    9: Result := TOSWSceneRootObject;
    10: Result := TOSWImmaterialSceneObject;
    11: Result := TOSWCameraInvariantObject;
    12: Result := TOSWSceneObject;
    13: Result := TOSWDirectOpenGL;
    14: Result := TOSWRenderPoint;
    15: Result := TOSWProxyObject;
    16: Result := TOSWLightSource;
    17: Result := TOSWCamera;
    18: Result := TOSWScene;
    19: Result := TOSWFogEnvironment;
    20: Result := TOSWSceneBuffer;
    21: Result := TOSWNonVisualViewer;
    22: Result := TOSWMemoryViewer;
    23: Result := EOpenGLError;
    24: Result := @TOSWBaseSceneObject.GetAbsoluteAnglex;
    25: Result := @TOSWBaseSceneObject.GetAbsoluteAnglez;
    26: Result := @TOSWBaseSceneObject.GetAbsoluteAngley;
    27: Result := @TOSWBaseSceneObject.MoveObjectAround;
    28: Result := @TOSWCamera.AbsoluteRightVectorToTarget;
    29: Result := @TOSWCamera.AbsoluteUpVectorToTarget;
    30: Result := @TOSWCamera.MoveAroundTarget;
    31: Result := @TOSWLightSource.SaveToStruct;
  end;
end;

exports
  Keep;

begin
end.
