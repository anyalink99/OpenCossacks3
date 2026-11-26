library GameTemplateBodies101;
uses
  GB00742EC8,
  GB0059A32C,
  GB0081C6C0,
  GB007926D0;
var Keep: array[0..4] of Pointer;
begin
  Keep[0] := @GB00742EC8.TX.sub_00742EC8;
  Keep[1] := @GB0059A32C.TX.sub_0059A32C;
  Keep[2] := @GB0081C6C0.TX.sub_0081C6C0;
  Keep[3] := @GB007926D0.TX.sub_007926D0;
  Keep[4] := Pointer(GB007926D0.TC007C3160);
end.
