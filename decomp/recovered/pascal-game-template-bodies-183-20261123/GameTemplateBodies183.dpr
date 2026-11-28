library GameTemplateBodies183;
uses
  GB0041D16C,
  GB00519CE4,
  GB005199B4,
  GB005A261C,
  GB00539FE4,
  GB0041D88C;
var Keep: array[0..5] of Pointer;
begin
  Keep[0] := @GB0041D16C._VarToLStr;
  Keep[1] := @GB00519CE4.TX.sub_00519CE4;
  Keep[2] := @GB005199B4.TX.sub_005199B4;
  Keep[3] := @GB005A261C.TX.sub_005A261C;
  Keep[4] := @GB00539FE4.TX.sub_00539FE4;
  Keep[5] := @GB0041D88C._VarToWStr;
end.
