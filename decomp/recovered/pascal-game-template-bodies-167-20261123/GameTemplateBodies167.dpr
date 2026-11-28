library GameTemplateBodies167;
uses
  GB00793204,
  GB007CEEA8,
  GB00567350,
  GB004C0A8C,
  GB006075D4,
  GB006FFCAC,
  GB007A0548;
var Keep: array[0..8] of Pointer;
begin
  Keep[0] := @GB00793204.TX.sub_00793204;
  Keep[1] := @GB007CEEA8.TX.GetText;
  Keep[2] := @GB00567350.TX.GetText;
  Keep[3] := @GB004C0A8C.TS.Run;
  Keep[4] := @GB006075D4.sub_006075D4;
  Keep[5] := @GB006FFCAC.sub_006FFCAC;
  Keep[6] := @GB007A0548.TS.Run;
  Keep[7] := Pointer(GB00793204.TC007C3160);
  Keep[8] := Pointer(GB004C0A8C.TC004BF91C);
end.
