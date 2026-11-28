library GameTemplateBodies184;
uses
  GB008C0DCC,
  GB004F2FDC;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @GB008C0DCC.TF.M;
  Keep[1] := @GB004F2FDC.TGLMesh.BuildList;
end.
