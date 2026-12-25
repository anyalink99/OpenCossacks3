library Carrier;

uses
  XCamera;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXCamera;
    1: Result := TXCameraList;
    2: Result := @TXCameraList.ReadFromCamera;
    3: Result := @TXCamera.SetHeightTarget;
    4: Result := @TXCamera.SaveToStruct;
    5: Result := @TXCamera.GetElasticCameraraStrictMode;
    6: Result := @TXCamera.GetElasticCameraRaycastMode;
    7: Result := @TXCamera.GetElasticTargetRaycastMode;
    8: Result := @TXCamera.SetElasticCameraraStrictMode;
    9: Result := @TXCamera.SaveToFile;
  end;
end;

exports
  Keep;

begin
end.
