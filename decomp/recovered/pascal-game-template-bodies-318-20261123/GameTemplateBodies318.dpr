library GameTemplateBodies318;
uses
  GB00893914_X5,
  GB008EC7A8_OUT5;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @GB00893914_X5.TOSWModLibrary.ScanFolder;
  Keep[1] := @GB008EC7A8_OUT5.TestRendering;
end.
