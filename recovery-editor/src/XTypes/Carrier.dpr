library Carrier;

uses
  XTypes;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TypeInfo(TXGameMapType);
    1: Result := TypeInfo(TXStateMachineProgressOption);
    2: Result := TypeInfo(TXStateMachineProgressChildrenOption);
    3: Result := TypeInfo(TXHDRType);
    4: Result := TypeInfo(TXFrameAnimationSynchronizeOption);
    5: Result := TypeInfo(TXSelectionOption);
    6: Result := TypeInfo(TXProjectMode);
    7: Result := TypeInfo(TXMovementMode);
    8: Result := TypeInfo(TXRotationMode);
    9: Result := TypeInfo(TXLerpMode);
    10: Result := TypeInfo(TXAccelerationMode);
    11: Result := TypeInfo(TXCameraControlMode);
    12: Result := TypeInfo(TXGameCursor);
    13: Result := TypeInfo(TXSelectionPickingMode);
    14: Result := TypeInfo(TXDisplayMode);
    15: Result := @cCollisionBoundingMode;
    16: Result := @cCollisionBoundingData;
    17: Result := @cCollisionBoundingSpace;
    18: Result := @cControlMode;
    19: Result := @cActorAnimationMode;
    20: Result := @cAnimationCyclesMode;
    21: Result := @cMovementMode;
    22: Result := @cObservationRotatingMode;
    23: Result := @cGridFormat;
    24: Result := @cRelativePosition;
    25: Result := @cRelativeQuarter;
    26: Result := @cCameraControlMode;
    27: Result := @cOffsetCollideOption;
    28: Result := @ctActorAnimationReference;
    29: Result := @ctMeshNormalsOrientation;
    30: Result := @ctActorFrameInterpolation;
    31: Result := @ctMeshAutoCentering;
    32: Result := @ctXSelectionOption;
    33: Result := @ctXChildOption;
    34: Result := @ctXFrameAnimationSynchronizeOption;
    35: Result := @ctXMaterialAnimationSynchronizeOption;
    36: Result := @ctXStateMachineProgressOption;
    37: Result := @ctXStateMachineProgressChildrenOption;
    38: Result := @ctXSelectionPickingMode;
    39: Result := @ctXHDRType;
    40: Result := @ctXDisplayMode;
    41: Result := @ctXCollidedExecRQ;
  end;
end;

exports
  Keep;

begin
end.
