library CameraElasticApiProbe;
uses CameraElasticApi;
var Keep: array[0..16] of Pointer;
begin
  Keep[0]:=@CameraElasticApi.GetCameraElasticDistance;
  Keep[1]:=@CameraElasticApi.GetCameraElasticTargetAngle;
  Keep[2]:=@CameraElasticApi.GetCameraElasticTargetDistance;
  Keep[3]:=@CameraElasticApi.GetCameraElasticTargetObject;
  Keep[4]:=@CameraElasticApi.SetCameraElasticDistance;
  Keep[5]:=@CameraElasticApi.SetCameraElasticModesCameraRayCast;
  Keep[6]:=@CameraElasticApi.SetCameraElasticModesTargetRayCast;
  Keep[7]:=@CameraElasticApi.SetCameraElasticMoveFactor;
  Keep[8]:=@CameraElasticApi.SetCameraElasticMoveTurnOff;
  Keep[9]:=@CameraElasticApi.SetCameraElasticRotateFactor;
  Keep[10]:=@CameraElasticApi.SetCameraElasticRotationTurnOff;
  Keep[11]:=@CameraElasticApi.SetCameraElasticTargetAngle;
  Keep[12]:=@CameraElasticApi.SetCameraElasticTargetDistance;
  Keep[13]:=@CameraElasticApi.SetCameraElasticTargetObject;
  Keep[14]:=@CameraElasticApi.SetCameraElasticVRotateFactor;
  Keep[15]:=Pointer(TCameraView);
  Keep[16]:=Pointer(TScriptRootView);
end.
