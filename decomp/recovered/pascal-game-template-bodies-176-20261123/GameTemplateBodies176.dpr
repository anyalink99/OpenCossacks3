library GameTemplateBodies176;
uses
  GB0074191C,
  GB00535B90,
  GB00429F20,
  GB00517458,
  GB00519F94,
  GB0042B020,
  GB004EC3F0;
var Keep: array[0..7] of Pointer;
begin
  Keep[0] := @GB0074191C.TX.M;
  Keep[1] := @GB00535B90.TX.sub_00535B90;
  Keep[2] := @GB00429F20.TReader.ReadIdent;
  Keep[3] := @GB00517458.TX.sub_00517458;
  Keep[4] := @GB00519F94.TX.sub_00519F94;
  Keep[5] := @GB0042B020.TReader.SkipValue;
  Keep[6] := @GB004EC3F0.TX.sub_004EC3F0;
  Keep[7] := Pointer(GB0074191C.TC005A2184);
end.
