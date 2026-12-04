library GameTemplateBodiesOSWFileIODirs;
uses
  OSWApplicationFileIO;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @OSWApplicationFileIO.TOSWApplicationFileIO.Create;
  Keep[1] := Pointer(OSWApplicationFileIO.TC0089C04C);
  Keep[2] := Pointer(OSWApplicationFileIO.TC00892324);
end.
