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
    11: Result := TypeInfo(TOSWDummyCube);
    12: Result := TypeInfo(TOSWPlane);
    13: Result := TypeInfo(TOSWSprite);
    14: Result := TypeInfo(TOSWLinesNode);
    15: Result := TypeInfo(TOSWLinesNodes);
    16: Result := TypeInfo(TOSWLineBase);
    17: Result := TypeInfo(TOSWNodedLines);
    18: Result := TypeInfo(TOSWLines);
    19: Result := TypeInfo(TOSWCube);
    20: Result := TypeInfo(TOSWQuadricObject);
    21: Result := TypeInfo(TOSWSphere);
    22: Result := TypeInfo(TLineSplineMode);
    23: Result := TypeInfo(TPlaneStyle);
    24: Result := TypeInfo(TPlaneStyles);
    25: Result := TypeInfo(TCubePart);
    26: Result := TypeInfo(TCubeParts);
    27: Result := TypeInfo(TNormalSmoothing);
    28: Result := TypeInfo(TCapType);
    29: Result := TypeInfo(TAngleLimit2);
    30: Result := TypeInfo(TLineNodesAspect);
    31: Result := TypeInfo(TLinesOption);
    32: Result := TypeInfo(TLinesOptions);
  end;
end;

exports
  Keep;

begin
end.
