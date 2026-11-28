library GameTemplateBodiesLwoSurface;
uses
  LwoSurfaceImport;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @LwoSurfaceImport.TLwoVectorFile.AddSurface;
  Keep[1] := Pointer(LwoSurfaceImport.TC004F6BEC);
  Keep[2] := Pointer(LwoSurfaceImport.TC004E9198);
end.
