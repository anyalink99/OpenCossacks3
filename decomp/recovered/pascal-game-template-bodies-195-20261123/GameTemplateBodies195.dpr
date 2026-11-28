library GameTemplateBodies195;
uses
  GB004C32FC,
  GB006ECE64,
  GB00418250,
  GB00607B60;
var Keep: array[0..3] of Pointer;
begin
  Keep[0] := @GB004C32FC.sub_004C32FC;
  Keep[1] := @GB006ECE64.sub_006ECE64;
  Keep[2] := @GB00418250.sub_00418250;
  Keep[3] := @GB00607B60.sub_00607B60;
end.
