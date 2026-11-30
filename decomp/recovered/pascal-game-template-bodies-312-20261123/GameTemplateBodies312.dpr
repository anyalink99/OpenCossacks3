library GameTemplateBodies312;
uses
  GB004181B8_OUT2,
  GB004182AC_O1;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @GB004181B8_OUT2.QueryProcessDEP;
  Keep[1] := @GB004182AC_O1.sub_004182AC;
end.
