library GameTemplateBodiesOSWFileOSM;
uses
  OSWFileOSM;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @OSWFileOSM.TOSWOSMVectorFile.SaveToStream;
  Keep[1] := Pointer(OSWFileOSM.TC004F6368);
  Keep[2] := Pointer(OSWFileOSM.TC004F68EC);
end.
