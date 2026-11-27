library GameTemplateBodies113;
uses
  GB00562F24,
  GB005D7AA8,
  GB00776850,
  GB0085C8D4,
  GB0072B7D8,
  GB0081D88C;
var Keep: array[0..7] of Pointer;
begin
  Keep[0] := @GB00562F24.TK.sub_00562F24;
  Keep[1] := @GB005D7AA8.TX.sub_005D7AA8;
  Keep[2] := @GB00776850.TX.sub_00776850;
  Keep[3] := @GB0085C8D4.TX.sub_0085C8D4;
  Keep[4] := @GB0072B7D8.TC.sub_0072B7D8;
  Keep[5] := @GB0081D88C.TX.sub_0081D88C;
  Keep[6] := Pointer(GB0085C8D4.TC0079135C);
  Keep[7] := Pointer(GB0085C8D4.TC007AF5E8);
end.
