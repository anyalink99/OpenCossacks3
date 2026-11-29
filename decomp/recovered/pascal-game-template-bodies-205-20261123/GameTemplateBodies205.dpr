library GameTemplateBodies205;
uses
  GB00859AB0,
  GB004B0304;
var Keep: array[0..4] of Pointer;
begin
  Keep[0] := @GB00859AB0.TX.sub_00859AB0;
  Keep[1] := @GB004B0304.sub_004B0304;
  Keep[2] := Pointer(GB00859AB0.TC004BF5C8);
  Keep[3] := Pointer(GB00859AB0.TC004BF63C);
  Keep[4] := Pointer(GB004B0304.TC004AFF8C);
end.
