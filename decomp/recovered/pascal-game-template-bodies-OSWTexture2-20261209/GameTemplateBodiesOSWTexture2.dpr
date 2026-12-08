library GameTemplateBodiesOSWTexture2;
uses
  OSWTexture;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := Pointer(OSWTexture.TOSWCubeMapImage);  { links the class and its virtual Assign }
end.
