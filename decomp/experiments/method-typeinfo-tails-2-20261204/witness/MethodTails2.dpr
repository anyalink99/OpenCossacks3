library MethodTails2;
uses VectorGeometry, GLTexture;
type
  THeightFieldGetHeightEvent = procedure(const x, y: Single; var z: Single; var color: TColorVector; var texPoint: TTexPoint) of object;
  THeightFieldGetHeight2Event = procedure(Sender: TObject; const x, y: Single; var z: Single; var color: TColorVector; var texPoint: TTexPoint) of object;
  TOSWVisibilityDeterminationEvent = function(Sender: TObject; var rci: TRenderContextInfo): Boolean of object;
function Probe(Kind: Integer): Pointer;
begin
  case Kind of
    0: Result := TypeInfo(THeightFieldGetHeightEvent);
    1: Result := TypeInfo(THeightFieldGetHeight2Event);
  else Result := TypeInfo(TOSWVisibilityDeterminationEvent);
  end;
end;
exports Probe;
begin
end.
