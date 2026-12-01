library GameTemplateBodiesOSWZipFile;
uses
  OSWZipFile;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @OSWZipFile.TZipFile.AddFile;
end.
