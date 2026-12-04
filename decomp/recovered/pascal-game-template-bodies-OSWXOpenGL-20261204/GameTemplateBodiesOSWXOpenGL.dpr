library GameTemplateBodiesOSWXOpenGL;
uses
  OSWXOpenGL;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @OSWXOpenGL.xglPopState;
  Keep[1] := @OSWXOpenGL.xglMapTexCoordMask;
end.
