library Carrier;

uses
  OSWMisc;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TOSWUpdateAbleObject;
    1: Result := TOSWCadenceAbleComponent;
    2: Result := TOSWCadenceAbleComponentProxy;
    3: Result := TOSWUpdateAbleComponent;
    4: Result := TOSWCoordinates;
    5: Result := TOSWCoordinates4;
    6: Result := TOSWNode;
    7: Result := TOSWNodes;
    8: Result := @TOSWCoordinates.GetAsString;
    9: Result := TypeInfo(TGLMinFilter);
    10: Result := TypeInfo(TGLMagFilter);
    11: Result := TypeInfo(TMeshMode);
    12: Result := TypeInfo(TVertexMode);
    13: Result := TypeInfo(TOSWObjectsSorting);
    14: Result := TypeInfo(TOSWVisibilityCulling);
    15: Result := @ctGLMinFilter;
    16: Result := @ctGLMagFilter;
    17: Result := @ctOSWVisibilityCulling;
    18: Result := @ctOSWObjectsSorting;
  end;
end;

exports
  Keep;

begin
end.
