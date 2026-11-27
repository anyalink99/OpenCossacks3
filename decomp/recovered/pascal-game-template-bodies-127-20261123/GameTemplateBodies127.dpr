library GameTemplateBodies127;
uses
  GB00886CF0,
  GB00561200,
  GB004D224C,
  GB005B58A4,
  GB0073791C,
  GB004D24D8,
  GB00545148;
var Keep: array[0..7] of Pointer;
begin
  Keep[0] := @GB00886CF0.TX.sub_00886CF0;
  Keep[1] := @GB00561200.TX.sub_00561200;
  Keep[2] := @GB004D224C.TX.sub_004D224C;
  Keep[3] := @GB005B58A4.TX.sub_005B58A4;
  Keep[4] := @GB0073791C.TX.sub_0073791C;
  Keep[5] := @GB004D24D8.TX.sub_004D24D8;
  Keep[6] := @GB00545148.sub_00545148;
  Keep[7] := Pointer(GB004D24D8.TC004233A8);
end.
