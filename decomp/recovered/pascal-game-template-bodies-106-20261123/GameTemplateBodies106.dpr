library GameTemplateBodies106;
uses
  GB007203E4,
  GB0059EAD4,
  GB0073FD54,
  GB00814EF8;
var Keep: array[0..4] of Pointer;
begin
  Keep[0] := @GB007203E4.TX.sub_007203E4;
  Keep[1] := @GB0059EAD4.TX.sub_0059EAD4;
  Keep[2] := @GB0073FD54.TX.sub_0073FD54;
  Keep[3] := @GB00814EF8.TX.sub_00814EF8;
  Keep[4] := Pointer(GB0073FD54.TC007918A4);
end.
