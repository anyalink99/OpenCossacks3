library Carrier;

uses
  XProperty;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXBaseProperty;
    1: Result := TXMainProperty;
    2: Result := TXDebugProperty;
    3: Result := TXDesignProperty;
    4: Result := TXStringProperty;
    5: Result := TXCollisionMaskProperty;
    6: Result := TXCollisionMeshProperty;
    7: Result := TXActorProperty;
    8: Result := TXMeshMaterialProperty;
    9: Result := TXMaterialProperty;
    10: Result := TXStateMachineProperty;
    11: Result := TXMoveProperty;
    12: Result := TXRotateProperty;
    13: Result := TXSoundProperty;
    14: Result := TXPFXProperty;
    15: Result := TXFrameAnimationProperty;
    16: Result := TXScaleProperty;
    17: Result := TXDirectionUpProperty;
    18: Result := TXDispersitionProperty;
    19: Result := TXOffsetProperty;
    20: Result := TXChildProperty;
    21: Result := TXMeshChildrenProperty;
    22: Result := TXAutoChildrenProperty;
    23: Result := TXSelectionProperty;
    24: Result := TXDecalProperty;
    25: Result := TXCmdsProperty;
    26: Result := TXProperties;
    27: Result := @TXActorProperty.RemoveUseableMesh;
    28: Result := @TXMaterialProperty.MeshMaterialsRemove;
    29: Result := @TXMeshChildrenProperty.Delete;
    30: Result := @TXAutoChildrenProperty.Delete;
    31: Result := @TXProperties.SaveToFile;
    32: Result := @TXProperties.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.
