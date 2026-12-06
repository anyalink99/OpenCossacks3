library GameTemplateBodies357;
uses
  GB00553F4C_B1;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @GB00553F4C_B1.TOSWOSMVectorFile.SaveToStream;
  Keep[1] := Pointer(GB00553F4C_B1.TC004F6368);
  Keep[2] := Pointer(GB00553F4C_B1.TC004F68EC);
end.
