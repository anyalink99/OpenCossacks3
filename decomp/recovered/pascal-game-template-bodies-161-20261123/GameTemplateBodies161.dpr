library GameTemplateBodies161;
uses
  GB00846E3C,
  GB0084710C,
  GB0047A798,
  GB006F933C,
  GB006E0634,
  GB005084A8,
  GB005034D8,
  GB005BAA84,
  GB006D2AF0;
var Keep: array[0..8] of Pointer;
begin
  Keep[0] := @GB00846E3C.sub_00846E3C;
  Keep[1] := @GB0084710C.sub_0084710C;
  Keep[2] := @GB0047A798.TScreen.GetCursors;
  Keep[3] := @GB006F933C.sub_006F933C;
  Keep[4] := @GB006E0634.sub_006E0634;
  Keep[5] := @GB005084A8.TR.sub_005084A8;
  Keep[6] := @GB005034D8.TS.sub_005034D8;
  Keep[7] := @GB005BAA84.TX.sub_005BAA84;
  Keep[8] := @GB006D2AF0.TX.sub_006D2AF0;
end.
