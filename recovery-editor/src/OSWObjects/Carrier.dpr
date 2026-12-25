library Carrier;

uses
  OSWObjects;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TOSWDummyCube;
    1: Result := TOSWPlane;
    2: Result := TOSWSprite;
    3: Result := TOSWLinesNode;
    4: Result := TOSWLinesNodes;
    5: Result := TOSWLineBase;
    6: Result := TOSWNodedLines;
    7: Result := TOSWLines;
    8: Result := TOSWCube;
    9: Result := TOSWQuadricObject;
    10: Result := TOSWSphere;
    11: Result := @TOSWPlane.SetWidth;
    12: Result := @TOSWPlane.SetHeight;
    13: Result := @TOSWPlane.SetxOffset;
    14: Result := @TOSWPlane.SetxScope;
    15: Result := @TOSWPlane.StorexScope;
    16: Result := @TOSWPlane.SetXTiles;
    17: Result := @TOSWPlane.SetyOffset;
    18: Result := @TOSWPlane.SetyScope;
    19: Result := @TOSWPlane.StoreyScope;
    20: Result := @TOSWPlane.SetYTiles;
    21: Result := @TOSWPlane.SetStyle;
    22: Result := @TOSWPlane.SetNoZWrite;
    23: Result := @TOSWLineBase.SaveToStruct;
    24: Result := @TOSWCube.SetCubeWidth;
    25: Result := @TOSWCube.SetCubeHeight;
    26: Result := @TOSWCube.SetCubeDepth;
    27: Result := @TOSWCube.SetParts;
    28: Result := @TOSWCube.SetNormalDirection;
    29: Result := @TOSWCube.ReadData;
    30: Result := @TOSWCube.WriteData;
  end;
end;

exports
  Keep;

begin
end.
