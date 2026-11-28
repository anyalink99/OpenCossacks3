library GameTemplateBodies181;
uses
  GB0046FB50,
  GB004D30A8,
  GB00409360,
  GB005D8F04,
  GB0061A99C,
  GB004186B4,
  GB0051D010;
var Keep: array[0..8] of Pointer;
begin
  Keep[0] := @GB0046FB50.TX.M_0046FB50;
  Keep[1] := @GB004D30A8.TX.M_004D30A8;
  Keep[2] := @GB00409360.sub_00409360;
  Keep[3] := @GB005D8F04.TX.Create;
  Keep[4] := @GB0061A99C.TX.Destroy;
  Keep[5] := @GB004186B4.BackupVarBoolFromStr;
  Keep[6] := @GB0051D010.sub_0051D010;
  Keep[7] := Pointer(GB005D8F04.TC004A89AC);
  Keep[8] := Pointer(GB0051D010.TC0051B608);
end.
