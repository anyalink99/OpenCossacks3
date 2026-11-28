library GameTemplateBodies180;
uses
  GB005B5BA0,
  GB00736BEC,
  GB0088D04C,
  GB005B5254,
  GB004EAC9C,
  GB004C2284;
var Keep: array[0..8] of Pointer;
begin
  Keep[0] := @GB005B5BA0.TX.sub_005B5BA0;
  Keep[1] := @GB00736BEC.TX.sub_00736BEC;
  Keep[2] := @GB0088D04C.TX.sub_0088D04C;
  Keep[3] := @GB005B5254.TX.sub_005B5254;
  Keep[4] := @GB004EAC9C.TV004EAC9C.sub_004EAC9C;
  Keep[5] := @GB004C2284.TC004C1FAC.Assign;
  Keep[6] := Pointer(GB004C2284.TC004C1FAC);
  Keep[7] := Pointer(GB004C2284.TC0043047C);
  Keep[8] := Pointer(GB004C2284.TC0043087C);
end.
