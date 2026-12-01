library GameTemplateBodies331;
uses
  GB00559D20_NEST;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @GB00559D20_NEST.TOSWOBJVectorFile.LoadFromStream;
  Keep[1] := Pointer(GB00559D20_NEST.TC004F6BEC);
  Keep[2] := Pointer(GB00559D20_NEST.TC004E91E4);
end.
