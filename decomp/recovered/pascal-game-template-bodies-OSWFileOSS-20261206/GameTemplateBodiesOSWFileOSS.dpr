library GameTemplateBodiesOSWFileOSS;
uses
  OSWFileOSS;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @OSWFileOSS.TOSWOSSVectorFile.LoadFromStream;
end.
