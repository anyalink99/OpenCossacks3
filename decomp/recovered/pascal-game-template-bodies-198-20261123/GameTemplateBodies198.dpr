library GameTemplateBodies198;
uses
  GB00558104,
  GB008CEA8C,
  GB0052F644n,
  GB008EDD0C;
var Keep: array[0..3] of Pointer;
begin
  Keep[0] := @GB00558104.TX.GetCaps;
  Keep[1] := @GB008CEA8C.sub_008CEA8C;
  Keep[2] := @GB0052F644n.TX.sub_0052F644;
  Keep[3] := @GB008EDD0C.TX.sub_008EDD0C;
end.
