library GameTemplateBodies297;
uses
  GB006113A8_G1,
  GB00611278_G1,
  GB00611554_I4;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @GB006113A8_G1.IsProcessesExist;
  Keep[1] := @GB00611278_G1.GetProcessID;
  Keep[2] := @GB00611554_I4.ProcessesToParserStruct;
end.
